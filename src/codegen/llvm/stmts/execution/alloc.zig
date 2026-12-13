const std = @import("std");
const ast = @import("../../../input.zig");
const common = @import("../../codegen/common.zig");
const context = @import("../../codegen/context/mod.zig");
const managed_slots = @import("../../codegen/context/support/managed_slots.zig");
const expr = @import("../../codegen/expression/mod.zig");
const expr_dispatch = @import("../../codegen/expression/dispatch/mod.zig");
const expr_memory = @import("../../codegen/expression/memory.zig");
const llvm_types = @import("../../types.zig");
const utils = @import("../../codegen/utils.zig");
const assignment_mod = @import("assignment/mod.zig");
const structure_constructor = @import("../../codegen/expression/dispatch/core_structure_constructor.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

pub fn emitPause(ctx: *Context, builder: anytype, pause: ast.PauseStmt) EmitError!void {
    const pause_mode: i64 = switch (ctx.options.pause_mode) {
        .auto => 0,
        .continue_ => 1,
        .stop => 2,
    };
    const pause_name = try ctx.ensureDeclRaw("col6forge_pause_with_payload", .void, &[_]llvm_types.IRType{ .i32, .ptr }, false);
    const mode_val = ValueRef{ .name = try ctx.intLiteral(pause_mode), .ty = .i32, .is_ptr = false };
    const payload_val = try emitPausePayloadPtr(ctx, builder, pause) orelse ValueRef{ .name = "null", .ty = .ptr, .is_ptr = false };
    try builder.callTyped(null, .void, pause_name, &.{ mode_val, payload_val });
}

fn emitPausePayloadPtr(ctx: *Context, builder: anytype, pause: ast.PauseStmt) EmitError!?ValueRef {
    const payload_expr = pause.value orelse return null;

    if (payload_expr.* == .literal) {
        const lit = payload_expr.literal;
        switch (lit.kind) {
            .integer => {
                const text = std.mem.trim(u8, lit.text, " \t");
                if (text.len == 0) return null;
                return try emitPausePayloadFromBytes(ctx, builder, text);
            },
            .string, .hollerith => {
                const bytes = try literalBytes(ctx.allocator, lit);
                return try emitPausePayloadFromBytes(ctx, builder, bytes);
            },
            else => return null,
        }
    }

    const folded = intLiteralValue(payload_expr) orelse return null;
    const text = try std.fmt.allocPrint(ctx.allocator, "{d}", .{folded});
    return try emitPausePayloadFromBytes(ctx, builder, text);
}

fn emitPausePayloadFromBytes(ctx: *Context, builder: anytype, bytes: []const u8) EmitError!ValueRef {
    if (bytes.len == 0) return ValueRef{ .name = "null", .ty = .ptr, .is_ptr = false };
    const global_name = try ctx.string_pool.intern(bytes);
    const gep_tmp = try ctx.nextTemp();
    try builder.gepConstString(gep_tmp, global_name, bytes.len + 1);
    return .{ .name = gep_tmp, .ty = .ptr, .is_ptr = true };
}

pub fn emitContinuationDirective(ctx: *Context, builder: anytype, stmt: ast.Stmt) EmitError!bool {
    _ = ctx;
    _ = builder;
    _ = stmt;
    return false;
}

pub fn emitAllocate(ctx: *Context, builder: anytype, allocate: ast.AllocateStmt) EmitError!void {
    for (allocate.items) |item| {
        try emitAllocateItem(ctx, builder, allocate.type_spec, allocate.options, item);
    }
}

fn effectiveDerivedTypeName(sym: ast.sema.Symbol, type_spec: ?ast.AllocateTypeSpec) ?[]const u8 {
    if (type_spec) |spec| {
        if (spec.type_kind == .derived) return spec.derived_type_name;
        return null;
    }
    if (sym.loweredKind() != .derived) return null;
    return sym.type_spec.derived_type_name;
}

fn componentDerivedTypeName(component: context.DerivedComponentLayout) ?[]const u8 {
    if (component.type_spec.lowered_kind != .derived) return null;
    return component.type_spec.derived_type_name;
}

/// A freshly allocated object starts with every allocatable/pointer component
/// unallocated. Zero the block when the derived type carries any, so later
/// component reads/frees see a valid null descriptor instead of heap garbage.
fn zeroDerivedAllocation(
    ctx: *Context,
    builder: anytype,
    ptr: ValueRef,
    bytes: ValueRef,
    type_name: ?[]const u8,
) EmitError!void {
    const name = type_name orelse return;
    if (!derivedLayoutNeedsZeroing(ctx, name, 0)) return;
    const memset_name = try ctx.ensureDeclRaw(
        "llvm.memset.p0.i64",
        .void,
        &[_]llvm_types.IRType{ .ptr, .i8, .i64, .i1 },
        false,
    );
    try builder.callTyped(null, .void, memset_name, &.{
        ptr,
        .{ .name = "0", .ty = .i8, .is_ptr = false },
        bytes,
        .{ .name = "false", .ty = .i1, .is_ptr = false },
    });
}

fn derivedLayoutNeedsZeroing(ctx: *Context, type_name: []const u8, depth: usize) bool {
    if (depth > 8) return false;
    const layout = ctx.findDerivedTypeLayout(type_name) orelse return false;
    for (layout.components) |component| {
        if (component.procedure) continue;
        if (component.allocatable or component.pointer) return true;
        if (component.type_spec.lowered_kind == .character and
            component.type_spec.char_len_kind == .deferred)
        {
            return true;
        }
        if (component.type_spec.lowered_kind == .derived) {
            if (component.type_spec.derived_type_name) |nested| {
                if (derivedLayoutNeedsZeroing(ctx, nested, depth + 1)) return true;
            }
        }
    }
    if (layout.parent_name) |parent| return derivedLayoutNeedsZeroing(ctx, parent, depth + 1);
    return false;
}

fn allocationOption(options: []const ast.AllocationOption, kind: @TypeOf(options[0].kind)) ?*ast.Expr {
    for (options) |option| {
        if (option.kind == kind) return option.value;
    }
    return null;
}

/// Publish the ALLOCATE status: 0 on success, 1 when the target was already
/// allocated (which is the only runtime failure this path reports).
fn emitStatReport(
    ctx: *Context,
    builder: anytype,
    stat_expr: *ast.Expr,
    status: i64,
) EmitError!void {
    const target_ptr = try expr.emitLValue(ctx, builder, stat_expr);
    const value = ValueRef{ .name = try ctx.intLiteral(status), .ty = .i32, .is_ptr = false };
    const ir_ty = statIRType(ctx, stat_expr);
    const stored = if (ir_ty == .i32) value else try expr.coerce(ctx, builder, value, ir_ty);
    try builder.store(stored, target_ptr);
}

fn statIRType(ctx: *Context, stat_expr: *ast.Expr) llvm_types.IRType {
    if (stat_expr.* == .identifier) {
        if (ctx.findSymbol(stat_expr.identifier)) |sym| {
            return common.symbolStorageIRType(sym, ctx.options.target_layout);
        }
    }
    return .i32;
}

pub fn emitComponentAllocationBody(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
    dim_specs: []const AllocateDimSpec,
    total_bytes: ValueRef,
    storage_ptr: ValueRef,
    current_ptr: ValueRef,
) EmitError!void {
    const free_name = try ctx.ensureDeclRaw("free", .void, &[_]llvm_types.IRType{.ptr}, false);
    try builder.callTyped(null, .void, free_name, &.{current_ptr});

    const malloc_name = try ctx.ensureDeclRaw("malloc", .ptr, &.{.i64}, false);
    const ptr_tmp = try ctx.nextTemp();
    try builder.callTyped(ptr_tmp, .ptr, malloc_name, &.{total_bytes});
    const base_ptr = ValueRef{ .name = ptr_tmp, .ty = .ptr, .is_ptr = true };
    try zeroDerivedAllocation(ctx, builder, base_ptr, total_bytes, componentDerivedTypeName(component));
    try builder.store(base_ptr, storage_ptr);
    try updateAllocatedComponentCharacterLen(ctx, builder, comp, component, type_spec, options);

    var running_multiplier = constI64(ctx, 1);
    for (dim_specs, 0..) |dim_spec, dim_idx| {
        const lower_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .lower, dim_idx);
        const extent_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .extent, dim_idx);
        const multiplier_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .multiplier, dim_idx);
        try builder.store(dim_spec.lower, lower_slot);
        try builder.store(dim_spec.extent, extent_slot);
        try builder.store(running_multiplier, multiplier_slot);
        running_multiplier = try expr.emitMul(ctx, builder, running_multiplier, dim_spec.extent);
    }
}

