const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const diagnostics = @import("diagnostics.zig");

pub fn rejectProcedurePointerComponent(self: *context.Context, expr_node: *ast.Expr) anyerror!void {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return;
    if (spec.lowered_kind != .derived) return;
    const derived_name = spec.derived_type_name orelse return;
    const derived = resolve_symbols.lookupDerivedType(self, derived_name) orelse return;
    for (derived.components) |component| {
        if (!component.pointer) continue;
        const message = if (component.procedure)
            "cannot have procedure pointer components"
        else
            "Data transfer element at (1) cannot have pointer components";
        return diagnostics.emitExprConstraint(self, expr_node, message);
    }
}

pub fn rejectAllocatableComponent(self: *context.Context, expr_node: *ast.Expr) anyerror!void {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return;
    if (spec.lowered_kind != .derived) return;
    const derived_name = spec.derived_type_name orelse return;
    const derived = resolve_symbols.lookupDerivedType(self, derived_name) orelse return;
    for (derived.components) |component| {
        if (!component.allocatable) continue;
        return diagnostics.emitExprConstraint(self, expr_node, "cannot have ALLOCATABLE components");
    }
}

pub fn rejectPolymorphic(self: *context.Context, expr_node: *ast.Expr) anyerror!void {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return;
    if (spec.lowered_kind != .derived or !spec.polymorphic) return;
    return diagnostics.emitExprConstraint(self, expr_node, "Data transfer element at .1. cannot be polymorphic");
}

pub fn rejectInaccessiblePrivateComponent(self: *context.Context, expr_node: *ast.Expr) anyerror!void {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return;
    if (spec.lowered_kind != .derived) return;
    const derived_name = spec.derived_type_name orelse return;
    var visited = std.StringHashMap(void).init(self.arena);
    if (!hasInaccessiblePrivateComponent(self, derived_name, &visited)) return;
    return diagnostics.emitExprConstraint(self, expr_node, "derived type has PRIVATE components");
}

fn hasInaccessiblePrivateComponent(
    self: *context.Context,
    type_name: []const u8,
    visited: *std.StringHashMap(void),
) bool {
    if (visited.contains(type_name)) return false;
    visited.put(type_name, {}) catch return false;
    const derived = resolve_symbols.lookupDerivedType(self, type_name) orelse return false;
    const use_associated = resolve_symbols.derivedTypeIsUseAssociated(self, type_name);
    if (derived.parent_name) |parent_name| {
        const parent = resolve_symbols.lookupDerivedType(self, parent_name);
        if (use_associated and parent != null and parent.?.private) return true;
        if (hasInaccessiblePrivateComponent(self, parent_name, visited)) return true;
    }
    for (derived.components) |component| {
        if (use_associated and component.private) return true;
        if (component.type_spec.lowered_kind != .derived) continue;
        const component_type = component.type_spec.derived_type_name orelse continue;
        if (hasInaccessiblePrivateComponent(self, component_type, visited)) return true;
    }
    return false;
}
