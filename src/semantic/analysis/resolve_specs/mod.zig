const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const decl_queries = @import("../../../ast/decl_queries.zig");
const common_diag = @import("../../../common/diagnostic.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const constants = @import("../resolve_const.zig");
const expressions = @import("../resolve_expr.zig");
const decls = @import("../resolve_decls.zig");
const bind_entities = @import("bind_entities.zig");
const check_const = @import("../check_const.zig");
const helpers = @import("helpers.zig");
const interfaces = @import("interfaces.zig");
const namelist = @import("namelist.zig");
const equivalence = @import("equivalence.zig");
const procedure_interfaces = @import("../check_statements/procedure_interfaces.zig");
const assumed_size = @import("../assumed_size.zig");
const decl_scan = @import("../decl_scan.zig");
const init_state = @import("../declaration_initialization_state.zig");
const spec_expr = @import("../resolve_decls_spec_expr.zig");
const decl_name_queries = @import("../decl_name_queries.zig");
const validation_helpers = @import("validation_helpers.zig");
const initializer_array_limits = @import("../initializer_array_limits.zig");

const resolvedDeclTypeSpec = helpers.resolvedDeclTypeSpec;
const ensureImplicitRuleNoOverlap = helpers.ensureImplicitRuleNoOverlap;
const setAttributeConflictDiagnostic = helpers.setAttributeConflictDiagnostic;
const setInvalidEquivalenceDiagnostic = helpers.setInvalidEquivalenceDiagnostic;
const setSourceDiagnostic = helpers.setSourceDiagnostic;
const setParameterTypeMismatchDiagnostic = helpers.setParameterTypeMismatchDiagnostic;
const setParameterOverflowDiagnostic = helpers.setParameterOverflowDiagnostic;
const hasCurrentUnitExplicitInterfaceProcedure = helpers.hasCurrentUnitExplicitInterfaceProcedure;
const hasCommonBlock = helpers.hasCommonBlock;
const applyImplicitRuleToExistingSymbols = helpers.applyImplicitRuleToExistingSymbols;
const EquivalenceDesignator = equivalence.EquivalenceDesignator;
const EquivalenceDesignatorKey = equivalence.EquivalenceDesignatorKey;
const equivalenceTypeCompatible = equivalence.equivalenceTypeCompatible;
const equivalenceConnected = equivalence.equivalenceConnected;
const unionEquivalence = equivalence.unionEquivalence;
const subNoOverflow = equivalence.subNoOverflow;

fn reportParameterCoercionError(
    self: *context.Context,
    name: []const u8,
    kind: ast.TypeKind,
    value: symbols.ConstValue,
    err: anyerror,
) void {
    if (err == error.ParameterTypeMismatch) {
        setParameterTypeMismatchDiagnostic(self, name, kind, value);
        return;
    }
    if (err == error.ArithmeticOverflow) setParameterOverflowDiagnostic(self, name, kind, value);
}

pub fn applySpec(self: *context.Context, decl: ast.Decl) !void {
    switch (decl) {
        .implicit => |imp| {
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
        },
        .procedure => return error.UnexpectedTypeDecl,
        .bind_entity => |bind_entity_decl| {
            try bind_entities.applyBindEntity(self, bind_entity_decl);
        },
        .derived_type_def => |derived| {
            if (isImportedPreludeDecl(self)) return;
            try validation_helpers.validateDerivedTypeDef(self, derived);
        },
        .import => |import_decl| try namelist.apply(self, import_decl),
        .intent => |intent_decl| {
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
        },
        .optional => {},
        .value => |value_decl| {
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
        },
        .interface_block => |interface_block| {
            try interfaces.validateExplicitInterfaceBlock(self, interface_block);
        },
        .dimension => |dim| {
            const standalone_attribute = dim.target or dim.asynchronous or dim.volatile_attr;
            for (dim.items) |item| {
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
        },
        .parameter => |param| {
            for (param.assigns) |assign| {
                if (helpers.entityHasSaveAttribute(self.unit, assign.name)) {
                    setAttributeConflictDiagnostic(self, "PARAMETER attribute conflicts with SAVE");
                    return error.DuplicateDeclaration;
                }
                if (init_state.initializedSource(self, assign.name) != null) {
                    setAttributeConflictDiagnostic(self, "Initializing already initialized variable");
                    return error.DuplicateDeclaration;
                }
                const idx = try symbols_mod.ensureDeclaredSymbol(self, assign.name);
                var sym = &self.symbols.items[idx];
                sym.kind = .parameter;
                sym.storage = .local;
                if (sym.isCharacter() and characterParameterInitializerKindMismatch(self, sym.*, assign.value)) {
                    setAttributeConflictDiagnostic(self, "Character parameter initializer cannot be converted to the declared CHARACTER kind");
                    return error.InvalidArgumentCount;
                }
                try initializer_array_limits.validate(self, assign.name, assign.value);
                if (sym.dims.len != 0) {
                    if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
                        if (inferCharacterParameterLength(self, assign.value)) |char_len| {
                            sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, char_len));
                        }
                    }
                    continue;
                }
                if (parameterValueIllegalBozIntrinsicMessage(assign.value)) |message| {
                    setSourceDiagnostic(self, self.current_decl_source orelse ast.DeclSource{}, message);
                    return error.InvalidArgumentCount;
                }
                const assigned_value = check_const.checkParameterAssign(self, assign) catch |err| {
                    if (err == error.ParameterNotConstant) {
                        helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{assign.name});
                    }
                    return err;
                };
                const const_val = check_const.coerceParameterValue(
                    self,
                    sym.type_spec,
                    assigned_value,
                ) catch |err| {
                    reportParameterCoercionError(self, assign.name, sym.loweredKind(), assigned_value, err);
                    return err;
                };
                sym.const_value = const_val;

                if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
                    switch (const_val) {
                        .string => |bytes| {
                            sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, constStringLogicalLen(bytes)));
                        },
                        else => {
                            sym.applyTypeSpec(sym.type_spec.withCharacterLength(sym.effectiveCharLenKind(), null));
                        },
                    }
                }
            }
        },
        .common => |common| {
            var seen_common_items = std.StringHashMap(void).init(self.arena);
            var first_error: ?anyerror = null;
            for (common.blocks) |block| {
                for (block.items) |item| {
                    if (!commonCharacterLengthIsConstant(self, item.name)) {
                        const message = std.fmt.allocPrint(
                            self.arena,
                            "COMMON object '{s}' at (1) must have constant character length",
                            .{item.name},
                        ) catch "COMMON object at (1) must have constant character length";
                        setAttributeConflictDiagnostic(self, message);
                        if (!self.usesExplicitDiagnosticBag()) return error.InvalidArgumentCount;
                        if (first_error == null) first_error = error.InvalidArgumentCount;
                    }
                }
            }
            for (common.blocks) |block| {
                for (block.items) |item| {
                    if (decl_name_queries.unitDeclaresName(self.unit, item.name, .cray_pointee)) {
                        const message = std.fmt.allocPrint(
                            self.arena,
                            "Cray pointee '{s}' at (1) conflicts with COMMON",
                            .{item.name},
                        ) catch "Cray pointee at (1) conflicts with COMMON";
                        setAttributeConflictDiagnostic(self, message);
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                    }
                }
            }
            for (common.blocks) |block| {
                for (block.items) |item| {
                    validateCommonDerivedConstraint(self, item.name);
                }
                if (block.name) |block_name| {
                    if (symbols_mod.findSymbolIndex(self, block_name)) |name_idx| {
                        if (self.symbols.items[name_idx].kind == .parameter) {
                            const message = std.fmt.allocPrint(
                                self.arena,
                                "COMMON block '{s}' at (1) is used as PARAMETER at (2)",
                                .{block_name},
                            ) catch "COMMON block is used as PARAMETER";
                            setAttributeConflictDiagnostic(self, message);
                        }
                    }
                    if (symbols_mod.isIntrinsicName(block_name)) {
                        const message = std.fmt.allocPrint(
                            self.arena,
                            "COMMON block '{s}' at (1) is also an intrinsic procedure",
                            .{block_name},
                        ) catch "COMMON block is also an intrinsic procedure";
                        setAttributeConflictDiagnostic(self, message);
                    }
                    if (symbols_mod.findSymbolIndex(self, block_name)) |idx| {
                        const sym = self.symbols.items[idx];
                        if (sym.kind == .parameter or sym.is_intrinsic) {
                            setAttributeConflictDiagnostic(self, "COMMON block name conflicts with existing symbol");
                            if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                            if (first_error == null) first_error = error.DuplicateDeclaration;
                            continue;
                        }
                    }
                }
                for (block.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, self.unit.name)) {
                        const source = self.unit.source;
                        self.setDiagnostic(
                            if (source.line == 0) 1 else source.line,
                            if (source.column == 0) 1 else source.column,
                            catalog.semantic.duplicate_declaration.code,
                            "Name is also the name of the current program unit",
                            source.text,
                        );
                        setAttributeConflictDiagnostic(self, "Current program unit cannot appear in a COMMON block");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (symbols_mod.hasKnownHostDerivedType(self, item.name) and
                        symbols_mod.findSymbolIndex(self, item.name) == null and
                        !decl_scan.declaresNameLaterInCurrentUnit(self, item.name))
                    {
                        emitHostDerivedCommonConflict(self, item.name);
                        setAttributeConflictDiagnostic(self, "COMMON has an incompatible object of the same name");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (!isImportedPreludeDecl(self) and commonNameIsUseAssociated(self, item.name)) {
                        setAttributeConflictDiagnostic(self, "COMMON entity is USE associated from module");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    } else if (symbols_mod.findSymbolIndex(self, item.name)) |idx| {
                        const sym = self.symbols.items[idx];
                        if (sym.is_host_associated) {
                            setAttributeConflictDiagnostic(self, "COMMON entity is USE associated from module");
                            if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                            if (first_error == null) first_error = error.DuplicateDeclaration;
                            continue;
                        }
                    }
                    if (implicitNoneActive(self) and symbols_mod.findSymbolIndex(self, item.name) == null and !decl_scan.declaresNameLaterInCurrentUnit(self, item.name)) {
                        setAttributeConflictDiagnostic(self, "has no IMPLICIT type");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    var key_buf: [64]u8 = undefined;
                    const key = validation_helpers.lowerCommonName(self, item.name, &key_buf) catch item.name;
                    if (seen_common_items.contains(key)) {
                        setAttributeConflictDiagnostic(self, "is already in a COMMON block");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (commonEntityHasSaveAttribute(self.unit, item.name)) {
                        setAttributeConflictDiagnostic(self, "conflicts with SAVE attribute");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    try seen_common_items.put(if (key.ptr == key_buf[0..].ptr) try self.arena.dupe(u8, key) else key, {});
                    try decls.applyDeclarator(self, symbols_mod.implicitTypeSpec(self, item.name), item, .common, false, false, false, false, false, false);
                }
            }
            if (first_error) |err| return err;
        },
        .equivalence => |eqv| {
            var first_error: ?anyerror = null;
            for (eqv.groups) |group| {
                for (group.items) |expr_node| {
                    if (expr_node.* != .identifier) continue;
                    if (!decl_name_queries.unitDeclaresName(self.unit, expr_node.identifier, .cray_pointee)) continue;
                    const message = std.fmt.allocPrint(
                        self.arena,
                        "Cray pointee '{s}' at (1) conflicts with EQUIVALENCE",
                        .{expr_node.identifier},
                    ) catch "Cray pointee at (1) conflicts with EQUIVALENCE";
                    setAttributeConflictDiagnostic(self, message);
                    if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                    if (first_error == null) first_error = error.DuplicateDeclaration;
                }
                var root: ?EquivalenceDesignator = null;
                var seen = std.AutoHashMap(EquivalenceDesignatorKey, void).init(self.arena);
                for (group.items) |expr_node| {
                    expressions.resolveExpr(self, expr_node) catch |err| {
                        if (!self.usesExplicitDiagnosticBag()) return err;
                        if (first_error == null) first_error = err;
                        continue;
                    };
                    if (nonConstantEquivalenceObjectName(self, expr_node)) |array_name| {
                        helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.invalid_equivalence.code, "Array '{s}' at (1) with non-constant bounds cannot be an EQUIVALENCE object", .{array_name});
                        if (!self.usesExplicitDiagnosticBag()) return error.InvalidEquivalence;
                        if (first_error == null) first_error = error.InvalidEquivalence;
                        continue;
                    }

                    const designator = equivalence.equivalenceDesignator(self, expr_node) catch |err| {
                        if (!self.usesExplicitDiagnosticBag()) return err;
                        if (first_error == null) first_error = err;
                        continue;
                    };
                    const sym = self.symbols.items[designator.symbol_idx];
                    if (sym.kind == .parameter or sym.kind == .function or sym.is_intrinsic) {
                        setInvalidEquivalenceDiagnostic(self, "EQUIVALENCE object is not a variable");
                        if (!self.usesExplicitDiagnosticBag()) return error.InvalidEquivalence;
                        if (first_error == null) first_error = error.InvalidEquivalence;
                        continue;
                    }
                    if (sym.is_host_associated or validation_helpers.equivalenceNameIsUseAssociated(self.unit, designator.name)) {
                        setAttributeConflictDiagnostic(self, "conflicts with USE ASSOCIATED attribute");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (sym.is_target) {
                        setAttributeConflictDiagnostic(self, "conflicts with TARGET attribute");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (sym.storage == .dummy) {
                        setAttributeConflictDiagnostic(self, "EQUIVALENCE attribute conflicts with DUMMY attribute");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (sym.is_allocatable) {
                        setAttributeConflictDiagnostic(self, "EQUIVALENCE attribute conflicts with ALLOCATABLE attribute");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (sym.is_pointer) {
                        setAttributeConflictDiagnostic(self, "EQUIVALENCE attribute conflicts with POINTER attribute");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (validation_helpers.equivalenceNameHasBindC(self.unit, designator.name)) {
                        setAttributeConflictDiagnostic(self, "EQUIVALENCE attribute conflicts with BIND");
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    if (self.unit.pure and sym.storage == .common) {
                        setAttributeConflictDiagnostic(self, "EQUIVALENCE object in the pure procedure");
                        validation_helpers.emitPureEquivalenceAssignmentDiagnostics(self, group);
                        if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    const designator_key = EquivalenceDesignatorKey{
                        .symbol_idx = designator.symbol_idx,
                        .byte_offset = designator.byte_offset,
                    };
                    if (seen.contains(designator_key)) {
                        setInvalidEquivalenceDiagnostic(self, "Duplicate EQUIVALENCE object");
                        if (!self.usesExplicitDiagnosticBag()) return error.InvalidEquivalence;
                        if (first_error == null) first_error = error.InvalidEquivalence;
                        continue;
                    }
                    try seen.put(designator_key, {});

                    if (root) |base| {
                        if (!equivalenceTypeCompatible(base.type_spec, designator.type_spec)) {
                            setInvalidEquivalenceDiagnostic(self, "EQUIVALENCE objects have incompatible types");
                            if (!self.usesExplicitDiagnosticBag()) return error.InvalidEquivalence;
                            if (first_error == null) first_error = error.InvalidEquivalence;
                            continue;
                        }
                        if (validation_helpers.equivalenceInitializersConflict(self, base.symbol_idx, designator.symbol_idx)) {
                            setInvalidEquivalenceDiagnostic(self, "Overlapping unequal initializers");
                            if (!self.usesExplicitDiagnosticBag()) return error.InvalidEquivalence;
                            if (first_error == null) first_error = error.InvalidEquivalence;
                            continue;
                        }
                        const relation = subNoOverflow(base.byte_offset, designator.byte_offset) orelse
                            return error.InvalidEquivalence;
                        const merged = unionEquivalence(self, base.name, designator.name, relation) catch |err| {
                            if (!self.usesExplicitDiagnosticBag()) return err;
                            if (first_error == null) first_error = err;
                            continue;
                        };
                        if (commonEquivalenceOverlap(self)) {
                            setInvalidEquivalenceDiagnostic(self, "indirectly overlap COMMON; equivalenced to another COMMON");
                            if (!self.usesExplicitDiagnosticBag()) return error.InvalidEquivalence;
                            if (first_error == null) first_error = error.InvalidEquivalence;
                            continue;
                        }
                        if (!merged) {
                            if (!self.usesExplicitDiagnosticBag()) return error.EquivalenceCycle;
                            if (first_error == null) first_error = error.EquivalenceCycle;
                            continue;
                        }
                    } else {
                        root = designator;
                    }
                }
            }
            if (first_error) |err| return err;
        },
        .external => |ext| {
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
        },
        .intrinsic => |intr| {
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
        },
        .save => |save_decl| {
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
        },
        .type_decl => return error.UnexpectedTypeDecl,
    }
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

fn implicitNoneActive(self: *const context.Context) bool {
    const limit = self.current_decl_index orelse self.unit.decls.len;
    var active = false;
    var decl_idx: usize = 0;
    while (decl_idx < limit and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .implicit) continue;
        active = decl.implicit.rules.len == 0;
    }
    return active;
}

fn currentFunctionOriginalNameWithResultName(self: *const context.Context, name: []const u8) bool {
    if (self.unit.kind != .function or self.unit.result_name == null) return false;
    return std.ascii.eqlIgnoreCase(name, self.unit.name);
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

fn parameterValueIllegalBozIntrinsicMessage(expr_node: *ast.Expr) ?[]const u8 {
    switch (expr_node.*) {
        .call_or_subscript => |call| {
            if (call.args.len > 0 and exprIsBozLiteral(call.args[0])) {
                if (std.ascii.eqlIgnoreCase(call.name, "c_sizeof")) return "cannot appear";
                if (std.ascii.eqlIgnoreCase(call.name, "sizeof")) return "cannot be an actual";
            }
            for (call.args) |arg| {
                if (parameterValueIllegalBozIntrinsicMessage(arg)) |message| return message;
            }
            return null;
        },
        .unary => |unary| return parameterValueIllegalBozIntrinsicMessage(unary.expr),
        .binary => |binary| return parameterValueIllegalBozIntrinsicMessage(binary.left) orelse parameterValueIllegalBozIntrinsicMessage(binary.right),
        .array_constructor => |ctor| {
            for (ctor.items) |item| {
                if (parameterValueIllegalBozIntrinsicMessage(item)) |message| return message;
            }
            return null;
        },
        .complex_literal => |lit| return parameterValueIllegalBozIntrinsicMessage(lit.real) orelse parameterValueIllegalBozIntrinsicMessage(lit.imag),
        .substring => |sub| {
            for (sub.args) |arg| {
                if (parameterValueIllegalBozIntrinsicMessage(arg)) |message| return message;
            }
            if (sub.start) |start| if (parameterValueIllegalBozIntrinsicMessage(start)) |message| return message;
            if (sub.end) |end| if (parameterValueIllegalBozIntrinsicMessage(end)) |message| return message;
            return null;
        },
        .component => |comp| {
            if (parameterValueIllegalBozIntrinsicMessage(comp.base)) |message| return message;
            for (comp.args) |arg| {
                if (parameterValueIllegalBozIntrinsicMessage(arg)) |message| return message;
            }
            return null;
        },
        .dim_range => |range| {
            if (range.lower) |lower| if (parameterValueIllegalBozIntrinsicMessage(lower)) |message| return message;
            if (parameterValueIllegalBozIntrinsicMessage(range.upper)) |message| return message;
            if (range.stride) |stride| if (parameterValueIllegalBozIntrinsicMessage(stride)) |message| return message;
            return null;
        },
        .implied_do => |implied_do| {
            for (implied_do.items) |item| {
                if (parameterValueIllegalBozIntrinsicMessage(item)) |message| return message;
            }
            if (parameterValueIllegalBozIntrinsicMessage(implied_do.start)) |message| return message;
            if (parameterValueIllegalBozIntrinsicMessage(implied_do.end)) |message| return message;
            if (implied_do.step) |step| if (parameterValueIllegalBozIntrinsicMessage(step)) |message| return message;
            return null;
        },
        .identifier, .literal => return null,
    }
}

fn exprIsBozLiteral(expr_node: *ast.Expr) bool {
    if (expr_node.* != .literal or expr_node.literal.kind != .string) return false;
    return literal_utils.parseBozInt(expr_node.literal.text) catch null != null;
}

fn commonNameIsUseAssociated(self: *context.Context, name: []const u8) bool {
    var decl_idx: usize = 0;
    while (decl_idx < self.unit.prelude_decl_count and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const source = if (decl_idx < self.unit.decl_sources.len) self.unit.decl_sources[decl_idx] else ast.DeclSource{};
        const owner_name = source.owner_name orelse continue;
        if (self.unit.owner_name) |unit_owner| {
            if (std.ascii.eqlIgnoreCase(unit_owner, owner_name)) continue;
        }
        if (decl_queries.exportsName(self.unit.decls[decl_idx], name)) return true;
    }
    return false;
}

fn commonEntityHasSaveAttribute(unit: ast.ProgramUnit, name: []const u8) bool {
    for (unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.save) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .save => |save_decl| {
                if (save_decl.save_all) return true;
                for (save_decl.items) |save_item| {
                    switch (save_item) {
                        .name => |save_name| if (std.ascii.eqlIgnoreCase(save_name, name)) return true,
                        .common => {},
                    }
                }
            },
            else => {},
        }
    }
    return false;
}

fn commonEquivalenceOverlap(self: *context.Context) bool {
    var first_name: ?[]const u8 = null;
    var first_block: ?[]const u8 = null;
    for (self.unit.decls) |decl| {
        if (decl != .common) continue;
        for (decl.common.blocks) |block| {
            for (block.items) |item| {
                if (first_name == null) {
                    first_name = item.name;
                    first_block = block.name;
                    continue;
                }
                if (commonBlockNameEqual(first_block, block.name)) continue;
                if (equivalenceConnected(self, first_name.?, item.name)) return true;
            }
        }
    }
    return false;
}

fn commonBlockNameEqual(a: ?[]const u8, b: ?[]const u8) bool {
    if (a == null and b == null) return true;
    if (a == null or b == null) return false;
    return std.ascii.eqlIgnoreCase(a.?, b.?);
}

fn nonConstantEquivalenceObjectName(self: *context.Context, expr_node: *ast.Expr) ?[]const u8 {
    const name = switch (expr_node.*) {
        .identifier => |ident| ident,
        .call_or_subscript => |call| call.name,
        .substring => |sub| sub.name,
        else => return null,
    };
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return null;
    const sym = self.symbols.items[idx];
    if (sym.dims.len == 0) return null;
    for (sym.dims) |dim| {
        if (decls.exprReferencesDummy(self, dim)) return name;
    }
    return null;
}

fn dimsAreImpliedShape(dims: []const *ast.Expr) bool {
    if (dims.len == 0) return false;
    for (dims) |dim| {
        const is_implied = switch (dim.*) {
            .literal => |lit| lit.kind == .assumed_size,
            .dim_range => |range| range.lower == null and
                range.upper.* == .literal and
                range.upper.literal.kind == .assumed_size and
                !range.assumed_shape,
            else => false,
        };
        if (!is_implied) return false;
    }
    return true;
}

fn exprMentionsAssumedSizeSymbol(self: *context.Context, expr_node: *ast.Expr) bool {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk false;
            break :blk assumed_size.hasAssumedSizeDims(self.symbols.items[idx].dims);
        },
        .literal, .complex_literal => false,
        .call_or_subscript => |call| anyExprMentionsAssumedSize(self, call.args),
        .substring => |sub| anyExprMentionsAssumedSize(self, sub.args) or
            (sub.start != null and exprMentionsAssumedSizeSymbol(self, sub.start.?)) or
            (sub.end != null and exprMentionsAssumedSizeSymbol(self, sub.end.?)),
        .component => |comp| exprMentionsAssumedSizeSymbol(self, comp.base) or anyExprMentionsAssumedSize(self, comp.args),
        .dim_range => |range| (range.lower != null and exprMentionsAssumedSizeSymbol(self, range.lower.?)) or
            exprMentionsAssumedSizeSymbol(self, range.upper) or
            (range.stride != null and exprMentionsAssumedSizeSymbol(self, range.stride.?)),
        .unary => |un| exprMentionsAssumedSizeSymbol(self, un.expr),
        .binary => |bin| exprMentionsAssumedSizeSymbol(self, bin.left) or exprMentionsAssumedSizeSymbol(self, bin.right),
        .array_constructor => |ctor| anyExprMentionsAssumedSize(self, ctor.items),
        .implied_do => |implied| anyExprMentionsAssumedSize(self, implied.items) or
            exprMentionsAssumedSizeSymbol(self, implied.start) or
            exprMentionsAssumedSizeSymbol(self, implied.end) or
            (implied.step != null and exprMentionsAssumedSizeSymbol(self, implied.step.?)),
    };
}

fn anyExprMentionsAssumedSize(self: *context.Context, items: []const *ast.Expr) bool {
    for (items) |item| {
        if (exprMentionsAssumedSizeSymbol(self, item)) return true;
    }
    return false;
}

fn isImportedPreludeDecl(self: *context.Context) bool {
    const decl_idx = self.current_decl_index orelse return false;
    if (decl_idx >= self.unit.prelude_decl_count) return false;
    const decl_source = self.current_decl_source orelse return false;
    return decl_source.owner_name != null;
}

pub fn applyTypeDeclParameter(self: *context.Context, decl: ast.TypeDecl) !void {
    if (!decl.parameter) return;

    for (decl.items) |item| {
        const init_expr = item.init orelse {
            helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{item.name});
            return error.ParameterNotConstant;
        };
        const idx = try symbols_mod.ensureDeclaredSymbol(self, item.name);
        var sym = &self.symbols.items[idx];
        sym.kind = .parameter;
        sym.storage = .local;
        try initializer_array_limits.validate(self, item.name, init_expr);
        if (sym.dims.len != 0 and dimsAreImpliedShape(sym.dims) and !initializerShapeIsKnown(self, init_expr)) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            const message = if (init_expr.* == .array_constructor)
                "Cannot determine shape of array constructor initializer"
            else
                "Bad shape of initializer for implied-shape parameter array";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.parameter_not_constant.code,
                message,
                source.text,
            );
            return error.ParameterNotConstant;
        }
        if (sym.dims.len != 0 and dimsAreImpliedShape(sym.dims) and exprMentionsAssumedSizeSymbol(self, init_expr)) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Bad shape for implied-shape parameter '{s}' at (1)",
                .{item.name},
            ) catch "Bad shape";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.parameter_not_constant.code,
                message,
                source.text,
            );
            return error.ParameterNotConstant;
        }

        if (sym.dims.len != 0) {
            if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
                if (inferCharacterParameterLength(self, init_expr)) |char_len| {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, char_len));
                }
            }
            if (sym.loweredKind() == .derived and init_expr.* != .array_constructor) {
                const assign = ast.ParamAssign{ .name = item.name, .value = init_expr };
                const assigned_value = check_const.checkParameterAssign(self, assign) catch |err| {
                    if (err == error.ParameterNotConstant) helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{item.name});
                    return err;
                };
                sym.const_value = check_const.coerceParameterValue(self, sym.type_spec, assigned_value) catch |err| {
                    reportParameterCoercionError(self, item.name, sym.loweredKind(), assigned_value, err);
                    return err;
                };
            }
            continue;
        }

        const assign = ast.ParamAssign{
            .name = item.name,
            .value = init_expr,
        };
        const assigned_value = check_const.checkParameterAssign(self, assign) catch |err| {
            if (err == error.ParameterNotConstant) {
                helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{item.name});
            }
            return err;
        };
        const const_val = check_const.coerceParameterValue(
            self,
            sym.type_spec,
            assigned_value,
        ) catch |err| {
            reportParameterCoercionError(self, item.name, sym.loweredKind(), assigned_value, err);
            return err;
        };
        sym.const_value = const_val;

        if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
            switch (const_val) {
                .string => |bytes| {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, constStringLogicalLen(bytes)));
                },
                else => {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(sym.effectiveCharLenKind(), null));
                },
            }
        }
    }
}

