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
