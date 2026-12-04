//! Attribute statement application (DIMENSION/INTENT/VALUE/EXTERNAL/INTRINSIC/SAVE)
//!
//! Split out of `resolve_specs/mod.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const common_diag = @import("../../../common/diagnostic.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const decls = @import("../resolve_decls.zig");
const helpers = @import("helpers.zig");
const assumed_size = @import("../assumed_size.zig");
const decl_scan = @import("../decl_scan.zig");
const init_state = @import("../declaration_initialization_state.zig");
const spec_expr = @import("../resolve_decls_spec_expr.zig");
const specs_unit_state = @import("specs_unit_state.zig");

const implicitNoneActive = specs_unit_state.implicitNoneActive;
const setAttributeConflictDiagnostic = helpers.setAttributeConflictDiagnostic;
const setSourceDiagnostic = helpers.setSourceDiagnostic;
const hasCurrentUnitExplicitInterfaceProcedure = helpers.hasCurrentUnitExplicitInterfaceProcedure;
const hasCommonBlock = helpers.hasCommonBlock;

pub fn applyDimensionSpec(self: *context.Context, dim: ast.DimensionDecl) !void {
    const standalone_attribute = dim.target or dim.asynchronous or dim.volatile_attr;
    const inherited_decl = if (self.current_decl_index) |idx| idx < self.unit.prelude_decl_count else false;
    for (dim.items) |item| {
        // A host declaration is prepended to the contained procedure's
        // declarations; when the procedure declares the same name itself, the
        // local declaration shadows the inherited one.
        if (inherited_decl and decl_scan.declaresNameInLocalDecls(self, item.name)) continue;
        if (std.ascii.eqlIgnoreCase(item.name, self.unit.name) and
            (self.unit.kind == .subroutine or self.unit.kind == .program or self.unit.kind == .block_data))
        {
            const unit_kind = switch (self.unit.kind) {
                .program => "PROGRAM",
                .subroutine => "SUBROUTINE",
                .block_data => "BLOCK DATA",
                else => "PROCEDURE",
            };
            const message = std.fmt.allocPrint(
                self.arena,
                "{s} attribute conflicts with DIMENSION attribute",
                .{unit_kind},
            ) catch "program unit attribute conflicts with DIMENSION attribute";
            setAttributeConflictDiagnostic(self, message);
            return error.DuplicateDeclaration;
        }
        if (helpers.unitNameAttributeConflict(self, item.name, dim.asynchronous, dim.volatile_attr)) |message| {
            setAttributeConflictDiagnostic(self, message);
            return error.DuplicateDeclaration;
        }
        if (currentFunctionOriginalNameWithResultName(self, item.name)) {
            setAttributeConflictDiagnostic(self, "RESULT variable");
            return error.DuplicateDeclaration;
        }
        if (self.unit.elemental and self.unit.kind == .function) {
            const result_name = self.unit.result_name orelse self.unit.name;
            if (std.ascii.eqlIgnoreCase(item.name, result_name)) {
                if (dim.pointer or dim.allocatable) {
                    const message = std.fmt.allocPrint(
                        self.arena,
                        "Elemental function result '{s}' at (1) shall not have an ALLOCATABLE or POINTER attribute",
                        .{item.name},
                    ) catch "shall not have an ALLOCATABLE or POINTER attribute";
                    setSourceDiagnostic(self, self.unit.source, message);
                }
                if (dim.pointer) {
                    setAttributeConflictDiagnostic(self, "POINTER attribute conflicts with ELEMENTAL attribute");
                    return error.DuplicateDeclaration;
                }
                if (item.dims.len != 0) {
                    setSourceDiagnostic(self, self.unit.source, "must have a scalar result");
                    return error.DuplicateDeclaration;
                }
            }
        }
        if (!dim.pointer and hasCurrentUnitExplicitInterfaceProcedure(self, item.name)) {
            setAttributeConflictDiagnostic(
                self,
                if (dim.allocatable)
                    "function result declared outside of INTERFACE body"
                else
                    "function result declared outside its INTERFACE body",
            );
            return error.DuplicateDeclaration;
        }
        if (implicitNoneActive(self) and
            symbols_mod.findSymbolIndex(self, item.name) == null and
            (!standalone_attribute or symbols_mod.lookupHostAssociatedParameter(self, item.name) == null) and
            !decl_scan.declaresNameLaterInCurrentUnit(self, item.name))
        {
            setAttributeConflictDiagnostic(self, "has no IMPLICIT type");
            return error.DuplicateDeclaration;
        }
        const idx = if (standalone_attribute)
            try symbols_mod.ensureSymbol(self, item.name)
        else
            try symbols_mod.ensureDeclaredSymbol(self, item.name);
        if (item.dims.len > 0 and init_state.initializedSource(self, item.name) != null) {
            setAttributeConflictDiagnostic(self, "DIMENSION attribute after its initialization");
            return error.DuplicateDeclaration;
        }
        if (item.dims.len > 0 and self.symbols.items[idx].dims.len > 0) {
            emitDuplicateDimensionDiagnostic(self, item.name);
            return error.DuplicateDeclaration;
        }
        try assumed_size.validateDeclaratorDims(self, item, self.symbols.items[idx].storage, false);
        try spec_expr.validateDeclaratorDimensionExprs(self, item.dims);
        if (item.dims.len != 0) {
            self.symbols.items[idx].dims = item.dims;
        }
        if (dim.allocatable) {
            self.symbols.items[idx].is_allocatable = true;
        }
        if (dim.pointer) {
            self.symbols.items[idx].is_pointer = true;
        }
        if (dim.target) {
            self.symbols.items[idx].is_target = true;
        }
    }
}