fn isAllocatedCheck(
    ctx: *Context,
    builder: anytype,
    current_ptr: ValueRef,
) EmitError!ValueRef {
    const cmp = try ctx.nextTemp();
    try builder.compare(
        cmp,
        "icmp",
        "ne",
        .ptr,
        current_ptr,
        .{ .name = "null", .ty = .ptr, .is_ptr = false },
    );
    return .{ .name = cmp, .ty = .i1, .is_ptr = false };
}

fn emitAllocateItem(
    ctx: *Context,
    builder: anytype,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
    item: ast.AllocateItem,
) EmitError!void {
    switch (item.target.*) {
        .identifier => |name| try emitAllocateNamedItem(ctx, builder, type_spec, options, name, item.dims),
        .component => |comp| try emitAllocateComponentItem(ctx, builder, type_spec, options, comp, item.dims),
        else => return error.UnsupportedAllocateSyntax,
    }
    // ALLOCATE(..., SOURCE=expr) also copies the value; MOLD= only supplies
    // shape/type, so it never reaches this assignment. Unlimited polymorphic
    // targets have no typed assignment path yet, so they keep the historical
    // allocate-only behaviour.
    if (allocationOption(options, .source)) |source_expr| {
        if (allocationSourceCopySupported(ctx, item.target, source_expr)) {
            try assignment_mod.emitAssignment(ctx, builder, .{ .target = item.target, .value = source_expr });
        }
    }
}

