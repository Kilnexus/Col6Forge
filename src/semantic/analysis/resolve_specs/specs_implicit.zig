//! IMPLICIT statement application for `resolve_specs`.
//!
//! Split out of `resolve_specs/mod.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const constants = @import("../resolve_const.zig");
const helpers = @import("helpers.zig");
const decl_scan = @import("../decl_scan.zig");

const resolvedDeclTypeSpec = helpers.resolvedDeclTypeSpec;
const ensureImplicitRuleNoOverlap = helpers.ensureImplicitRuleNoOverlap;
const setAttributeConflictDiagnostic = helpers.setAttributeConflictDiagnostic;
const applyImplicitRuleToExistingSymbols = helpers.applyImplicitRuleToExistingSymbols;

pub fn applyImplicitSpec(self: *context.Context, imp: ast.ImplicitDecl) !void {
    if (decl_scan.currentImplicitNoneIsDuplicate(self)) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            "Duplicate IMPLICIT NONE statement",
            source.text,
        );
        return error.DuplicateDeclaration;
    }
    if (decl_scan.currentImplicitNoneTypeFollowsMapping(self)) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            "IMPLICIT NONE (type) statement at (1) following an IMPLICIT statement",
            source.text,
        );
        return error.DuplicateDeclaration;
    }
    if (decl_scan.currentImplicitMappingFollowsImplicitNoneType(self)) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            "IMPLICIT statement at (1) following an IMPLICIT NONE (type) statement",
            source.text,
        );
        return error.DuplicateDeclaration;
    }
    if (decl_scan.currentImplicitNoneExternalIsDuplicate(self)) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            "Duplicate IMPLICIT NONE statement",
            source.text,
        );
        return error.DuplicateDeclaration;
    }
    for (imp.rules) |rule| {
        const resolved_rule_type = try resolvedDeclTypeSpec(
            self,
            rule.type_kind,
            rule.derived_type_name,
            rule.kind_selector,
            rule.polymorphic,
            false,
        );
        if (resolved_rule_type.lowered_kind == .derived and !resolved_rule_type.polymorphic) {
            if (resolved_rule_type.derived_type_name) |derived_name| {
                const derived_info = symbols_mod.lookupDerivedType(self, derived_name) orelse return error.UnexpectedTypeDecl;
                if (derived_info.abstract) {
                    const message = std.fmt.allocPrint(self.arena, "ABSTRACT type '{s}' used", .{derived_name}) catch "ABSTRACT type used";
                    setAttributeConflictDiagnostic(self, message);
                    return error.UnexpectedTypeDecl;
                }
            }
        }
        const resolved_rule_kind = resolved_rule_type.lowered_kind;
        const imported_prelude = if (self.current_decl_index) |decl_idx|
            decl_idx < self.unit.prelude_decl_count
        else
            false;
        if (!imported_prelude) try ensureImplicitRuleNoOverlap(self, rule.start, rule.end);
        var char_len: ?usize = null;
        if (resolved_rule_kind == .character) {
            char_len = 1;
            if (rule.char_len) |len_expr| {
                if (len_expr.* == .literal and len_expr.literal.kind == .assumed_size) {
                    // Assumed-length CHARACTER*(*) isn't a constant length; fall back to 1.
                    char_len = 1;
                } else {
                    if (try constants.evalConst(self, len_expr)) |value| {
                        switch (value) {
                            .integer => |int_val| {
                                if (int_val <= 0) return error.InvalidCharLen;
                                char_len = @intCast(int_val);
                            },
                            .real, .complex, .logical, .string => {
                                if (emitImplicitCharLenTypingDiagnostics(self, len_expr)) return error.InvalidCharLen;
                                return error.InvalidCharLen;
                            },
                        }
                    } else {
                        if (emitImplicitCharLenTypingDiagnostics(self, len_expr)) return error.InvalidCharLen;
                        return error.InvalidCharLen;
                    }
                }
            }
        }
        const implicit_spec = resolved_rule_type.withCharacterLength(
            if (resolved_rule_kind == .character) .constant else .none,
            if (resolved_rule_kind == .character) char_len orelse 1 else null,
        );
        var implicit_rule = symbols.ImplicitRule.init(rule.start, rule.end, implicit_spec);
        implicit_rule.imported = imported_prelude;
        try self.implicit.append(implicit_rule);
        applyImplicitRuleToExistingSymbols(self, implicit_rule);
    }
}

fn emitImplicitCharLenTypingDiagnostics(self: *context.Context, expr: *ast.Expr) bool {
    if (!exprHasIdentifier(expr)) return false;
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    const line = if (decl_source.line == 0) 1 else decl_source.line;
    const column = if (decl_source.column == 0) 1 else decl_source.column;
    if (currentFunctionResultNeedsType(self) and exprMentionsCurrentFunctionResult(self, expr)) {
        self.setDiagnostic(
            line,
            column,
            catalog.semantic.invalid_char_len.code,
            "has no IMPLICIT type",
            decl_source.text,
        );
    }
    self.setDiagnostic(
        line,
        column,
        catalog.semantic.invalid_char_len.code,
        "used before it is typed",
        decl_source.text,
    );
    return true;
}

