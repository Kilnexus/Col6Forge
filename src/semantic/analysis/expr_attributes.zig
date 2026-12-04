const ast = @import("../../ast/nodes.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const resolve_expr = @import("resolve_expr.zig");
const resolve_symbols = @import("resolve_symbols.zig");

pub fn isAllocatableEntity(self: *context.Context, expr: *ast.Expr) bool {
    return exprHasComponentBackedAttribute(self, expr, .allocatable);
}

pub fn isPointerEntity(self: *context.Context, expr: *ast.Expr) bool {
    if (expr.* == .call_or_subscript) {
        return callOrSubscriptIsPointer(self, expr);
    }
    return exprHasComponentBackedAttribute(self, expr, .pointer);
}

/// A function reference whose result has the POINTER attribute is itself a
/// pointer (`associated(f())`); a subscript of a pointer variable or an array
/// is a pointer when the named object is. Only an actual CALL may be a pointer
/// reference: `p(i)` of a pointer array is a designator, not a pointer.
fn callOrSubscriptIsPointer(self: *context.Context, expr: *ast.Expr) bool {
    const call = expr.call_or_subscript;
    const idx = resolve_symbols.findSymbolIndex(self, call.name);
    const kind = self.ref_kind_index.get(@intFromPtr(expr)) orelse blk: {
        const symbol_idx = idx orelse return false;
        const sym = self.symbols.items[symbol_idx];
        break :blk if (sym.dims.len > 0) symbols.ResolvedRefKind.subscript else symbols.ResolvedRefKind.call;
    };
    if (kind != .call) {
        const symbol_idx = idx orelse return false;
        return self.symbols.items[symbol_idx].is_pointer;
    }
    if (idx) |symbol_idx| {
        if (self.symbols.items[symbol_idx].is_pointer) return true;
    }
    if (resolve_symbols.lookupKnownProcedureSig(self, call.name)) |sig| return sig.is_pointer;
    return false;
}

pub fn isCAddressableDataTarget(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_target or sym.is_pointer;
        },
        .call_or_subscript => |call| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.kind == .variable and call.args.len != 0 and (sym.is_target or sym.is_pointer);
        },
        .component => |comp| blk: {
            const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch break :blk false;
            if (base_spec.lowered_kind != .derived) break :blk false;
            const derived_name = base_spec.derived_type_name orelse break :blk false;
            const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse break :blk false;
            if (component.procedure) break :blk false;
            if (component.pointer) break :blk true;
            break :blk isCAddressableDataTarget(self, comp.base);
        },
        .substring => |sub| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, sub.name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_target or sym.is_pointer;
        },
        else => false,
    };
}

const Attribute = enum {
    allocatable,
    pointer,
};

fn exprHasComponentBackedAttribute(self: *context.Context, expr: *ast.Expr, attr: Attribute) bool {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk switch (attr) {
                .allocatable => sym.is_allocatable,
                .pointer => sym.is_pointer,
            };
        },
        .component => |comp| blk: {
            if (comp.has_parens) break :blk false;
            const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch break :blk false;
            if (base_spec.lowered_kind != .derived) break :blk false;
            const derived_name = base_spec.derived_type_name orelse break :blk false;
            const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse break :blk false;
            break :blk switch (attr) {
                .allocatable => component.allocatable,
                .pointer => component.pointer,
            };
        },
        else => false,
    };
}