fn emitHostDerivedCommonConflict(self: *context.Context, name: []const u8) void {
    for (self.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .type_decl or decl.type_decl.derived_type_name == null or
            !std.ascii.eqlIgnoreCase(decl.type_decl.derived_type_name.?, name)) continue;
        const source = if (decl_idx < self.unit.decl_sources.len) self.unit.decl_sources[decl_idx] else ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.duplicate_declaration.code,
            "Derived type cannot be host associated at (1)",
            source.text,
        );
    }
}

fn inferCharacterParameterLength(self: *context.Context, expr: *ast.Expr) ?usize {
    if (constants.evalConst(self, expr) catch null) |value| {
        return switch (value) {
            .string => |bytes| constStringLogicalLen(bytes),
            else => null,
        };
    }
    return switch (expr.*) {
        .array_constructor => |ctor| blk: {
            var max_len: usize = 0;
            for (ctor.items) |item| {
                const item_len = inferCharacterParameterLength(self, item) orelse continue;
                max_len = @max(max_len, item_len);
            }
            break :blk if (max_len == 0) null else max_len;
        },
        else => null,
    };
}

fn constStringLogicalLen(bytes: []const u8) usize {
    return std.unicode.utf8CountCodepoints(bytes) catch bytes.len;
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

fn commonCharacterLengthIsConstant(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        const type_decl = decl.type_decl;
        if (type_decl.type_kind != .character) continue;
        for (type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
            const len_expr = item.char_len orelse return true;
            const value = constants.evalConst(self, len_expr) catch return false;
            return value != null;
        }
    }
    return true;
}