/// A character target takes its value from any character expression: the
/// assignment path copies into the storage the allocation just sized.
fn characterSourceCopySupported(ctx: *Context, target: *ast.Expr, source_expr: *ast.Expr) bool {
    const target_is_character = switch (target.*) {
        .identifier => |name| if (ctx.findSymbol(name)) |sym| sym.isCharacter() else false,
        .component => |comp| blk: {
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse break :blk false;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse break :blk false;
            break :blk component.type_spec.lowered_kind == .character;
        },
        else => false,
    };
    if (!target_is_character) return false;
    return switch (source_expr.*) {
        .identifier, .substring, .call_or_subscript, .binary => true,
        .literal => |lit| lit.kind == .string,
        else => false,
    };
}
/// `class(*)` (and `type(*)`) have no typed assignment path yet, so an
/// ALLOCATE(SOURCE=) copy into them would fail in the cast machinery.
fn isUnlimitedPolymorphic(spec: ast.TypeSpec) bool {
    if (spec.assumed_type) return true;
    return spec.polymorphic and spec.derived_type_name == null;
}

fn allocationSourceCopySupported(ctx: *Context, target: *ast.Expr, source_expr: *ast.Expr) bool {
    if (characterSourceCopySupported(ctx, target, source_expr)) return true;
    const target_type_name = switch (target.*) {
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse return false;
            if (sym.loweredKind() != .derived) return false;
            if (isUnlimitedPolymorphic(sym.type_spec)) return false;
            break :blk sym.type_spec.derived_type_name orelse return false;
        },
        .component => |comp| blk: {
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return false;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return false;
            if (component.type_spec.lowered_kind != .derived) return false;
            if (isUnlimitedPolymorphic(component.type_spec)) return false;
            break :blk component.type_spec.derived_type_name orelse return false;
        },
        else => return false,
    };
    // Only the value forms whose element-wise copy is implemented: a
    // constructor of derived objects, or a value of the same derived type.
    switch (source_expr.*) {
        .array_constructor => {
            const items = structure_constructor.flattenStructureConstructorArrayItems(ctx, source_expr) catch return false;
            const flattened = items orelse return false;
            if (flattened.len == 0) return false;
            for (flattened) |item| {
                if (!isDerivedConstructorItem(ctx, item)) return false;
            }
            return true;
        },
        .identifier, .component => {
            const source_name = ctx.derivedTypeNameForExpr(source_expr) orelse return false;
            return std.ascii.eqlIgnoreCase(source_name, target_type_name);
        },
        else => return false,
    }
}

/// A constructor item for a derived element: `t(...)` or an object of the
/// derived type.
fn isDerivedConstructorItem(ctx: *Context, item: *ast.Expr) bool {
    return switch (item.*) {
        .identifier => |name| if (ctx.findSymbol(name)) |sym| sym.loweredKind() == .derived else false,
        .component => ctx.derivedTypeNameForExpr(item) != null,
        .call_or_subscript => |call_expr| ctx.findDerivedTypeLayout(call_expr.name) != null,
        else => false,
    };
}

pub fn emitAllocateNamedItem(
    ctx: *Context,
    builder: anytype,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
    name: []const u8,
    dims: []*ast.Expr,
) EmitError!void {
    const sym = ctx.findSymbol(name) orelse return error.UnknownSymbol;
    const dim_specs = try emitAllocateDimSpecsForSymbol(ctx, builder, sym, options, dims);
    var extent_product = constI64(ctx, 1);
    for (dim_specs) |dim_spec| {
        extent_product = try expr.emitMul(ctx, builder, extent_product, dim_spec.extent);
    }
    const elem_size = try emitAllocateElementSize(ctx, builder, sym, type_spec, options);
    const total_bytes = if (dim_specs.len == 0)
        elem_size
    else
        try expr.emitMul(ctx, builder, extent_product, elem_size);

    const runtime_desc = ctx.runtimeArrayDescriptor(name);
    if (runtime_desc) |desc| {
        if (desc.rank != dim_specs.len) return error.InvalidSubscript;
    }

    // ALLOCATE with STAT reports an already-allocated allocatable as a runtime
    // failure and leaves it untouched; capture the state before allocating.
    const stat_expr = allocationOption(options, .stat);
    var already_allocated: ?ValueRef = null;
    if (stat_expr != null and !sym.is_pointer) {
        const current = if (managed_slots.get(ctx, name)) |slot| blk: {
            const loaded = try ctx.nextTemp();
            try builder.load(loaded, .ptr, slot);
            break :blk ValueRef{ .name = loaded, .ty = .ptr, .is_ptr = true };
        } else try ctx.getPointer(name);
        already_allocated = try isAllocatedCheck(ctx, builder, current);
    }
    if (stat_expr != null and already_allocated != null) {
        const fail_label = try ctx.nextLabel("alloc_stat_fail");
        const ok_label = try ctx.nextLabel("alloc_stat_ok");
        const end_label = try ctx.nextLabel("alloc_stat_end");
        try builder.brCond(already_allocated.?, fail_label, ok_label);
        try builder.label(fail_label);
        try emitStatReport(ctx, builder, stat_expr.?, 1);
        try builder.br(end_label);
        try builder.label(ok_label);
        try emitNamedAllocationBody(ctx, builder, sym, name, type_spec, options, dim_specs, total_bytes, runtime_desc);
        try emitStatReport(ctx, builder, stat_expr.?, 0);
        try builder.br(end_label);
        try builder.label(end_label);
        return;
    }

    try emitNamedAllocationBody(ctx, builder, sym, name, type_spec, options, dim_specs, total_bytes, runtime_desc);
    if (stat_expr) |st| try emitStatReport(ctx, builder, st, 0);
}

