const std = @import("std");
const binary = @import("../../binary.zig");
const array_actuals = @import("../../call/array_actuals.zig");
const call_shared = @import("../../call/shared.zig");
const casting = @import("../../casting.zig");
const dispatch = @import("../../dispatch/mod.zig");
const utils = @import("../../../utils.zig");
const shared = @import("../shared.zig");
const analysis_dispatch = @import("../../call/array_actuals/analysis_dispatch.zig");
const source_keywords = @import("../../../context/support/source_keywords.zig");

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

/// FINDLOC used where a scalar is expected: without DIM it is the linear position
/// of the first (or last with BACK) element equal to VALUE, and for a rank-one
/// array with DIM=1 it is the same position along that axis.
pub fn emitIntrinsicFindloc(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len < 2 or args.len > 6) return error.InvalidIntrinsicCall;
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return error.InvalidIntrinsicCall;
    try actual.validate();
    if (actual.extents.len == 0) return error.InvalidIntrinsicCall;
    if (!shared.isIntegerType(actual.elem_ty) and !shared.isRealType(actual.elem_ty) and actual.elem_ty != .i1 and actual.elem_ty != .i8) {
        return error.UnsupportedIntrinsicType;
    }
    var mask: ?ScalarMinMaxMask = null;
    var back: ?ValueRef = null;
    var result_ty = ctx.defaultIntegerIRType();
    for (args[2..], 3..) |arg, positional| {
        if (source_keywords.exprHasOwnKeyword(ctx, arg, "dim")) {
            try requireRankOneDim(actual.extents.len);
        } else if (source_keywords.exprHasOwnKeyword(ctx, arg, "mask")) {
            mask = try emitScalarMinMaxMask(ctx, builder, arg, actual);
        } else if (source_keywords.exprHasOwnKeyword(ctx, arg, "kind")) {
            result_ty = try findlocResultType(ctx, arg);
        } else if (source_keywords.exprHasOwnKeyword(ctx, arg, "back")) {
            back = try shared.emitLogicalLikeI1(ctx, builder, try dispatch.emitExpr(ctx, builder, arg));
        } else switch (positional) {
            3 => try requireRankOneDim(actual.extents.len),
            4 => mask = try emitScalarMinMaxMask(ctx, builder, arg, actual),
            5 => result_ty = try findlocResultType(ctx, arg),
            6 => back = try shared.emitLogicalLikeI1(ctx, builder, try dispatch.emitExpr(ctx, builder, arg)),
            else => return error.InvalidIntrinsicCall,
        }
    }
    const char_len = if (actual.elem_ty == .i8) (dispatch.constantCharacterLenForExpr(ctx, args[0]) orelse return error.UnsupportedIntrinsicType) else 1;
    return emitFindlocScan(ctx, builder, actual, args[1], mask, back, result_ty, char_len);
}

fn requireRankOneDim(rank: usize) EmitError!void {
    if (rank != 1) return error.InvalidIntrinsicCall;
}

fn findlocResultType(ctx: *Context, expr: *Expr) EmitError!IRType {
    const value = analysis_dispatch.evalConstIntArg(ctx, expr) orelse return error.UnsupportedIntrinsicType;
    return if (value >= 8) .i64 else .i32;
}

