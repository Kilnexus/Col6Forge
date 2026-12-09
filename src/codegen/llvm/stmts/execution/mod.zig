const stop_mod = @import("stop.zig");
const std = @import("std");
const ast = @import("../../../input.zig");
const context = @import("../../codegen/context/mod.zig");
const ir = @import("../../../ir.zig");
const alloc_mod = @import("alloc.zig");
const alloc_shape = @import("alloc_shape.zig");
const assignment_mod = @import("assignment/mod.zig");
const calls_mod = @import("calls.zig");
const data_return_mod = @import("data_return.zig");
const expression = @import("../../codegen/expression/mod.zig");
const managed_slots = @import("../../codegen/context/support/managed_slots.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

pub fn emitPause(ctx: *Context, builder: anytype, pause: ast.PauseStmt) EmitError!void {
    return alloc_mod.emitPause(ctx, builder, pause);
}

pub fn emitContinuationDirective(ctx: *Context, builder: anytype, stmt: ast.Stmt) EmitError!bool {
    return alloc_mod.emitContinuationDirective(ctx, builder, stmt);
}

pub fn emitAllocate(ctx: *Context, builder: anytype, allocate: ast.AllocateStmt) EmitError!void {
    return alloc_mod.emitAllocate(ctx, builder, allocate);
}

pub fn emitDeallocate(ctx: *Context, builder: anytype, deallocate: ast.DeallocateStmt) EmitError!void {
    return alloc_mod.emitDeallocate(ctx, builder, deallocate);
}

pub fn emitStop(ctx: *Context, builder: anytype, stop: ast.StopStmt) EmitError!void {
    return stop_mod.emitStop(ctx, builder, stop);
}

pub fn emitAssignment(ctx: *Context, builder: anytype, assign: ast.Assignment) EmitError!void {
    try allocateAssignmentTarget(ctx, builder, assign);
    return assignment_mod.emitAssignment(ctx, builder, assign);
}

/// F2008 7.2.1.3: assigning a value to an allocatable object (re)allocates it
/// with the value's shape whenever it is unallocated or its shape differs. The
/// store path assumes allocated storage of exactly that shape, so the allocation
/// happens here, before the assignment is emitted.
fn allocateAssignmentTarget(ctx: *Context, builder: anytype, assign: ast.Assignment) EmitError!void {
    switch (assign.target.*) {
        .identifier => |name| return allocateNamedAssignmentTarget(ctx, builder, name, assign.value),
        .component => |comp| {
            // A subscripted component designates an element/section, not the
            // allocatable object itself.
            if (comp.has_parens and comp.args.len != 0) return;
            const extents = (try assignmentSourceExtents(ctx, builder, assign.value)) orelse {
                if (valueIsArrayValued(ctx, assign.value)) return;
                return alloc_shape.ensureComponentAllocationForAssignment(ctx, builder, comp, &.{});
            };
            return alloc_shape.ensureComponentAllocationForAssignment(ctx, builder, comp, extents);
        },
        else => return,
    }
}

fn allocateNamedAssignmentTarget(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    value: *ast.Expr,
) EmitError!void {
    const sym = ctx.findSymbol(name) orelse return;
    if (!sym.is_allocatable or sym.isCharacter()) return;
    // An allocatable dummy is not this unit's storage: allocating it here would
    // rebind the dummy without reallocating the actual argument.
    if (sym.storage == .dummy) return;
    if (sym.dims.len == 0) {
        // A scalar allocatable is allocated by its first assignment; there is no
        // shape to compare, so only the unallocated state matters.
        if (valueIsArrayValued(ctx, value)) return;
        return ensureScalarAllocated(ctx, builder, sym, name);
    }
    const extents = (try assignmentSourceExtents(ctx, builder, value)) orelse return;
    if (extents.len != sym.dims.len) return;
    try ensureAllocatableShape(ctx, builder, sym, name, extents);
}

fn valueIsArrayValued(ctx: *Context, value: *ast.Expr) bool {
    return switch (value.*) {
        .array_constructor => true,
        .identifier => |source_name| blk: {
            const source = ctx.findSymbol(source_name) orelse break :blk false;
            break :blk source.dims.len != 0;
        },
        else => false,
    };
}

/// The first assignment to a scalar allocatable allocates one element (F2008
/// 7.2.1.3, where the value's shape is scalar). Unlike the array path there is
/// no shape to compare, so an allocated object is left alone.
fn ensureScalarAllocated(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    name: []const u8,
) EmitError!void {
    const slot = managed_slots.get(ctx, name) orelse return;
    const loaded = try ctx.nextTemp();
    try builder.load(loaded, .ptr, slot);
    const is_null = try ctx.nextTemp();
    try builder.compare(is_null, "icmp", "eq", .ptr, .{ .name = loaded, .ty = .ptr, .is_ptr = false }, .{ .name = "null", .ty = .ptr, .is_ptr = false });

    const allocate_label = try ctx.nextLabel("alloc_scalar_needed");
    const done_label = try ctx.nextLabel("alloc_scalar_done");
    try builder.brCond(.{ .name = is_null, .ty = .i1, .is_ptr = false }, allocate_label, done_label);

    try builder.label(allocate_label);
    try alloc_shape.emitAllocateNamedItemFromExtents(ctx, builder, sym, name, &.{});
    try builder.br(done_label);

    try builder.label(done_label);
    const reloaded = try ctx.nextTemp();
    try builder.load(reloaded, .ptr, slot);
    try ctx.locals.put(name, .{ .name = reloaded, .ty = .ptr, .is_ptr = true });
}

/// Runtime extents of the assignment's right-hand side when they are cheap to
/// obtain: an array variable (descriptor or declaration) or a flat array
/// constructor. Everything else keeps the previous element-wise behaviour,
/// which reports a shape mismatch where it can.
fn assignmentSourceExtents(ctx: *Context, builder: anytype, value: *ast.Expr) EmitError!?[]ValueRef {
    switch (value.*) {
        .array_constructor => |constructor| {
            if (constructor.items.len == 0) return null;
            const extents = try ctx.allocator.alloc(ValueRef, 1);
            extents[0] = try ctx.constI64(@intCast(constructor.items.len));
            return extents;
        },
        .identifier => |source_name| {
            const source = ctx.findSymbol(source_name) orelse return null;
            if (source.dims.len == 0 or source.isCharacter()) return null;
            const extents = try ctx.allocator.alloc(ValueRef, source.dims.len);
            if (ctx.runtimeArrayDescriptor(source_name)) |desc| {
                if (desc.rank != source.dims.len) return null;
                for (desc.extent_slots, 0..) |slot, idx| {
                    const loaded = try ctx.nextTemp();
                    try builder.load(loaded, .i64, slot);
                    extents[idx] = .{ .name = loaded, .ty = .i64, .is_ptr = false };
                }
                return extents;
            }
            for (source.dims, 0..) |_, idx| {
                extents[idx] = try expression.emitSymbolDimExtent(ctx, builder, source, idx);
            }
            return extents;
        },
        else => return null,
    }
}

fn ensureAllocatableShape(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    name: []const u8,
    extents: []const ValueRef,
) EmitError!void {
    const desc = ctx.runtimeArrayDescriptor(name) orelse return;
    if (desc.rank != extents.len) return;
    const slot = managed_slots.get(ctx, name) orelse return;

    // A conditional allocation may not publish its SSA result to `ctx.locals`
    // (that value only exists on the allocated path); the data pointer is
    // reloaded from the managed slot after the merge instead.
    var mismatch: ?ValueRef = null;
    {
        const loaded = try ctx.nextTemp();
        try builder.load(loaded, .ptr, slot);
        const is_null = try ctx.nextTemp();
        try builder.compare(is_null, "icmp", "eq", .ptr, .{ .name = loaded, .ty = .ptr, .is_ptr = false }, .{ .name = "null", .ty = .ptr, .is_ptr = false });
        mismatch = .{ .name = is_null, .ty = .i1, .is_ptr = false };
    }
    for (desc.extent_slots, extents) |extent_slot, extent| {
        const current = try ctx.nextTemp();
        try builder.load(current, .i64, extent_slot);
        const differ = try ctx.nextTemp();
        try builder.compare(differ, "icmp", "ne", .i64, .{ .name = current, .ty = .i64, .is_ptr = false }, extent);
        const combined = try ctx.nextTemp();
        try builder.binary(combined, "or", .i1, mismatch.?, .{ .name = differ, .ty = .i1, .is_ptr = false });
        mismatch = .{ .name = combined, .ty = .i1, .is_ptr = false };
    }

    const allocate_label = try ctx.nextLabel("alloc_assign_needed");
    const done_label = try ctx.nextLabel("alloc_assign_done");
    try builder.brCond(mismatch.?, allocate_label, done_label);

    try builder.label(allocate_label);
    try alloc_shape.emitAllocateNamedItemFromExtents(ctx, builder, sym, name, extents);
    try builder.br(done_label);

    try builder.label(done_label);
    const reloaded = try ctx.nextTemp();
    try builder.load(reloaded, .ptr, slot);
    try ctx.locals.put(name, .{ .name = reloaded, .ty = .ptr, .is_ptr = true });
}

pub fn flattenArrayValuedExprItems(ctx: *Context, expr_node: *ast.Expr) EmitError!?[]const *ast.Expr {
    return assignment_mod.flattenArrayValuedExprItems(ctx, expr_node);
}

pub fn emitPointerAssignment(ctx: *Context, builder: anytype, assign: ast.PointerAssignment) EmitError!void {
    return assignment_mod.emitPointerAssignment(ctx, builder, assign);
}

pub fn emitNullify(ctx: *Context, builder: anytype, stmt: ast.NullifyStmt) EmitError!void {
    return assignment_mod.emitNullify(ctx, builder, stmt);
}

pub fn emitAssignLabel(ctx: *Context, builder: anytype, assign: ast.AssignLabelStmt) EmitError!void {
    return assignment_mod.emitAssignLabel(ctx, builder, assign);
}

pub fn emitCall(ctx: *Context, builder: anytype, call: ast.CallStmt) EmitError!void {
    return calls_mod.emitCall(ctx, builder, call);
}

pub fn emitCallValue(ctx: *Context, builder: anytype, call: ast.CallStmt, ret_ty: ir.IRType) EmitError!ValueRef {
    return calls_mod.emitCallValue(ctx, builder, call, ret_ty);
}

pub fn emitCallWithAlternateReturns(
    ctx: *Context,
    builder: anytype,
    call: ast.CallStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!void {
    return calls_mod.emitCallWithAlternateReturns(ctx, builder, call, next_block, local_label_map);
}

pub fn callHasAltReturns(call: ast.CallStmt) bool {
    return calls_mod.callHasAltReturns(call);
}

pub fn collectCallExprArgs(allocator: std.mem.Allocator, call: ast.CallStmt) EmitError![]*ast.Expr {
    return calls_mod.collectCallExprArgs(allocator, call);
}

pub fn emitData(ctx: *Context, builder: anytype, data: ast.DataStmt) EmitError!void {
    return data_return_mod.emitData(ctx, builder, data);
}

pub fn emitReturnStmt(ctx: *Context, builder: anytype, ret: ast.ReturnStmt) EmitError!void {
    return data_return_mod.emitReturnStmt(ctx, builder, ret);
}

pub fn emitDefaultReturn(ctx: *Context, builder: anytype) EmitError!void {
    return data_return_mod.emitDefaultReturn(ctx, builder);
}

pub fn unitHasAltReturn(unit: ast.ProgramUnit) bool {
    return data_return_mod.unitHasAltReturn(unit);
}
