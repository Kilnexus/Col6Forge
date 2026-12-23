const std = @import("std");
const shared = @import("../shared.zig");
const dispatch = @import("../../dispatch/mod.zig");
const array_actuals = @import("../../call/array_actuals.zig");
const casting = @import("../../casting.zig");
const source_keywords = @import("../../../context/support/source_keywords.zig");
const analysis_dispatch = @import("../../call/array_actuals/analysis_dispatch.zig");
const utils = @import("../../../utils.zig");

const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

const BitReductionKind = enum { iall, iany, iparity };

/// Scalar IALL/IANY/IPARITY for the whole array or for a rank-one DIM=1
/// reduction. Arrays with DIM on rank>1 are lowered through the generic DIM
/// reduction plans in array_actuals/intrinsics/reductions.zig.
pub fn emitIntrinsicBitReduction(ctx: *Context, builder: anytype, args: []*shared.Expr, kind: BitReductionKind) EmitError!ValueRef {
    if (args.len < 1 or args.len > 3) return error.InvalidIntrinsicCall;
    var array_expr = args[0];
    var dim_value: ?i64 = null;
    var mask_expr: ?*shared.Expr = null;
    var positional: usize = 0;
    for (args) |arg| {
        if (source_keywords.exprHasOwnKeyword(ctx, arg, "array")) {
            array_expr = arg;
        } else if (source_keywords.exprHasOwnKeyword(ctx, arg, "dim")) {
            dim_value = analysis_dispatch.evalConstIntArg(ctx, arg) orelse return error.UnsupportedIntrinsicType;
        } else if (source_keywords.exprHasOwnKeyword(ctx, arg, "mask")) {
            mask_expr = arg;
        } else {
            switch (positional) {
                0 => array_expr = arg,
                1 => {
                    if ((try casting.exprType(ctx, arg)) == .i1) {
                        mask_expr = arg;
                    } else {
                        dim_value = analysis_dispatch.evalConstIntArg(ctx, arg) orelse return error.UnsupportedIntrinsicType;
                    }
                },
                2 => mask_expr = arg,
                else => return error.InvalidIntrinsicCall,
            }
            positional += 1;
        }
    }
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, array_expr)) orelse return error.UnsupportedIntrinsicType;
    try actual.validate();
    if (actual.extents.len == 0) return error.UnsupportedIntrinsicType;
    if (dim_value) |dim| {
        if (actual.extents.len != 1 or dim != 1) return error.UnsupportedIntrinsicType;
    }
    var mask_actual: ?@TypeOf(actual) = null;
    var scalar_mask: ?ValueRef = null;
    if (mask_expr) |mask_value| {
        if (try array_actuals.resolveArrayActual(ctx, builder, mask_value)) |resolved| {
            try resolved.validate();
            if (resolved.extents.len != actual.extents.len) return error.UnsupportedIntrinsicType;
            mask_actual = resolved;
        } else {
            scalar_mask = try shared.emitLogicalLikeI1(ctx, builder, try dispatch.emitExpr(ctx, builder, mask_value));
        }
    }
    var count = try ctx.constI64(1);
    for (actual.extents) |extent| {
        const product_name = try ctx.nextTemp();
        try builder.binary(product_name, "mul", .i64, count, extent);
        count = .{ .name = product_name, .ty = .i64, .is_ptr = false };
    }
    const result_ty = actual.elem_ty;
    const identity = switch (kind) {
        .iall => ValueRef{ .name = try ctx.intLiteral(-1), .ty = result_ty, .is_ptr = false },
        .iany, .iparity => utils.zeroValue(result_ty),
    };
    const acc_ptr_name = try ctx.nextTemp();
    try builder.alloca(acc_ptr_name, result_ty);
    const acc_ptr = ValueRef{ .name = acc_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(identity, acc_ptr);
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, idx_ptr);
    const head = try ctx.nextLabel("bit_reduce_head");
    const body = try ctx.nextLabel("bit_reduce_body");
    const exit = try ctx.nextLabel("bit_reduce_exit");
    try builder.br(head);
    try builder.label(head);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond = try ctx.nextTemp();
    try builder.compare(cond, "icmp", "slt", .i64, idx, count);
    try builder.brCond(.{ .name = cond, .ty = .i1, .is_ptr = false }, body, exit);
    try builder.label(body);
    const current_name = try ctx.nextTemp();
    try builder.load(current_name, result_ty, acc_ptr);
    const current = ValueRef{ .name = current_name, .ty = result_ty, .is_ptr = false };
    const source_raw = try array_actuals.emitArrayActualElement(ctx, builder, idx, actual);
    const source = if (source_raw.ty == result_ty) source_raw else try casting.coerce(ctx, builder, source_raw, result_ty);
    const updated_name = try ctx.nextTemp();
    try builder.binary(updated_name, switch (kind) {
        .iall => "and",
        .iany => "or",
        .iparity => "xor",
    }, result_ty, current, source);
    var stored = ValueRef{ .name = updated_name, .ty = result_ty, .is_ptr = false };
    if (mask_actual) |mask_plan| {
        const mask_raw = try array_actuals.emitArrayActualElement(ctx, builder, idx, mask_plan);
        const mask_bit = try shared.emitLogicalLikeI1(ctx, builder, mask_raw);
        const selected_name = try ctx.nextTemp();
        try builder.select(selected_name, result_ty, mask_bit, stored, current);
        stored = .{ .name = selected_name, .ty = result_ty, .is_ptr = false };
    } else if (scalar_mask) |mask_bit| {
        const selected_name = try ctx.nextTemp();
        try builder.select(selected_name, result_ty, mask_bit, stored, current);
        stored = .{ .name = selected_name, .ty = result_ty, .is_ptr = false };
    }
    try builder.store(stored, acc_ptr);
    const next_idx = try ctx.nextTemp();
    try builder.binary(next_idx, "add", .i64, idx, .{ .name = "1", .ty = .i64, .is_ptr = false });
    try builder.store(.{ .name = next_idx, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(head);
    try builder.label(exit);
    const result_name = try ctx.nextTemp();
    try builder.load(result_name, result_ty, acc_ptr);
    try array_actuals.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr);
    if (mask_actual) |mask_plan| try array_actuals.emitOwnedHeapActualFree(ctx, builder, mask_plan.owned_heap_ptr);
    return .{ .name = result_name, .ty = result_ty, .is_ptr = false };
}
