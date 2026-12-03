const ast = @import("../../../../../input.zig");
const context = @import("../../../../codegen/context/mod.zig");
const array_actuals = @import("../../../../codegen/expression/call/array_actuals.zig");
const array_support = @import("../../../../codegen/expression/call/array_actuals_support.zig");
const dispatch = @import("../../../../codegen/expression/dispatch/mod.zig");
const call_shared = @import("../../../../codegen/expression/call/shared.zig");
const array_shape_checks = @import("../../../../shared/array_shape_checks.zig");
const character_buffers = @import("../../../../shared/character_buffers.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;
const ArrayActualPlan = call_shared.ArrayActualPlan;

pub fn emitCharacterArrayActualAssignment(
    ctx: *Context,
    builder: anytype,
    assign: ast.Assignment,
) !bool {
    if (!isCharacterArrayTarget(ctx, assign.target)) return false;
    if (!dispatch.isCharacterExpr(ctx, assign.value)) return false;
    const target = (array_actuals.resolveArrayActual(ctx, builder, assign.target) catch |err| switch (err) {
        error.UnsupportedArrayConstructor => null,
        else => return err,
    }) orelse return false;
    const source = (array_actuals.resolveArrayActual(ctx, builder, assign.value) catch |err| switch (err) {
        error.UnsupportedArrayConstructor => null,
        else => return err,
    }) orelse return false;
    try target.validate();
    try source.validate();

    if (target.storage != .direct or target.owned_heap_ptr != null) return false;
    if (target.elem_ty != .i8 or source.elem_ty != .i8) return false;
    const source_len = source.character_len orelse source.address_scale;
    if (target.extents.len == 0 or target.extents.len != source.extents.len) return false;

    try array_shape_checks.emitRequireEqualExtents(
        ctx,
        builder,
        target.extents,
        source.extents,
        error.UnsupportedArrayActual,
        "character_array_assign_shape_ok",
        "character_array_assign_shape_fail",
    );

    const elem_count = try array_support.emitExtentProductI64(ctx, builder, source.extents);
    const temp_ptr = try array_support.emitHeapArrayTempPointerScaled(ctx, builder, .i8, elem_count, source_len);
    const temp = ArrayActualPlan{
        .base_ptr = temp_ptr,
        .elem_ty = .i8,
        .extents = source.extents,
        .multipliers = try array_support.emitContiguousMultipliers(ctx, builder, source.extents),
        .address_scale = source_len,
        .character_len = source_len,
        .storage = .materialized_temp,
        .owned_heap_ptr = temp_ptr,
        .contiguous = true,
    };
    try temp.validate();

    try emitCharacterArrayCopyLoop(ctx, builder, temp, source, elem_count);
    try emitCharacterArrayCopyLoop(ctx, builder, target, temp, elem_count);
    try array_support.emitOwnedHeapActualFree(ctx, builder, temp.owned_heap_ptr);
    try array_support.emitOwnedHeapActualFree(ctx, builder, source.owned_heap_ptr);
    return true;
}

fn isCharacterArrayTarget(ctx: *Context, target: *ast.Expr) bool {
    if (!dispatch.isCharacterExpr(ctx, target)) return false;
    if (array_support.isArrayValuedExpr(ctx, target)) return true;
    if (target.* != .component) return false;
    const comp = target.component;
    const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return false;
    const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return false;
    return component.dims.len != 0;
}

fn emitCharacterArrayCopyLoop(
    ctx: *Context,
    builder: anytype,
    target: ArrayActualPlan,
    source: ArrayActualPlan,
    elem_count: ValueRef,
) !void {
    const target_len = target.character_len orelse target.address_scale;
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(array_support.i64Const(ctx, 0), idx_ptr);

    const loop_head = try ctx.nextLabel("character_array_copy_head");
    const loop_body = try ctx.nextLabel("character_array_copy_body");
    const loop_exit = try ctx.nextLabel("character_array_copy_exit");
    try builder.br(loop_head);

    try builder.label(loop_head);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx, elem_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    const target_ptr = try array_actuals.emitArrayActualElementPtr(
        ctx,
        builder,
        target.base_ptr,
        target.elem_ty,
        target.extents,
        target.multipliers,
        target.address_scale,
        target.contiguous,
        idx,
    );
    const source_plan = (try array_actuals.emitCharacterArrayElementPlan(ctx, builder, source, idx)) orelse
        return error.InvalidArrayActualPlan;
    try character_buffers.emitCopyCharacterBytesPadded(
        ctx,
        builder,
        target_ptr,
        target_len,
        source_plan.ptr,
        source_plan.logical_len,
    );

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx, array_support.i64Const(ctx, 1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_head);

    try builder.label(loop_exit);
}