fn emitFindlocScan(
    ctx: *Context,
    builder: anytype,
    actual: ArrayActualPlan,
    value_expr: *Expr,
    mask: ?ScalarMinMaxMask,
    back: ?ValueRef,
    result_ty: IRType,
    char_len: usize,
) EmitError!ValueRef {
    const characters = actual.elem_ty == .i8;
    const char_target: ?dispatch.CharacterValuePlan = if (characters)
        (try dispatch.emitCharacterValuePlan(ctx, builder, value_expr)) orelse return error.UnsupportedIntrinsicType
    else
        null;
    const target = if (characters) utils.zeroValue(.i32) else try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, value_expr), actual.elem_ty);
    var elem_count = try ctx.constI64(1);
    for (actual.extents) |extent| {
        elem_count = try binary.emitMul(ctx, builder, elem_count, extent);
    }

    const best_idx_ptr = try zeroedSlot(ctx, builder, result_ty);
    const found_ptr = try zeroedSlot(ctx, builder, .i1);

    const loop_preheader = try ctx.nextLabel("findloc_scalar_preheader");
    const loop_body = try ctx.nextLabel("findloc_scalar_body");
    const loop_exit = try ctx.nextLabel("findloc_scalar_exit");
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
    // Element access takes the 1-based ordinal position, and so does the result.
    const ordinal = try binary.emitAdd(ctx, builder, idx_val, try ctx.constI64(1));
    const equal = if (characters)
        try dispatch.emitCharCompare(ctx, builder, .eq, try characterPlan(ctx, builder, actual, ordinal, char_len), char_target.?)
    else
        try emitEquality(ctx, builder, try array_actuals.emitArrayActualElement(ctx, builder, ordinal, actual), target);
    const found_name = try ctx.nextTemp();
    try builder.load(found_name, .i1, found_ptr);
    const found = ValueRef{ .name = found_name, .ty = .i1, .is_ptr = false };
    const not_found_name = try ctx.nextTemp();
    try builder.compare(not_found_name, "icmp", "eq", .i1, found, utils.zeroValue(.i1));
    const not_found = ValueRef{ .name = not_found_name, .ty = .i1, .is_ptr = false };
    var should_update = equal;
    const gate_name = try ctx.nextTemp();
    try builder.binary(gate_name, "or", .i1, not_found, if (back) |back_value| back_value else utils.zeroValue(.i1));
    const taken_name = try ctx.nextTemp();
    try builder.binary(taken_name, "and", .i1, equal, .{ .name = gate_name, .ty = .i1, .is_ptr = false });
    should_update = .{ .name = taken_name, .ty = .i1, .is_ptr = false };
    if (mask) |resolved_mask| {
        const mask_val = try emitScalarMinMaxMaskValue(ctx, builder, resolved_mask, idx_val);
        const masked_name = try ctx.nextTemp();
        try builder.binary(masked_name, "and", .i1, should_update, mask_val);
        should_update = .{ .name = masked_name, .ty = .i1, .is_ptr = false };
    }
    const new_index = if (result_ty == .i64) ordinal else try casting.coerce(ctx, builder, ordinal, result_ty);
    const current_index_name = try ctx.nextTemp();
    try builder.load(current_index_name, result_ty, best_idx_ptr);
    const current_index = ValueRef{ .name = current_index_name, .ty = result_ty, .is_ptr = false };
    const stored_name = try ctx.nextTemp();
    try builder.select(stored_name, result_ty, should_update, new_index, current_index);
    try builder.store(.{ .name = stored_name, .ty = result_ty, .is_ptr = false }, best_idx_ptr);
    const new_found_name = try ctx.nextTemp();
    try builder.binary(new_found_name, "or", .i1, found, should_update);
    try builder.store(.{ .name = new_found_name, .ty = .i1, .is_ptr = false }, found_ptr);

    const next_index = try binary.emitAdd(ctx, builder, idx_val, try ctx.constI64(1));
    try builder.store(next_index, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
    const result_name = try ctx.nextTemp();
    try builder.load(result_name, result_ty, best_idx_ptr);
    return .{ .name = result_name, .ty = result_ty, .is_ptr = false };
}

fn characterPlan(
    ctx: *Context,
    builder: anytype,
    actual: ArrayActualPlan,
    ordinal: ValueRef,
    char_len: usize,
) EmitError!dispatch.CharacterValuePlan {
    const zero_based = try binary.emitAdd(ctx, builder, ordinal, try ctx.constI64(-1));
    const byte_offset = try binary.emitMul(ctx, builder, zero_based, try ctx.constI64(@intCast(char_len)));
    const ptr_name = try ctx.nextTemp();
    try builder.gep(ptr_name, .i8, actual.base_ptr, byte_offset);
    const len_value = try ctx.constI32(@intCast(char_len));
    return .{
        .ptr = .{ .name = ptr_name, .ty = .ptr, .is_ptr = true },
        .logical_len = len_value,
        .storage_len = len_value,
        .logical_len_const = char_len,
        .storage_len_const = char_len,
        .kind = .direct_symbol,
    };
}

