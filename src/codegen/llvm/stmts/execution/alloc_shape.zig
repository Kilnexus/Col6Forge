const ast = @import("../../../input.zig");
const context = @import("../../codegen/context/mod.zig");
const expr = @import("../../codegen/expression/mod.zig");
const expr_memory = @import("../../codegen/expression/memory.zig");
const alloc_mod = @import("alloc.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

/// Allocate a named allocatable/pointer array from runtime extents. The shape of
/// an assignment value (`a = b`, `a = [...]`) is a value rather than a
/// specification expression, so the syntax-dims entry cannot express it.
pub fn emitAllocateNamedItemFromExtents(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    name: []const u8,
    extents: []const ValueRef,
) EmitError!void {
    const dim_specs = try extentsToDimSpecs(ctx, builder, extents);
    var extent_product = alloc_mod.constI64(ctx, 1);
    for (dim_specs) |dim_spec| {
        extent_product = try expr.emitMul(ctx, builder, extent_product, dim_spec.extent);
    }
    const elem_size = try alloc_mod.emitAllocateElementSize(ctx, builder, sym, null, &.{});
    const total_bytes = try expr.emitMul(ctx, builder, extent_product, elem_size);

    const runtime_desc = ctx.runtimeArrayDescriptor(name);
    if (runtime_desc) |desc| {
        if (desc.rank != dim_specs.len) return error.InvalidSubscript;
    }
    try alloc_mod.emitNamedAllocationBody(ctx, builder, sym, name, null, &.{}, dim_specs, total_bytes, runtime_desc);
}

/// F2008 7.2.1.3 for an allocatable component target: (re)allocate it when it is
/// unallocated or its shape differs from the assignment value. The component
/// keeps its data pointer and extents in its parent object, so the allocation
/// only writes through those slots and needs no merge fixup.
pub fn ensureComponentAllocationForAssignment(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    extents: []const ValueRef,
) EmitError!void {
    const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return;
    const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return;
    if (!component.allocatable or component.dims.len != extents.len) return;
    // Deferred-length CHARACTER components size their allocation from length
    // machinery this path does not model.
    if (component.type_spec.lowered_kind == .character) return;

    const storage_ptr = try expr_memory.emitComponentStoragePtr(ctx, builder, comp);
    const current_ptr = try expr_memory.emitLoadedComponentDataPtr(ctx, builder, comp);
    const needs_allocation = try shapeDiffersFromComponent(ctx, builder, comp, current_ptr, extents);

    const allocate_label = try ctx.nextLabel("alloc_comp_needed");
    const done_label = try ctx.nextLabel("alloc_comp_done");
    try builder.brCond(needs_allocation, allocate_label, done_label);

    try builder.label(allocate_label);
    const dim_specs = try extentsToDimSpecs(ctx, builder, extents);
    var extent_product = alloc_mod.constI64(ctx, 1);
    for (dim_specs) |dim_spec| {
        extent_product = try expr.emitMul(ctx, builder, extent_product, dim_spec.extent);
    }
    const elem_size = try alloc_mod.emitAllocateLayoutElementSize(ctx, builder, component, null, &.{});
    const total_bytes = if (dim_specs.len == 0)
        elem_size
    else
        try expr.emitMul(ctx, builder, extent_product, elem_size);
    try alloc_mod.emitComponentAllocationBody(ctx, builder, comp, component, null, &.{}, dim_specs, total_bytes, storage_ptr, current_ptr);
    try builder.br(done_label);

    try builder.label(done_label);
}

fn extentsToDimSpecs(ctx: *Context, builder: anytype, extents: []const ValueRef) EmitError![]alloc_mod.AllocateDimSpec {
    const dim_specs = try ctx.allocator.alloc(alloc_mod.AllocateDimSpec, extents.len);
    for (extents, 0..) |extent, idx| {
        const i64_extent = if (extent.ty == .i64) extent else try expr.coerce(ctx, builder, extent, .i64);
        dim_specs[idx] = .{ .lower = alloc_mod.constI64(ctx, 1), .extent = i64_extent };
    }
    return dim_specs;
}

fn shapeDiffersFromComponent(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    current_ptr: ValueRef,
    extents: []const ValueRef,
) EmitError!ValueRef {
    const is_null = try ctx.nextTemp();
    try builder.compare(is_null, "icmp", "eq", .ptr, current_ptr, .{ .name = "null", .ty = .ptr, .is_ptr = false });
    var differs = ValueRef{ .name = is_null, .ty = .i1, .is_ptr = false };
    for (extents, 0..) |extent, idx| {
        const extent_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .extent, idx);
        const current = try ctx.nextTemp();
        try builder.load(current, .i64, extent_slot);
        const stale = try ctx.nextTemp();
        try builder.compare(stale, "icmp", "ne", .i64, .{ .name = current, .ty = .i64, .is_ptr = false }, extent);
        const combined = try ctx.nextTemp();
        try builder.binary(combined, "or", .i1, differs, .{ .name = stale, .ty = .i1, .is_ptr = false });
        differs = .{ .name = combined, .ty = .i1, .is_ptr = false };
    }
    return differs;
}
