const std = @import("std");
const ast = @import("../../../../../../input.zig");
const ir = @import("../../../../../../ir.zig");
const binary = @import("../../../binary.zig");
const utils = @import("../../../../utils.zig");
const shared = @import("../../shared.zig");
const support = @import("../support/primitives.zig");
const loops = @import("../support/loops.zig");

const Context = shared.Context;
const IRType = shared.IRType;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;
const validatedArrayActual = shared.validatedArrayActual;

pub fn analyzeIntrinsicMatmulActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    comptime hooks: anytype,
) !?ArrayActualPlan {
    if (!std.ascii.eqlIgnoreCase(call.name, "matmul") or call.args.len != 2) return null;
    const callee = ctx.findSymbol(call.name) orelse return null;
    if (!callee.is_intrinsic) return null;

    const left = (try hooks.resolveArrayActual(ctx, builder, call.args[0])) orelse return null;
    const right = (try hooks.resolveArrayActual(ctx, builder, call.args[1])) orelse return null;
    try left.validate();
    try right.validate();
    if (!validRanks(left.extents.len, right.extents.len)) return null;

    const result_ty = ir.commonType(left.elem_ty, right.elem_ty);
    if (!loops.isMaterializableArrayElementType(result_ty) or result_ty == .ptr) return null;

    const contracted_left = if (left.extents.len == 2) left.extents[1] else left.extents[0];
    const contracted_right = right.extents[0];
    try support.emitRequireEqualI64(ctx, builder, contracted_left, contracted_right, "matmul_shape_ok");

    const extents = try resultExtents(ctx, left, right);
    const elem_count = try support.emitExtentProductI64(ctx, builder, extents);
    const result_ptr = try support.emitHeapArrayTempPointer(ctx, builder, result_ty, elem_count);
    try emitMatmulLoop(ctx, builder, left, right, result_ptr, result_ty, elem_count, contracted_left);
    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, left);
    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, right);

    return try validatedArrayActual(.{
        .base_ptr = result_ptr,
        .elem_ty = result_ty,
        .extents = extents,
        .multipliers = try support.emitContiguousMultipliers(ctx, builder, extents),
        .address_scale = support.i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = result_ptr,
        .contiguous = true,
    });
}

fn validRanks(left_rank: usize, right_rank: usize) bool {
    return (left_rank == 2 and (right_rank == 1 or right_rank == 2)) or
        (left_rank == 1 and right_rank == 2);
}

fn resultExtents(
    ctx: *Context,
    left: ArrayActualPlan,
    right: ArrayActualPlan,
) ![]ValueRef {
    if (left.extents.len == 2 and right.extents.len == 2) {
        const extents = try ctx.allocator.alloc(ValueRef, 2);
        extents[0] = left.extents[0];
        extents[1] = right.extents[1];
        return extents;
    }
    const extents = try ctx.allocator.alloc(ValueRef, 1);
    extents[0] = if (left.extents.len == 2) left.extents[0] else right.extents[1];
    return extents;
}