fn currentFunctionResultNeedsType(self: *context.Context) bool {
    if (self.unit.kind != .function) return false;
    const result_name = self.unit.result_name orelse self.unit.name;
    const idx = symbols_mod.findSymbolIndex(self, result_name) orelse return true;
    return !self.symbols.items[idx].type_explicit;
}

fn exprMentionsCurrentFunctionResult(self: *context.Context, expr: *ast.Expr) bool {
    const result_name = self.unit.result_name orelse self.unit.name;
    return exprMentionsIdentifier(expr, result_name);
}

fn exprHasIdentifier(expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => true,
        .unary => |un| exprHasIdentifier(un.expr),
        .binary => |bin| exprHasIdentifier(bin.left) or exprHasIdentifier(bin.right),
        .call_or_subscript => |call| blk: {
            for (call.args) |arg| {
                if (exprHasIdentifier(arg)) break :blk true;
            }
            break :blk false;
        },
        .component => |comp| exprHasIdentifier(comp.base),
        .substring => |sub| blk: {
            if (exprHasIdentifierInSlice(sub.args)) break :blk true;
            if (sub.start != null and exprHasIdentifier(sub.start.?)) break :blk true;
            if (sub.end != null and exprHasIdentifier(sub.end.?)) break :blk true;
            break :blk false;
        },
        .dim_range => |range| blk: {
            if (range.lower != null and exprHasIdentifier(range.lower.?)) break :blk true;
            if (exprHasIdentifier(range.upper)) break :blk true;
            if (range.stride != null and exprHasIdentifier(range.stride.?)) break :blk true;
            break :blk false;
        },
        .array_constructor => |ctor| exprHasIdentifierInSlice(ctor.items),
        .complex_literal => |lit| exprHasIdentifier(lit.real) or exprHasIdentifier(lit.imag),
        .implied_do => |ido| exprHasIdentifierInSlice(ido.items) or exprHasIdentifier(ido.start) or exprHasIdentifier(ido.end) or (ido.step != null and exprHasIdentifier(ido.step.?)),
        else => false,
    };
}

fn exprHasIdentifierInSlice(items: []const *ast.Expr) bool {
    for (items) |item| {
        if (exprHasIdentifier(item)) return true;
    }
    return false;
}

fn exprMentionsIdentifier(expr: *ast.Expr, name: []const u8) bool {
    return switch (expr.*) {
        .identifier => |ident| std.ascii.eqlIgnoreCase(ident, name),
        .unary => |un| exprMentionsIdentifier(un.expr, name),
        .binary => |bin| exprMentionsIdentifier(bin.left, name) or exprMentionsIdentifier(bin.right, name),
        .call_or_subscript => |call| blk: {
            if (std.ascii.eqlIgnoreCase(call.name, name)) break :blk true;
            for (call.args) |arg| {
                if (exprMentionsIdentifier(arg, name)) break :blk true;
            }
            break :blk false;
        },
        .component => |comp| exprMentionsIdentifier(comp.base, name),
        .substring => |sub| blk: {
            if (std.ascii.eqlIgnoreCase(sub.name, name)) break :blk true;
            if (exprMentionsIdentifierInSlice(sub.args, name)) break :blk true;
            if (sub.start != null and exprMentionsIdentifier(sub.start.?, name)) break :blk true;
            if (sub.end != null and exprMentionsIdentifier(sub.end.?, name)) break :blk true;
            break :blk false;
        },
        .dim_range => |range| blk: {
            if (range.lower != null and exprMentionsIdentifier(range.lower.?, name)) break :blk true;
            if (exprMentionsIdentifier(range.upper, name)) break :blk true;
            if (range.stride != null and exprMentionsIdentifier(range.stride.?, name)) break :blk true;
            break :blk false;
        },
        .array_constructor => |ctor| exprMentionsIdentifierInSlice(ctor.items, name),
        .complex_literal => |lit| exprMentionsIdentifier(lit.real, name) or exprMentionsIdentifier(lit.imag, name),
        .implied_do => |ido| exprMentionsIdentifierInSlice(ido.items, name) or exprMentionsIdentifier(ido.start, name) or exprMentionsIdentifier(ido.end, name) or (ido.step != null and exprMentionsIdentifier(ido.step.?, name)),
        else => false,
    };
}

fn exprMentionsIdentifierInSlice(items: []const *ast.Expr, name: []const u8) bool {
    for (items) |item| {
        if (exprMentionsIdentifier(item, name)) return true;
    }
    return false;
}