pub fn applyIntentSpec(self: *context.Context, intent_decl: ast.IntentDecl) !void {
    for (intent_decl.names) |name| {
        if (decls.declarationNameIsDummy(self, name)) continue;
        const message = std.fmt.allocPrint(
            self.arena,
            "Symbol '{s}' at (1) is not a DUMMY variable",
            .{name},
        ) catch "is not a DUMMY variable";
        setAttributeConflictDiagnostic(self, message);
        return error.InvalidArgumentCount;
    }
}

pub fn applyValueSpec(self: *context.Context, value_decl: ast.NameListDecl) !void {
    var first_error: ?anyerror = null;
    for (value_decl.names) |name| {
        validateCharacterValueDummy(self, name) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_error == null) first_error = err;
            continue;
        };
        validateValueAttributeConflicts(self, name) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_error == null) first_error = err;
            continue;
        };
    }
    if (first_error) |err| return err;
}

pub fn applyExternalSpec(self: *context.Context, ext: ast.NameListDecl) !void {
    for (ext.names) |name| {
        if (try hasCommonBlock(self, name)) {
            setAttributeConflictDiagnostic(self, "COMMON block cannot have the EXTERNAL attribute");
            return error.DuplicateDeclaration;
        }
        if (hasCurrentUnitExplicitInterfaceProcedure(self, name)) {
            setAttributeConflictDiagnostic(self, "Duplicate EXTERNAL attribute");
            return error.DuplicateDeclaration;
        }
        const idx = try symbols_mod.ensureDeclaredSymbol(self, name);
        if (self.symbols.items[idx].is_intrinsic) {
            setAttributeConflictDiagnostic(self, "EXTERNAL attribute conflicts with INTRINSIC attribute");
            return error.DuplicateDeclaration;
        }
        self.symbols.items[idx].is_external = true;
    }
}

