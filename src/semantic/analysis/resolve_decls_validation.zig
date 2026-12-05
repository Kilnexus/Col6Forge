//! Declaration validators and dummy-reference scans invoked by the declaration
//! application step.
//!
//! Split out of `resolve_decls.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const common_diag = @import("../../common/diagnostic.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const procedure_interfaces = @import("check_statements/procedure_interfaces.zig");
const common_entity_queries = @import("common_entity_queries.zig");
const decl_scan = @import("decl_scan.zig");
const declaration_history = @import("resolve_decls_declaration_history.zig");

pub fn validateDeclaratorDoesNotRedeclareLocalDerivedType(self: *context.Context, name: []const u8) !void {
    if (!symbols_mod.hasLocalDerivedType(self, name)) return;
    const derived = symbols_mod.lookupDerivedType(self, name) orelse return;
    // The iso_c_binding handle types are materialized internally as C_PTR and
    // C_FUNPTR even when the program only imports a value of that type; a
    // local entity may shadow that internal name.
    if (derived.source.owner_name) |owner| {
        if (std.ascii.eqlIgnoreCase(owner, "iso_c_binding")) return;
    }
    const message = std.fmt.allocPrint(
        self.arena,
        "Symbol '{s}' is also declared as a type",
        .{name},
    ) catch "Symbol is also declared as a type";
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    if (derived.source.line != 0) {
        self.setDiagnostic(
            derived.source.line,
            if (derived.source.column == 0) 1 else derived.source.column,
            catalog.semantic.duplicate_declaration.code,
            message,
            derived.source.text,
        );
    }
    self.setDiagnostic(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        decl_source.text,
    );
    return error.DuplicateDeclaration;
}

pub fn validateValueIntentDeclaration(self: *context.Context, decl: ast.TypeDecl) !void {
    if (!decl.value_attr) return;
    const intent = decl.intent orelse return;
    switch (intent) {
        .in => return,
        .inout => {
            emitCurrentDeclDiagnostic(self, "VALUE attribute conflicts with INTENT.INOUT. attribute");
            return error.InvalidArgumentCount;
        },
        .out => {
            emitCurrentDeclDiagnostic(self, "VALUE attribute conflicts with INTENT.OUT. attribute");
            return error.InvalidArgumentCount;
        },
    }
}

pub fn validateFunctionResultInitializer(self: *context.Context, item: ast.Declarator) !void {
    if (item.init == null) return;
    if (self.unit.kind != .function) return;
    const result_name = self.unit.result_name orelse self.unit.name;
    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) return;
    const source = self.unit.source;
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        "function result cannot have an initializer",
        source.text,
    );
    return error.InvalidInitializer;
}

pub fn validateFunctionResultSave(self: *context.Context, decl: ast.TypeDecl, item: ast.Declarator) !void {
    if (!decl.save) return;
    if (self.unit.kind != .function) return;
    const result_name = self.unit.result_name orelse self.unit.name;
    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) return;
    if (self.unit.result_name == null) {
        emitSourceDiagnostic(self, self.unit.source, "PROCEDURE attribute conflicts with SAVE attribute");
    } else {
        emitCurrentDeclDiagnostic(self, "RESULT attribute conflicts with SAVE");
    }
    return error.DuplicateDeclaration;
}

pub fn validateElementalFunctionResultDeclaration(
    self: *context.Context,
    decl: ast.TypeDecl,
    item: ast.Declarator,
) !void {
    if (!self.unit.elemental or self.unit.kind != .function) return;
    const result_name = self.unit.result_name orelse self.unit.name;
    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) return;
    if (item.dims.len != 0) {
        emitSourceDiagnostic(self, self.unit.source, "must have a scalar result");
        return error.InvalidArgumentCount;
    }
    if (decl.pointer) {
        emitCurrentDeclDiagnostic(self, "POINTER attribute conflicts with ELEMENTAL attribute");
        return error.InvalidArgumentCount;
    }
    if (decl.allocatable) {
        emitCurrentDeclDiagnostic(self, "shall not have an ALLOCATABLE or POINTER attribute");
        return error.InvalidArgumentCount;
    }
}

