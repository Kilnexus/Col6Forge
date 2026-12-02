const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const common_diag = @import("../../common/diagnostic.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const constants = @import("resolve_const.zig");
const resolve_expr = @import("resolve_expr.zig");
const type_kind_selector = @import("../type_kind_selector.zig");
const kind_selector_validation = @import("kind_selector_validation.zig");
const spec_helpers = @import("resolve_specs/helpers.zig");
const procedure_interfaces = @import("check_statements/procedure_interfaces.zig");
const common_entity_queries = @import("common_entity_queries.zig");
const decl_diag = @import("resolve_decls_diag_helpers.zig");
const decl_initializers = @import("resolve_decls_initializers.zig");
const procedure_decl_interfaces = @import("resolve_decls_procedure_interfaces.zig");
const spec_expr = @import("resolve_decls_spec_expr.zig");
const polymorphic_decls = @import("resolve_decls_polymorphic.zig");
const character_result = @import("resolve_decls_character_result.zig");
const parameter_shape = @import("resolve_decls_parameter_shape.zig");
const assumed_size = @import("assumed_size.zig");
const deferred_shape = @import("deferred_shape.zig");
const decl_scan = @import("decl_scan.zig");
const init_state = @import("declaration_initialization_state.zig");
const derived_type_parameters = @import("derived_type_parameters.zig");
const attribute_constraints = @import("resolve_decls_attribute_constraints.zig");
const declaration_history = @import("resolve_decls_declaration_history.zig");
const intrinsic_table = @import("intrinsics.zig");

const StorageClass = symbols.StorageClass;
const CharacterLengthKind = symbols.CharacterLengthKind;
pub const DeclarationAspect = declaration_history.DeclarationAspect;
pub const findPriorDeclaratorSource = declaration_history.findPriorDeclaratorSource;
pub fn applyTypeDecl(self: *context.Context, decl: ast.TypeDecl) !void {
    try attribute_constraints.validateTypeDecl(self, decl);
    if (decl.type_kind == .derived) {
        if (decl.derived_type_name) |derived_name| {
            if (!isFunctionResultTypeDecl(self, decl) and
                !derivedTypeNameKnown(self, derived_name) and
                !decl_scan.declaresNameLaterInCurrentUnit(self, derived_name))
            {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Derived type '{s}' at (1) has not been declared",
                    .{derived_name},
                ) catch "has not been declared";
                emitCurrentDeclDiagnostic(self, message);
                return error.DuplicateDeclaration;
            }
        }
    }
    if (decl.kind_selector) |selector| {
        if (selector.* == .substring) {
            emitCurrentDeclDiagnostic(self, "Unclassifiable statement at (1)");
        }
    }
    if (self.unit.kind == .function and self.unit.elemental and (decl.allocatable or decl.pointer)) {
        const result_name = self.unit.result_name orelse self.unit.name;
        for (decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
            const message = std.fmt.allocPrint(
                self.arena,
                "Elemental function result '{s}' at (1) shall not have an ALLOCATABLE or POINTER attribute",
                .{item.name},
            ) catch "shall not have an ALLOCATABLE or POINTER attribute";
            emitSourceDiagnostic(self, self.unit.source, message);
            return error.DuplicateDeclaration;
        }
    }
    if (decl.cray_pointee_names.len != 0) {
        try validateCrayPointerPointeeConflicts(self, decl);
    }
    if (decl.parameter and decl.bind_c) {
        emitCurrentDeclDiagnostic(self, "PARAMETER attribute conflicts with BIND(C) attribute");
        return error.DuplicateDeclaration;
    }
    if (decl.parameter and decl.save) {
        emitCurrentDeclDiagnostic(self, "PARAMETER attribute conflicts with SAVE");
        return error.DuplicateDeclaration;
    }
    var resolved_type = try resolvedDeclTypeSpec(self, decl.type_kind, decl.derived_type_name, decl.kind_selector, decl.polymorphic, decl.assumed_type);
    resolved_type = try derived_type_parameters.resolveInstanceForSpec(
        self,
        resolved_type,
        decl.derived_type_name,
        decl.derived_type_actuals,
        decl.derived_type_actuals_present,
    );
    resolved_type = resolved_type.withPolymorphic(decl.polymorphic).withAssumedType(decl.assumed_type);
    var first_err: ?anyerror = null;
    for (decl.items) |item| {
        var effective_type = resolved_type;
        var effective_item = item;
        if (decl.pointer and procedure_interfaces.isAbstractInterfaceProcedure(self, item.name)) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnosticDetailed(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.duplicate_declaration.code,
                "PROCEDURE POINTER attribute conflicts with ABSTRACT attribute",
                source.text,
                &.{.{ .text = "This name is already bound to an ABSTRACT interface procedure in the current scope." }},
                &.{.{ .text = "Rename the data pointer object or use a different explicit interface name." }},
            );
            return error.DuplicateDeclaration;
        }
        if (decl.type_kind == .character and decl.kind_selector == null) {
            if (try decl_initializers.isoCBindingCharacterKindShorthandType(self, item.char_len)) |shorthand_type| {
                effective_type = shorthand_type;
                effective_item.char_len = null;
            }
        }
        try validateDeclaratorDoesNotRedeclareLocalDerivedType(self, item.name);
        try applyDeclarator(self, effective_type, effective_item, .local, true, decl.allocatable, decl.pointer, decl.target, decl.contiguous, decl.parameter);
        if (item.init != null and !decl.pointer and initializerIsNullIntrinsic(item.init.?)) {
            emitCurrentDeclDiagnostic(self, "NULL appears on right-hand side of assignment");
            return error.InvalidInitializer;
        }
        if (decl.type_kind == .character and item.init != null and characterInitializerKindMismatch(self, decl, item)) {
            emitCurrentDeclDiagnostic(self, "Character initializer cannot be converted to the declared CHARACTER kind");
            return error.InvalidInitializer;
        }
        if (decl.intent != null and !declarationNameIsDummy(self, item.name)) {
            emitUndeclaredDummyImplicitTypeDiagnostics(self);
            const message = std.fmt.allocPrint(
                self.arena,
                "Symbol '{s}' at (1) is not a DUMMY variable",
                .{item.name},
            ) catch "is not a DUMMY variable";
            emitCurrentDeclDiagnostic(self, message);
            return error.InvalidArgumentCount;
        }
        const idx = symbols_mod.findSymbolIndex(self, item.name) orelse return error.UnknownSymbol;
        if (self.current_decl_source) |source| self.symbols.items[idx].declaration_owner_name = source.owner_name;
        const decl_is_unit_result_name = std.ascii.eqlIgnoreCase(item.name, self.unit.name) or
            (self.unit.result_name != null and std.ascii.eqlIgnoreCase(item.name, self.unit.result_name.?));
        if (!decl_is_unit_result_name and declarationNameIsDummy(self, item.name) and effective_type.polymorphic and
            !decl.allocatable and !decl.pointer)
        {
            for (effective_type.derived_type_parameters) |parameter| {
                if (parameter.attribute != .len or parameter.state != .deferred) continue;
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Polymorphic dummy argument '{s}' with a deferred LEN parameter requires either the POINTER or ALLOCATABLE attribute",
                    .{item.name},
                ) catch "Polymorphic dummy argument with a deferred LEN parameter requires either the POINTER or ALLOCATABLE attribute";
                self.setDiagnostic(
                    if (self.unit.source.line == 0) 1 else self.unit.source.line,
                    if (self.unit.source.column == 0) 1 else self.unit.source.column,
                    catalog.semantic.duplicate_declaration.code,
                    message,
                    self.unit.source.text,
                );
                if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                break;
            }
        }
        if (decl_is_unit_result_name and effective_type.polymorphic and !decl.allocatable and !decl.pointer and
            !declarationNameIsDummy(self, item.name))
        {
            const message = std.fmt.allocPrint(
                self.arena,
                "Function result '{s}' at (1) must be dummy, allocatable or pointer",
                .{item.name},
            ) catch "Function result must be dummy, allocatable or pointer";
            self.setDiagnostic(
                if (self.unit.source.line == 0) 1 else self.unit.source.line,
                if (self.unit.source.column == 0) 1 else self.unit.source.column,
                catalog.semantic.assignment_type_mismatch.code,
                message,
                self.unit.source.text,
            );
            if (!self.usesExplicitDiagnosticBag()) return error.AssignmentTypeMismatch;
        }
        if (decl.external and declarationCharacterConflictsWithNonCharacterKnownFunction(self, item.name, effective_type)) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Return type mismatch of function '{s}'; the declared character type does not match the known result type",
                .{item.name},
            ) catch "Return type mismatch of function";
            decl_diag.emitCurrentDeclSimpleDiagnostic(self, catalog.semantic.unexpected_type_decl.code, message);
            return error.UnexpectedTypeDecl;
        }
        if (!decl.external and !decl_is_unit_result_name and declarationCharLenConflictsWithKnownFunction(self, item.name, effective_type)) {
            decl_diag.emitCurrentDeclSimpleDiagnostic(
                self,
                catalog.semantic.invalid_char_len.code,
                "Character length mismatch between declaration and function result",
            );
        }
        if (decl.parameter) self.symbols.items[idx].kind = .parameter;
        if (decl.protected) self.symbols.items[idx].is_protected = true;
        if (decl.parameter and
            self.symbols.items[idx].isCharacter() and
            self.symbols.items[idx].effectiveCharLenKind() == .assumed)
        {
            if (item.init) |initializer| {
                if (decl_initializers.characterExprLogicalLen(self, initializer)) |len| {
                    self.symbols.items[idx].applyTypeSpec(
                        self.symbols.items[idx].type_spec.withCharacterLength(.constant, len),
                    );
                }
            }
        }
        validateElementalDummyDeclaration(self, decl, effective_item, self.symbols.items[idx]) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        validateValueIntentDeclaration(self, decl) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        validateElementalFunctionResultDeclaration(self, decl, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        validateFunctionResultInitializer(self, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        validateAutomaticObjectSave(self, decl, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        validateFunctionResultSave(self, decl, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        character_result.validateDeferredFunctionResult(self, decl, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        character_result.validateOptionalDummyLength(self, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        decl_initializers.validateStructureConstructorComponentSpecs(self, effective_item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        try parameter_shape.validateTypeDecl(self, decl, effective_item);
        try assumed_size.validateDerivedIntentOutAssumedSizeDummy(self, decl, effective_item, effective_type);
        decl_initializers.validateOldStyleInitializer(self, effective_item, self.symbols.items[idx]) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        polymorphic_decls.validateTypeDecl(self, decl, effective_type, self.symbols.items[idx]) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        polymorphic_decls.validateInitializer(self, decl, effective_type, item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        if (decl.external) {
            self.symbols.items[idx].is_external = true;
            decl_initializers.validateExternalProcedureInitializer(self, item) catch |err| {
                if (!self.usesExplicitDiagnosticBag()) return err;
                if (first_err == null) first_err = err;
                continue;
            };
            try validateExternalCharacterDeclarator(self, self.symbols.items[idx], item);
        }
        try validateKnownFunctionResultDeclaration(self, self.symbols.items[idx], true);
        decl_initializers.validateCharacterArrayConstructorInitializer(self, self.symbols.items[idx], item.init) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        decl_initializers.validateArrayInitializerShape(self, self.symbols.items[idx], item.init) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        decl_initializers.validateDataPointerInitializer(
            self,
            decl,
            effective_type,
            effective_item,
            self.symbols.items[idx].storage,
        ) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
        if (!decl.pointer) {
            decl_initializers.validateDeclaratorInitializer(self, item.name, item.init) catch |err| {
                if (!self.usesExplicitDiagnosticBag()) return err;
                if (first_err == null) first_err = err;
                continue;
            };
        }
        if (!decl.parameter and item.init != null) try init_state.markInitialized(self, item.name);
    }
    if (first_err) |err| return err;
}

fn validateDeclaratorDoesNotRedeclareLocalDerivedType(self: *context.Context, name: []const u8) !void {
    if (!symbols_mod.hasLocalDerivedType(self, name)) return;
    const derived = symbols_mod.lookupDerivedType(self, name) orelse return;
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

fn validateValueIntentDeclaration(self: *context.Context, decl: ast.TypeDecl) !void {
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

fn validateFunctionResultInitializer(self: *context.Context, item: ast.Declarator) !void {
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

fn validateFunctionResultSave(self: *context.Context, decl: ast.TypeDecl, item: ast.Declarator) !void {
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

fn validateElementalFunctionResultDeclaration(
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

fn validateElementalDummyDeclaration(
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

fn emitCurrentDeclDiagnostic(self: *context.Context, message: []const u8) void {
    const source = self.current_decl_source orelse ast.DeclSource{};
    emitSourceDiagnostic(self, source, message);
}

fn emitSourceDiagnostic(self: *context.Context, source: ast.DeclSource, message: []const u8) void {
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        source.text,
    );
}

pub fn validateDeclaratorInitializer(self: *context.Context, target_name: []const u8, init_expr: ?*ast.Expr) !void {
    return decl_initializers.validateDeclaratorInitializer(self, target_name, init_expr);
}
fn characterExprLogicalLen(self: *context.Context, expr: *ast.Expr) ?usize {
    return decl_initializers.characterExprLogicalLen(self, expr);
}

pub fn applyProcedureDecl(self: *context.Context, decl: ast.ProcedureDecl) !void {
    try procedure_decl_interfaces.validateProcedureDecl(self, decl);
    if (decl.save and !decl.pointer) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnosticStructured(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            "SAVE attribute conflicts with PROCEDURE attribute",
            source.text,
            "conflicting declaration here",
            &.{},
            &.{},
            &.{},
        );
        return error.DuplicateDeclaration;
    }
    var first_err: ?anyerror = null;
    for (decl.items) |item| {
        if (decl.pointer and self.unit.kind == .function and self.unit.result_name == null and
            std.ascii.eqlIgnoreCase(item.name, self.unit.name) and procedureInterfaceNamesIntrinsic(decl.interface))
        {
            const message = std.fmt.allocPrint(
                self.arena,
                "Procedure pointer '{s}' is a function result without a RESULT clause",
                .{item.name},
            ) catch "Procedure pointer is a function result";
            emitCurrentDeclDiagnostic(self, message);
            return error.DuplicateDeclaration;
        }
        if (common_entity_queries.currentUnitDeclaresCommonEntity(self.unit, item.name)) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnosticStructured(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.duplicate_declaration.code,
                "PROCEDURE attribute conflicts with COMMON attribute",
                source.text,
                "conflicting declaration here",
                &.{.{ .text = "A COMMON block entity cannot also be declared with the PROCEDURE attribute." }},
                &.{.{ .text = "Remove the PROCEDURE declaration or take the entity out of the COMMON block." }},
                &.{},
            );
            return error.DuplicateDeclaration;
        }
        const resolved = try resolveProcedureDeclarator(self, decl.interface, item.name);
        const interface_elemental = if (resolved.sig) |sig|
            sig.elemental
        else switch (decl.interface) {
            .name => |interface_name| intrinsicInterfaceIsElemental(interface_name),
            else => false,
        };
        if (decl.pointer) {
            if (interface_elemental) {
                const source = self.current_decl_source orelse ast.DeclSource{};
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Procedure pointer '{s}' at .1. shall not be elemental",
                    .{item.name},
                ) catch "Procedure pointer shall not be elemental";
                self.setDiagnosticDetailed(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.duplicate_declaration.code,
                    message,
                    source.text,
                    &.{.{ .text = "An ELEMENTAL procedure cannot be the declared interface of a procedure pointer object." }},
                    &.{.{ .text = "Use a non-ELEMENTAL explicit interface for this procedure pointer declaration." }},
                );
                return error.DuplicateDeclaration;
            }
        } else if (interface_elemental and declarationNameIsDummy(self, item.name)) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Dummy procedure '{s}' at .1. shall not be elemental",
                .{item.name},
            ) catch "Dummy procedure shall not be elemental";
            self.setDiagnosticDetailed(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.duplicate_declaration.code,
                message,
                source.text,
                &.{.{ .text = "An ELEMENTAL procedure cannot be the declared interface of a dummy procedure." }},
                &.{.{ .text = "Use a non-ELEMENTAL explicit interface for this dummy procedure declaration." }},
            );
            return error.DuplicateDeclaration;
        }
        try applyDeclarator(self, resolved.type_spec, item, .local, resolved.explicit_type, false, decl.pointer, false, false, false);

        const idx = symbols_mod.findSymbolIndex(self, item.name) orelse return error.UnknownSymbol;
        var sym = &self.symbols.items[idx];
        if (decl.interface != .none) sym.type_explicit = true;
        if (decl.interface != .none) sym.type_explicit = true;
        if (sym.storage == .common) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnosticStructured(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.duplicate_declaration.code,
                "PROCEDURE attribute conflicts with COMMON attribute",
                source.text,
                "conflicting declaration here",
                &.{.{ .text = "A COMMON block entity cannot also be declared with the PROCEDURE attribute." }},
                &.{.{ .text = "Remove the PROCEDURE declaration or take the entity out of the COMMON block." }},
                &.{},
            );
            return error.DuplicateDeclaration;
        }
        try validateKnownFunctionResultDeclaration(self, sym.*, false);
        if (resolved.kind) |kind| {
            sym.kind = kind;
        }
        if (sym.storage == .dummy or !decl.pointer) {
            sym.is_external = true;
        }
        decl_initializers.validateProcedurePointerInitializer(self, decl, item) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            continue;
        };
    }
    if (first_err) |err| return err;
}

// Declarations in a procedure with ENTRY are shared. A name can therefore be
// declared with dummy-only attributes (for example `a(*)`) even when the
// current ENTRY does not list it as a dummy argument.
fn isProcedureDummyName(self: *context.Context, name: []const u8) bool {
    for (self.unit.args) |arg| {
        if (std.ascii.eqlIgnoreCase(arg, name)) return true;
    }
    for (self.unit.procedure_dummy_names) |arg| {
        if (std.ascii.eqlIgnoreCase(arg, name)) return true;
    }
    return false;
}

// applyDeclarator mutates the symbol table entry for `item.name` in-place.
// It may set type, dimensions, storage class, and CHARACTER length depending
// on declaration context.
pub fn applyDeclarator(
    self: *context.Context,
    type_spec: symbols.TypeSpec,
    item: ast.Declarator,
    storage: StorageClass,
    explicit_type: bool,
    allocatable: bool,
    pointer: bool,
    target: bool,
    contiguous: bool,
    allow_parameter_implied_shape: bool,
) !void {
    try validateConcreteAbstractTypeUse(self, type_spec);
    const idx = try symbols_mod.ensureDeclaredSymbol(self, item.name);
    const imported_decl = if (self.current_decl_source) |src| src.owner_name != null else false;
    if (!imported_decl) {
        for (self.unit.use_imports) |use_stmt| {
            if (!std.ascii.eqlIgnoreCase(use_stmt.module_name, item.name)) continue;
            const message = std.fmt.allocPrint(
                self.arena,
                "Symbol '{s}' at (1) cannot have a type; it is the name of a used module",
                .{item.name},
            ) catch "cannot have a type";
            decl_diag.emitCurrentDeclSimpleDiagnostic(self, catalog.semantic.unexpected_type_decl.code, message);
            return error.UnexpectedTypeDecl;
        }
    }
    var sym = &self.symbols.items[idx];
    if (explicit_type and sym.type_explicit) {
        declaration_history.emitDuplicateDeclaratorDiagnostic(self, item.name, .explicit_type);
        return error.DuplicateDeclaration;
    }
    if (explicit_type) {
        sym.applyTypeSpec(type_spec);
        sym.type_explicit = true;
    } else if (!sym.type_explicit) {
        sym.applyTypeSpec(type_spec);
    }
    if (item.dims.len > 0) {
        if (sym.dims.len > 0) {
            // Do not silently overwrite previously declared shape.
            declaration_history.emitDuplicateDeclaratorDiagnostic(self, item.name, .dimensions);
            return error.DuplicateDeclaration;
        }
        try assumed_size.validateDeclaratorDims(self, item, if (sym.storage == .dummy or isProcedureDummyName(self, item.name)) .dummy else storage, allow_parameter_implied_shape);
        sym.dims = item.dims;
        spec_expr.validateDeclaratorDimensionExprs(self, item.dims) catch |err| {
            if (symbols_mod.findSymbolIndex(self, item.name)) |invalid_idx| self.symbols.items[invalid_idx].invalid_dimensions = true;
            return err;
        };
    }
    if (storage == .common) {
        sym.storage = .common;
    } else if (sym.storage != .dummy and sym.storage != .common) {
        sym.storage = storage;
    }
    if (item.dims.len != 0 and dimsReferenceDummy(self, item.dims) and unitDeclaresCommonName(self, item.name)) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            std.fmt.allocPrint(
                self.arena,
                "Automatic object '{s}' at (1) cannot appear in COMMON block",
                .{item.name},
            ) catch "Automatic object cannot appear in COMMON block",
            source.text,
        );
        return error.DuplicateDeclaration;
    }
    if (allocatable) {
        sym.is_allocatable = true;
        if (sym.dims.len != 0 and !deferred_shape.hasDeferredShape(sym.dims)) {
            emitDescriptorArrayShapeDiagnostic(self, "ALLOCATABLE");
            return error.DuplicateDeclaration;
        }
    }
    if (pointer) {
        sym.is_pointer = true;
        if (sym.dims.len != 0 and !deferred_shape.hasDeferredShape(sym.dims)) {
            emitDescriptorArrayShapeDiagnostic(self, "POINTER");
            return error.DuplicateDeclaration;
        }
    }
    if (target) {
        sym.is_target = true;
    }
    if (contiguous) {
        if (item.dims.len == 0) {
            emitContiguousArrayRequirementDiagnostic(self, item.name);
            return error.InvalidArgumentCount;
        }
        sym.contiguous = true;
    }
    if (item.no_arg_check) {
        sym.no_arg_check = true;
    }
    if (sym.type_spec.assumed_type and sym.storage != .dummy) {
        const decl_source = self.current_decl_source orelse ast.DeclSource{};
        const message = std.fmt.allocPrint(
            self.arena,
            "Assumed type of variable '{s}' is only permitted for dummy arguments",
            .{item.name},
        ) catch "Assumed type of variable is only permitted for dummy arguments";
        self.setDiagnosticDetailed(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.invalid_unlimited_polymorphic_entity.code,
            message,
            decl_source.text,
            &.{.{ .text = "TYPE(*) may only describe an assumed-type dummy argument." }},
            &.{.{ .text = "Move this entity into a dummy argument list or use a concrete TYPE declaration." }},
        );
        if (!self.usesExplicitDiagnosticBag()) return error.InvalidUnlimitedPolymorphicEntity;
        return;
    }

    // Use the resolved symbol type after declaration merge. Non-type declarations
    // (e.g. COMMON/DIMENSION) must not accidentally erase CHARACTER length.
    if (!sym.isCharacter()) {
        sym.applyTypeSpec(sym.type_spec.withCharacterLength(.none, null));
        return;
    }

    var length: usize = if (sym.effectiveCharLenKind() == .constant)
        sym.effectiveCharLen() orelse 1
    else
        1;
    if (item.char_len_deferred) {
        if (allowsDeferredCharacterLength(self, sym.*)) {
            sym.applyTypeSpec(sym.type_spec.withCharacterLength(.deferred, null));
            return;
        }
        return error.InvalidCharLen;
    }
    if (item.char_len) |len_expr| {
        if (len_expr.* == .literal and len_expr.literal.kind == .assumed_size) {
            if (sym.storage == .dummy and (sym.is_allocatable or sym.is_pointer) and sym.dims.len == 0) {
                decl_diag.emitCurrentDeclSimpleDiagnostic(
                    self,
                    catalog.semantic.invalid_char_len.code,
                    "Allocatable or pointer dummy argument at (1) cannot have assumed character length; use deferred length (:)",
                );
                return error.InvalidCharLen;
            }
            sym.applyTypeSpec(sym.type_spec.withCharacterLength(.assumed, null));
            return;
        }
        const runtime_char_len_ok = allowsNonConstantCharacterLengthExpr(self, sym.*);
        if (runtime_char_len_ok)
            try spec_expr.validateRuntimeCharacterLengthExpr(self, len_expr)
        else
            try spec_expr.validateRestrictedSpecExpr(self, len_expr);
        if (try constants.evalConst(self, len_expr)) |value| {
            switch (value) {
                .integer => |int_val| {
                    length = if (int_val < 0) 0 else @as(usize, @intCast(int_val));
                },
                .real, .complex, .logical, .string => {
                    if (!decl_diag.emitCharacterLenTypingDiagnostic(self, len_expr)) {
                        decl_diag.emitCharacterLenScalarIntegerDiagnostic(self);
                    }
                    return error.InvalidCharLen;
                },
            }
        } else {
            // Explicit LEN expressions inside procedures may denote automatic
            // CHARACTER objects whose length is only known at entry.
            if (runtime_char_len_ok) {
                if (spec_expr.runtimeCharacterLengthHasNoImplicitType(self, len_expr)) {
                    decl_diag.emitUnitNoImplicitDiagnostic(self);
                    decl_diag.emitCharacterLenScalarIntegerDiagnostic(self);
                    return error.InvalidCharLen;
                }
                sym.applyTypeSpec(sym.type_spec.withCharacterLength(.deferred, null));
                return;
            }
            if (!decl_diag.emitCharacterLenTypingDiagnostic(self, len_expr)) {
                decl_diag.emitCharacterLenScalarIntegerDiagnostic(self);
            }
            return error.InvalidCharLen;
        }
    } else if (!explicit_type and sym.effectiveCharLenKind() != .constant) {
        if (symbols_mod.implicitCharLen(self, item.name)) |implicit_len| {
            length = implicit_len;
        }
    }
    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, length));
}

