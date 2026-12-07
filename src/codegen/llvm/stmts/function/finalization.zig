const std = @import("std");
const context = @import("../../codegen/context/mod.zig");
const utils = @import("../../codegen/utils.zig");
const ast = @import("../../../input.zig");
const ir = @import("../../../ir.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

/// Call every FINAL subroutine reachable from `type_name`'s definition with the
/// object at `object_ptr`. Ancestor finalizers run too, as F2018 7.5.6.3
/// requires for the non-finalizable-to-finalizable chain.
pub fn emitFinalizeObject(
    ctx: *Context,
    builder: anytype,
    object_ptr: ValueRef,
    type_name: []const u8,
) EmitError!void {
    var current: ?[]const u8 = type_name;
    while (current) |name| {
        const layout = ctx.findDerivedTypeLayout(name) orelse return;
        for (layout.final_subroutines) |final_proc| {
            const ir_name = try finalizerIRName(ctx, final_proc);
            const decl = try ctx.ensureDeclRaw(ir_name, .void, &[_]ir.IRType{.ptr}, false);
            try builder.callTyped(null, .void, decl, &.{object_ptr});
        }
        current = layout.parent_name;
    }
}

/// F2018 8.5.10.2: a finalizable nonallocatable INTENT(OUT) dummy is finalized
/// on entry to the procedure.
pub fn emitIntentOutDummyFinalizations(ctx: *Context, builder: anytype) EmitError!void {
    for (ctx.unit.args) |arg| {
        const sym = ctx.findSymbol(arg) orelse continue;
        if (sym.storage != .dummy) continue;
        if (sym.is_allocatable or sym.is_pointer) continue;
        if (sym.loweredKind() != .derived) continue;
        const type_name = sym.type_spec.derived_type_name orelse continue;
        const layout = ctx.findDerivedTypeLayout(type_name) orelse continue;
        if (layout.final_subroutines.len == 0) continue;
        if (!dummyIsIntentOut(ctx.unit, arg)) continue;
        const arg_ptr = ctx.locals.get(arg) orelse continue;
        try emitFinalizeObject(ctx, builder, arg_ptr, type_name);
    }
}

fn dummyIsIntentOut(unit: ast.ProgramUnit, name: []const u8) bool {
    for (unit.decls) |decl| {
        switch (decl) {
            .intent => |intent_decl| {
                if (intent_decl.kind != .out) continue;
                for (intent_decl.names) |candidate| {
                    if (std.ascii.eqlIgnoreCase(candidate, name)) return true;
                }
            },
            .type_decl => |type_decl| {
                if (type_decl.intent != .out) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

/// Finalizable locals are finalized when their scope ends (F2018 9.7.3.2).
/// Allocatable ones own their storage, so it is released afterwards.
pub fn emitLocalFinalizations(ctx: *Context, builder: anytype) EmitError!void {
    for (ctx.sem.symbols) |sym| {
        if (sym.storage != .local) continue;
        if (sym.is_host_associated or sym.is_external) continue;
        if (sym.is_pointer) continue;
        if (sym.loweredKind() != .derived) continue;
        const type_name = sym.type_spec.derived_type_name orelse continue;
        const layout = ctx.findDerivedTypeLayout(type_name) orelse continue;
        if (layout.final_subroutines.len == 0) continue;
        if (sym.dims.len != 0) continue;
        const slot = ctx.locals.get(sym.name) orelse continue;
        if (sym.is_allocatable) {
            try emitFinalizeAllocatableLocal(ctx, builder, slot, type_name);
        } else {
            try emitFinalizeObject(ctx, builder, slot, type_name);
        }
    }
}

fn emitFinalizeAllocatableLocal(
    ctx: *Context,
    builder: anytype,
    slot: ValueRef,
    type_name: []const u8,
) EmitError!void {
    const data_name = try ctx.nextTemp();
    try builder.load(data_name, .ptr, slot);
    const data_ptr = ValueRef{ .name = data_name, .ty = .ptr, .is_ptr = false };
    const is_set = try ctx.nextTemp();
    try builder.compare(
        is_set,
        "icmp",
        "ne",
        .ptr,
        data_ptr,
        .{ .name = "null", .ty = .ptr, .is_ptr = false },
    );
    const then_label = try ctx.nextLabel("finalize_local_then");
    const done_label = try ctx.nextLabel("finalize_local_exit");
    try builder.brCond(.{ .name = is_set, .ty = .i1, .is_ptr = false }, then_label, done_label);
    try builder.label(then_label);
    try emitFinalizeObject(ctx, builder, data_ptr, type_name);
    try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = false }, slot);
    try builder.br(done_label);
    try builder.label(done_label);
}

fn finalizerIRName(ctx: *Context, final_proc: context.FinalProcedure) ![]const u8 {
    if (final_proc.owner_name) |owner_name| {
        if (final_proc.owner_kind) |owner_kind| {
            return utils.mangleProcedureUnitName(ctx.allocator, .{
                .kind = .subroutine,
                .name = final_proc.name,
                .owner_name = owner_name,
                .owner_kind = owner_kind,
                .args = &.{},
                .ancestor_module_names = ctx.unit.ancestor_module_names,
                .decls = &.{},
                .stmts = &.{},
            });
        }
    }
    return ctx.mangleName(final_proc.name);
}
