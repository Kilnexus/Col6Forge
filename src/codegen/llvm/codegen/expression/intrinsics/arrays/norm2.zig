const std = @import("std");
const shared = @import("../shared.zig");
const casting = @import("../../casting.zig");
const array_actuals = @import("../../call/array_actuals.zig");
const analysis_dispatch = @import("../../call/array_actuals/analysis_dispatch.zig");

const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

/// Scalar NORM2 over all elements (or over a rank-one DIM=1 reduction).
/// Accumulation uses the overflow-safe scaled sum-of-squares recurrence in
/// f64; the final value is converted back to the source REAL kind.
pub fn emitIntrinsicNorm2(ctx: *Context, builder: anytype, args: []*shared.Expr) EmitError!ValueRef {
    if (args.len < 1 or args.len > 3) return error.InvalidIntrinsicCall;
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return error.UnsupportedIntrinsicType;
    try actual.validate();
    if (actual.extents.len == 0) return error.UnsupportedIntrinsicType;
    if (actual.elem_ty != .f32 and actual.elem_ty != .f64) return error.UnsupportedIntrinsicType;
    var dim_value: ?i64 = null;
    for (args[1..]) |arg| {
        if (analysis_dispatch.evalConstIntArg(ctx, arg)) |value| {
            dim_value = value;
        }
    }
    if (dim_value) |dim| {
        if (actual.extents.len != 1 or dim != 1) return error.UnsupportedIntrinsicType;
    }
    const zero = ValueRef{ .name = "0.000000e+00", .ty = .f64, .is_ptr = false };
    const one = ValueRef{ .name = "1.000000e+00", .ty = .f64, .is_ptr = false };
    const count = actual.extents[0];
    const scale_name = try ctx.nextTemp();
    try builder.alloca(scale_name, .f64);
    const scale_ptr = ValueRef{ .name = scale_name, .ty = .ptr, .is_ptr = true };
    try builder.store(zero, scale_ptr);
    const ssq_name = try ctx.nextTemp();
    try builder.alloca(ssq_name, .f64);
    const ssq_ptr = ValueRef{ .name = ssq_name, .ty = .ptr, .is_ptr = true };
    try builder.store(one, ssq_ptr);
    const idx_name = try ctx.nextTemp();
    try builder.alloca(idx_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, idx_ptr);
    const head = try ctx.nextLabel("norm2_head");
    const body = try ctx.nextLabel("norm2_body");
    const exit = try ctx.nextLabel("norm2_exit");
    const nonzero = try ctx.nextLabel("norm2_nonzero");
    const next = try ctx.nextLabel("norm2_next");
    const scale_larger = try ctx.nextLabel("norm2_scale_larger");
    const scale_smaller = try ctx.nextLabel("norm2_scale_smaller");
    const merge = try ctx.nextLabel("norm2_merge");
    try builder.br(head);
    try builder.label(head);
    const idx_tmp = try ctx.nextTemp();
    try builder.load(idx_tmp, .i64, idx_ptr);
    const idx = ValueRef{ .name = idx_tmp, .ty = .i64, .is_ptr = false };
    const cond = try ctx.nextTemp();
    try builder.compare(cond, "icmp", "slt", .i64, idx, count);
    try builder.brCond(.{ .name = cond, .ty = .i1, .is_ptr = false }, body, exit);
    try builder.label(body);
    const raw = try array_actuals.emitArrayActualElement(ctx, builder, idx, actual);
    const x = if (raw.ty == .f64) raw else try casting.coerce(ctx, builder, raw, .f64);
    const absx = try shared.emitIntrinsicUnaryFloatValue(ctx, builder, "fabs", x);
    const nz = try ctx.nextTemp();
    try builder.compare(nz, "fcmp", "une", .f64, absx, zero);
    try builder.brCond(.{ .name = nz, .ty = .i1, .is_ptr = false }, nonzero, next);
    try builder.label(nonzero);
    const scale_load_name = try ctx.nextTemp();
    try builder.load(scale_load_name, .f64, scale_ptr);
    const scale = ValueRef{ .name = scale_load_name, .ty = .f64, .is_ptr = false };
    const ssq_load_name = try ctx.nextTemp();
    try builder.load(ssq_load_name, .f64, ssq_ptr);
    const ssq = ValueRef{ .name = ssq_load_name, .ty = .f64, .is_ptr = false };
    const cmp = try ctx.nextTemp();
    try builder.compare(cmp, "fcmp", "olt", .f64, scale, absx);
    try builder.brCond(.{ .name = cmp, .ty = .i1, .is_ptr = false }, scale_larger, scale_smaller);
    try builder.label(scale_larger);
    const r1 = try ctx.nextTemp();
    try builder.binary(r1, "fdiv", .f64, scale, absx);
    const r1sq = try ctx.nextTemp();
    try builder.binary(r1sq, "fmul", .f64, .{ .name = r1, .ty = .f64, .is_ptr = false }, .{ .name = r1, .ty = .f64, .is_ptr = false });
    const t1 = try ctx.nextTemp();
    try builder.binary(t1, "fmul", .f64, ssq, .{ .name = r1sq, .ty = .f64, .is_ptr = false });
    const ssq_new1 = try ctx.nextTemp();
    try builder.binary(ssq_new1, "fadd", .f64, .{ .name = t1, .ty = .f64, .is_ptr = false }, one);
    try builder.br(merge);
    try builder.label(scale_smaller);
    const r2 = try ctx.nextTemp();
    try builder.binary(r2, "fdiv", .f64, absx, scale);
    const r2sq = try ctx.nextTemp();
    try builder.binary(r2sq, "fmul", .f64, .{ .name = r2, .ty = .f64, .is_ptr = false }, .{ .name = r2, .ty = .f64, .is_ptr = false });
    const ssq_new2 = try ctx.nextTemp();
    try builder.binary(ssq_new2, "fadd", .f64, ssq, .{ .name = r2sq, .ty = .f64, .is_ptr = false });
    try builder.br(merge);
    try builder.label(merge);
    const merged_scale = try ctx.nextTemp();
    try builder.phi(merged_scale, .f64, &.{
        .{ .value = absx, .label = scale_larger },
        .{ .value = scale, .label = scale_smaller },
    });
    const merged_ssq = try ctx.nextTemp();
    try builder.phi(merged_ssq, .f64, &.{
        .{ .value = .{ .name = ssq_new1, .ty = .f64, .is_ptr = false }, .label = scale_larger },
        .{ .value = .{ .name = ssq_new2, .ty = .f64, .is_ptr = false }, .label = scale_smaller },
    });
    try builder.store(.{ .name = merged_scale, .ty = .f64, .is_ptr = false }, scale_ptr);
    try builder.store(.{ .name = merged_ssq, .ty = .f64, .is_ptr = false }, ssq_ptr);
    try builder.br(next);
    try builder.label(next);
    const nidx = try ctx.nextTemp();
    try builder.binary(nidx, "add", .i64, idx, .{ .name = "1", .ty = .i64, .is_ptr = false });
    try builder.store(.{ .name = nidx, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(head);
    try builder.label(exit);
    const final_scale_name = try ctx.nextTemp();
    try builder.load(final_scale_name, .f64, scale_ptr);
    const final_scale = ValueRef{ .name = final_scale_name, .ty = .f64, .is_ptr = false };
    const final_ssq_name = try ctx.nextTemp();
    try builder.load(final_ssq_name, .f64, ssq_ptr);
    const final_ssq = ValueRef{ .name = final_ssq_name, .ty = .f64, .is_ptr = false };
    const root = try shared.emitIntrinsicUnaryFloatValue(ctx, builder, "sqrt", final_ssq);
    const result64 = try ctx.nextTemp();
    try builder.binary(result64, "fmul", .f64, final_scale, root);
    try array_actuals.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr);
    const wide = ValueRef{ .name = result64, .ty = .f64, .is_ptr = false };
    return if (actual.elem_ty == .f64) wide else try casting.coerce(ctx, builder, wide, actual.elem_ty);
}
