const std = @import("std");
const binary = @import("../../binary.zig");
const array_actuals = @import("../../call/array_actuals.zig");
const call_shared = @import("../../call/shared.zig");
const casting = @import("../../casting.zig");
const dispatch = @import("../../dispatch/mod.zig");
const utils = @import("../../../utils.zig");
const shared = @import("../shared.zig");

const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;
const ArrayActualPlan = call_shared.ArrayActualPlan;

pub fn emitIntrinsicMinMaxVal(ctx: *Context, builder: anytype, args: []*Expr, is_max: bool) EmitError!ValueRef {
    if (args.len == 0 or args.len > 3) return error.InvalidIntrinsicCall;
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return error.InvalidIntrinsicCall;
    try actual.validate();

    var mask: ?ScalarMinMaxMask = null;
    if (args.len >= 2) {
        const second_ty = try casting.exprType(ctx, args[1]);
        if (shared.isIntegerType(second_ty)) {
            if (actual.extents.len != 1) return error.InvalidIntrinsicCall;
            const dim = try dispatch.emitExpr(ctx, builder, args[1]);
            if (!shared.isIntegerType(dim.ty)) return error.UnsupportedIntrinsicType;
            if (args.len == 3) mask = try emitScalarMinMaxMask(ctx, builder, args[2], actual);
        } else {
            if (args.len != 2) return error.InvalidIntrinsicCall;
            mask = try emitScalarMinMaxMask(ctx, builder, args[1], actual);
        }
    }
    return emitScalarArrayMinMaxReduction(ctx, builder, actual, mask, is_max);
}

pub fn emitIntrinsicMinMaxLoc(ctx: *Context, builder: anytype, args: []*Expr, is_max: bool) EmitError!ValueRef {
    if (args.len < 2 or args.len > 3) return error.InvalidIntrinsicCall;
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return error.InvalidIntrinsicCall;
    try actual.validate();
    if (actual.extents.len != 1) return error.InvalidIntrinsicCall;
    if (!shared.isIntegerType(actual.elem_ty) and !shared.isRealType(actual.elem_ty)) return error.UnsupportedIntrinsicType;

    const dim_value = try dispatch.emitExpr(ctx, builder, args[1]);
    if (!shared.isIntegerType(dim_value.ty)) return error.UnsupportedIntrinsicType;

    const mask = if (args.len == 3)
        try emitScalarMinMaxMask(ctx, builder, args[2], actual)
    else
        null;
    return emitScalarArrayMinMaxLocReduction(ctx, builder, actual, mask, is_max);
}

const ScalarMinMaxMask = union(enum) {
    scalar: ValueRef,
    array: ArrayActualPlan,
};

fn emitScalarMinMaxMask(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    source_actual: ArrayActualPlan,
) EmitError!ScalarMinMaxMask {
    if (try array_actuals.resolveArrayActual(ctx, builder, expr)) |actual| {
        try actual.validate();
        if (actual.extents.len != source_actual.extents.len) return error.InvalidIntrinsicCall;
        return .{ .array = actual };
    }
    return .{ .scalar = try shared.emitLogicalLikeI1(ctx, builder, try dispatch.emitExpr(ctx, builder, expr)) };
}

fn emitScalarMinMaxMaskValue(
    ctx: *Context,
    builder: anytype,
    mask: ScalarMinMaxMask,
    idx_val: ValueRef,
) EmitError!ValueRef {
    return switch (mask) {
        .scalar => |value| value,
        .array => |actual| try shared.emitLogicalLikeI1(ctx, builder, try array_actuals.emitArrayActualElement(ctx, builder, idx_val, actual)),
    };
}