pub fn emitNamedAllocationBody(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    name: []const u8,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
    dim_specs: []const AllocateDimSpec,
    total_bytes: ValueRef,
    runtime_desc: ?context.RuntimeArrayDescriptor,
) EmitError!void {
    try freeManagedArrayPointerIfAllocated(ctx, builder, sym, name);
    const malloc_name = try ctx.ensureDeclRaw("malloc", .ptr, &.{.i64}, false);
    const ptr_tmp = try ctx.nextTemp();
    try builder.callTyped(ptr_tmp, .ptr, malloc_name, &.{total_bytes});
    const base_ptr = ValueRef{ .name = ptr_tmp, .ty = .ptr, .is_ptr = true };
    // Allocatable/pointer components must start unallocated; the runtime has
    // no other chance to publish that state for a freshly allocated object.
    try zeroDerivedAllocation(ctx, builder, base_ptr, total_bytes, effectiveDerivedTypeName(sym, type_spec));
    try storeNamedAllocationPointer(ctx, builder, sym, name, base_ptr);
    try ctx.markManagedAllocation(name);
    try updateAllocatedCharacterLen(ctx, builder, sym, type_spec, options);

    if (runtime_desc) |desc| {
        var running_multiplier = constI64(ctx, 1);
        for (dim_specs, 0..) |dim_spec, dim_idx| {
            try builder.store(dim_spec.lower, desc.lower_slots[dim_idx]);
            try builder.store(dim_spec.extent, desc.extent_slots[dim_idx]);
            try builder.store(running_multiplier, desc.multiplier_slots[dim_idx]);
            running_multiplier = try expr.emitMul(ctx, builder, running_multiplier, dim_spec.extent);
        }
    }
}

fn emitAllocateComponentItem(
    ctx: *Context,
    builder: anytype,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
    comp: ast.ComponentExpr,
    dims: []*ast.Expr,
) EmitError!void {
    const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
    const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return error.UnknownSymbol;
    if (!(component.allocatable or component.pointer)) return error.UnsupportedAllocateSyntax;

    const dim_specs = try emitAllocateDimSpecsForComponent(ctx, builder, comp, component, options, dims);
    var extent_product = constI64(ctx, 1);
    for (dim_specs) |dim_spec| {
        extent_product = try expr.emitMul(ctx, builder, extent_product, dim_spec.extent);
    }
    if (component.dims.len != dim_specs.len) return error.InvalidSubscript;

    const elem_size = try emitAllocateLayoutElementSize(ctx, builder, component, type_spec, options);
    const total_bytes = if (dim_specs.len == 0)
        elem_size
    else
        try expr.emitMul(ctx, builder, extent_product, elem_size);

    const storage_ptr = try expr_memory.emitComponentStoragePtr(ctx, builder, comp);
    const current_ptr = try expr_memory.emitLoadedComponentDataPtr(ctx, builder, comp);
    const stat_expr = allocationOption(options, .stat);
    var already_allocated: ?ValueRef = null;
    if (stat_expr != null and component.allocatable) {
        already_allocated = try isAllocatedCheck(ctx, builder, current_ptr);
    }
    if (stat_expr != null and already_allocated != null) {
        const fail_label = try ctx.nextLabel("alloc_stat_fail");
        const ok_label = try ctx.nextLabel("alloc_stat_ok");
        const end_label = try ctx.nextLabel("alloc_stat_end");
        try builder.brCond(already_allocated.?, fail_label, ok_label);
        try builder.label(fail_label);
        try emitStatReport(ctx, builder, stat_expr.?, 1);
        try builder.br(end_label);
        try builder.label(ok_label);
        try emitComponentAllocationBody(ctx, builder, comp, component, type_spec, options, dim_specs, total_bytes, storage_ptr, current_ptr);
        try emitStatReport(ctx, builder, stat_expr.?, 0);
        try builder.br(end_label);
        try builder.label(end_label);
        return;
    }
    try emitComponentAllocationBody(ctx, builder, comp, component, type_spec, options, dim_specs, total_bytes, storage_ptr, current_ptr);
    if (stat_expr) |st| try emitStatReport(ctx, builder, st, 0);
}

pub fn emitDeallocate(ctx: *Context, builder: anytype, deallocate: ast.DeallocateStmt) EmitError!void {
    for (deallocate.items) |item| {
        try emitDeallocateItem(ctx, builder, item.target);
    }
}

fn emitDeallocateItem(ctx: *Context, builder: anytype, target: *ast.Expr) EmitError!void {
    switch (target.*) {
        .identifier => |name| return emitDeallocateNamedItem(ctx, builder, name),
        .component => |comp| return emitDeallocateComponentItem(ctx, builder, comp),
        else => return error.UnsupportedAllocateSyntax,
    }
}