fn emitMatmulLoop(
    ctx: *Context,
    builder: anytype,
    left: ArrayActualPlan,
    right: ArrayActualPlan,
    result_ptr: ValueRef,
    result_ty: IRType,
    elem_count: ValueRef,
    contracted_extent: ValueRef,
) !void {
    const outer_head = try ctx.nextLabel("matmul_outer_head");
    const outer_body = try ctx.nextLabel("matmul_outer_body");
    const inner_head = try ctx.nextLabel("matmul_inner_head");
    const inner_body = try ctx.nextLabel("matmul_inner_body");
    const inner_exit = try ctx.nextLabel("matmul_inner_exit");
    const outer_exit = try ctx.nextLabel("matmul_outer_exit");

    const outer_slot_name = try ctx.nextTemp();
    try builder.alloca(outer_slot_name, .i64);
    const outer_slot = ValueRef{ .name = outer_slot_name, .ty = .ptr, .is_ptr = true };
    const inner_slot_name = try ctx.nextTemp();
    try builder.alloca(inner_slot_name, .i64);
    const inner_slot = ValueRef{ .name = inner_slot_name, .ty = .ptr, .is_ptr = true };
    const accumulator_name = try ctx.nextTemp();
    try builder.alloca(accumulator_name, result_ty);
    const accumulator = ValueRef{ .name = accumulator_name, .ty = .ptr, .is_ptr = true };

    try builder.store(support.i64Const(ctx, 0), outer_slot);
    try builder.br(outer_head);

    try builder.label(outer_head);
    const outer = try loadValue(ctx, builder, .i64, outer_slot);
    const outer_cond_name = try ctx.nextTemp();
    try builder.compare(outer_cond_name, "icmp", "slt", .i64, outer, elem_count);
    try builder.brCond(.{ .name = outer_cond_name, .ty = .i1, .is_ptr = false }, outer_body, outer_exit);

    try builder.label(outer_body);
    try builder.store(utils.zeroValue(result_ty), accumulator);
    try builder.store(support.i64Const(ctx, 0), inner_slot);
    try builder.br(inner_head);

    try builder.label(inner_head);
    const inner = try loadValue(ctx, builder, .i64, inner_slot);
    const inner_cond_name = try ctx.nextTemp();
    try builder.compare(inner_cond_name, "icmp", "slt", .i64, inner, contracted_extent);
    try builder.brCond(.{ .name = inner_cond_name, .ty = .i1, .is_ptr = false }, inner_body, inner_exit);

    try builder.label(inner_body);
    const indices = try operandIndices(ctx, builder, left, right, outer, inner, contracted_extent);
    const left_value = try loops.emitArrayActualElement(ctx, builder, indices.left, left);
    const right_value = try loops.emitArrayActualElement(ctx, builder, indices.right, right);
    const product = try emitMatmulBinary(ctx, builder, left_value, right_value, result_ty, .and_, .mul);
    const current = try loadValue(ctx, builder, result_ty, accumulator);
    const next_accumulator = try emitMatmulBinary(ctx, builder, current, product, result_ty, .or_, .add);
    try builder.store(next_accumulator, accumulator);
    try builder.store(try support.emitAddI64(ctx, builder, inner, support.i64Const(ctx, 1)), inner_slot);
    try builder.br(inner_head);

    try builder.label(inner_exit);
    const result = try loadValue(ctx, builder, result_ty, accumulator);
    const result_elem_name = try ctx.nextTemp();
    try builder.gep(result_elem_name, result_ty, result_ptr, outer);
    try builder.store(result, .{ .name = result_elem_name, .ty = .ptr, .is_ptr = true });
    try builder.store(try support.emitAddI64(ctx, builder, outer, support.i64Const(ctx, 1)), outer_slot);
    try builder.br(outer_head);

    try builder.label(outer_exit);
}

const OperandIndices = struct {
    left: ValueRef,
    right: ValueRef,
};

fn operandIndices(
    ctx: *Context,
    builder: anytype,
    left: ArrayActualPlan,
    right: ArrayActualPlan,
    outer: ValueRef,
    inner: ValueRef,
    contracted_extent: ValueRef,
) !OperandIndices {
    if (left.extents.len == 2 and right.extents.len == 2) {
        const rows = left.extents[0];
        const row = try emitRemI64(ctx, builder, outer, rows);
        const column = try emitDivI64(ctx, builder, outer, rows);
        return .{
            .left = try support.emitAddI64(ctx, builder, row, try support.emitMulI64(ctx, builder, inner, rows)),
            .right = try support.emitAddI64(ctx, builder, inner, try support.emitMulI64(ctx, builder, column, contracted_extent)),
        };
    }
    if (left.extents.len == 2) {
        return .{
            .left = try support.emitAddI64(ctx, builder, outer, try support.emitMulI64(ctx, builder, inner, left.extents[0])),
            .right = inner,
        };
    }
    return .{
        .left = inner,
        .right = try support.emitAddI64(ctx, builder, inner, try support.emitMulI64(ctx, builder, outer, contracted_extent)),
    };
}

fn emitMatmulBinary(
    ctx: *Context,
    builder: anytype,
    left: ValueRef,
    right: ValueRef,
    result_ty: IRType,
    logical_op: ast.BinaryOp,
    numeric_op: ast.BinaryOp,
) !ValueRef {
    const result = if (result_ty == .i1)
        try binary.emitBinary(ctx, builder, logical_op, left, right)
    else
        try binary.emitBinary(ctx, builder, numeric_op, left, right);
    return if (result.ty == result_ty) result else error.UnsupportedIntrinsicType;
}

fn loadValue(ctx: *Context, builder: anytype, ty: IRType, ptr: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.load(name, ty, ptr);
    return .{ .name = name, .ty = ty, .is_ptr = false };
}

fn emitDivI64(ctx: *Context, builder: anytype, lhs: ValueRef, rhs: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.binary(name, "sdiv", .i64, lhs, rhs);
    return .{ .name = name, .ty = .i64, .is_ptr = false };
}

fn emitRemI64(ctx: *Context, builder: anytype, lhs: ValueRef, rhs: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.binary(name, "srem", .i64, lhs, rhs);
    return .{ .name = name, .ty = .i64, .is_ptr = false };
}
