const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const catalog = @import("../../../../common/error_catalog.zig");
const symbols = @import("../../../symbol/mod.zig");
const context = @import("../../context.zig");
const symbols_mod = @import("../../resolve_symbols.zig");
const bound_helpers = @import("bound_helpers.zig");

const ResolveError = anyerror;
const emitInvalidSubscriptDiagnostic = bound_helpers.emitInvalidSubscriptDiagnostic;

pub const PseudoComponentRankMode = enum {
    preserve_base,
    scalar,
};

pub const PseudoComponentInfo = struct {
    result_spec: symbols.TypeSpec,
    rank_mode: PseudoComponentRankMode,
};

pub fn pseudoComponentInfo(base_spec: symbols.TypeSpec, name: []const u8) ?PseudoComponentInfo {
    if (std.ascii.eqlIgnoreCase(name, "re") or std.ascii.eqlIgnoreCase(name, "im")) {
        return switch (base_spec.lowered_kind) {
            .complex => .{
                .result_spec = symbols.TypeSpec.fromResolvedKind(.real, .real, base_spec.kind_value),
                .rank_mode = .preserve_base,
            },
            .complex_double => .{
                .result_spec = symbols.TypeSpec.fromResolvedKind(.real, .double_precision, complexToRealKindValue(base_spec.kind_value)),
                .rank_mode = .preserve_base,
            },
            else => null,
        };
    }
    if (std.ascii.eqlIgnoreCase(name, "len")) {
        if (base_spec.lowered_kind != .character) return null;
        return .{
            .result_spec = symbols.TypeSpec.fromResolvedKind(.integer, .integer, null),
            .rank_mode = .scalar,
        };
    }
    if (std.ascii.eqlIgnoreCase(name, "kind")) {
        if (base_spec.lowered_kind == .derived) return null;
        return .{
            .result_spec = symbols.TypeSpec.fromResolvedKind(.integer, .integer, null),
            .rank_mode = .scalar,
        };
    }
    return null;
}

fn complexToRealKindValue(kind_value: ?i64) ?i64 {
    const value = kind_value orelse return null;
    if (value >= 16) return @divTrunc(value, 2);
    return value;
}

pub fn derivedTypeNameForExprFallback(self: *context.Context, expr_node: *ast.Expr) ?[]const u8 {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk null;
            const sym = self.symbols.items[idx];
            if (sym.type_spec.lowered_kind != .derived) break :blk null;
            break :blk sym.type_spec.derived_type_name;
        },
        .call_or_subscript => |call| blk: {
            const idx = symbols_mod.findSymbolIndex(self, call.name) orelse break :blk null;
            const sym = self.symbols.items[idx];
            if (sym.type_spec.lowered_kind != .derived) break :blk null;
            break :blk sym.type_spec.derived_type_name;
        },
        .component => |comp| blk: {
            const base_name = derivedTypeNameForExprFallback(self, comp.base) orelse break :blk null;
            const component = symbols_mod.lookupDerivedComponent(self, base_name, comp.name) orelse break :blk null;
            if (component.type_spec.lowered_kind != .derived) break :blk null;
            break :blk component.type_spec.derived_type_name;
        },
        else => null,
    };
}

pub fn ensureResolvedDerivedTypeForComponentBase(
    self: *context.Context,
    derived_name: []const u8,
    expr_node: *ast.Expr,
) ResolveError!void {
    if (symbols_mod.hasDerivedType(self, derived_name)) return;
    const source = self.sourceForExpr(expr_node) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        "is being used before it is defined",
        source.text,
    );
    self.setCurrentSource(source);
    return error.UnexpectedTypeDecl;
}

pub fn invalidPolymorphicParameterComponentBase(self: *context.Context, expr_node: *ast.Expr) bool {
    const name = switch (expr_node.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    return sym.kind == .parameter and sym.type_spec.lowered_kind == .derived and sym.type_spec.polymorphic;
}

pub fn isCharacterComponentSubstringRef(
    component: context.Context.DerivedTypeInfo.ComponentInfo,
    comp: ast.ComponentExpr,
) bool {
    if (component.procedure) return false;
    if (component.type_spec.lowered_kind != .character) return false;
    if (!comp.has_parens) return false;
    if (comp.args.len != component.dims.len + 1) return false;
    return comp.args[comp.args.len - 1].* == .dim_range;
}

pub fn validateCharacterComponentSubstringArgs(
    self: *context.Context,
    expr_node: *ast.Expr,
    component_dims: []*ast.Expr,
    args: []*ast.Expr,
    comptime deps: anytype,
) ResolveError!void {
    if (args.len != component_dims.len + 1) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_count.code, "Subscript count mismatch");
    if (component_dims.len != 0) {
        try validateComponentArgs(self, expr_node, component_dims, args[0..component_dims.len], deps);
    }
    const range = switch (args[args.len - 1].*) {
        .dim_range => |range| range,
        else => return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_target.code, "object is not subscriptable in this context"),
    };
    if (range.lower) |lower| {
        const lower_ty = try deps.resolvedExprType(self, lower);
        if (lower_ty != .integer) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_type.code, "Subscript must be INTEGER");
    }
    if (!(range.upper.* == .literal and range.upper.literal.kind == .assumed_size)) {
        const upper_ty = try deps.resolvedExprType(self, range.upper);
        if (upper_ty != .integer) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_type.code, "Subscript must be INTEGER");
    }
    if (range.stride != null) {
        return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_target.code, "object is not subscriptable in this context");
    }
}

pub fn validateComponentArgs(
    self: *context.Context,
    expr_node: *ast.Expr,
    dims: []*ast.Expr,
    args: []*ast.Expr,
    comptime deps: anytype,
) ResolveError!void {
    if (dims.len == 0) {
        if (args.len != 0) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_target.code, "object is not subscriptable in this context");
        return;
    }
    if (args.len == 0) return;
    if (args.len != dims.len) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_count.code, "Subscript count mismatch");
    for (args) |arg| {
        switch (arg.*) {
            .dim_range => |range| {
                if (range.lower) |lower| {
                    const lower_ty = try deps.resolvedExprType(self, lower);
                    if (lower_ty != .integer) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_type.code, "Subscript must be INTEGER");
                }
                if (!(range.upper.* == .literal and range.upper.literal.kind == .assumed_size)) {
                    const upper_ty = try deps.resolvedExprType(self, range.upper);
                    if (upper_ty != .integer) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_type.code, "Subscript must be INTEGER");
                }
                if (range.stride) |stride| {
                    const stride_ty = try deps.resolvedExprType(self, stride);
                    if (stride_ty != .integer) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_type.code, "Subscript must be INTEGER");
                }
            },
            else => {
                const arg_ty = try deps.resolvedExprType(self, arg);
                if (arg_ty != .integer) return emitInvalidSubscriptDiagnostic(self, expr_node, catalog.semantic.invalid_subscript_type.code, "Subscript must be INTEGER");
            },
        }
    }
}