fn emitDeallocateNamedItem(ctx: *Context, builder: anytype, name: []const u8) EmitError!void {
    const sym = ctx.findSymbol(name) orelse return error.UnknownSymbol;
    try freeManagedArrayPointerIfAllocated(ctx, builder, sym, name);
    ctx.clearManagedAllocation(name);
    try storeNamedAllocationPointer(ctx, builder, sym, name, .{ .name = "null", .ty = .ptr, .is_ptr = true });

    if (ctx.runtimeArrayDescriptor(name)) |desc| {
        for (0..desc.rank) |dim_idx| {
            try builder.store(constI64(ctx, 1), desc.lower_slots[dim_idx]);
            try builder.store(constI64(ctx, 0), desc.extent_slots[dim_idx]);
            try builder.store(constI64(ctx, if (dim_idx == 0) 1 else 0), desc.multiplier_slots[dim_idx]);
        }
    }

    if (sym.isCharacter() and sym.effectiveCharLenKind() == .deferred) {
        try ctx.char_arg_lens.put(name, .{ .name = try ctx.intLiteral(0), .ty = .i32, .is_ptr = false });
    }
}

fn emitDeallocateComponentItem(ctx: *Context, builder: anytype, comp: ast.ComponentExpr) EmitError!void {
    const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
    const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return error.UnknownSymbol;
    if (!(component.allocatable or component.pointer)) return error.UnsupportedAllocateSyntax;

    const storage_ptr = try expr_memory.emitComponentStoragePtr(ctx, builder, comp);
    const current_ptr = try expr_memory.emitLoadedComponentDataPtr(ctx, builder, comp);
    const free_name = try ctx.ensureDeclRaw("free", .void, &[_]llvm_types.IRType{.ptr}, false);
    try builder.callTyped(null, .void, free_name, &.{current_ptr});
    try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = true }, storage_ptr);
    try clearComponentCharacterLen(ctx, builder, comp, component);

    for (0..component.dims.len) |dim_idx| {
        const lower_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .lower, dim_idx);
        const extent_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .extent, dim_idx);
        const multiplier_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .multiplier, dim_idx);
        try builder.store(constI64(ctx, 1), lower_slot);
        try builder.store(constI64(ctx, 0), extent_slot);
        try builder.store(constI64(ctx, if (dim_idx == 0) 1 else 0), multiplier_slot);
    }
}

fn storeNamedAllocationPointer(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    name: []const u8,
    value: ValueRef,
) EmitError!void {
    if (sym.is_pointer) {
        try builder.store(value, try ctx.getPointer(name));
    } else {
        try ctx.locals.put(name, value);
    }
    // Keep the runtime-tracked slot in sync so free sites in other control
    // flow paths can load the pointer instead of reusing this SSA value.
    if (managed_slots.get(ctx, name)) |slot| {
        try builder.store(value, slot);
    }
}

fn freeManagedArrayPointerIfAllocated(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    name: []const u8,
) EmitError!void {
    // Managed allocatables track their data pointer in an entry-block slot.
    // Loading it makes the free valid on any control-flow path (including
    // paths where this branch never allocated); free(null) is a no-op.
    if (managed_slots.get(ctx, name)) |slot| {
        const loaded_name = try ctx.nextTemp();
        try builder.load(loaded_name, .ptr, slot);
        const loaded = ValueRef{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
        const free_name = try ctx.ensureDeclRaw("free", .void, &[_]llvm_types.IRType{.ptr}, false);
        try builder.callTyped(null, .void, free_name, &.{loaded});
        try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = true }, slot);
        ctx.clearManagedAllocation(name);
        return;
    }
    if (!ctx.hasManagedAllocation(name)) return;
    var ptr = ctx.locals.get(name) orelse return;
    if (sym.is_pointer) {
        const loaded_name = try ctx.nextTemp();
        try builder.load(loaded_name, .ptr, ptr);
        ptr = .{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
    }
    if (std.mem.eql(u8, ptr.name, "null")) {
        ctx.clearManagedAllocation(name);
        return;
    }
    const free_name = try ctx.ensureDeclRaw("free", .void, &[_]llvm_types.IRType{.ptr}, false);
    try builder.callTyped(null, .void, free_name, &.{ptr});
    ctx.clearManagedAllocation(name);
}

pub const AllocateDimSpec = struct {
    lower: ValueRef,
    extent: ValueRef,
};

fn emitAllocateDimSpecsForSymbol(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    options: []const ast.AllocationOption,
    dims: []*ast.Expr,
) EmitError![]AllocateDimSpec {
    if (dims.len != 0) return emitAllocateDimSpecs(ctx, builder, dims);
    if (sym.dims.len == 0) return &.{};
    if (try emitAllocateInferredDimSpecs(ctx, builder, options)) |inferred| return inferred;
    return emitAllocateDimSpecs(ctx, builder, sym.dims);
}

