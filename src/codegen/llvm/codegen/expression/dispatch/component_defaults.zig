const std = @import("std");
const context = @import("../../context/mod.zig");
const core = @import("core.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;
const EmitError = anyerror;

/// Fill one component whose constructor argument was omitted: apply its
/// default initializer, or give pointer/allocatable/procedure components their
/// null/empty descriptor state.
pub fn emitStructureConstructorMissingComponentInit(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    component: context.DerivedComponentLayout,
) EmitError!void {
    if (component.default_initializer) |initializer| {
        // A pointer/allocatable component initialized with NULL() is already in
        // its null state; storing through the expression path would call back
        // into this function forever.
        const default_is_null = (component.pointer or component.allocatable) and
            initializer.* == .call_or_subscript and
            std.ascii.eqlIgnoreCase(initializer.call_or_subscript.name, "null");
        if (!default_is_null) {
            try core.emitStructureConstructorComponentStore(ctx, builder, component_ptr, component, initializer);
            return;
        }
    }
    if (!(component.pointer or component.allocatable or component.procedure)) return error.InvalidArgumentCount;
    try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = true }, component_ptr);
    if (component.type_spec.lowered_kind == .character and component.type_spec.char_len == null) {
        const len_slot_name = try ctx.nextTemp();
        try builder.gep(len_slot_name, .i8, component_ptr, core.constI64(ctx, @intCast(@sizeOf(usize))));
        try builder.store(core.constI64(ctx, 0), .{ .name = len_slot_name, .ty = .ptr, .is_ptr = true });
    }
    for (0..component.dims.len) |idx| {
        try core.storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .lower, idx, core.constI64(ctx, 1));
        try core.storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .extent, idx, core.constI64(ctx, 0));
        try core.storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .multiplier, idx, core.constI64(ctx, if (idx == 0) 1 else 0));
    }
}

/// Apply a derived type's component default initializers (and null pointer /
/// allocatable defaults) to an existing object. Plain components without a
/// default are left untouched; unlike a structure constructor this is an
/// initialization, not a completeness check.
pub fn emitDefaultComponentInitializers(
    ctx: *Context,
    builder: anytype,
    object_ptr: ValueRef,
    type_name: []const u8,
) EmitError!void {
    const layout = ctx.findDerivedTypeLayout(type_name) orelse return error.UnknownSymbol;
    if (layout.is_parameterized) return;
    for (layout.components) |component| {
        if (component.default_initializer == null and
            !component.pointer and !component.allocatable and !component.procedure)
        {
            continue;
        }
        var component_ptr = object_ptr;
        if (component.offset != 0) {
            const gep_name = try ctx.nextTemp();
            try builder.gep(gep_name, .i8, object_ptr, try ctx.constI64(@intCast(component.offset)));
            component_ptr = .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
        }
        try emitStructureConstructorMissingComponentInit(ctx, builder, component_ptr, component);
    }
}

/// Default-initialize the components of an INTENT(OUT) dummy. Allocatable
/// components are left alone here: INTENT(OUT) unallocates them, which is a
/// separate step from applying default values.
pub fn emitIntentOutComponentInitializers(
    ctx: *Context,
    builder: anytype,
    object_ptr: ValueRef,
    type_name: []const u8,
) EmitError!void {
    const layout = ctx.findDerivedTypeLayout(type_name) orelse return error.UnknownSymbol;
    if (layout.is_parameterized) return;
    for (layout.components) |component| {
        if (component.procedure) continue;
        if (component.allocatable) continue;
        if (component.default_initializer == null and !component.pointer) continue;
        var component_ptr = object_ptr;
        if (component.offset != 0) {
            const gep_name = try ctx.nextTemp();
            try builder.gep(gep_name, .i8, object_ptr, try ctx.constI64(@intCast(component.offset)));
            component_ptr = .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
        }
        try emitStructureConstructorMissingComponentInit(ctx, builder, component_ptr, component);
    }
}
