const std = @import("std");
const ast = @import("../../../../../../input.zig");
const dispatch = @import("../../../dispatch/mod.zig");
const casting = @import("../../../casting.zig");
const utils = @import("../../../../utils.zig");
const shared = @import("../../shared.zig");
const support = @import("../../array_actuals_support.zig");

const Context = shared.Context;
const Expr = shared.Expr;
const IRType = shared.IRType;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;

const LocCallArgs = struct {
    dim: ?usize = null,
    mask: ?*Expr = null,
    result_ty: IRType,
    back: ?*Expr = null,
};

const IntrinsicMask = union(enum) {
    scalar: ValueRef,
    array: ArrayActualPlan,
};

pub fn analyzeIntrinsicMinMaxLocActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    hooks: anytype,
) !?ArrayActualPlan {
    const is_max = if (std.ascii.eqlIgnoreCase(call.name, "maxloc"))
        true
    else if (std.ascii.eqlIgnoreCase(call.name, "minloc"))
        false
    else
        return null;
    if (call.args.len == 0 or call.args.len > 5) return null;

    const source = (try hooks.resolveArrayActual(ctx, builder, call.args[0])) orelse return null;
    try source.validate();
    if (!isSupportedType(source.elem_ty)) return null;

    const args = try analyzeLocCallArgs(ctx, call, source.extents.len, hooks);
    const mask = if (args.mask) |mask_expr|
        try analyzeMask(ctx, builder, mask_expr, source, hooks)
    else
        null;
    const back = if (args.back) |back_expr|
        try emitLogicalValue(ctx, builder, back_expr)
    else
        support.i1Const(false);

    if (args.dim) |reduce_idx| {
        if (source.extents.len <= 1) return null;
        return @as(?ArrayActualPlan, try emitDimLocActual(ctx, builder, source, reduce_idx, mask, back, args.result_ty, is_max));
    }
    return @as(?ArrayActualPlan, try emitWholeLocActual(ctx, builder, source, mask, back, args.result_ty, is_max));
}

fn analyzeLocCallArgs(
    ctx: *Context,
    call: ast.CallOrSubscript,
    rank: usize,
    hooks: anytype,
) !LocCallArgs {
    var result = LocCallArgs{ .result_ty = ctx.defaultIntegerIRType() };
    for (call.args[1..], 1..) |arg, positional_index| {
        if (exprHasKeyword(ctx, arg, "dim")) {
            result.dim = try dimIndex(ctx, arg, rank, hooks);
        } else if (exprHasKeyword(ctx, arg, "mask")) {
            result.mask = arg;
        } else if (exprHasKeyword(ctx, arg, "kind")) {
            result.result_ty = try integerKindIRType(ctx, arg, hooks);
        } else if (exprHasKeyword(ctx, arg, "back")) {
            result.back = arg;
        } else switch (positional_index) {
            1 => {
                const arg_ty = try casting.exprType(ctx, arg);
                if (isLogicalMaskExpr(arg, arg_ty))
                    result.mask = arg
                else if (isIntegerType(arg_ty))
                    result.dim = try dimIndex(ctx, arg, rank, hooks)
                else
                    result.mask = arg;
            },
            2 => result.mask = arg,
            3 => result.result_ty = try integerKindIRType(ctx, arg, hooks),
            4 => result.back = arg,
            else => return error.InvalidIntrinsicCall,
        }
    }
    return result;
}

/// A LOGICAL expression used in the second positional slot is a MASK
/// (gfortran extension), not a DIM argument.
fn isLogicalMaskExpr(expr: *Expr, ty: IRType) bool {
    if (ty == .i1) return true;
    return switch (expr.*) {
        .binary => |bin| switch (bin.op) {
            .eq, .ne, .lt, .le, .gt, .ge, .and_, .or_, .eqv, .neqv => true,
            else => false,
        },
        .unary => |un| un.op == .not,
        else => false,
    };
}