fn emitEquality(ctx: *Context, builder: anytype, lhs: ValueRef, rhs: ValueRef) EmitError!ValueRef {
    const integer = shared.isIntegerType(lhs.ty);
    const name = try ctx.nextTemp();
    try builder.compare(name, if (integer) "icmp" else "fcmp", if (integer) "eq" else "oeq", lhs.ty, lhs, rhs);
    return .{ .name = name, .ty = .i1, .is_ptr = false };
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

/// Allocates a stack slot for `ty` and stores its zero value into it.
fn zeroedSlot(ctx: *Context, builder: anytype, ty: IRType) EmitError!ValueRef {
    const name = try ctx.nextTemp();
    try builder.alloca(name, ty);
    const slot = ValueRef{ .name = name, .ty = .ptr, .is_ptr = true };
    try builder.store(utils.zeroValue(ty), slot);
    return slot;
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

    const best_idx_ptr = try zeroedSlot(ctx, builder, result_ty);
    const found_ptr = try zeroedSlot(ctx, builder, .i1);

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
    const real_extreme = acc_ty == .f32 or acc_ty == .f64;
    const seen_ptr = if (real_extreme) blk: {
        const name = try ctx.nextTemp();
        try builder.alloca(name, .i1);
        const ptr = ValueRef{ .name = name, .ty = .ptr, .is_ptr = true };
        try builder.store(.{ .name = "false", .ty = .i1, .is_ptr = false }, ptr);
        break :blk ptr;
    } else null;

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
    if (seen_ptr) |seen| {
        const seen_name = try ctx.nextTemp();
        try builder.load(seen_name, .i1, seen);
        const not_seen_name = try ctx.nextTemp();
        try builder.binary(not_seen_name, "xor", .i1, .{ .name = seen_name, .ty = .i1, .is_ptr = false }, .{ .name = "true", .ty = .i1, .is_ptr = false });
        const current_nan_name = try ctx.nextTemp();
        try builder.compare(current_nan_name, "fcmp", "uno", acc_ty, current, current);
        const better_name = try ctx.nextTemp();
        try builder.compare(better_name, "fcmp", if (is_max) "ogt" else "olt", acc_ty, src_val, current);
        const any_update_name = try ctx.nextTemp();
        try builder.binary(any_update_name, "or", .i1, .{ .name = not_seen_name, .ty = .i1, .is_ptr = false }, .{ .name = current_nan_name, .ty = .i1, .is_ptr = false });
        const update_name = try ctx.nextTemp();
        try builder.binary(update_name, "or", .i1, .{ .name = any_update_name, .ty = .i1, .is_ptr = false }, .{ .name = better_name, .ty = .i1, .is_ptr = false });
        const selected_name = try ctx.nextTemp();
        try builder.select(selected_name, acc_ty, .{ .name = update_name, .ty = .i1, .is_ptr = false }, src_val, current);
        var selected = ValueRef{ .name = selected_name, .ty = acc_ty, .is_ptr = false };
        var take = ValueRef{ .name = update_name, .ty = .i1, .is_ptr = false };
        if (mask) |resolved_mask| {
            const mask_val = try emitScalarMinMaxMaskValue(ctx, builder, resolved_mask, idx_val);
            const masked_name = try ctx.nextTemp();
            try builder.select(masked_name, acc_ty, mask_val, selected, current);
            selected = .{ .name = masked_name, .ty = acc_ty, .is_ptr = false };
            const take_name = try ctx.nextTemp();
            try builder.binary(take_name, "and", .i1, mask_val, take);
            take = .{ .name = take_name, .ty = .i1, .is_ptr = false };
        }
        try builder.store(selected, acc_ptr);
        const seen_next_name = try ctx.nextTemp();
        try builder.binary(seen_next_name, "or", .i1, .{ .name = seen_name, .ty = .i1, .is_ptr = false }, take);
        try builder.store(.{ .name = seen_next_name, .ty = .i1, .is_ptr = false }, seen);
    } else {
        var selected = try emitMinMaxSelect(ctx, builder, current, src_val, is_max);
        if (mask) |resolved_mask| {
            const mask_val = try emitScalarMinMaxMaskValue(ctx, builder, resolved_mask, idx_val);
            const selected_name = try ctx.nextTemp();
            try builder.select(selected_name, acc_ty, mask_val, selected, current);
            selected = .{ .name = selected_name, .ty = acc_ty, .is_ptr = false };
        }
        try builder.store(selected, acc_ptr);
    }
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
    if (!shared.isIntegerType(current.ty)) {
        const current_nan_name = try ctx.nextTemp();
        try builder.compare(current_nan_name, "fcmp", "uno", current.ty, current, current);
        const candidate_ordered_name = try ctx.nextTemp();
        try builder.compare(candidate_ordered_name, "fcmp", "ord", candidate.ty, candidate, candidate);
        const replace_name = try ctx.nextTemp();
        try builder.binary(replace_name, "and", .i1, .{ .name = current_nan_name, .ty = .i1, .is_ptr = false }, .{ .name = candidate_ordered_name, .ty = .i1, .is_ptr = false });
        const combined_name = try ctx.nextTemp();
        try builder.binary(combined_name, "or", .i1, .{ .name = cond_name, .ty = .i1, .is_ptr = false }, .{ .name = replace_name, .ty = .i1, .is_ptr = false });
        return .{ .name = combined_name, .ty = .i1, .is_ptr = false };
    }
    return .{ .name = cond_name, .ty = .i1, .is_ptr = false };
}

fn selectFoundValue(ctx: *Context, builder: anytype, found: ValueRef, should_update: ValueRef) EmitError!ValueRef {
    const tmp = try ctx.nextTemp();
    try builder.binary(tmp, "or", .i1, found, should_update);
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}