fn characterParameterInitializerKindMismatch(self: *context.Context, sym: symbols.Symbol, value: *ast.Expr) bool {
    if (value.* != .call_or_subscript) return false;
    const call = value.call_or_subscript;
    if (!std.ascii.eqlIgnoreCase(call.name, "char") and !std.ascii.eqlIgnoreCase(call.name, "achar")) return false;
    if (call.args.len != 2) return false;
    const kind_result = constants.evalConst(self, call.args[1]) catch return false;
    const kind_value = switch (kind_result orelse return false) {
        .integer => |v| v,
        else => return false,
    };
    const declared_kind = sym.type_spec.kind_value orelse 1;
    return kind_value != declared_kind;
}

fn validateCommonDerivedConstraint(self: *context.Context, name: []const u8) void {
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.type_spec.lowered_kind != .derived) return;
    const derived_name = sym.type_spec.derived_type_name orelse return;
    const info = symbols_mod.lookupDerivedType(self, derived_name) orelse return;
    const source = commonItemDeclarationSource(self, name) orelse self.current_decl_source orelse ast.DeclSource{};
    const line = if (source.line == 0) 1 else source.line;
    const column = if (source.column == 0) 1 else source.column;
    if (derivedComponentHasDefaultInitializer(info.components, 0)) {
        const message = std.fmt.allocPrint(
            self.arena,
            "Derived type variable '{s}' in COMMON at (1) may not have default initializer",
            .{name},
        ) catch "may not have default initializer";
        self.setDiagnostic(line, column, catalog.semantic.duplicate_declaration.code, message, source.text);
        return;
    }
    if (!info.sequence and !info.bind_c) {
        const message = std.fmt.allocPrint(
            self.arena,
            "Derived type variable '{s}' in COMMON at (1) has neither the SEQUENCE nor the BIND(C) attribute",
            .{name},
        ) catch "has neither the SEQUENCE nor the BIND(C) attribute";
        self.setDiagnostic(line, column, catalog.semantic.duplicate_declaration.code, message, source.text);
        return;
    }
    if (derivedComponentHasAllocatable(info.components, 0)) {
        const message = std.fmt.allocPrint(
            self.arena,
            "Derived type variable '{s}' in COMMON at (1) has an ultimate component that is allocatable",
            .{name},
        ) catch "has an ultimate component that is allocatable";
        self.setDiagnostic(line, column, catalog.semantic.duplicate_declaration.code, message, source.text);
    }
}