fn dimIndex(ctx: *Context, expr: *Expr, rank: usize, hooks: anytype) !usize {
    const value = hooks.evalConstIntArg(ctx, expr) orelse return error.InvalidIntrinsicCall;
    if (value < 1 or value > rank) return error.InvalidIntrinsicCall;
    return @intCast(value - 1);
}

fn integerKindIRType(ctx: *Context, expr: *Expr, hooks: anytype) !IRType {
    const value = hooks.evalConstIntArg(ctx, expr) orelse return error.UnsupportedIntrinsicType;
    if (value <= 0) return error.UnsupportedIntrinsicType;
    return if (value >= 8) .i64 else .i32;
}

fn analyzeMask(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    source: ArrayActualPlan,
    hooks: anytype,
) !IntrinsicMask {
    if (try hooks.resolveArrayActual(ctx, builder, expr)) |actual| {
        try actual.validate();
        if (actual.extents.len != source.extents.len) return error.InvalidIntrinsicCall;
        try hooks.emitRequireSameArrayShape(ctx, builder, source.extents, actual.extents);
        return .{ .array = actual };
    }
    return .{ .scalar = try emitLogicalValue(ctx, builder, expr) };
}

fn emitWholeLocActual(
    ctx: *Context,
    builder: anytype,
    source: ArrayActualPlan,
    mask: ?IntrinsicMask,
    back: ValueRef,
    result_ty: IRType,
    is_max: bool,
) !ArrayActualPlan {
    const result_count = support.i64Const(ctx, @intCast(source.extents.len));
    const result_ptr = try support.emitHeapArrayTempPointer(ctx, builder, result_ty, result_count);
    try emitZeroArray(ctx, builder, result_ptr, result_ty, result_count);

    const best_ty = bestStorageType(source.elem_ty);
    const best_ptr_name = try ctx.nextTemp();
    try builder.alloca(best_ptr_name, best_ty);
    const best_ptr = ValueRef{ .name = best_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(utils.zeroValue(best_ty), best_ptr);

    const best_index_ptr_name = try ctx.nextTemp();
    try builder.alloca(best_index_ptr_name, .i64);
    const best_index_ptr = ValueRef{ .name = best_index_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(support.i64Const(ctx, 0), best_index_ptr);

    const found_ptr_name = try ctx.nextTemp();
    try builder.alloca(found_ptr_name, .i1);
    const found_ptr = ValueRef{ .name = found_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(support.i1Const(false), found_ptr);

    const source_count = try support.emitExtentProductI64(ctx, builder, source.extents);
    const loop_header = try ctx.nextLabel("minmaxloc_whole_header");
    const loop_body = try ctx.nextLabel("minmaxloc_whole_body");
    const loop_exit = try ctx.nextLabel("minmaxloc_whole_exit");
    const index_ptr_name = try ctx.nextTemp();
    try builder.alloca(index_ptr_name, .i64);
    const index_ptr = ValueRef{ .name = index_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(support.i64Const(ctx, 0), index_ptr);
    try builder.br(loop_header);

    try builder.label(loop_header);
    const index = try loadValue(ctx, builder, .i64, index_ptr);
    const in_bounds = try compare(ctx, builder, "icmp", "slt", .i64, index, source_count);
    try builder.brCond(in_bounds, loop_body, loop_exit);

    try builder.label(loop_body);
    const candidate = if (source.elem_ty == .i8) index else try support.emitArrayActualElement(ctx, builder, index, source);
    const current = try loadValue(ctx, builder, best_ty, best_ptr);
    const found = try loadValue(ctx, builder, .i1, found_ptr);
    const eligible = if (mask) |resolved| try maskValue(ctx, builder, resolved, index) else support.i1Const(true);
    const should_update = try emitShouldUpdate(ctx, builder, source, current, candidate, found, eligible, back, is_max);
    try builder.store(try selectValue(ctx, builder, best_ty, should_update, candidate, current), best_ptr);
    const current_index = try loadValue(ctx, builder, .i64, best_index_ptr);
    try builder.store(try selectValue(ctx, builder, .i64, should_update, index, current_index), best_index_ptr);
    try builder.store(try emitOr(ctx, builder, found, should_update), found_ptr);
    try incrementLoopIndex(ctx, builder, index, index_ptr, loop_header);

    try builder.label(loop_exit);
    const final_found = try loadValue(ctx, builder, .i1, found_ptr);
    const fill_result = try ctx.nextLabel("minmaxloc_whole_fill");
    const finish = try ctx.nextLabel("minmaxloc_whole_finish");
    try builder.brCond(final_found, fill_result, finish);

    try builder.label(fill_result);
    var remaining = try loadValue(ctx, builder, .i64, best_index_ptr);
    for (source.extents, 0..) |extent, dim_index| {
        const coordinate = if (dim_index + 1 == source.extents.len)
            remaining
        else blk: {
            const coord = try emitBinary(ctx, builder, "srem", remaining, extent);
            remaining = try emitBinary(ctx, builder, "sdiv", remaining, extent);
            break :blk coord;
        };
        const one_based = try emitBinary(ctx, builder, "add", coordinate, support.i64Const(ctx, 1));
        const stored = if (result_ty == .i64) one_based else try casting.coerce(ctx, builder, one_based, result_ty);
        const element_ptr = try elementPointer(ctx, builder, result_ty, result_ptr, support.i64Const(ctx, @intCast(dim_index)));
        try builder.store(stored, element_ptr);
    }
    try builder.br(finish);

    try builder.label(finish);
    try freeInputs(ctx, builder, source, mask);

    const extents = try ctx.allocator.alloc(ValueRef, 1);
    extents[0] = result_count;
    const multipliers = try ctx.allocator.alloc(ValueRef, 1);
    multipliers[0] = support.i64Const(ctx, 1);
    return .{
        .base_ptr = result_ptr,
        .elem_ty = result_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = support.i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = result_ptr,
        .contiguous = true,
    };
}

fn emitDimLocActual(
    ctx: *Context,
    builder: anytype,
    source: ArrayActualPlan,
    reduce_idx: usize,
    mask: ?IntrinsicMask,
    back: ValueRef,
    result_ty: IRType,
    is_max: bool,
) !ArrayActualPlan {
    const result_rank = source.extents.len - 1;
    const extents = try ctx.allocator.alloc(ValueRef, result_rank);
    var out_index: usize = 0;
    for (source.extents, 0..) |extent, dim_index| {
        if (dim_index == reduce_idx) continue;
        extents[out_index] = extent;
        out_index += 1;
    }
    const multipliers = try support.emitContiguousMultipliers(ctx, builder, extents);
    const result_count = try support.emitExtentProductI64(ctx, builder, extents);
    const result_ptr = try support.emitHeapArrayTempPointer(ctx, builder, result_ty, result_count);
    const best_ty = bestStorageType(source.elem_ty);
    const best_ptr = try support.emitHeapArrayTempPointer(ctx, builder, best_ty, result_count);
    const found_ptr = try support.emitHeapArrayTempPointer(ctx, builder, .i1, result_count);
    try emitZeroArray(ctx, builder, result_ptr, result_ty, result_count);
    try emitZeroArray(ctx, builder, best_ptr, best_ty, result_count);
    try emitZeroArray(ctx, builder, found_ptr, .i1, result_count);

    const source_count = try support.emitExtentProductI64(ctx, builder, source.extents);
    const loop_header = try ctx.nextLabel("minmaxloc_dim_header");
    const loop_body = try ctx.nextLabel("minmaxloc_dim_body");
    const loop_exit = try ctx.nextLabel("minmaxloc_dim_exit");
    const index_ptr_name = try ctx.nextTemp();
    try builder.alloca(index_ptr_name, .i64);
    const index_ptr = ValueRef{ .name = index_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(support.i64Const(ctx, 0), index_ptr);
    try builder.br(loop_header);

    try builder.label(loop_header);
    const index = try loadValue(ctx, builder, .i64, index_ptr);
    const in_bounds = try compare(ctx, builder, "icmp", "slt", .i64, index, source_count);
    try builder.brCond(in_bounds, loop_body, loop_exit);

    try builder.label(loop_body);
    const indices = try reducedIndices(ctx, builder, index, source.extents, reduce_idx);
    const candidate = if (source.elem_ty == .i8) index else try support.emitArrayActualElement(ctx, builder, index, source);
    const best_element_ptr = try elementPointer(ctx, builder, best_ty, best_ptr, indices.result);
    const found_element_ptr = try elementPointer(ctx, builder, .i1, found_ptr, indices.result);
    const result_element_ptr = try elementPointer(ctx, builder, result_ty, result_ptr, indices.result);
    const current = try loadValue(ctx, builder, best_ty, best_element_ptr);
    const found = try loadValue(ctx, builder, .i1, found_element_ptr);
    const eligible = if (mask) |resolved| try maskValue(ctx, builder, resolved, index) else support.i1Const(true);
    const should_update = try emitShouldUpdate(ctx, builder, source, current, candidate, found, eligible, back, is_max);
    try builder.store(try selectValue(ctx, builder, best_ty, should_update, candidate, current), best_element_ptr);
    const old_result = try loadValue(ctx, builder, result_ty, result_element_ptr);
    const one_based_i64 = try emitBinary(ctx, builder, "add", indices.reduced, support.i64Const(ctx, 1));
    const one_based = if (result_ty == .i64) one_based_i64 else try casting.coerce(ctx, builder, one_based_i64, result_ty);
    try builder.store(try selectValue(ctx, builder, result_ty, should_update, one_based, old_result), result_element_ptr);
    try builder.store(try emitOr(ctx, builder, found, should_update), found_element_ptr);
    try incrementLoopIndex(ctx, builder, index, index_ptr, loop_header);

    try builder.label(loop_exit);
    try support.emitOwnedHeapActualFree(ctx, builder, best_ptr);
    try support.emitOwnedHeapActualFree(ctx, builder, found_ptr);
    try freeInputs(ctx, builder, source, mask);
    return .{
        .base_ptr = result_ptr,
        .elem_ty = result_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = support.i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = result_ptr,
        .contiguous = true,
    };
}

const ReducedIndices = struct {
    result: ValueRef,
    reduced: ValueRef,
};

fn reducedIndices(
    ctx: *Context,
    builder: anytype,
    source_index: ValueRef,
    source_extents: []const ValueRef,
    reduce_idx: usize,
) !ReducedIndices {
    var remaining = source_index;
    var result = support.i64Const(ctx, 0);
    var result_stride = support.i64Const(ctx, 1);
    var reduced = support.i64Const(ctx, 0);
    for (source_extents, 0..) |extent, dim_index| {
        const coordinate = if (dim_index + 1 == source_extents.len)
            remaining
        else blk: {
            const coord = try emitBinary(ctx, builder, "srem", remaining, extent);
            remaining = try emitBinary(ctx, builder, "sdiv", remaining, extent);
            break :blk coord;
        };
        if (dim_index == reduce_idx) {
            reduced = coordinate;
            continue;
        }
        result = try support.emitAddI64(ctx, builder, result, try support.emitMulI64(ctx, builder, coordinate, result_stride));
        result_stride = try support.emitMulI64(ctx, builder, result_stride, extent);
    }
    return .{ .result = result, .reduced = reduced };
}

fn emitShouldUpdate(
    ctx: *Context,
    builder: anytype,
    source: ArrayActualPlan,
    current: ValueRef,
    candidate: ValueRef,
    found: ValueRef,
    eligible: ValueRef,
    back: ValueRef,
    is_max: bool,
) !ValueRef {
    const comparisons = if (source.elem_ty == .i8)
        try emitCharacterComparisons(ctx, builder, source, current, candidate, is_max)
    else blk: {
        const integer = isIntegerType(current.ty);
        break :blk .{
            try compare(
                ctx,
                builder,
                if (integer) "icmp" else "fcmp",
                if (integer) (if (is_max) "sgt" else "slt") else (if (is_max) "ogt" else "olt"),
                current.ty,
                candidate,
                current,
            ),
            try compare(ctx, builder, if (integer) "icmp" else "fcmp", if (integer) "eq" else "oeq", current.ty, candidate, current),
        };
    };
    const better = comparisons[0];
    const equal = comparisons[1];
    const back_tie = try emitAnd(ctx, builder, back, equal);
    const better_or_back_tie = try emitOr(ctx, builder, better, back_tie);
    const not_found = try compare(ctx, builder, "icmp", "eq", .i1, found, support.i1Const(false));
    return emitAnd(ctx, builder, eligible, try emitOr(ctx, builder, not_found, better_or_back_tie));
}

fn emitCharacterComparisons(
    ctx: *Context,
    builder: anytype,
    source: ArrayActualPlan,
    current_index: ValueRef,
    candidate_index: ValueRef,
    is_max: bool,
) ![2]ValueRef {
    const current = try characterElementPlan(ctx, builder, source, current_index);
    const candidate = try characterElementPlan(ctx, builder, source, candidate_index);
    return .{
        try dispatch.emitCharCompare(ctx, builder, if (is_max) .gt else .lt, candidate, current),
        try dispatch.emitCharCompare(ctx, builder, .eq, candidate, current),
    };
}

fn characterElementPlan(ctx: *Context, builder: anytype, source: ArrayActualPlan, index: ValueRef) !dispatch.CharacterValuePlan {
    const ptr = try support.emitArrayActualElementPtr(
        ctx,
        builder,
        source.base_ptr,
        source.elem_ty,
        source.extents,
        source.multipliers,
        source.address_scale,
        source.contiguous,
        index,
    );
    return .{
        .ptr = ptr,
        .logical_len = source.address_scale,
        .storage_len = source.address_scale,
        .logical_len_const = null,
        .storage_len_const = null,
        .kind = .direct_symbol,
    };
}

fn maskValue(ctx: *Context, builder: anytype, mask: IntrinsicMask, index: ValueRef) !ValueRef {
    return switch (mask) {
        .scalar => |value| value,
        .array => |actual| emitLogicalValueRef(ctx, builder, try support.emitArrayActualElement(ctx, builder, index, actual)),
    };
}

fn emitLogicalValue(ctx: *Context, builder: anytype, expr: *Expr) !ValueRef {
    return emitLogicalValueRef(ctx, builder, try dispatch.emitExpr(ctx, builder, expr));
}

fn emitLogicalValueRef(ctx: *Context, builder: anytype, value: ValueRef) !ValueRef {
    return switch (value.ty) {
        .i1 => value,
        .i8, .i32, .i64 => compare(ctx, builder, "icmp", "ne", value.ty, value, utils.zeroValue(value.ty)),
        else => error.UnsupportedIntrinsicType,
    };
}

fn emitZeroArray(ctx: *Context, builder: anytype, ptr: ValueRef, elem_ty: IRType, count: ValueRef) !void {
    const loop_header = try ctx.nextLabel("minmax_zero_header");
    const loop_body = try ctx.nextLabel("minmax_zero_body");
    const loop_exit = try ctx.nextLabel("minmax_zero_exit");
    const index_ptr_name = try ctx.nextTemp();
    try builder.alloca(index_ptr_name, .i64);
    const index_ptr = ValueRef{ .name = index_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(support.i64Const(ctx, 0), index_ptr);
    try builder.br(loop_header);

    try builder.label(loop_header);
    const index = try loadValue(ctx, builder, .i64, index_ptr);
    const in_bounds = try compare(ctx, builder, "icmp", "slt", .i64, index, count);
    try builder.brCond(in_bounds, loop_body, loop_exit);

    try builder.label(loop_body);
    try builder.store(utils.zeroValue(elem_ty), try elementPointer(ctx, builder, elem_ty, ptr, index));
    try incrementLoopIndex(ctx, builder, index, index_ptr, loop_header);
    try builder.label(loop_exit);
}

fn freeInputs(ctx: *Context, builder: anytype, source: ArrayActualPlan, mask: ?IntrinsicMask) !void {
    try support.emitOwnedHeapActualFree(ctx, builder, source.owned_heap_ptr);
    if (mask) |resolved| switch (resolved) {
        .array => |actual| try support.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr),
        .scalar => {},
    };
}

fn incrementLoopIndex(ctx: *Context, builder: anytype, index: ValueRef, index_ptr: ValueRef, header: []const u8) !void {
    try builder.store(try emitBinary(ctx, builder, "add", index, support.i64Const(ctx, 1)), index_ptr);
    try builder.br(header);
}

fn elementPointer(ctx: *Context, builder: anytype, elem_ty: IRType, ptr: ValueRef, index: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.gep(name, elem_ty, ptr, index);
    return .{ .name = name, .ty = .ptr, .is_ptr = true };
}

fn loadValue(ctx: *Context, builder: anytype, ty: IRType, ptr: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.load(name, ty, ptr);
    return .{ .name = name, .ty = ty, .is_ptr = false };
}

fn selectValue(ctx: *Context, builder: anytype, ty: IRType, condition: ValueRef, when_true: ValueRef, when_false: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.select(name, ty, condition, when_true, when_false);
    return .{ .name = name, .ty = ty, .is_ptr = false };
}

fn compare(ctx: *Context, builder: anytype, instruction: []const u8, predicate: []const u8, ty: IRType, left: ValueRef, right: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.compare(name, instruction, predicate, ty, left, right);
    return .{ .name = name, .ty = .i1, .is_ptr = false };
}

fn emitBinary(ctx: *Context, builder: anytype, operation: []const u8, left: ValueRef, right: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.binary(name, operation, left.ty, left, right);
    return .{ .name = name, .ty = left.ty, .is_ptr = false };
}

fn emitAnd(ctx: *Context, builder: anytype, left: ValueRef, right: ValueRef) !ValueRef {
    return emitBinary(ctx, builder, "and", left, right);
}

fn emitOr(ctx: *Context, builder: anytype, left: ValueRef, right: ValueRef) !ValueRef {
    return emitBinary(ctx, builder, "or", left, right);
}

fn exprHasKeyword(ctx: *Context, expr: *Expr, keyword: []const u8) bool {
    const source = ctx.sourceForExpr(expr) orelse return false;
    if (source.column == 0 or source.column > source.text.len) return false;
    const prefix = source.text[0 .. source.column - 1];
    var end = prefix.len;
    while (end > 0 and (prefix[end - 1] == ' ' or prefix[end - 1] == '\t')) : (end -= 1) {}
    if (end == 0 or prefix[end - 1] != '=') return false;
    end -= 1;
    while (end > 0 and (prefix[end - 1] == ' ' or prefix[end - 1] == '\t')) : (end -= 1) {}
    const keyword_end = end;
    while (end > 0 and (std.ascii.isAlphanumeric(prefix[end - 1]) or prefix[end - 1] == '_')) : (end -= 1) {}
    return keyword_end != end and std.ascii.eqlIgnoreCase(prefix[end..keyword_end], keyword);
}

fn isSupportedType(ty: IRType) bool {
    return ty == .i8 or isIntegerType(ty) or ty == .f32 or ty == .f64;
}

fn bestStorageType(source_ty: IRType) IRType {
    return if (source_ty == .i8) .i64 else source_ty;
}

fn isIntegerType(ty: IRType) bool {
    return ty == .i32 or ty == .i64;
}
