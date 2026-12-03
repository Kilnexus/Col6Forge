//! Declaration type-spec resolution used by the declaration application step.
//!
//! Split out of `resolve_decls.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const common_diag = @import("../../common/diagnostic.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const constants = @import("resolve_const.zig");
const type_kind_selector = @import("../type_kind_selector.zig");
const kind_selector_validation = @import("kind_selector_validation.zig");
const spec_helpers = @import("resolve_specs/helpers.zig");
const procedure_interfaces = @import("check_statements/procedure_interfaces.zig");
const declaration_history = @import("resolve_decls_declaration_history.zig");

pub fn resolvedDeclTypeSpec(
    self: *context.Context,
    base_type_kind: ast.TypeKind,
    derived_type_name: ?[]const u8,
    kind_selector: ?*ast.Expr,
    polymorphic: bool,
    assumed_type: bool,
) !symbols.TypeSpec {
    if (base_type_kind == .derived) {
        const name = derived_type_name orelse {
            if (polymorphic) return symbols.TypeSpec.fromKind(.derived).withPolymorphic(true);
            if (assumed_type) return symbols.TypeSpec.fromKind(.derived).withAssumedType(true);
            return error.UnexpectedTypeDecl;
        };
        if (!symbols_mod.hasDerivedType(self, name)) {
            const current_source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnostic(
                if (current_source.line == 0) 1 else current_source.line,
                if (current_source.column == 0) 1 else current_source.column,
                catalog.semantic.unexpected_type_decl.code,
                "is being used before it is defined",
                current_source.text,
            );
            return error.UnexpectedTypeDecl;
        }
        if (!symbols_mod.derivedTypeAccessibleFromCurrentUnit(self, name)) {
            const current_source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnostic(
                if (current_source.line == 0) 1 else current_source.line,
                if (current_source.column == 0) 1 else current_source.column,
                catalog.semantic.unexpected_type_decl.code,
                "is not accessible",
                current_source.text,
            );
            return error.UnexpectedTypeDecl;
        }
        return symbols.TypeSpec.fromDerived(name);
    }
    if (kind_selector == null) return symbols.TypeSpec.fromResolvedKind(base_type_kind, base_type_kind, null);
    try kind_selector_validation.requireNamedConstant(self, kind_selector.?);
    try kind_selector_validation.requireIntegerIntrinsicResult(self, kind_selector.?);
    const selector_value = try constants.evalConst(self, kind_selector.?);
    try kind_selector_validation.requireIntegerValue(self, selector_value);
    if (selector_value) |value| {
        if (value == .integer and !spec_helpers.legacyKindSupported(base_type_kind, value.integer)) {
            const current_source = self.current_decl_source orelse ast.DeclSource{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Kind {d} not supported at (1) for {s}",
                .{ value.integer, spec_helpers.typeKindName(base_type_kind) },
            ) catch "not supported at (1)";
            self.setDiagnostic(
                if (current_source.line == 0) 1 else current_source.line,
                if (current_source.column == 0) 1 else current_source.column,
                catalog.semantic.unexpected_type_decl.code,
                message,
                current_source.text,
            );
            return error.UnexpectedTypeDecl;
        }
    }
    if (selector_value == null) switch (kind_selector.?.*) {
        .call_or_subscript => |call| {
            if (!symbols_mod.isIntrinsicName(call.name)) {
                const current_source = self.current_decl_source orelse ast.DeclSource{};
                if (findDerivedTypeDefSourceForName(self, call.name)) |def_source| {
                    self.setDiagnostic(
                        if (current_source.line == 0) 1 else current_source.line,
                        if (current_source.column == 0) 1 else current_source.column,
                        catalog.semantic.unexpected_type_decl.code,
                        "empty type specification in kind selector",
                        current_source.text,
                    );
                    self.setDiagnostic(
                        if (def_source.line == 0) 1 else def_source.line,
                        if (def_source.column == 0) 1 else def_source.column,
                        catalog.semantic.unexpected_type_decl.code,
                        "derived type does not have a component in the type specification",
                        def_source.text,
                    );
                    return error.UnexpectedTypeDecl;
                }
                if (procedure_interfaces.findVisibleProcedureSource(self, call.name)) |proc_source| {
                    const related = [_]common_diag.DiagnosticSpan{
                        declaration_history.declSourceToSecondarySpan(proc_source, "visible procedure selected here"),
                    };
                    self.setDiagnosticStructured(
                        if (current_source.line == 0) 1 else current_source.line,
                        if (current_source.column == 0) 1 else current_source.column,
                        catalog.semantic.unexpected_type_decl.code,
                        "must be an intrinsic",
                        current_source.text,
                        "invalid kind selector here",
                        &.{.{ .text = "Type kind selectors that look like procedure references must resolve to intrinsic kind selector procedures." }},
                        &.{.{ .text = "Use an intrinsic kind selector or replace this procedure reference with a constant kind value." }},
                        related[0..],
                    );
                } else {
                    self.setDiagnosticDetailed(
                        if (current_source.line == 0) 1 else current_source.line,
                        if (current_source.column == 0) 1 else current_source.column,
                        catalog.semantic.unexpected_type_decl.code,
                        "must be an intrinsic",
                        current_source.text,
                        &.{.{ .text = "Type kind selectors that look like procedure references must resolve to intrinsic kind selector procedures." }},
                        &.{.{ .text = "Use an intrinsic kind selector or replace this procedure reference with a constant kind value." }},
                    );
                }
                return error.UnexpectedTypeDecl;
            }
        },
        else => {},
    };
    const resolved_spec = type_kind_selector.resolveSpecWithConst(base_type_kind, kind_selector, selector_value);
    try validateResolvedTypeKindSelector(self, base_type_kind, resolved_spec);
    return resolved_spec;
}

fn validateResolvedTypeKindSelector(
    self: *context.Context,
    base_type_kind: ast.TypeKind,
    resolved_spec: symbols.TypeSpec,
) !void {
    if (base_type_kind != .character) return;
    const kind_value = resolved_spec.kind_value orelse return;
    if (kind_value == 1 or kind_value == 4) return;
    const current_source = self.current_decl_source orelse ast.DeclSource{};
    const message = std.fmt.allocPrint(
        self.arena,
        "Kind {d} is not supported for CHARACTER",
        .{kind_value},
    ) catch "is not supported for CHARACTER";
    self.setDiagnostic(
        if (current_source.line == 0) 1 else current_source.line,
        if (current_source.column == 0) 1 else current_source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        current_source.text,
    );
    return error.UnexpectedTypeDecl;
}

fn findDerivedTypeDefSourceForName(self: *context.Context, name: []const u8) ?ast.DeclSource {
    for (self.unit.decls, 0..) |decl, idx| {
        if (decl != .derived_type_def) continue;
        if (!std.ascii.eqlIgnoreCase(decl.derived_type_def.name, name)) continue;
        if (idx < self.unit.decl_sources.len) return self.unit.decl_sources[idx];
        return ast.DeclSource{};
    }
    return null;
}
