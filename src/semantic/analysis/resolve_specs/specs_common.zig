//! COMMON and EQUIVALENCE statement application for `resolve_specs`.
//!
//! Split out of `resolve_specs/mod.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const decl_queries = @import("../../../ast/decl_queries.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const constants = @import("../resolve_const.zig");
const expressions = @import("../resolve_expr.zig");
const decls = @import("../resolve_decls.zig");
const helpers = @import("helpers.zig");
const equivalence = @import("equivalence.zig");
const decl_scan = @import("../decl_scan.zig");
const decl_name_queries = @import("../decl_name_queries.zig");
const validation_helpers = @import("validation_helpers.zig");
const specs_unit_state = @import("specs_unit_state.zig");

const implicitNoneActive = specs_unit_state.implicitNoneActive;
const isImportedPreludeDecl = specs_unit_state.isImportedPreludeDecl;
const setAttributeConflictDiagnostic = helpers.setAttributeConflictDiagnostic;
const setInvalidEquivalenceDiagnostic = helpers.setInvalidEquivalenceDiagnostic;
const EquivalenceDesignator = equivalence.EquivalenceDesignator;
const EquivalenceDesignatorKey = equivalence.EquivalenceDesignatorKey;
const equivalenceTypeCompatible = equivalence.equivalenceTypeCompatible;
const equivalenceConnected = equivalence.equivalenceConnected;
const unionEquivalence = equivalence.unionEquivalence;
const subNoOverflow = equivalence.subNoOverflow;

pub fn applyCommonSpec(self: *context.Context, common: ast.CommonDecl) !void {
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
            if (implicitNoneActive(self) and symbols_mod.findSymbolIndex(self, item.name) == null and
                !((self.unit.kind == .module or (self.unit.owner_kind orelse .procedure) == .module) and declaredEarlierInUnitDecls(self, item.name)) and
                !decl_scan.declaresNameLaterInCurrentUnit(self, item.name))
            {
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
}

pub fn applyEquivalenceSpec(self: *context.Context, eqv: ast.EquivalenceDecl) !void {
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

/// True when a type declaration already in this unit names the entity. Module
/// declarations can be re-processed for a contained procedure before their
/// symbols are installed, so the symbol table alone is not authoritative.
fn declaredEarlierInUnitDecls(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl_node| {
        if (decl_node != .type_decl) continue;
        if (decl_queries.exportsName(decl_node, name)) return true;
    }
    return false;
}

fn commonEntityHasSaveAttribute(
    unit: ast.ProgramUnit,
    name: []const u8,
) bool {
    for (unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.save) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .save => |save_decl| {
                // A blank SAVE statement does not apply to COMMON variables;
                // only an explicit SAVE list can conflict with COMMON.
                if (save_decl.save_all) continue;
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