pub fn applyIntrinsicSpec(self: *context.Context, intr: ast.NameListDecl) !void {
    for (intr.names) |name| {
        if (currentUnitHasDummyArg(self, name)) {
            setAttributeConflictDiagnostic(self, "DUMMY attribute conflicts with INTRINSIC attribute");
            return error.DuplicateDeclaration;
        }
        if (hasCurrentUnitExplicitInterfaceProcedure(self, name)) {
            setAttributeConflictDiagnostic(self, "EXTERNAL attribute conflicts with INTRINSIC attribute");
            return error.DuplicateDeclaration;
        }
        const idx = try symbols_mod.ensureDeclaredSymbol(self, name);
        if (self.symbols.items[idx].is_external) {
            setAttributeConflictDiagnostic(self, "EXTERNAL attribute conflicts with INTRINSIC attribute");
            return error.DuplicateDeclaration;
        }
        self.symbols.items[idx].is_intrinsic = true;
    }
}

pub fn applySaveSpec(self: *context.Context, save_decl: ast.SaveDecl) !void {
    if (!save_decl.save_all) {
        for (save_decl.items) |save_item| {
            switch (save_item) {
                .name => |name| {
                    if (self.unit.kind == .function and
                        (std.ascii.eqlIgnoreCase(name, self.unit.name) or
                            (self.unit.result_name != null and std.ascii.eqlIgnoreCase(name, self.unit.result_name.?))))
                    {
                        setSourceDiagnostic(self, self.unit.source, "PROCEDURE attribute conflicts with SAVE attribute");
                        return error.DuplicateDeclaration;
                    }
                    if (implicitNoneActive(self) and symbols_mod.findSymbolIndex(self, name) == null and !decl_scan.declaresNameLaterInCurrentUnit(self, name)) {
                        setAttributeConflictDiagnostic(self, "has no IMPLICIT type");
                        return error.DuplicateDeclaration;
                    }
                    _ = try symbols_mod.ensureDeclaredSymbol(self, name);
                },
                .common => |block_name| {
                    if (!(try hasCommonBlock(self, block_name))) return error.UnknownCommonBlock;
                },
            }
        }
    }
}

fn emitDuplicateDimensionDiagnostic(self: *context.Context, target_name: []const u8) void {
    const current_decl = self.current_decl_source orelse return;
    const prior_decl = decls.findPriorDeclaratorSource(self, target_name, .dimensions) orelse return;
    const secondary_spans = [_]common_diag.DiagnosticSpan{.{
        .file_path = "",
        .line = if (prior_decl.line == 0) 1 else prior_decl.line,
        .column = if (prior_decl.column == 0) 1 else prior_decl.column,
        .end_column = @max(
            (if (prior_decl.column == 0) 1 else prior_decl.column) + 1,
            prior_decl.text.len + 1,
        ),
        .line_text = prior_decl.text,
        .label = "first declaration here",
    }};
    self.setDiagnosticStructured(
        if (current_decl.line == 0) 1 else current_decl.line,
        if (current_decl.column == 0) 1 else current_decl.column,
        catalog.semantic.duplicate_declaration.code,
        catalog.semantic.duplicate_declaration.message,
        current_decl.text,
        "redeclared here",
        &.{.{ .text = "A symbol's shape must not be declared twice in the same scoping unit." }},
        &.{.{ .text = "Keep the DIMENSION information on only one declaration of this symbol." }},
        secondary_spans[0..],
    );
}

fn validateCharacterValueDummy(self: *context.Context, name: []const u8) !void {
    if (!currentUnitHasDummyArg(self, name)) return;
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.type_spec.lowered_kind != .character) return;
    if (sym.type_spec.char_len_kind != .constant) {
        setSourceDiagnostic(self, self.unit.source, "VALUE attribute must have constant length");
        return error.InvalidArgumentCount;
    }
    if (valueDummyUsesCCharKind(self, name) and (sym.type_spec.char_len orelse 1) != 1) {
        setSourceDiagnostic(self, self.unit.source, "VALUE attribute must have length one");
        return error.InvalidArgumentCount;
    }
}

fn currentUnitHasDummyArg(self: *const context.Context, name: []const u8) bool {
    for (self.unit.args) |arg| {
        if (std.ascii.eqlIgnoreCase(arg, name)) return true;
    }
    return false;
}