fn emitDescriptorArrayShapeDiagnostic(self: *context.Context, attr_name: []const u8) void {
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    const message = std.fmt.allocPrint(
        self.arena,
        "{s} array must have a deferred shape or assumed rank",
        .{attr_name},
    ) catch "array must have a deferred shape or assumed rank";
    const help = std.fmt.allocPrint(
        self.arena,
        "Use ':' or assumed-rank form for each {s} array dimension.",
        .{attr_name},
    ) catch "Use ':' or assumed-rank form for each descriptor array dimension.";
    self.setDiagnosticDetailed(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        decl_source.text,
        &.{.{ .text = "A POINTER or ALLOCATABLE array declaration may not use explicit shape bounds." }},
        &.{.{ .text = help }},
    );
}

fn emitContiguousArrayRequirementDiagnostic(
    self: *context.Context,
    target_name: []const u8,
) void {
    const current_decl = self.current_decl_source orelse return;
    const line = if (current_decl.line == 0) 1 else current_decl.line;
    const column = if (current_decl.column == 0) 1 else current_decl.column;
    const message = std.fmt.allocPrint(self.arena, "'{s}' has the CONTIGUOUS attribute but is not an array", .{target_name}) catch "Entity has the CONTIGUOUS attribute but is not an array";
    self.setDiagnosticDetailed(
        line,
        column,
        catalog.semantic.invalid_argument_count.code,
        message,
        current_decl.text,
        &.{.{ .text = "CONTIGUOUS is only valid on array entities in the declaration model." }},
        &.{.{ .text = "Add an array declarator, or drop CONTIGUOUS from the scalar declaration." }},
    );
}