fn emitAllocateDimSpecsForComponent(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
    options: []const ast.AllocationOption,
    dims: []*ast.Expr,
) EmitError![]AllocateDimSpec {
    if (dims.len != 0) return emitAllocateDimSpecs(ctx, builder, dims);
    if (component.dims.len == 0) return &.{};
    if (try emitAllocateInferredDimSpecs(ctx, builder, options)) |inferred| return inferred;
    const specs = try ctx.allocator.alloc(AllocateDimSpec, component.dims.len);
    for (component.dims, 0..) |dim, idx| {
        specs[idx] = try emitAllocateDimSpec(ctx, builder, dim);
    }
    if (component.pointer or component.allocatable) {
        var has_dynamic = false;
        for (component.dims) |dim| {
            if (dim.* == .dim_range and dim.dim_range.assumed_shape) {
                has_dynamic = true;
                break;
            }
        }
        if (has_dynamic) {
            for (0..component.dims.len) |idx| {
                const lower_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .lower, idx);
                const extent_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .extent, idx);
                const lower_name = try ctx.nextTemp();
                try builder.load(lower_name, .i64, lower_slot);
                const extent_name = try ctx.nextTemp();
                try builder.load(extent_name, .i64, extent_slot);
                specs[idx] = .{
                    .lower = .{ .name = lower_name, .ty = .i64, .is_ptr = false },
                    .extent = .{ .name = extent_name, .ty = .i64, .is_ptr = false },
                };
            }
        }
    }
    return specs;
}

fn emitAllocateDimSpecs(
    ctx: *Context,
    builder: anytype,
    dims: []*ast.Expr,
) EmitError![]AllocateDimSpec {
    const specs = try ctx.allocator.alloc(AllocateDimSpec, dims.len);
    for (dims, 0..) |dim, idx| {
        specs[idx] = try emitAllocateDimSpec(ctx, builder, dim);
    }
    return specs;
}

fn emitAllocateInferredDimSpecs(
    ctx: *Context,
    builder: anytype,
    options: []const ast.AllocationOption,
) EmitError!?[]AllocateDimSpec {
    for (options) |option| {
        switch (option.kind) {
            .source, .mold => {
                if (try emitAllocateDimSpecsFromExpr(ctx, builder, option.value)) |specs| return specs;
            },
            else => {},
        }
    }
    return null;
}

fn emitAllocateDimSpecsFromExpr(
    ctx: *Context,
    builder: anytype,
    expr_node: *ast.Expr,
) EmitError!?[]AllocateDimSpec {
    return switch (expr_node.*) {
        .array_constructor => |ctor| blk: {
            const specs = try ctx.allocator.alloc(AllocateDimSpec, 1);
            specs[0] = .{
                .lower = constI64(ctx, 1),
                .extent = try emitArrayConstructorExtent(ctx, builder, ctor),
            };
            break :blk specs;
        },
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse return error.UnknownSymbol;
            if (sym.dims.len == 0) break :blk null;
            if (ctx.runtimeArrayDescriptor(name)) |desc| {
                const specs = try ctx.allocator.alloc(AllocateDimSpec, desc.rank);
                for (0..desc.rank) |idx| {
                    const lower_name = try ctx.nextTemp();
                    try builder.load(lower_name, .i64, desc.lower_slots[idx]);
                    const extent_name = try ctx.nextTemp();
                    try builder.load(extent_name, .i64, desc.extent_slots[idx]);
                    specs[idx] = .{
                        .lower = .{ .name = lower_name, .ty = .i64, .is_ptr = false },
                        .extent = .{ .name = extent_name, .ty = .i64, .is_ptr = false },
                    };
                }
                break :blk specs;
            }
            break :blk try emitAllocateDimSpecs(ctx, builder, sym.dims);
        },
        .component => |comp| blk: {
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return error.UnknownSymbol;
            if (component.dims.len == 0) break :blk null;
            const specs = try ctx.allocator.alloc(AllocateDimSpec, component.dims.len);
            for (0..component.dims.len) |idx| {
                const lower_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .lower, idx);
                const extent_slot = try expr_memory.emitComponentDescriptorSlotPtr(ctx, builder, comp, .extent, idx);
                const lower_name = try ctx.nextTemp();
                try builder.load(lower_name, .i64, lower_slot);
                const extent_name = try ctx.nextTemp();
                try builder.load(extent_name, .i64, extent_slot);
                specs[idx] = .{
                    .lower = .{ .name = lower_name, .ty = .i64, .is_ptr = false },
                    .extent = .{ .name = extent_name, .ty = .i64, .is_ptr = false },
                };
            }
            break :blk specs;
        },
        .call_or_subscript => |call| blk: {
            const kind = ctx.ref_kinds.get(@as(usize, @intFromPtr(expr_node))) orelse .unknown;
            if (kind == .subscript) break :blk null;
            const sig = ctx.lookupKnownProcedureSig(call.name) orelse break :blk null;
            if (sig.result_rank == 0) break :blk null;

            const specs = try ctx.allocator.alloc(AllocateDimSpec, sig.result_rank);
            for (0..sig.result_rank) |idx| {
                specs[idx] = .{
                    .lower = constI64(ctx, 1),
                    .extent = constI64(ctx, 1),
                };
            }
            break :blk specs;
        },
        .unary => |un| emitAllocateDimSpecsFromExpr(ctx, builder, un.expr),
        .binary => |bin| {
            if (try emitAllocateDimSpecsFromExpr(ctx, builder, bin.left)) |specs| return specs;
            return emitAllocateDimSpecsFromExpr(ctx, builder, bin.right);
        },
        else => null,
    };
}