fn derivedComponentHasDefaultInitializer(components: []const context.Context.DerivedTypeInfo.ComponentInfo, depth: usize) bool {
    if (depth > 8) return false;
    for (components) |component| {
        if (component.has_default_initializer) return true;
    }
    return false;
}

fn derivedComponentHasAllocatable(components: []const context.Context.DerivedTypeInfo.ComponentInfo, depth: usize) bool {
    if (depth > 8) return false;
    for (components) |component| {
        if (component.allocatable) return true;
    }
    return false;
}

fn commonItemDeclarationSource(self: *context.Context, name: []const u8) ?ast.DeclSource {
    for (self.unit.decls, 0..) |decl, idx| {
        if (decl != .type_decl) continue;
        for (decl.type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
            if (idx < self.unit.decl_sources.len) return self.unit.decl_sources[idx];
            return .{};
        }
    }
    return null;
}

fn initializerShapeIsKnown(self: *context.Context, init_expr: *ast.Expr) bool {
    return switch (init_expr.*) {
        .array_constructor => |constructor| blk: {
            for (constructor.items) |item| {
                if (item.* == .identifier) {
                    const idx = symbols_mod.findSymbolIndex(self, item.identifier) orelse continue;
                    if (!symbolDimsAreConstant(self, self.symbols.items[idx].dims)) break :blk false;
                }
            }
            break :blk true;
        },
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk true;
            const sym = self.symbols.items[idx];
            if (sym.invalid_dimensions) break :blk false;
            break :blk symbolDimsAreConstant(self, sym.dims);
        },
        .call_or_subscript => |call| blk: {
            for (call.args) |arg| {
                if (!initializerShapeIsKnown(self, arg)) break :blk false;
            }
            break :blk true;
        },
        else => true,
    };
}

fn symbolDimsAreConstant(self: *context.Context, dims: []*ast.Expr) bool {
    for (dims) |dim| {
        switch (dim.*) {
            .dim_range => |range| {
                if (range.assumed_shape or range.from_dotdot) return false;
                if (range.lower) |lower| {
                    if ((constants.evalConst(self, lower) catch null) == null) return false;
                }
                if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) return false;
                if ((constants.evalConst(self, range.upper) catch null) == null) return false;
            },
            .literal => |lit| {
                if (lit.kind == .assumed_size) return false;
            },
            else => {},
        }
    }
    return true;
}
