const std = @import("std");
const context = @import("../../codegen/context/mod.zig");
const utils = @import("../../codegen/utils.zig");
const expression = @import("../../codegen/expression/mod.zig");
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
        if (sym.loweredKind() != .derived) continue;
        const type_name = sym.type_spec.derived_type_name orelse continue;
        const layout = ctx.findDerivedTypeLayout(type_name) orelse continue;
        if (!dummyIsIntentOut(ctx.unit, arg)) continue;
        const arg_ptr = ctx.locals.get(arg) orelse continue;
        if (!sym.is_allocatable and !sym.is_pointer and layout.final_subroutines.len != 0) {
            try emitFinalizeObject(ctx, builder, arg_ptr, type_name);
        }
        if (sym.is_allocatable or sym.is_pointer) continue;
        // A scalar derived dummy can alias a sibling INTENT(IN) actual (or the
        // parenthesized RHS of a defined assignment) that the caller has not
        // copied yet. Leave its default initializer to the assignment path so
        // that resetting it here cannot destroy the other actual's value.
        if (sym.dims.len == 0 and hasDerivedCoargument(ctx, arg)) continue;
        // INTENT(OUT) derived dummies are default-initialized on entry. An
        // absent OPTIONAL actual arrives as a null placeholder; keep that
        // branch inert rather than dereferencing it.
        const init_label = try ctx.nextLabel("intent_out_default_init");
        const after_label = try ctx.nextLabel("intent_out_default_after");
        const present_name = try ctx.nextTemp();
        try builder.compare(present_name, "icmp", "ne", .ptr, arg_ptr, .{ .name = "null", .ty = .ptr, .is_ptr = false });
        try builder.brCond(.{ .name = present_name, .ty = .i1, .is_ptr = false }, init_label, after_label);
        try builder.label(init_label);
        if (sym.dims.len == 0) {
            try expression.emitDefaultComponentInitializers(ctx, builder, arg_ptr, type_name);
        } else {
            var count = try ctx.constI64(1);
            for (sym.dims, 0..) |_, dim_idx| {
                var extent = try expression.emitSymbolDimExtent(ctx, builder, sym, dim_idx);
                if (extent.ty != .i64) extent = try expression.coerce(ctx, builder, extent, .i64);
                count = try expression.emitMul(ctx, builder, count, extent);
            }
            try expression.emitDefaultComponentInitializersForArray(ctx, builder, arg_ptr, count, @intCast(layout.size), type_name);
        }
        try builder.br(after_label);
        try builder.label(after_label);
    }
}

fn hasDerivedCoargument(ctx: *Context, name: []const u8) bool {
    for (ctx.unit.args) |other| {
        if (std.ascii.eqlIgnoreCase(other, name)) continue;
        const sym = ctx.findSymbol(other) orelse continue;
        if (sym.loweredKind() == .derived) return true;
    }
    return false;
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