fn emitArrayConstructorExtent(
    ctx: *Context,
    builder: anytype,
    ctor: ast.ArrayConstructor,
) EmitError!ValueRef {
    var total = constI64(ctx, 0);
    for (ctor.items) |item| {
        total = try expr.emitAdd(ctx, builder, total, try emitArrayConstructorItemExtent(ctx, builder, item));
    }
    return total;
}

fn emitArrayConstructorItemExtent(
    ctx: *Context,
    builder: anytype,
    item: *ast.Expr,
) EmitError!ValueRef {
    return switch (item.*) {
        .implied_do => |implied| blk: {
            var start = try emitAllocateExtentExpr(ctx, builder, implied.start);
            if (start.ty != .i64) start = try expr.coerce(ctx, builder, start, .i64);
            var end = try emitAllocateExtentExpr(ctx, builder, implied.end);
            if (end.ty != .i64) end = try expr.coerce(ctx, builder, end, .i64);
            var diff = try expr.emitSub(ctx, builder, end, start);
            if (implied.step) |step_expr| {
                var step = try emitAllocateExtentExpr(ctx, builder, step_expr);
                if (step.ty != .i64) step = try expr.coerce(ctx, builder, step, .i64);
                diff = try expr.emitBinary(ctx, builder, .div, diff, step);
            }
            var extent = try expr.emitAdd(ctx, builder, diff, constI64(ctx, 1));
            if (implied.items.len != 1) {
                extent = try expr.emitMul(ctx, builder, extent, constI64(ctx, @intCast(implied.items.len)));
            }
            break :blk extent;
        },
        else => constI64(ctx, 1),
    };
}

fn emitAllocateDimSpec(ctx: *Context, builder: anytype, dim: *ast.Expr) EmitError!AllocateDimSpec {
    switch (dim.*) {
        .dim_range => |range| {
            if (range.stride != null) return error.UnsupportedAllocateSyntax;
            var lower = if (range.lower) |lower_expr|
                try emitAllocateExtentExpr(ctx, builder, lower_expr)
            else
                constI64(ctx, 1);
            var upper = try emitAllocateExtentExpr(ctx, builder, range.upper);
            if (lower.ty != .i64) lower = try expr.coerce(ctx, builder, lower, .i64);
            if (upper.ty != .i64) upper = try expr.coerce(ctx, builder, upper, .i64);
            const diff = try expr.emitSub(ctx, builder, upper, lower);
            const extent = try expr.emitAdd(ctx, builder, diff, constI64(ctx, 1));
            return .{ .lower = lower, .extent = extent };
        },
        else => {
            var extent = try emitAllocateExtentExpr(ctx, builder, dim);
            if (extent.ty != .i64) extent = try expr.coerce(ctx, builder, extent, .i64);
            return .{ .lower = constI64(ctx, 1), .extent = extent };
        },
    }
}

fn emitAllocateExtentExpr(ctx: *Context, builder: anytype, expr_node: *ast.Expr) EmitError!ValueRef {
    var value = try expr.emitExpr(ctx, builder, expr_node);
    if (value.ty != .i64) {
        value = try expr.coerce(ctx, builder, value, .i64);
    }
    return value;
}

fn elementByteSize(ctx: *Context, sym: ast.sema.Symbol) EmitError!usize {
    return switch (sym.loweredKind()) {
        .integer => 4,
        .real => 4,
        .double_precision => 8,
        .complex => 8,
        .complex_double => 16,
        .logical => 4,
        .character => try common.requireConstantCharacterLen(sym),
        .derived => blk: {
            const type_name = sym.type_spec.derived_type_name orelse break :blk @sizeOf(usize);
            const layout = ctx.findDerivedTypeLayout(type_name) orelse break :blk @sizeOf(usize);
            break :blk layout.size;
        },
    };
}

pub fn emitAllocateElementSize(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
) EmitError!ValueRef {
    if (!sym.isCharacter()) {
        return constI64(ctx, @intCast(try elementByteSize(ctx, sym)));
    }

    if (type_spec) |spec| {
        if (spec.type_kind != .character) return error.UnsupportedAllocateSyntax;
        return emitAllocateCharacterLenI64(ctx, builder, spec, sym);
    }

    if (try emitAllocateCharacterLenFromOptions(ctx, builder, options)) |len| return len;

    return try expr_dispatch.emitCharacterSymbolLenValueI64(ctx, builder, sym.name, sym);
}

pub fn emitAllocateLayoutElementSize(
    ctx: *Context,
    builder: anytype,
    component: context.DerivedComponentLayout,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
) EmitError!ValueRef {
    if (component.type_spec.lowered_kind != .character) {
        return constI64(ctx, @intCast(component.elem_size));
    }
    if (type_spec) |spec| {
        if (spec.type_kind != .character) return error.UnsupportedAllocateSyntax;
        return emitAllocateCharacterLenI64(ctx, builder, spec, undefined);
    }
    if (component.type_spec.char_len) |char_len| {
        return constI64(ctx, @intCast(char_len));
    }
    if (try emitAllocateCharacterLenFromOptions(ctx, builder, options)) |len| return len;
    return error.NonConstantCharacterLength;
}

