const std = @import("std");
const context = @import("../../context/mod.zig");
const core = @import("core.zig");
const binary = @import("../binary.zig");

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
        if (component.procedure) continue;
        var component_ptr = object_ptr;
        if (component.offset != 0) {
            const gep_name = try ctx.nextTemp();
            try builder.gep(gep_name, .i8, object_ptr, try ctx.constI64(@intCast(component.offset)));
            component_ptr = .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
        }
        if (component.default_initializer != null or component.pointer or
            component.allocatable or component.procedure)
        {
            try emitStructureConstructorMissingComponentInit(ctx, builder, component_ptr, component);
            continue;
        }
        // A nested derived component carries its own component defaults; the
        // enclosing object only gets them if they are applied recursively.
        if (component.type_spec.lowered_kind == .derived and component.dims.len == 0) {
            if (component.type_spec.derived_type_name) |nested| {
                try emitDefaultComponentInitializers(ctx, builder, component_ptr, nested);
            }
        }
    }
}

/// Apply the same defaults to every element of a contiguous derived-type
/// array whose element count may be known only at run time.
pub fn emitDefaultComponentInitializersForArray(
    ctx: *Context,
    builder: anytype,
    base_ptr: ValueRef,
    count: ValueRef,
    stride: usize,
    type_name: []const u8,
) EmitError!void {
    const index_slot_name = try ctx.nextTemp();
    try builder.alloca(index_slot_name, .i64);
    const index_slot = ValueRef{ .name = index_slot_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, index_slot);
    const head_label = try ctx.nextLabel("derived_array_default_head");
    const body_label = try ctx.nextLabel("derived_array_default_body");
    const exit_label = try ctx.nextLabel("derived_array_default_exit");
    try builder.br(head_label);
    try builder.label(head_label);
    const index_tmp = try ctx.nextTemp();
    try builder.load(index_tmp, .i64, index_slot);
    const index_val = ValueRef{ .name = index_tmp, .ty = .i64, .is_ptr = false };
    const more_name = try ctx.nextTemp();
    try builder.compare(more_name, "icmp", "slt", .i64, index_val, count);
    try builder.brCond(.{ .name = more_name, .ty = .i1, .is_ptr = false }, body_label, exit_label);
    try builder.label(body_label);
    const offset = try binary.emitMul(ctx, builder, index_val, core.constI64(ctx, @intCast(stride)));
    const ptr_name = try ctx.nextTemp();
    try builder.gep(ptr_name, .i8, base_ptr, offset);
    try emitDefaultComponentInitializers(ctx, builder, .{ .name = ptr_name, .ty = .ptr, .is_ptr = true }, type_name);
    const next_index = try binary.emitAdd(ctx, builder, index_val, core.constI64(ctx, 1));
    try builder.store(next_index, index_slot);
    try builder.br(head_label);
    try builder.label(exit_label);
}
