//! RESHAPE's ORDER argument: the dimension permutation it denotes and the copy
//! that applies it.
//!
//! RESHAPE fills its result in the array element order selected by ORDER:
//! ORDER(1) is the dimension whose subscript varies fastest. Only the identity
//! permutation leaves the source elements in the result's own column-major
//! storage order, so every other permutation needs an explicit scatter copy.
//!
//! The permutation must be a compile-time constant: a run-time ORDER would need
//! the same scatter driven by loaded extents, and no test in the suite needs it.

const std = @import("std");
const ast = @import("../../../../../../input.zig");
const shared = @import("../../shared.zig");
const support = @import("../../array_actuals_support.zig");
const source_keywords = @import("../../../../context/support/source_keywords.zig");
const flatten_core = @import("../../../../../stmts/execution/assignment/flatten/core.zig");

const Context = shared.Context;
const Expr = shared.Expr;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;

pub const Order = union(enum) {
    /// No ORDER argument: the result keeps the source's column-major order.
    none,
    /// ORDER is the identity permutation: the linear copy is already correct.
    identity,
    /// A constant permutation, zero-based: `dims[0]` varies fastest.
    permute: []const usize,
    /// ORDER is present but cannot be reduced to a permutation at compile time.
    unknown,
};

/// Position of ORDER follows F2018 16.9.163: fourth positional argument, or the
/// third one when it was written as the `order=` keyword and PAD is absent.
fn orderArgument(ctx: *Context, call: ast.CallOrSubscript) ?*Expr {
    if (call.args.len >= 4) return call.args[3];
    if (call.args.len == 3 and source_keywords.exprHasOwnKeyword(ctx, call.args[2], "order")) return call.args[2];
    return null;
}

/// Reads ORDER as a permutation of `1..rank`, or reports why it cannot be done
/// with a constant scatter.
pub fn resolve(ctx: *Context, call: ast.CallOrSubscript, rank: usize, hooks: anytype) !Order {
    const order_arg = orderArgument(ctx, call) orelse return .none;
    if (rank == 0) return .identity;
    const items = (try flatten_core.flattenArrayValuedExprItems(ctx, order_arg)) orelse return .unknown;
    if (items.len != rank) return .unknown;

    const dims = try ctx.allocator.alloc(usize, rank);
    var seen: u64 = 0;
    var is_identity = true;
    for (items, 0..) |item, position| {
        const value = hooks.evalConstIntArg(ctx, item) orelse hooks.staticIntExprValue(item) orelse return .unknown;
        if (value < 1 or value > @as(i64, @intCast(rank))) return .unknown;
        const dim: usize = @intCast(value - 1);
        const bit = @as(u64, 1) << @intCast(dim);
        if (seen & bit != 0) return .unknown;
        seen |= bit;
        dims[position] = dim;
        if (dim != position) is_identity = false;
    }
    if (is_identity) return .identity;
    return .{ .permute = dims };
}

/// Materializes `source` into a new array whose elements are laid out by the
/// ORDER permutation. The caller owns the returned plan's heap temporary.
pub fn emitPermutedActual(
    ctx: *Context,
    builder: anytype,
    source: ArrayActualPlan,
    extents: []ValueRef,
    dims: []const usize,
) !ArrayActualPlan {
    const elem_ty = source.elem_ty;
    const result_count = try support.emitExtentProductI64(ctx, builder, extents);
    const source_count = try support.emitExtentProductI64(ctx, builder, source.extents);
    try support.emitRequireAtLeastI64(ctx, builder, source_count, result_count, "reshape_order_count");

    const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, elem_ty, result_count);
    const multipliers = try contiguousMultipliers(ctx, builder, extents);

    const loop_preheader = try ctx.nextLabel("reshape_order_preheader");
    const loop_head = try ctx.nextLabel("reshape_order_head");
    const loop_body = try ctx.nextLabel("reshape_order_body");
    const loop_exit = try ctx.nextLabel("reshape_order_exit");
    const next_name = try ctx.nextTemp();
    try builder.br(loop_preheader);

    try builder.label(loop_preheader);
    try builder.br(loop_head);

    try builder.label(loop_head);
    const idx_name = try ctx.nextTemp();
    try builder.phi(idx_name, .i64, &.{
        .{ .value = support.i64Const(ctx, 0), .label = loop_preheader },
        .{ .value = .{ .name = next_name, .ty = .i64, .is_ptr = false }, .label = loop_body },
    });
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, result_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    const src_elem_ptr = try support.emitArrayActualElementPtr(
        ctx,
        builder,
        source.base_ptr,
        elem_ty,
        source.extents,
        source.multipliers,
        source.address_scale,
        source.contiguous,
        idx_val,
    );
    const src_val_name = try ctx.nextTemp();
    try builder.load(src_val_name, elem_ty, src_elem_ptr);

    // Decompose the fill position in ORDER order: dims[0] varies fastest, so it
    // takes the least significant digit. The digits are the result subscripts,
    // which the result's own column-major multipliers turn into a slot.
    var remaining = idx_val;
    var slot = support.i64Const(ctx, 0);
    for (dims) |dim| {
        const extent = extents[dim];
        const digit_name = try ctx.nextTemp();
        try builder.binary(digit_name, "srem", .i64, remaining, extent);
        const next_remaining_name = try ctx.nextTemp();
        try builder.binary(next_remaining_name, "sdiv", .i64, remaining, extent);
        remaining = .{ .name = next_remaining_name, .ty = .i64, .is_ptr = false };
        const term = try support.emitMulI64(ctx, builder, .{ .name = digit_name, .ty = .i64, .is_ptr = false }, multipliers[dim]);
        slot = try support.emitAddI64(ctx, builder, slot, term);
    }

    const dst_elem_ptr_name = try ctx.nextTemp();
    try builder.gep(dst_elem_ptr_name, elem_ty, dst_ptr, slot);
    try builder.store(
        .{ .name = src_val_name, .ty = elem_ty, .is_ptr = false },
        .{ .name = dst_elem_ptr_name, .ty = .ptr, .is_ptr = true },
    );

    try builder.binary(next_name, "add", .i64, idx_val, support.i64Const(ctx, 1));
    try builder.br(loop_head);

    try builder.label(loop_exit);
    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, source);

    return .{
        .base_ptr = dst_ptr,
        .elem_ty = elem_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = support.i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = dst_ptr,
        .contiguous = true,
    };
}

fn contiguousMultipliers(ctx: *Context, builder: anytype, extents: []const ValueRef) ![]ValueRef {
    const multipliers = try ctx.allocator.alloc(ValueRef, extents.len);
    if (extents.len == 0) return multipliers;
    multipliers[0] = support.i64Const(ctx, 1);
    for (1..extents.len) |dim| {
        multipliers[dim] = try support.emitMulI64(ctx, builder, multipliers[dim - 1], extents[dim - 1]);
    }
    return multipliers;
}