fn emitScalarArrayMinMaxLocReduction(
    ctx: *Context,
    builder: anytype,
    actual: ArrayActualPlan,
    mask: ?ScalarMinMaxMask,
    is_max: bool,
) EmitError!ValueRef {
    var elem_count = try ctx.constI64(1);
    for (actual.extents) |extent| {
        elem_count = try binary.emitMul(ctx, builder, elem_count, extent);
    }

    const result_ty = ctx.defaultIntegerIRType();
    const best_ptr_name = try ctx.nextTemp();
    try builder.alloca(best_ptr_name, actual.elem_ty);
    const best_ptr = ValueRef{ .name = best_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(utils.zeroValue(actual.elem_ty), best_ptr);

    const best_idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(best_idx_ptr_name, result_ty);
    const best_idx_ptr = ValueRef{ .name = best_idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(utils.zeroValue(result_ty), best_idx_ptr);

    const found_ptr_name = try ctx.nextTemp();
    try builder.alloca(found_ptr_name, .i1);
    const found_ptr = ValueRef{ .name = found_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(utils.zeroValue(.i1), found_ptr);

    const loop_preheader = try ctx.nextLabel("minmaxloc_scalar_preheader");
    const loop_body = try ctx.nextLabel("minmaxloc_scalar_body");
    const loop_exit = try ctx.nextLabel("minmaxloc_scalar_exit");
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(try ctx.constI64(0), idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, elem_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    const candidate = try array_actuals.emitArrayActualElement(ctx, builder, idx_val, actual);
    const current_name = try ctx.nextTemp();
    try builder.load(current_name, actual.elem_ty, best_ptr);
    const current = ValueRef{ .name = current_name, .ty = actual.elem_ty, .is_ptr = false };
    const better = try emitMinMaxPredicate(ctx, builder, current, candidate, is_max);

    const found_name = try ctx.nextTemp();
    try builder.load(found_name, .i1, found_ptr);
    const found = ValueRef{ .name = found_name, .ty = .i1, .is_ptr = false };
    const not_found_name = try ctx.nextTemp();
    try builder.compare(not_found_name, "icmp", "eq", .i1, found, utils.zeroValue(.i1));
    const not_found = ValueRef{ .name = not_found_name, .ty = .i1, .is_ptr = false };
    const selected_by_value_name = try ctx.nextTemp();
    try builder.binary(selected_by_value_name, "or", .i1, not_found, better);
    var should_update = ValueRef{ .name = selected_by_value_name, .ty = .i1, .is_ptr = false };

    if (mask) |resolved_mask| {
        const mask_val = try emitScalarMinMaxMaskValue(ctx, builder, resolved_mask, idx_val);
        const masked_update_name = try ctx.nextTemp();
        try builder.binary(masked_update_name, "and", .i1, should_update, mask_val);
        should_update = .{ .name = masked_update_name, .ty = .i1, .is_ptr = false };
    }

    const selected_value_name = try ctx.nextTemp();
    try builder.select(selected_value_name, actual.elem_ty, should_update, candidate, current);
    try builder.store(.{ .name = selected_value_name, .ty = actual.elem_ty, .is_ptr = false }, best_ptr);

    const one_based_i64_name = try ctx.nextTemp();
    try builder.binary(one_based_i64_name, "add", .i64, idx_val, try ctx.constI64(1));
    const one_based = try casting.coerce(ctx, builder, .{ .name = one_based_i64_name, .ty = .i64, .is_ptr = false }, result_ty);
    const current_idx_name = try ctx.nextTemp();
    try builder.load(current_idx_name, result_ty, best_idx_ptr);
    const selected_idx_name = try ctx.nextTemp();
    try builder.select(selected_idx_name, result_ty, should_update, one_based, .{ .name = current_idx_name, .ty = result_ty, .is_ptr = false });
    try builder.store(.{ .name = selected_idx_name, .ty = result_ty, .is_ptr = false }, best_idx_ptr);
    try builder.store(try selectFoundValue(ctx, builder, found, should_update), found_ptr);

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, try ctx.constI64(1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
    try array_actuals.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr);
    if (mask) |resolved_mask| switch (resolved_mask) {
        .array => |mask_actual| try array_actuals.emitOwnedHeapActualFree(ctx, builder, mask_actual.owned_heap_ptr),
        .scalar => {},
    };
    const out_name = try ctx.nextTemp();
    try builder.load(out_name, result_ty, best_idx_ptr);
    return .{ .name = out_name, .ty = result_ty, .is_ptr = false };
}

fn emitScalarArrayMinMaxReduction(
    ctx: *Context,
    builder: anytype,
    actual: ArrayActualPlan,
    mask: ?ScalarMinMaxMask,
    is_max: bool,
) EmitError!ValueRef {
    try actual.validate();
    if (!shared.isIntegerType(actual.elem_ty) and !shared.isRealType(actual.elem_ty)) return error.UnsupportedIntrinsicType;

    var elem_count = try ctx.constI64(1);
    for (actual.extents) |extent| {
        elem_count = try binary.emitMul(ctx, builder, elem_count, extent);
    }

    const acc_ty = actual.elem_ty;
    const acc_ptr_name = try ctx.nextTemp();
    try builder.alloca(acc_ptr_name, acc_ty);
    const acc_ptr = ValueRef{ .name = acc_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(try minMaxIdentity(ctx, acc_ty, is_max), acc_ptr);

    const loop_preheader = try ctx.nextLabel("minmax_scalar_array_preheader");
    const loop_body = try ctx.nextLabel("minmax_scalar_array_body");
    const loop_exit = try ctx.nextLabel("minmax_scalar_array_exit");
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(try ctx.constI64(0), idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, elem_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    const src_val = try array_actuals.emitArrayActualElement(ctx, builder, idx_val, actual);
    const current_name = try ctx.nextTemp();
    try builder.load(current_name, acc_ty, acc_ptr);
    const current = ValueRef{ .name = current_name, .ty = acc_ty, .is_ptr = false };
    var selected = try emitMinMaxSelect(ctx, builder, current, src_val, is_max);
    if (mask) |resolved_mask| {
        const mask_val = try emitScalarMinMaxMaskValue(ctx, builder, resolved_mask, idx_val);
        const selected_name = try ctx.nextTemp();
        try builder.select(selected_name, acc_ty, mask_val, selected, current);
        selected = .{ .name = selected_name, .ty = acc_ty, .is_ptr = false };
    }
    try builder.store(selected, acc_ptr);
    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, try ctx.constI64(1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
    const acc_name = try ctx.nextTemp();
    try builder.load(acc_name, acc_ty, acc_ptr);
    try array_actuals.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr);
    if (mask) |resolved_mask| switch (resolved_mask) {
        .array => |mask_actual| try array_actuals.emitOwnedHeapActualFree(ctx, builder, mask_actual.owned_heap_ptr),
        .scalar => {},
    };
    return .{ .name = acc_name, .ty = acc_ty, .is_ptr = false };
}

fn minMaxIdentity(ctx: *Context, ty: IRType, is_max: bool) EmitError!ValueRef {
    return switch (ty) {
        .i32 => ctx.constI32(if (is_max) std.math.minInt(i32) else std.math.maxInt(i32)),
        .i64 => ctx.constI64(if (is_max) std.math.minInt(i64) else std.math.maxInt(i64)),
        .f32 => shared.constFloat(ctx, .f32, if (is_max) -std.math.floatMax(f32) else std.math.floatMax(f32)),
        .f64 => shared.constFloat(ctx, .f64, if (is_max) -std.math.floatMax(f64) else std.math.floatMax(f64)),
        else => error.UnsupportedIntrinsicType,
    };
}

fn emitMinMaxSelect(ctx: *Context, builder: anytype, current: ValueRef, candidate: ValueRef, is_max: bool) EmitError!ValueRef {
    const cond = try emitMinMaxPredicate(ctx, builder, current, candidate, is_max);
    const tmp = try ctx.nextTemp();
    try builder.select(tmp, current.ty, cond, candidate, current);
    return .{ .name = tmp, .ty = current.ty, .is_ptr = false };
}

fn emitMinMaxPredicate(ctx: *Context, builder: anytype, current: ValueRef, candidate: ValueRef, is_max: bool) EmitError!ValueRef {
    const pred = if (shared.isIntegerType(current.ty)) (if (is_max) "sgt" else "slt") else (if (is_max) "ogt" else "olt");
    const instr = if (shared.isIntegerType(current.ty)) "icmp" else "fcmp";
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, instr, pred, current.ty, candidate, current);
    return .{ .name = cond_name, .ty = .i1, .is_ptr = false };
}

fn selectFoundValue(ctx: *Context, builder: anytype, found: ValueRef, should_update: ValueRef) EmitError!ValueRef {
    const tmp = try ctx.nextTemp();
    try builder.binary(tmp, "or", .i1, found, should_update);
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}
