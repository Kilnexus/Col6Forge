const std = @import("std");
const shared = @import("../shared.zig");
const array_actuals = @import("../../call/array_actuals.zig");
const analysis_dispatch = @import("../../call/array_actuals/analysis_dispatch.zig");

const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

/// Scalar PARITY: XOR every logical element of the whole array (or of a
/// rank-one DIM=1 reduction). The empty reduction has parity false.
pub fn emitIntrinsicParity(ctx: *Context, builder: anytype, args: []*shared.Expr) EmitError!ValueRef {
    if (args.len < 1 or args.len > 2) return error.InvalidIntrinsicCall;
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return error.UnsupportedIntrinsicType;
    try actual.validate();
    if (actual.extents.len == 0) return error.UnsupportedIntrinsicType;
    if (args.len == 2) {
        const dim_value = analysis_dispatch.evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType;
        if (actual.extents.len != 1 or dim_value != 1) return error.UnsupportedIntrinsicType;
    }
    var count = try ctx.constI64(1);
    for (actual.extents) |extent| {
        const product_name = try ctx.nextTemp();
        try builder.binary(product_name, "mul", .i64, count, extent);
        count = .{ .name = product_name, .ty = .i64, .is_ptr = false };
    }
    const acc_ptr_name = try ctx.nextTemp();
    try builder.alloca(acc_ptr_name, .i1);
    const acc_ptr = ValueRef{ .name = acc_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "false", .ty = .i1, .is_ptr = false }, acc_ptr);
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, idx_ptr);
    const head = try ctx.nextLabel("parity_head");
    const body = try ctx.nextLabel("parity_body");
    const exit = try ctx.nextLabel("parity_exit");
    try builder.br(head);
    try builder.label(head);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond = try ctx.nextTemp();
    try builder.compare(cond, "icmp", "slt", .i64, idx, count);
    try builder.brCond(.{ .name = cond, .ty = .i1, .is_ptr = false }, body, exit);
    try builder.label(body);
    const raw = try array_actuals.emitArrayActualElement(ctx, builder, idx, actual);
    const bit = try shared.emitLogicalLikeI1(ctx, builder, raw);
    const current_name = try ctx.nextTemp();
    try builder.load(current_name, .i1, acc_ptr);
    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "xor", .i1, .{ .name = current_name, .ty = .i1, .is_ptr = false }, bit);
    try builder.store(.{ .name = next_name, .ty = .i1, .is_ptr = false }, acc_ptr);
    const next_idx = try ctx.nextTemp();
    try builder.binary(next_idx, "add", .i64, idx, .{ .name = "1", .ty = .i64, .is_ptr = false });
    try builder.store(.{ .name = next_idx, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(head);
    try builder.label(exit);
    const result_name = try ctx.nextTemp();
    try builder.load(result_name, .i1, acc_ptr);
    try array_actuals.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr);
    return .{ .name = result_name, .ty = .i1, .is_ptr = false };
}