pub fn validateElementalDummyDeclaration(
    self: *context.Context,
    decl: ast.TypeDecl,
    item: ast.Declarator,
    sym: symbols.Symbol,
) !void {
    if (!self.unit.elemental or sym.storage != .dummy) return;
    if (item.dims.len != 0) {
        emitCurrentDeclDiagnostic(self, "must be scalar");
        return error.InvalidArgumentCount;
    }
    if (decl.pointer) {
        emitCurrentDeclDiagnostic(self, "POINTER attribute");
        return error.InvalidArgumentCount;
    }
    if (decl.allocatable) {
        emitCurrentDeclDiagnostic(self, "ALLOCATABLE attribute");
        return error.InvalidArgumentCount;
    }
    if (decl.intent == null and !decl.value_attr and !dummyHasSeparateIntentOrValue(self, item.name)) {
        const message = std.fmt.allocPrint(
            self.arena,
            "Argument '{s}' of elemental procedure '{s}' must have its INTENT specified or have the VALUE attribute",
            .{ item.name, self.unit.name },
        ) catch "must have its INTENT specified or have the VALUE attribute";
        emitCurrentDeclDiagnostic(self, message);
        return error.InvalidArgumentCount;
    }
}

fn dummyHasSeparateIntentOrValue(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |unit_decl| {
        switch (unit_decl) {
            .intent => |intent_decl| {
                for (intent_decl.names) |intent_name| {
                    if (std.ascii.eqlIgnoreCase(intent_name, name)) return true;
                }
            },
            .value => |value_decl| {
                for (value_decl.names) |value_name| {
                    if (std.ascii.eqlIgnoreCase(value_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

pub fn emitCurrentDeclDiagnostic(self: *context.Context, message: []const u8) void {
    const source = self.current_decl_source orelse ast.DeclSource{};
    emitSourceDiagnostic(self, source, message);
}

pub fn emitSourceDiagnostic(self: *context.Context, source: ast.DeclSource, message: []const u8) void {
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        source.text,
    );
}

pub fn validateConcreteAbstractTypeUse(self: *context.Context, type_spec: symbols.TypeSpec) !void {
    if (type_spec.lowered_kind != .derived or type_spec.polymorphic) return;
    const derived_name = type_spec.derived_type_name orelse return;
    const derived_info = symbols_mod.lookupDerivedType(self, derived_name) orelse return error.UnexpectedTypeDecl;
    if (!derived_info.abstract) return;

    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    const line = if (decl_source.line == 0) 1 else decl_source.line;
    const column = if (decl_source.column == 0) 1 else decl_source.column;
    const message = std.fmt.allocPrint(self.arena, "is of the ABSTRACT type '{s}'", .{derived_name}) catch "is of the ABSTRACT type";
    if (derived_info.source.line != 0 or derived_info.source.column != 0) {
        const related = [_]common_diag.DiagnosticSpan{
            declaration_history.declSourceToSecondarySpan(derived_info.source, "abstract type declared here"),
        };
        self.setDiagnosticStructured(
            line,
            column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            decl_source.text,
            "concrete abstract-type entity here",
            &.{.{ .text = "A nonpolymorphic entity may not have an ABSTRACT derived type." }},
            &.{.{ .text = "Declare this entity as CLASS(...), POINTER, or ALLOCATABLE, or use a concrete extension type instead." }},
            related[0..],
        );
    } else {
        self.setDiagnosticDetailed(
            line,
            column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            decl_source.text,
            &.{.{ .text = "A nonpolymorphic entity may not have an ABSTRACT derived type." }},
            &.{.{ .text = "Declare this entity as CLASS(...), POINTER, or ALLOCATABLE, or use a concrete extension type instead." }},
        );
    }
    return error.UnexpectedTypeDecl;
}

pub fn validateKnownFunctionResultDeclaration(
    self: *context.Context,
    sym: symbols.Symbol,
    prefer_length_message: bool,
) !void {
    if (sym.storage == .dummy) return;
    if (self.unit.kind == .function and unitSourceIsEntryStatement(self)) return;
    if (self.unit.kind == .function and !std.ascii.eqlIgnoreCase(sym.name, self.unit.name)) {
        if (self.current_decl_source) |source| {
            if (declaresNameIgnoreCase(source.text, self.unit.name)) return;
        }
    }
    const has_visible_explicit_interface = procedure_interfaces.calleeHasVisibleExplicitInterface(self, sym.name);
    if (hostAssociatedGenericName(self, sym.name)) return;
    if (self.unit.kind == .function) {
        const result_name = self.unit.result_name orelse self.unit.name;
        if (std.ascii.eqlIgnoreCase(sym.name, result_name)) return;
    }
    if (self.unit.kind == .function and self.unit.owner_name == null and self.unit.prelude_decl_count == 0) return;
    if (self.unit.kind != .function and !has_visible_explicit_interface) return;
    const known_sig = symbols_mod.lookupKnownProcedureSig(self, sym.name) orelse return;
    if (known_sig.kind != .function) return;
    const known_spec = symbols_mod.lookupKnownFunctionResolvedSpec(self, sym.name) orelse return;
    const message = functionResultMismatchMessage(sym.type_spec, known_spec, prefer_length_message) orelse return;
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    const line = if (decl_source.line == 0) 1 else decl_source.line;
    const column = if (decl_source.column == 0) 1 else decl_source.column;
    if (procedure_interfaces.findVisibleProcedureSource(self, sym.name)) |known_source| {
        const related = [_]common_diag.DiagnosticSpan{
            declaration_history.declSourceToSecondarySpan(known_source, "visible known function here"),
        };
        self.setDiagnosticStructured(
            line,
            column,
            catalog.semantic.invalid_argument_count.code,
            message,
            decl_source.text,
            "function result declaration conflicts here",
            &.{.{ .text = "The local declaration disagrees with the visible known function result type." }},
            &.{.{ .text = "Make the function result declaration match the visible function definition or interface." }},
            related[0..],
        );
    } else {
        self.setDiagnosticDetailed(
            line,
            column,
            catalog.semantic.invalid_argument_count.code,
            message,
            decl_source.text,
            &.{.{ .text = "The local declaration disagrees with the visible known function result type." }},
            &.{.{ .text = "Make the function result declaration match the visible function definition or interface." }},
        );
    }
    return error.InvalidArgumentCount;
}

fn functionResultMismatchMessage(
    declared: symbols.TypeSpec,
    known: symbols.TypeSpec,
    prefer_length_message: bool,
) ?[]const u8 {
    if (declared.lowered_kind == .character and known.lowered_kind == .character) {
        if (declared.char_len_kind != .constant and known.char_len_kind != .constant) return null;
        if (declared.char_len_kind != known.char_len_kind or declared.char_len != known.char_len) {
            return if (prefer_length_message) "Character length mismatch" else "Character length mismatch in function result";
        }
    }
    if (declared.lowered_kind != known.lowered_kind) return "Return type mismatch of function";
    if (!compatibleKindValue(declared.kind_value, known.kind_value)) return "Return type mismatch of function";
    if (declared.polymorphic != known.polymorphic) return "Return type mismatch of function";
    if (declared.assumed_type != known.assumed_type) return "Return type mismatch of function";
    if (declared.lowered_kind == .derived) {
        const declared_name = declared.derived_type_name orelse return "Return type mismatch of function";
        const known_name = known.derived_type_name orelse return "Return type mismatch of function";
        if (!std.ascii.eqlIgnoreCase(declared_name, known_name)) return "Return type mismatch of function";
    }
    return null;
}

fn compatibleKindValue(a: ?i64, b: ?i64) bool {
    if (a == null or b == null) return true;
    return a == b;
}

pub fn dimsReferenceDummy(self: *context.Context, dims: []*ast.Expr) bool {
    for (dims) |dim| {
        if (exprReferencesDummy(self, dim)) return true;
    }
    return false;
}

pub fn exprReferencesDummy(self: *context.Context, expr: *ast.Expr) bool {
    switch (expr.*) {
        .identifier => |name| {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse return false;
            const sym = self.symbols.items[idx];
            return sym.storage == .dummy and sym.kind != .parameter;
        },
        .literal, .complex_literal => return false,
        .call_or_subscript => |call| return anyExprReferencesDummy(self, call.args),
        .substring => |sub| {
            if (anyExprReferencesDummy(self, sub.args)) return true;
            if (sub.start) |start| {
                if (exprReferencesDummy(self, start)) return true;
            }
            if (sub.end) |end| {
                if (exprReferencesDummy(self, end)) return true;
            }
            return false;
        },
        .component => |comp| {
            if (exprReferencesDummy(self, comp.base)) return true;
            return anyExprReferencesDummy(self, comp.args);
        },
        .dim_range => |range| {
            if (range.lower) |lower| {
                if (exprReferencesDummy(self, lower)) return true;
            }
            if (exprReferencesDummy(self, range.upper)) return true;
            if (range.stride) |stride| {
                if (exprReferencesDummy(self, stride)) return true;
            }
            return false;
        },
        .unary => |un| return exprReferencesDummy(self, un.expr),
        .binary => |bin| return exprReferencesDummy(self, bin.left) or exprReferencesDummy(self, bin.right),
        .array_constructor => |ctor| return anyExprReferencesDummy(self, ctor.items),
        .implied_do => |impl| {
            if (anyExprReferencesDummy(self, impl.items)) return true;
            if (exprReferencesDummy(self, impl.start)) return true;
            if (exprReferencesDummy(self, impl.end)) return true;
            if (impl.step) |step| {
                if (exprReferencesDummy(self, step)) return true;
            }
            return false;
        },
    }
}

fn anyExprReferencesDummy(self: *context.Context, items: []*ast.Expr) bool {
    for (items) |item| {
        if (exprReferencesDummy(self, item)) return true;
    }
    return false;
}

pub fn validateAutomaticObjectSave(self: *context.Context, decl: ast.TypeDecl, item: ast.Declarator) !void {
    if (!decl.save) return;
    if (!automaticObjectDependsOnDummy(self, item)) return;
    const source = self.current_decl_source orelse ast.DeclSource{};
    const message = std.fmt.allocPrint(
        self.arena,
        "Variable '{s}' at (1) is an automatic object and may not have the SAVE attribute",
        .{item.name},
    ) catch "automatic object may not have the SAVE attribute";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
    );
    return error.DuplicateDeclaration;
}

fn automaticObjectDependsOnDummy(self: *context.Context, item: ast.Declarator) bool {
    for (item.dims) |dim| {
        if (expressionReferencesDummy(self, dim)) return true;
    }
    if (item.char_len) |len| {
        if (expressionReferencesDummy(self, len)) return true;
    }
    return false;
}

fn expressionReferencesDummy(self: *context.Context, expr: *ast.Expr) bool {
    switch (expr.*) {
        .identifier => |name| {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse return false;
            return self.symbols.items[idx].storage == .dummy;
        },
        .binary => |binary| return expressionReferencesDummy(self, binary.left) or expressionReferencesDummy(self, binary.right),
        .unary => |unary| return expressionReferencesDummy(self, unary.expr),
        .call_or_subscript => |call| {
            for (call.args) |arg| {
                if (expressionReferencesDummy(self, arg)) return true;
            }
            return false;
        },
        .dim_range => |range| {
            if (range.lower) |lower| {
                if (expressionReferencesDummy(self, lower)) return true;
            }
            if (expressionReferencesDummy(self, range.upper)) return true;
            if (range.stride) |stride| {
                if (expressionReferencesDummy(self, stride)) return true;
            }
            return false;
        },
        .component => |component| {
            if (expressionReferencesDummy(self, component.base)) return true;
            for (component.args) |arg| {
                if (expressionReferencesDummy(self, arg)) return true;
            }
            return false;
        },
        else => return false,
    }
}

pub fn validateCrayPointerPointeeConflicts(self: *context.Context, decl: ast.TypeDecl) !void {
    for (decl.cray_pointee_names) |pointee| {
        if (common_entity_queries.currentUnitDeclaresCommonEntity(self.unit, pointee)) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Cray pointee '{s}' at (1) conflicts with COMMON",
                .{pointee},
            ) catch "Cray pointee at (1) conflicts with COMMON";
            emitCurrentDeclDiagnostic(self, message);
            return error.DuplicateDeclaration;
        }
        if (equivalenceDeclaresName(self.unit, pointee)) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Cray pointee '{s}' at (1) conflicts with EQUIVALENCE",
                .{pointee},
            ) catch "Cray pointee at (1) conflicts with EQUIVALENCE";
            emitCurrentDeclDiagnostic(self, message);
            return error.DuplicateDeclaration;
        }
    }
}

fn equivalenceDeclaresName(unit: ast.ProgramUnit, name: []const u8) bool {
    for (unit.decls) |decl| {
        if (decl != .equivalence) continue;
        for (decl.equivalence.groups) |group| {
            for (group.items) |item| {
                switch (item.*) {
                    .identifier => |ident| {
                        if (std.ascii.eqlIgnoreCase(ident, name)) return true;
                    },
                    else => {},
                }
            }
        }
    }
    return false;
}

pub fn declarationNameIsDummy(self: *context.Context, name: []const u8) bool {
    if (self.unit.is_module_procedure) return true;
    for (self.unit.args) |arg_name| {
        if (std.ascii.eqlIgnoreCase(arg_name, name)) return true;
    }
    for (self.unit.procedure_dummy_names) |arg_name| {
        if (std.ascii.eqlIgnoreCase(arg_name, name)) return true;
    }
    return false;
}

pub fn emitUndeclaredDummyImplicitTypeDiagnostics(self: *context.Context) void {
    if (self.unit.kind != .subroutine and self.unit.kind != .function) return;
    for (self.unit.args) |arg_name| {
        const idx = symbols_mod.findSymbolIndex(self, arg_name) orelse continue;
        const sym = self.symbols.items[idx];
        if (sym.type_explicit or sym.storage != .dummy) continue;
        if (sym.is_external or sym.is_pointer) continue;
        if (sym.kind == .function or sym.kind == .subroutine) continue;
        if (decl_scan.declaresNameLaterInCurrentUnit(self, arg_name)) continue;
        const source = self.unit.source;
        const message = std.fmt.allocPrint(
            self.arena,
            "Dummy argument '{s}' at (1) has no IMPLICIT type",
            .{arg_name},
        ) catch "has no IMPLICIT type";
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
    }
}

pub fn derivedTypeNameKnown(self: *context.Context, name: []const u8) bool {
    if (self.derived_types.get(name) != null) return true;
    var it = self.known_host_derived_types.iterator();
    while (it.next()) |entry| {
        if (std.ascii.eqlIgnoreCase(entry.key_ptr.*, name)) return true;
    }
    for (self.unit.decls) |decl| {
        if (decl != .derived_type_def) continue;
        if (std.ascii.eqlIgnoreCase(decl.derived_type_def.name, name)) return true;
    }
    return false;
}

pub fn isFunctionResultTypeDecl(self: *context.Context, decl: ast.TypeDecl) bool {
    if (self.unit.kind != .function) return false;
    const result_name = self.unit.result_name orelse self.unit.name;
    for (decl.items) |item| {
        if (std.ascii.eqlIgnoreCase(item.name, result_name)) return true;
    }
    return false;
}

fn unitSourceIsEntryStatement(self: *context.Context) bool {
    const text = std.mem.trim(u8, self.unit.source.text, " \t");
    return std.ascii.startsWithIgnoreCase(text, "entry");
}

fn declaresNameIgnoreCase(text: []const u8, name: []const u8) bool {
    if (name.len == 0 or text.len < name.len) return false;
    var idx: usize = 0;
    while (idx + name.len <= text.len) : (idx += 1) {
        if (!std.ascii.eqlIgnoreCase(text[idx .. idx + name.len], name)) continue;
        const before_ok = idx == 0 or !isIdentifierChar(text[idx - 1]);
        const after_idx = idx + name.len;
        const after_ok = after_idx == text.len or !isIdentifierChar(text[after_idx]);
        if (before_ok and after_ok) return true;
    }
    return false;
}

fn isIdentifierChar(ch: u8) bool {
    return std.ascii.isAlphanumeric(ch) or ch == 95;
}

/// A local declaration may shadow a host-associated generic interface; the
/// generic is not the entity being declared, so result-type consistency does
/// not apply.
fn hostAssociatedGenericName(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls, 0..) |decl, idx| {
        if (decl != .interface_block) continue;
        const interface_name = decl.interface_block.name orelse continue;
        if (!std.ascii.eqlIgnoreCase(interface_name, name)) continue;
        const owner = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx].owner_name else null;
        const declared_here = idx >= self.unit.prelude_decl_count and
            (owner == null or std.ascii.eqlIgnoreCase(owner.?, self.unit.name));
        return !declared_here;
    }
    return false;
}