fn emitAllocateCharacterLenFromOptions(
    ctx: *Context,
    builder: anytype,
    options: []const ast.AllocationOption,
) EmitError!?ValueRef {
    for (options) |option| {
        switch (option.kind) {
            .source, .mold => {
                var len = (try expr_dispatch.emitCharacterLenValue(ctx, builder, option.value)) orelse continue;
                if (len.ty != .i64) len = try expr.coerce(ctx, builder, len, .i64);
                return len;
            },
            else => {},
        }
    }
    return null;
}

fn emitAllocateCharacterLenI64(
    ctx: *Context,
    builder: anytype,
    spec: ast.AllocateTypeSpec,
    sym: ast.sema.Symbol,
) EmitError!ValueRef {
    _ = sym;
    if (spec.char_len_deferred) return error.UnsupportedAllocateSyntax;
    if (spec.char_len) |char_len_expr| {
        var len_val = try expr.emitExpr(ctx, builder, char_len_expr);
        if (len_val.ty != .i64) len_val = try expr.coerce(ctx, builder, len_val, .i64);
        return len_val;
    }
    return constI64(ctx, 1);
}

fn updateAllocatedCharacterLen(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
) EmitError!void {
    if (!sym.isCharacter()) return;
    if (sym.effectiveCharLenKind() != .deferred) return;

    var len_i64 = if (type_spec) |spec|
        try emitAllocateCharacterLenI64(ctx, builder, spec, sym)
    else if (try emitAllocateCharacterLenFromOptions(ctx, builder, options)) |len|
        len
    else
        try expr_dispatch.emitCharacterSymbolLenValueI64(ctx, builder, sym.name, sym);
    if (len_i64.ty != .i32) {
        len_i64 = try expr.coerce(ctx, builder, len_i64, .i32);
    }
    try ctx.char_arg_lens.put(sym.name, len_i64);
}

fn updateAllocatedComponentCharacterLen(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
    type_spec: ?ast.AllocateTypeSpec,
    options: []const ast.AllocationOption,
) EmitError!void {
    if (component.type_spec.lowered_kind != .character) return;
    if (component.type_spec.char_len != null) return;
    if (!(component.allocatable or component.pointer)) return;

    const len_slot = try expr_memory.emitComponentCharacterLenPtr(ctx, builder, comp);
    var len_i64 = if (type_spec) |spec|
        try emitAllocateCharacterLenI64(ctx, builder, spec, undefined)
    else if (try emitAllocateCharacterLenFromOptions(ctx, builder, options)) |len|
        len
    else
        constI64(ctx, 0);
    if (len_i64.ty != .i64) len_i64 = try expr.coerce(ctx, builder, len_i64, .i64);
    try builder.store(len_i64, len_slot);
}

fn clearComponentCharacterLen(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
) EmitError!void {
    if (component.type_spec.lowered_kind != .character) return;
    if (component.type_spec.char_len != null) return;
    if (!(component.allocatable or component.pointer)) return;
    const len_slot = try expr_memory.emitComponentCharacterLenPtr(ctx, builder, comp);
    try builder.store(constI64(ctx, 0), len_slot);
}

pub fn constI64(ctx: *Context, value: i64) ValueRef {
    return .{ .name = ctx.intLiteral(value) catch unreachable, .ty = .i64, .is_ptr = false };
}

fn intLiteralValue(expr_node: *ast.Expr) ?i64 {
    return switch (expr_node.*) {
        .literal => |lit| if (lit.kind == .integer) std.fmt.parseInt(i64, lit.text, 10) catch null else null,
        .unary => |un| {
            const value = intLiteralValue(un.expr) orelse return null;
            return switch (un.op) {
                .plus => value,
                .minus => -value,
                else => null,
            };
        },
        .binary => |bin| {
            const left = intLiteralValue(bin.left) orelse return null;
            const right = intLiteralValue(bin.right) orelse return null;
            return switch (bin.op) {
                .add => left + right,
                .sub => left - right,
                .mul => left * right,
                .div => if (right == 0) null else @divTrunc(left, right),
                .power => if (right < 0) null else powInt(left, right),
                else => null,
            };
        },
        else => null,
    };
}

fn powInt(base: i64, exp: i64) i64 {
    if (exp <= 0) return 1;
    var result: i64 = 1;
    var i: i64 = 0;
    while (i < exp) : (i += 1) {
        result *= base;
    }
    return result;
}

fn literalBytes(allocator: std.mem.Allocator, lit: ast.Literal) ![]const u8 {
    return switch (lit.kind) {
        .string => utils.decodeStringLiteral(allocator, lit.text),
        .hollerith => utils.hollerithBytes(lit.text) orelse return error.UnsupportedLiteral,
        else => return error.UnsupportedLiteral,
    };
}