fn declarationCharacterConflictsWithNonCharacterKnownFunction(
    self: *context.Context,
    name: []const u8,
    spec: symbols.TypeSpec,
) bool {
    const known = symbols_mod.lookupKnownFunctionResolvedSpec(self, name);
    if (spec.lowered_kind != .character) return false;
    const value = known orelse return false;
    return value.lowered_kind != .character;
}

fn declarationCharLenConflictsWithKnownFunction(
    self: *context.Context,
    name: []const u8,
    spec: symbols.TypeSpec,
) bool {
    if (spec.lowered_kind != .character or spec.char_len_kind != .constant) return false;
    const declared_len = spec.char_len orelse return false;
    const known = symbols_mod.lookupKnownFunctionResolvedSpec(self, name) orelse return false;
    if (known.lowered_kind != .character or known.char_len_kind != .constant) return false;
    const known_len = known.char_len orelse return false;
    if (declared_len != known_len) std.debug.print("DBG charlen name={s} unit={s} declared={d} known={d} kind_d={s} kind_k={s}\n", .{ name, self.unit.name, declared_len, known_len, @tagName(spec.char_len_kind), @tagName(known.char_len_kind) });
    return declared_len != known_len;
}

fn validateConcreteAbstractTypeUse(self: *context.Context, type_spec: symbols.TypeSpec) !void {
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

fn validateExternalCharacterDeclarator(
    self: *context.Context,
    sym: symbols.Symbol,
    item: ast.Declarator,
) !void {
    if (!sym.isCharacter()) return;
    const known_spec = symbols_mod.lookupKnownFunctionResolvedSpec(self, sym.name) orelse return;
    if (known_spec.lowered_kind != .character or known_spec.char_len_kind != .constant) return;
    const len_expr = item.char_len orelse return;
    if (item.char_len_deferred) {
        decl_diag.emitExternalCharacterLenDiagnostic(self);
        return error.InvalidCharLen;
    }
    if (len_expr.* == .literal and len_expr.literal.kind == .assumed_size) return;
    if (try constants.evalConst(self, len_expr)) |_| return;
    decl_diag.emitExternalCharacterLenDiagnostic(self);
    return error.InvalidCharLen;
}

fn validateKnownFunctionResultDeclaration(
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

fn allowsDeferredCharacterLength(self: *context.Context, sym: symbols.Symbol) bool {
    if (sym.storage == .dummy) return true;
    if (sym.kind == .function) return true;
    if (self.unit.kind == .function) {
        const result_name = self.unit.result_name orelse self.unit.name;
        if (std.ascii.eqlIgnoreCase(sym.name, result_name)) return true;
    }
    if (sym.is_allocatable) return true;
    if (sym.is_pointer) return true;
    return false;
}

fn allowsNonConstantCharacterLengthExpr(self: *context.Context, sym: symbols.Symbol) bool {
    if (allowsDeferredCharacterLength(self, sym)) return true;
    if (sym.storage != .local) return false;
    return self.unit.kind == .subroutine or self.unit.kind == .function;
}

const ResolvedProcedureDecl = struct {
    type_spec: symbols.TypeSpec,
    explicit_type: bool,
    kind: ?symbols.SymbolKind = null,
    sig: ?context.Context.ProcedureSig = null,
    interface_name: ?[]const u8 = null,
};

fn resolveProcedureDeclarator(
    self: *context.Context,
    procedure_interface: ast.ProcedureInterface,
    item_name: []const u8,
) !ResolvedProcedureDecl {
    return switch (procedure_interface) {
        .none => .{
            .type_spec = symbols_mod.implicitTypeSpec(self, item_name),
            .explicit_type = false,
            .kind = .subroutine,
        },
        .name => |name| blk: {
            if (symbols_mod.lookupKnownProcedureSig(self, name) orelse procedure_interfaces.visibleSpecificInterfaceSig(self, name)) |sig| {
                const kind: symbols.SymbolKind = switch (sig.kind) {
                    .module => .variable,
                    .function => .function,
                    .subroutine => .subroutine,
                    else => .variable,
                };
                const type_spec = if (sig.kind == .function)
                    symbols_mod.lookupKnownFunctionResolvedSpec(self, name) orelse symbols_mod.implicitTypeSpec(self, item_name)
                else
                    symbols_mod.implicitTypeSpec(self, item_name);
                break :blk .{
                    .type_spec = type_spec,
                    .explicit_type = sig.kind == .function,
                    .kind = kind,
                    .sig = sig,
                    .interface_name = name,
                };
            }
            break :blk .{
                .type_spec = symbols_mod.implicitTypeSpec(self, item_name),
                .explicit_type = false,
                .interface_name = name,
            };
        },
        .type_spec => |type_spec| .{
            .type_spec = try derived_type_parameters.resolveInstanceForSpec(
                self,
                try resolvedDeclTypeSpec(
                    self,
                    type_spec.type_kind,
                    type_spec.derived_type_name,
                    type_spec.kind_selector,
                    type_spec.polymorphic,
                    type_spec.assumed_type,
                ),
                type_spec.derived_type_name,
                type_spec.derived_type_actuals,
                type_spec.derived_type_actuals_present,
            ),
            .explicit_type = true,
            .kind = .function,
        },
    };
}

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

fn unitDeclaresCommonName(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .common) continue;
        for (decl.common.blocks) |block| {
            for (block.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
            }
        }
    }
    return false;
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

fn validateAutomaticObjectSave(self: *context.Context, decl: ast.TypeDecl, item: ast.Declarator) !void {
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
        if (commonBlockDeclaresName(self.unit, pointee)) {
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

pub fn unitDeclaresCrayPointee(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        for (decl.type_decl.cray_pointee_names) |pointee| {
            if (std.ascii.eqlIgnoreCase(pointee, name)) return true;
        }
    }
    return false;
}

fn commonBlockDeclaresName(unit: ast.ProgramUnit, name: []const u8) bool {
    for (unit.decls) |decl| {
        if (decl != .common) continue;
        for (decl.common.blocks) |block| {
            for (block.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
            }
        }
    }
    return false;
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

fn characterInitializerKindMismatch(self: *context.Context, decl: ast.TypeDecl, item: ast.Declarator) bool {
    const init_expr = item.init orelse return false;
    if (init_expr.* != .call_or_subscript) return false;
    const call = init_expr.call_or_subscript;
    if (!std.ascii.eqlIgnoreCase(call.name, "char") and !std.ascii.eqlIgnoreCase(call.name, "achar")) return false;
    if (call.args.len != 2) return false;
    const kind_value = characterKindSelectorValue(self, call.args[1]) orelse return false;
    const declared_kind = characterKindSelectorValue(self, decl.kind_selector) orelse 1;
    return kind_value != declared_kind;
}

fn characterKindSelectorValue(self: *context.Context, expr_maybe: ?*ast.Expr) ?i64 {
    const expr = expr_maybe orelse return null;
    const value = constants.evalConst(self, expr) catch return null;
    const const_value = value orelse return null;
    return switch (const_value) {
        .integer => |v| v,
        else => null,
    };
}

fn initializerIsNullIntrinsic(expr: *ast.Expr) bool {
    if (expr.* != .call_or_subscript) return false;
    return std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "null");
}

fn procedureInterfaceNamesIntrinsic(interface: ast.ProcedureInterface) bool {
    return switch (interface) {
        .name => |name| symbols_mod.isIntrinsicName(name),
        else => false,
    };
}

fn emitUndeclaredDummyImplicitTypeDiagnostics(self: *context.Context) void {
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

fn findDerivedTypeDefSourceForName(self: *context.Context, name: []const u8) ?ast.DeclSource {
    for (self.unit.decls, 0..) |decl, idx| {
        if (decl != .derived_type_def) continue;
        if (!std.ascii.eqlIgnoreCase(decl.derived_type_def.name, name)) continue;
        if (idx < self.unit.decl_sources.len) return self.unit.decl_sources[idx];
        return ast.DeclSource{};
    }
    return null;
}

fn derivedTypeNameKnown(self: *context.Context, name: []const u8) bool {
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

fn isFunctionResultTypeDecl(self: *context.Context, decl: ast.TypeDecl) bool {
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

const NonElementalIntrinsicNames = std.StaticStringMap(void).initComptime(.{
    .{ "MATMUL", {} },    .{ "SPREAD", {} },  .{ "RESHAPE", {} },
    .{ "TRANSPOSE", {} }, .{ "PACK", {} },    .{ "UNPACK", {} },
    .{ "CSHIFT", {} },    .{ "EOSHIFT", {} }, .{ "SUM", {} },
    .{ "PRODUCT", {} },   .{ "MAXVAL", {} },  .{ "MINVAL", {} },
    .{ "MAXLOC", {} },    .{ "MINLOC", {} },  .{ "COUNT", {} },
    .{ "ANY", {} },       .{ "ALL", {} },     .{ "DOT_PRODUCT", {} },
    .{ "TRANSFER", {} },  .{ "NULL", {} },    .{ "FINDLOC", {} },
    .{ "NORM2", {} },
});

fn intrinsicInterfaceIsElemental(name: []const u8) bool {
    if (!intrinsic_table.isIntrinsicName(name)) return false;
    return NonElementalIntrinsicNames.get(name) == null;
}