fn valueDummyUsesCCharKind(self: *const context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        const type_decl = decl.type_decl;
        if (type_decl.type_kind != .character) continue;
        for (type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
            const selector = type_decl.kind_selector orelse return false;
            return exprReferencesIdentifier(selector, "c_char");
        }
    }
    return false;
}

fn exprReferencesIdentifier(expr: *ast.Expr, name: []const u8) bool {
    return switch (expr.*) {
        .identifier => |ident| std.ascii.eqlIgnoreCase(ident, name),
        .unary => |un| exprReferencesIdentifier(un.expr, name),
        .binary => |bin| exprReferencesIdentifier(bin.left, name) or exprReferencesIdentifier(bin.right, name),
        .call_or_subscript => |call| blk: {
            if (std.ascii.eqlIgnoreCase(call.name, name)) break :blk true;
            for (call.args) |arg| {
                if (exprReferencesIdentifier(arg, name)) break :blk true;
            }
            break :blk false;
        },
        else => false,
    };
}

fn currentFunctionOriginalNameWithResultName(self: *const context.Context, name: []const u8) bool {
    if (self.unit.kind != .function or self.unit.result_name == null) return false;
    return std.ascii.eqlIgnoreCase(name, self.unit.name);
}

fn validateValueAttributeConflicts(self: *context.Context, name: []const u8) !void {
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    const is_dummy = symbols_mod.isDummyName(self, name);
    const is_function_result = self.unit.kind == .function and
        (std.ascii.eqlIgnoreCase(name, self.unit.name) or
            (self.unit.result_name != null and std.ascii.eqlIgnoreCase(name, self.unit.result_name.?)));
    if (!is_dummy) {
        if (sym.kind == .parameter) return emitValueConflict(self, "PARAMETER attribute conflicts with VALUE");
        if (sym.is_external) return emitValueConflict(self, "EXTERNAL attribute conflicts with VALUE");
        if (valueNameHasIntent(self, name)) return emitValueConflict(self, "INTENT attribute conflicts with VALUE");
        if (is_function_result) return emitValueConflict(self, "FUNCTION attribute conflicts with VALUE");
        if (sym.is_pointer) return emitValueConflict(self, "POINTER attribute conflicts with VALUE");
        if (sym.dims.len != 0) return emitValueConflict(self, "DIMENSION attribute conflicts with VALUE");
        const source = valueNameDeclarationSource(self, name) orelse self.current_decl_source orelse ast.DeclSource{};
        const message = std.fmt.allocPrint(
            self.arena,
            "Symbol '{s}' at (1) is not a dummy argument",
            .{name},
        ) catch "is not a dummy argument";
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        return error.UnexpectedTypeDecl;
    }
    if (is_function_result) return emitValueConflict(self, "FUNCTION attribute conflicts with VALUE");
    if (sym.dims.len != 0) return emitValueConflict(self, "DIMENSION attribute conflicts with VALUE");
    if (sym.is_pointer) return emitValueConflict(self, "POINTER attribute conflicts with VALUE");
    if (valueNameHasIntent(self, name)) return emitValueConflict(self, "INTENT attribute conflicts with VALUE");
    if (sym.is_external) return emitValueConflict(self, "EXTERNAL attribute conflicts with VALUE");
}

fn valueNameHasIntent(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (type_decl.intent == null) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .intent => |intent_decl| {
                for (intent_decl.names) |intent_name| {
                    if (std.ascii.eqlIgnoreCase(intent_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn valueNameDeclarationSource(self: *context.Context, name: []const u8) ?ast.DeclSource {
    for (self.unit.decls, 0..) |decl, idx| {
        const source: ast.DeclSource = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else .{};
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return source;
                }
            },
            .dimension => |dimension| {
                for (dimension.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return source;
                }
            },
            else => {},
        }
    }
    return null;
}

fn emitValueConflict(self: *context.Context, detail: []const u8) anyerror {
    const source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        detail,
        source.text,
    );
    return error.UnexpectedTypeDecl;
}
