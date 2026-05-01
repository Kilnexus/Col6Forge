const binary = @import("../../binary.zig");
const array_actuals = @import("../../call/array_actuals.zig");
const call_shared = @import("../../call/shared.zig");
const shared = @import("../shared.zig");

const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;
const ArrayActualPlan = call_shared.ArrayActualPlan;

pub fn emitIntrinsicMinMaxVal(ctx: *Context, builder: anytype, args: []*Expr, is_max: bool) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const actual = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return error.InvalidIntrinsicCall;
    return emitScalarArrayMinMaxReduction(ctx, builder, actual, is_max);
}

fn emitScalarArrayMinMaxReduction(
    ctx: *Context,
    builder: anytype,
    actual: ArrayActualPlan,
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
    try builder.store(try array_actuals.emitArrayActualElement(ctx, builder, try ctx.constI64(0), actual), acc_ptr);

    const loop_preheader = try ctx.nextLabel("minmax_scalar_array_preheader");
    const loop_body = try ctx.nextLabel("minmax_scalar_array_body");
    const loop_exit = try ctx.nextLabel("minmax_scalar_array_exit");
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(try ctx.constI64(1), idx_ptr);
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
    const selected = try emitMinMaxSelect(ctx, builder, current, src_val, is_max);
    try builder.store(selected, acc_ptr);
    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, try ctx.constI64(1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
    const acc_name = try ctx.nextTemp();
    try builder.load(acc_name, acc_ty, acc_ptr);
    try array_actuals.emitOwnedHeapActualFree(ctx, builder, actual.owned_heap_ptr);
    return .{ .name = acc_name, .ty = acc_ty, .is_ptr = false };
}

fn emitMinMaxSelect(ctx: *Context, builder: anytype, current: ValueRef, candidate: ValueRef, is_max: bool) EmitError!ValueRef {
    const pred = if (shared.isIntegerType(current.ty)) (if (is_max) "sgt" else "slt") else (if (is_max) "ogt" else "olt");
    const instr = if (shared.isIntegerType(current.ty)) "icmp" else "fcmp";
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, instr, pred, current.ty, candidate, current);
    const tmp = try ctx.nextTemp();
    try builder.select(tmp, current.ty, .{ .name = cond_name, .ty = .i1, .is_ptr = false }, candidate, current);
    return .{ .name = tmp, .ty = current.ty, .is_ptr = false };
}
