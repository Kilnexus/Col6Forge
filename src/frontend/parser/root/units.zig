const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const logical_line = @import("../../logical_line.zig");
const lexer = @import("../../lexer.zig");
const context = @import("../token_stream.zig");
const parse_diag = @import("../diagnostic.zig");
const decl = @import("../decl/mod.zig");
const stmt = @import("../stmt/mod.zig");
const stmt_helpers = @import("../stmt/helpers.zig");
const array_info = @import("../array_info.zig");
const root_header = @import("header.zig");
const root_prelude = @import("prelude.zig");
const root_predicates = @import("predicates.zig");
const root_diagnostics = @import("diagnostics.zig");
const root_decl_diagnostics = @import("decl_diagnostics.zig");
const root_control = @import("control_helpers.zig");
const root_interface = @import("interface.zig");
const root_spec_eval = @import("spec_eval.zig");
const root_binding_owners = @import("binding_owners.zig");
const root_accessibility = @import("accessibility.zig");
const bind_recovery = @import("units/bind_recovery.zig");
const no_arg_check = @import("units/no_arg_check.zig");
const submodule_validation = @import("units/submodule_validation.zig");
const interface_block = @import("units/interface_block.zig");
const enum_block = @import("units/enum_block.zig");

const ProgramUnit = ast.ProgramUnit;
const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const Stmt = ast.Stmt;
const LineParser = context.LineParser;
const ProgramUnitHeader = root_header.ProgramUnitHeader;
const validateSubmoduleNameAvailability = submodule_validation.validateSubmoduleNameAvailability;
const noteInvalidSubmoduleVisibility = submodule_validation.noteInvalidSubmoduleVisibility;
const noteMissingSubmoduleProcedure = submodule_validation.noteMissingSubmoduleProcedure;
const declsContainModuleProcedureInterface = submodule_validation.declsContainModuleProcedureInterface;
const validateSubmoduleVisibleGenericSpecificReuse = submodule_validation.validateSubmoduleVisibleGenericSpecificReuse;
const validateSubmoduleProcedureMatch = submodule_validation.validateSubmoduleProcedureMatch;
const formalCount = submodule_validation.formalCount;
const headerLineStartsModuleProcedure = submodule_validation.headerLineStartsModuleProcedure;
const lineHasModuleProcedurePrefix = submodule_validation.lineHasModuleProcedurePrefix;
const isEndProcedureTokens = submodule_validation.isEndProcedureTokens;
const noteInvalidModuleProcedureInterfaceBodyLines = submodule_validation.noteInvalidModuleProcedureInterfaceBodyLines;
const noteInvalidModuleProcedureInterfaceBodyDecls = submodule_validation.noteInvalidModuleProcedureInterfaceBodyDecls;

pub fn parseModuleContainer(self: anytype, units: *std.array_list.Managed(ProgramUnit)) !void {
    const module_header_source = root_diagnostics.sourceFromLine(self.lines[self.index]);
    const module_name = try self.moduleHeaderName(self.index);
    const module_ancestry = try root_accessibility.appendAncestor(self.arena, &.{}, module_name);
    self.index += 1;
    var module_decls = std.array_list.Managed(Decl).init(self.arena);
    var module_decl_sources = std.array_list.Managed(DeclSource).init(self.arena);
    var module_uses = std.array_list.Managed(ast.UseStmt).init(self.arena);
    var module_param_ints = std.StringHashMap(i64).init(self.arena);
    var module_array_names = std.StringHashMap(array_info.ArrayInfo).init(self.arena);
    var module_access_builder = root_accessibility.Builder.init(self.arena, self.default_module_private);
    var saw_contains = false;
    while (self.index < self.lines.len) {
        const line = self.lines[self.index];
        root_diagnostics.noteFallbackForLine(self.diag_bag, line);
        if (self.isStandaloneEndAt(self.index)) {
            var stored_decls: []const Decl = try module_decls.toOwnedSlice();
            var stored_decl_sources: []const DeclSource = try module_decl_sources.toOwnedSlice();
            if (module_uses.items.len != 0) {
                const imported = try root_prelude.importPreludeDecls(self.arena, stored_decls, stored_decl_sources, module_uses.items, &self.module_preludes, self.diag_bag);
                stored_decls = imported.decls;
                stored_decl_sources = imported.decl_sources;
            }
            stored_decls = try root_binding_owners.annotateDeclOwners(self.arena, stored_decls, module_name, .module);
            stored_decl_sources = try root_prelude.annotateDeclSourcesOwner(self.arena, stored_decl_sources, module_name);
            const module_access = try module_access_builder.finish();
            try self.module_preludes.put(module_name, .{
                .decls = stored_decls,
                .decl_sources = stored_decl_sources,
                .access = module_access,
                .ancestor_module_names = module_ancestry,
            });
            try units.append(.{
                .kind = .module,
                .name = module_name,
                .source = module_header_source,
                .args = &.{},
                .decls = @constCast(stored_decls),
                .decl_sources = @constCast(stored_decl_sources),
                .module_access = module_access,
                .ancestor_module_names = module_ancestry,
                .use_imports = try module_uses.toOwnedSlice(),
                .stmts = &.{},
                .expr_sources = &.{},
            });
            self.index += 1;
            return;
        }
        if (self.isModuleEndAt(self.index)) {
            var stored_decls: []const Decl = try module_decls.toOwnedSlice();
            var stored_decl_sources: []const DeclSource = try module_decl_sources.toOwnedSlice();
            if (module_uses.items.len != 0) {
                const imported = try root_prelude.importPreludeDecls(self.arena, stored_decls, stored_decl_sources, module_uses.items, &self.module_preludes, self.diag_bag);
                stored_decls = imported.decls;
                stored_decl_sources = imported.decl_sources;
            }
            stored_decls = try root_binding_owners.annotateDeclOwners(self.arena, stored_decls, module_name, .module);
            stored_decl_sources = try root_prelude.annotateDeclSourcesOwner(self.arena, stored_decl_sources, module_name);
            const module_access = try module_access_builder.finish();
            try self.module_preludes.put(module_name, .{
                .decls = stored_decls,
                .decl_sources = stored_decl_sources,
                .access = module_access,
                .ancestor_module_names = module_ancestry,
            });
            try units.append(.{
                .kind = .module,
                .name = module_name,
                .source = module_header_source,
                .args = &.{},
                .decls = @constCast(stored_decls),
                .decl_sources = @constCast(stored_decl_sources),
                .module_access = module_access,
                .ancestor_module_names = module_ancestry,
                .use_imports = try module_uses.toOwnedSlice(),
                .stmts = &.{},
                .expr_sources = &.{},
            });
            self.index += 1;
            return;
        }
        if (self.isContainsAt(self.index)) {
            self.index += 1;
            saw_contains = true;
            break;
        }
        if (self.isInterfaceStartAt(self.index)) {
            const decl_node = self.parseInterfaceBlock() catch |err| {
                const tokens = self.tokensForIndex(self.index) catch |tok_err| {
                    root_diagnostics.setLexerOrLineDiagnostic(self.diag_bag, self.lex_diag_bag, line, tok_err);
                    return tok_err;
                };
                const lp = LineParser.init(line, tokens);
                root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, lp, err);
                return err;
            };
            try module_decls.append(decl_node);
            try module_decl_sources.append(root_diagnostics.sourceFromLine(line));
            continue;
        }
        const tokens = self.tokensForIndex(self.index) catch {
            self.index += 1;
            continue;
        };
        if (enum_block.isEnumStart(line, tokens)) {
            try enum_block.parse(self, &module_decls, &module_decl_sources, &module_param_ints);
            continue;
        }
        if (enum_block.isEnumeratorStart(line, tokens)) {
            enum_block.noteOrphanEnumerator(self.diag_bag, line);
            self.index += 1;
            continue;
        }
        var lp = LineParser.init(line, tokens);
        if (try module_access_builder.consume(&lp, self.arena)) {
            self.index += 1;
            continue;
        }
        if (try root_prelude.tryParsePreludeUseImport(&lp, self.arena)) |use_import| {
            try module_uses.append(use_import);
            self.index += 1;
            continue;
        }
        if (root_predicates.isDerivedTypeStartTokens(line, tokens)) {
            const decl_node = try self.parseDerivedTypeDef();
            try module_decls.append(decl_node);
            try module_decl_sources.append(root_diagnostics.sourceFromLine(line));
            continue;
        }
        if (lineLooksLikeStatementFunction(lp)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.semantic.assignment_type_mismatch.code,
                "Unexpected STATEMENT FUNCTION",
                line.text,
            );
        } else if (decl.isDeclarationStart(lp) or lp.isKeywordSplit("GENERIC")) {
            const decl_node = decl.parseDecl(&lp, self.arena) catch {
                self.index += 1;
                continue;
            };
            if (decl_node == .parameter) {
                try root_spec_eval.recordParamInts(&module_param_ints, decl_node.parameter.assigns);
            }
            try root_spec_eval.recordArrayNames(self.arena, &module_array_names, decl_node, &module_param_ints);
            try root_decl_diagnostics.noteDeclaratorInitializerShapeDiagnostics(
                self.arena,
                self.diag_bag,
                line,
                decl_node,
                &module_param_ints,
                &module_array_names,
            );
            try module_decls.append(decl_node);
            try module_decl_sources.append(root_diagnostics.sourceFromLine(line));
        } else if (moduleSpecPartExecutableMessage(lp)) |message| {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                message,
                line.text,
            );
        }
        self.index += 1;
    }
    var stored_decls: []const Decl = try module_decls.toOwnedSlice();
    var stored_decl_sources: []const DeclSource = try module_decl_sources.toOwnedSlice();
    if (module_uses.items.len != 0) {
        const imported = try root_prelude.importPreludeDecls(self.arena, stored_decls, stored_decl_sources, module_uses.items, &self.module_preludes, self.diag_bag);
        stored_decls = imported.decls;
        stored_decl_sources = imported.decl_sources;
    }
    stored_decls = try root_binding_owners.annotateDeclOwners(self.arena, stored_decls, module_name, .module);
    stored_decl_sources = try root_prelude.annotateDeclSourcesOwner(self.arena, stored_decl_sources, module_name);
    const module_access = try module_access_builder.finish();
    try self.module_preludes.put(module_name, .{
        .decls = stored_decls,
        .decl_sources = stored_decl_sources,
        .access = module_access,
        .ancestor_module_names = module_ancestry,
    });
    const stored_use_imports = try module_uses.toOwnedSlice();
    try units.append(.{
        .kind = .module,
        .name = module_name,
        .source = module_header_source,
        .args = &.{},
        .decls = @constCast(stored_decls),
        .decl_sources = @constCast(stored_decl_sources),
        .module_access = module_access,
        .ancestor_module_names = module_ancestry,
        .use_imports = stored_use_imports,
        .stmts = &.{},
        .expr_sources = &.{},
    });
    if (!saw_contains) return;

    outer_contains_loop: while (self.index < self.lines.len) {
        root_diagnostics.noteFallbackForLine(self.diag_bag, self.lines[self.index]);
        if (self.isModuleEndAt(self.index)) {
            self.pending_owner_name = null;
            self.pending_owner_kind = null;
            self.pending_owner_decls = null;
            self.pending_owner_decl_sources = null;
            self.pending_owner_args = null;
            self.index += 1;
            return;
        }
        if (self.isStandaloneEndAt(self.index)) {
            self.pending_owner_name = null;
            self.pending_owner_kind = null;
            self.pending_owner_decls = null;
            self.pending_owner_decl_sources = null;
            self.pending_owner_args = null;
            self.index += 1;
            return;
        }
        if (self.pending_owner_name != null and self.isProgramUnitEndAt(self.index)) {
            self.pending_owner_name = null;
            self.pending_owner_kind = null;
            self.pending_owner_decls = null;
            self.pending_owner_decl_sources = null;
            self.pending_owner_args = null;
            self.index += 1;
            continue;
        }
        const parsing_internal = self.pending_owner_name != null;
        const line = self.lines[self.index];
        if (!parsing_internal and duplicateAttributeHeaderMessage(line.text) != null) {
            const dup_message = duplicateAttributeHeaderMessage(line.text).?;
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.invalid_procedure_decl_syntax.code,
                dup_message,
                line.text,
            );
            self.index += 1;
            while (self.index < self.lines.len) {
                const recovery_line = self.lines[self.index];
                const recovery_text = std.mem.trim(u8, recovery_line.text, " \t");
                if (startsWithEndSubroutine(recovery_text)) {
                    self.diag_bag.set(
                        recovery_line.span.start_line,
                        if (recovery_line.segments.len > 0) recovery_line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Expecting END MODULE statement",
                        recovery_line.text,
                    );
                    self.index += 1;
                    continue :outer_contains_loop;
                }
                if (looksLikeDataDeclaration(recovery_text)) {
                    self.diag_bag.set(
                        recovery_line.span.start_line,
                        if (recovery_line.segments.len > 0) recovery_line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Unexpected data declaration statement",
                        recovery_line.text,
                    );
                }
                self.index += 1;
            }
            continue;
        }
        var unit = try self.parseProgramUnit();
        unit.use_imports = try mergeUseImports(self.arena, stored_use_imports, unit.use_imports);
        if (!parsing_internal) {
            unit.owner_name = module_name;
            unit.owner_kind = .module;
            if (stored_decls.len != 0) {
                unit = try root_prelude.prependDecls(self.arena, unit, stored_decls, stored_decl_sources);
            }
        }
        unit.ancestor_module_names = module_ancestry;
        try units.append(unit);
        if (!parsing_internal and root_control.unitHasContains(unit)) {
            self.pending_owner_name = unit.name;
            self.pending_owner_kind = .procedure;
            self.pending_owner_decls = unit.decls;
            self.pending_owner_decl_sources = unit.decl_sources;
            self.pending_owner_args = unit.args;
        }
    }
}

fn lineLooksLikeStatementFunction(lp: LineParser) bool {
    var scan = lp;
    _ = scan.expectIdentifier() orelse return false;
    _ = scan.expect(.l_paren) orelse return false;
    _ = scan.expectIdentifier() orelse return false;
    while (scan.consume(.comma)) {
        _ = scan.expectIdentifier() orelse return false;
    }
    _ = scan.expect(.r_paren) orelse return false;
    return scan.peekIs(.equals);
}

pub fn parseSubmoduleContainer(self: anytype, units: *std.array_list.Managed(ProgramUnit)) !void {
    const header_line = self.lines[self.index];
    const header_tokens = try self.tokensForIndex(self.index);
    var header_lp = LineParser.init(header_line, header_tokens);
    const submodule_header = try root_header.parseSubmoduleHeader(self.arena, &header_lp);
    const parent_ancestry = blk: {
        if (self.module_preludes.get(submodule_header.parent_name)) |parent_prelude| {
            if (parent_prelude.ancestor_module_names.len != 0) break :blk parent_prelude.ancestor_module_names;
        }
        break :blk try root_accessibility.appendAncestor(self.arena, &.{}, submodule_header.parent_name);
    };
    const submodule_ancestry = try root_accessibility.appendAncestor(self.arena, parent_ancestry, submodule_header.name);
    validateSubmoduleNameAvailability(self.diag_bag, header_line, &self.module_preludes, submodule_header.name);
    self.index += 1;

    var module_decls = std.array_list.Managed(Decl).init(self.arena);
    var module_decl_sources = std.array_list.Managed(DeclSource).init(self.arena);
    var module_uses = std.array_list.Managed(ast.UseStmt).init(self.arena);
    var module_param_ints = std.StringHashMap(i64).init(self.arena);
    var module_array_names = std.StringHashMap(array_info.ArrayInfo).init(self.arena);
    var saw_contains = false;
    var module_procedure_count: usize = 0;
    const prev_in_submodule_spec_part = self.in_submodule_spec_part;
    self.in_submodule_spec_part = true;
    defer self.in_submodule_spec_part = prev_in_submodule_spec_part;

    while (self.index < self.lines.len) {
        const line = self.lines[self.index];
        root_diagnostics.noteFallbackForLine(self.diag_bag, line);
        if (self.isStandaloneEndAt(self.index) or self.isSubmoduleEndAt(self.index)) break;
        if (self.isContainsAt(self.index)) {
            self.in_submodule_spec_part = false;
            self.index += 1;
            saw_contains = true;
            break;
        }
        if (self.isInterfaceStartAt(self.index)) {
            const decl_node = self.parseInterfaceBlock() catch |err| {
                const tokens = self.tokensForIndex(self.index) catch |tok_err| {
                    root_diagnostics.setLexerOrLineDiagnostic(self.diag_bag, self.lex_diag_bag, line, tok_err);
                    return tok_err;
                };
                const lp = LineParser.init(line, tokens);
                root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, lp, err);
                return err;
            };
            if (decl_node == .interface_block) {
                const parent_decls = if (self.module_preludes.get(submodule_header.parent_name)) |parent_prelude|
                    parent_prelude.decls
                else
                    &.{};
                validateSubmoduleVisibleGenericSpecificReuse(self.diag_bag, decl_node.interface_block, parent_decls);
            }
            try module_decls.append(decl_node);
            try module_decl_sources.append(root_diagnostics.sourceFromLine(line));
            continue;
        }
        const tokens = self.tokensForIndex(self.index) catch {
            self.index += 1;
            continue;
        };
        if (enum_block.isEnumStart(line, tokens)) {
            try enum_block.parse(self, &module_decls, &module_decl_sources, &module_param_ints);
            continue;
        }
        if (enum_block.isEnumeratorStart(line, tokens)) {
            enum_block.noteOrphanEnumerator(self.diag_bag, line);
            self.index += 1;
            continue;
        }
        noteInvalidSubmoduleVisibility(self.diag_bag, line, tokens);
        var lp = LineParser.init(line, tokens);
        if (try root_prelude.tryParsePreludeUseImport(&lp, self.arena)) |use_import| {
            try module_uses.append(use_import);
            self.index += 1;
            continue;
        }
        if (root_predicates.isDerivedTypeStartTokens(line, tokens)) {
            const decl_node = try self.parseDerivedTypeDef();
            try module_decls.append(decl_node);
            try module_decl_sources.append(root_diagnostics.sourceFromLine(line));
            continue;
        }
        if (decl.isDeclarationStart(lp)) {
            const decl_node = decl.parseDecl(&lp, self.arena) catch {
                self.index += 1;
                continue;
            };
            if (decl_node == .parameter) {
                try root_spec_eval.recordParamInts(&module_param_ints, decl_node.parameter.assigns);
            }
            try root_spec_eval.recordArrayNames(self.arena, &module_array_names, decl_node, &module_param_ints);
            try root_decl_diagnostics.noteDeclaratorInitializerShapeDiagnostics(
                self.arena,
                self.diag_bag,
                line,
                decl_node,
                &module_param_ints,
                &module_array_names,
            );
            try module_decls.append(decl_node);
            try module_decl_sources.append(root_diagnostics.sourceFromLine(line));
        }
        self.index += 1;
    }

    var stored_decls: []const Decl = try module_decls.toOwnedSlice();
    var stored_decl_sources: []const DeclSource = try module_decl_sources.toOwnedSlice();
    if (module_uses.items.len != 0) {
        const imported = try root_prelude.importPreludeDecls(self.arena, stored_decls, stored_decl_sources, module_uses.items, &self.module_preludes, self.diag_bag);
        stored_decls = imported.decls;
        stored_decl_sources = imported.decl_sources;
    }
    if (self.module_preludes.get(submodule_header.parent_name)) |parent_prelude| {
        const merged = try root_prelude.prependDecls(self.arena, .{
            .kind = .module,
            .name = submodule_header.name,
            .source = root_diagnostics.sourceFromLine(header_line),
            .owner_name = submodule_header.parent_name,
            .owner_kind = .module,
            .args = &.{},
            .decls = @constCast(stored_decls),
            .decl_sources = @constCast(stored_decl_sources),
            .stmts = &.{},
            .expr_sources = &.{},
        }, parent_prelude.decls, parent_prelude.decl_sources);
        stored_decls = merged.decls;
        stored_decl_sources = merged.decl_sources;
    }
    stored_decls = try root_binding_owners.annotateDeclOwners(self.arena, stored_decls, submodule_header.name, .module);
    stored_decl_sources = try root_prelude.annotateDeclSourcesOwner(self.arena, stored_decl_sources, submodule_header.name);
    try self.module_preludes.put(submodule_header.name, .{
        .decls = stored_decls,
        .decl_sources = stored_decl_sources,
        .ancestor_module_names = submodule_ancestry,
    });
    const stored_use_imports = try module_uses.toOwnedSlice();
    try units.append(.{
        .kind = .module,
        .name = submodule_header.name,
        .source = root_diagnostics.sourceFromLine(header_line),
        .owner_name = submodule_header.parent_name,
        .owner_kind = .module,
        .args = &.{},
        .decls = @constCast(stored_decls),
        .decl_sources = @constCast(stored_decl_sources),
        .ancestor_module_names = submodule_ancestry,
        .use_imports = stored_use_imports,
        .stmts = &.{},
        .expr_sources = &.{},
    });

    if (!saw_contains) {
        if (!declsContainModuleProcedureInterface(stored_decls)) noteMissingSubmoduleProcedure(self.diag_bag, header_line);
        if (self.isSubmoduleEndAt(self.index) or self.isStandaloneEndAt(self.index)) self.index += 1;
        return;
    }

    while (self.index < self.lines.len) {
        root_diagnostics.noteFallbackForLine(self.diag_bag, self.lines[self.index]);
        if (self.isSubmoduleEndAt(self.index) or self.isStandaloneEndAt(self.index)) {
            if (module_procedure_count == 0) noteMissingSubmoduleProcedure(self.diag_bag, header_line);
            self.index += 1;
            return;
        }
        if (self.pending_owner_name != null) {
            const end_line = self.lines[self.index];
            const end_tokens = self.tokensForIndex(self.index) catch {
                self.index += 1;
                continue;
            };
            if (isEndProcedureTokens(end_line, end_tokens)) {
                self.pending_owner_name = null;
                self.pending_owner_kind = null;
                self.pending_owner_decls = null;
                self.pending_owner_decl_sources = null;
                self.pending_owner_args = null;
                self.index += 1;
                continue;
            }
        }
        const unit_header_line = self.lines[self.index];
        const parsing_internal = self.pending_owner_name != null;
        var unit = if (try parseInheritedModuleProcedureUnit(self, stored_decls)) |parsed| parsed else try self.parseProgramUnit();
        unit.use_imports = try mergeUseImports(self.arena, stored_use_imports, unit.use_imports);
        const requires_interface = unit.is_module_procedure;
        if (!parsing_internal) {
            unit.is_module_procedure = true;
            module_procedure_count += 1;
            validateSubmoduleProcedureMatch(self.diag_bag, unit_header_line, unit, requires_interface, stored_decls);
            unit.owner_name = submodule_header.name;
            unit.owner_kind = .module;
            if (stored_decls.len != 0) {
                unit = try root_prelude.prependDecls(self.arena, unit, stored_decls, stored_decl_sources);
            }
        }
        unit.ancestor_module_names = submodule_ancestry;
        try units.append(unit);
        if (!parsing_internal and root_control.unitHasContains(unit)) {
            self.pending_owner_name = unit.name;
            self.pending_owner_kind = .procedure;
            self.pending_owner_decls = unit.decls;
            self.pending_owner_decl_sources = unit.decl_sources;
            self.pending_owner_args = unit.args;
        }
    }
}

fn mergeUseImports(arena: std.mem.Allocator, inherited: []const ast.UseStmt, local: []const ast.UseStmt) ![]ast.UseStmt {
    const merged = try arena.alloc(ast.UseStmt, inherited.len + local.len);
    @memcpy(merged[0..inherited.len], inherited);
    @memcpy(merged[inherited.len..], local);
    return merged;
}

pub fn parseProgramUnit(self: anytype) !ProgramUnit {
    if (self.index >= self.lines.len) return error.UnexpectedEOF;
    const expr_mark = self.expr_capture.mark();
    const header_line = self.lines[self.index];
    root_diagnostics.noteFallbackForLine(self.diag_bag, header_line);
    const header_tokens = self.tokensForIndex(self.index) catch |err| {
        if (try bind_recovery.recoverMalformedBindProcedureHeader(self, header_line, err)) |recovered| {
            return recovered;
        }
        root_diagnostics.setLexerOrLineDiagnostic(self.diag_bag, self.lex_diag_bag, header_line, err);
        return err;
    };
    var lp = LineParser.init(header_line, header_tokens);
    if (malformedCharacterTypeSpecRequiresInit(header_line.text)) {
        self.diag_bag.set(
            header_line.span.start_line,
            if (header_line.segments.len > 0) header_line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "Expected initialization expression in CHARACTER type spec",
            header_line.text,
        );
        self.index += 1;
        const early_implicit_header = try self.syntheticProgramHeader();
        return try self.parseProgramUnitBody(early_implicit_header, false, header_line, expr_mark);
    }
    var parsed_implicit_program = false;
    if (stmt_helpers.looksLikeBlankInsensitiveAssignment(lp)) {
        parsed_implicit_program = true;
    }
    const header = root_header.parseProgramUnitHeader(self.arena, &lp, &self.block_data_counter) catch |err| switch (err) {
        error.ExpectedProgramUnit => blk: {
            parsed_implicit_program = true;
            break :blk try self.syntheticProgramHeader();
        },
        else => {
            if (err == error.UnexpectedToken and malformedCharacterTypeSpecRequiresInit(header_line.text)) {
                self.diag_bag.set(
                    header_line.span.start_line,
                    if (header_line.segments.len > 0) header_line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "Expected initialization expression in CHARACTER type spec",
                    header_line.text,
                );
                self.index += 1;
                const implicit_header = try self.syntheticProgramHeader();
                return try self.parseProgramUnitBody(implicit_header, false, header_line, expr_mark);
            }
            if (try bind_recovery.recoverMalformedBindProcedureHeader(self, header_line, err)) |recovered| {
                return recovered;
            }
            root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, header_line, lp, err);
            return err;
        },
    };
    if (header.kind == .function and header.result_name != null and
        std.ascii.eqlIgnoreCase(header.result_name.?, header.name))
    {
        self.diag_bag.set(
            header_line.span.start_line,
            if (header_line.segments.len > 0) header_line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "Result name must be different than function name",
            header_line.text,
        );
        self.index += 1;
        const implicit_result_header = try self.syntheticProgramHeader();
        return try self.parseProgramUnitBody(implicit_result_header, false, header_line, expr_mark);
    }
    var unit: ProgramUnit = undefined;
    if (parsed_implicit_program) {
        const implicit = try self.syntheticProgramHeader();
        unit = try self.parseProgramUnitBody(implicit, false, header_line, expr_mark);
    } else {
        self.index += 1;
        unit = try self.parseProgramUnitBody(header, true, header_line, expr_mark);
    }
    if (self.pending_owner_name) |owner_name| {
        if (self.pending_owner_decls) |owner_decls| {
            if (owner_decls.len != 0) {
                const owner_decl_sources = self.pending_owner_decl_sources orelse &.{};
                unit = try root_prelude.prependDecls(self.arena, unit, owner_decls, owner_decl_sources);
            }
        }
        unit.owner_name = owner_name;
        unit.owner_kind = self.pending_owner_kind;
    }
    return unit;
}

fn parseInheritedModuleProcedureUnit(self: anytype, available_decls: []const Decl) !?ProgramUnit {
    if (self.index >= self.lines.len) return null;
    const line = self.lines[self.index];
    const tokens = self.tokensForIndex(self.index) catch return null;
    var lp = LineParser.init(line, tokens);
    if (!lp.consumeKeyword("MODULE")) return null;
    if (!lp.consumeKeyword("PROCEDURE")) return null;
    _ = stmt.action_stmt.consumeDoubleColon(&lp);
    const procedure_name = lp.readName(self.arena) orelse return error.MissingName;
    const has_argument_list = if (lp.peek()) |tok| tok.kind == .l_paren else false;

    const proc_header = findInheritedInterfaceProcedure(available_decls, procedure_name);
    const missing_interface = proc_header == null or has_argument_list;
    const header: ProgramUnitHeader = if (proc_header) |proc| blk: {
        if (has_argument_list) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "must be in a generic module interface",
                line.text,
            );
        }
        break :blk try programUnitHeaderFromInterfaceProcedure(self.arena, proc);
    } else blk: {
        self.diag_bag.set(
            line.span.start_line,
            if (line.segments.len > 0) line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "must be in a generic module interface",
            line.text,
        );
        break :blk .{
            .kind = .subroutine,
            .name = procedure_name,
            .is_module_procedure = true,
            .pure = false,
            .elemental = false,
            .recursive = false,
            .bind_c = false,
            .bind_name = null,
            .result_name = null,
            .args = &.{},
            .alt_return_dummy_count = 0,
            .type_decl = null,
        };
    };

    const expr_mark = self.expr_capture.mark();
    self.index += 1;
    const unit = try self.parseProgramUnitBody(header, false, line, expr_mark);
    if (missing_interface and self.index > 0) {
        const end_line = self.lines[self.index - 1];
        const end_tokens = self.tokensForIndex(self.index - 1) catch return unit;
        if (isEndProcedureTokens(end_line, end_tokens)) {
            self.diag_bag.set(
                end_line.span.start_line,
                if (end_line.segments.len > 0) end_line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expecting END SUBMODULE statement",
                end_line.text,
            );
        }
    }
    return unit;
}

fn findInheritedInterfaceProcedure(available_decls: []const Decl, procedure_name: []const u8) ?ast.InterfaceProcedure {
    for (available_decls) |decl_node| {
        if (decl_node != .interface_block) continue;
        for (decl_node.interface_block.procedure_headers) |proc_header| {
            if (std.ascii.eqlIgnoreCase(proc_header.name, procedure_name)) return proc_header;
        }
    }
    return null;
}

fn programUnitHeaderFromInterfaceProcedure(
    arena: std.mem.Allocator,
    proc_header: ast.InterfaceProcedure,
) !ProgramUnitHeader {
    var type_decl: ?ast.Decl = null;
    const result_name = proc_header.result_name orelse proc_header.name;
    if (try root_interface.cloneProcedureResultDecl(arena, proc_header.decls, result_name)) |result_decl| {
        type_decl = result_decl;
    } else if (proc_header.type_spec) |type_spec| {
        const decl_items = try arena.alloc(ast.Declarator, 1);
        decl_items[0] = .{
            .name = result_name,
            .dims = &.{},
            .char_len = null,
            .char_len_deferred = false,
        };
        type_decl = .{ .type_decl = .{
            .type_kind = type_spec.type_kind,
            .kind_selector = type_spec.kind_selector,
            .derived_type_name = type_spec.derived_type_name,
            .derived_type_actuals = type_spec.derived_type_actuals,
            .derived_type_actuals_present = type_spec.derived_type_actuals_present,
            .polymorphic = type_spec.polymorphic,
            .items = decl_items,
            .allocatable = false,
        } };
    }
    return .{
        .kind = proc_header.kind,
        .name = proc_header.name,
        .is_module_procedure = true,
        .pure = proc_header.pure,
        .elemental = proc_header.elemental,
        .recursive = proc_header.recursive,
        .bind_c = proc_header.bind_c,
        .bind_name = proc_header.bind_name,
        .result_name = proc_header.result_name,
        .args = proc_header.args,
        .alt_return_dummy_count = proc_header.alt_return_dummy_count,
        .type_decl = type_decl,
    };
}

pub fn parseProgramUnitBody(
    self: anytype,
    header: ProgramUnitHeader,
    skip_duplicate_header: bool,
    header_line: logical_line.LogicalLine,
    expr_mark: usize,
) !ProgramUnit {
    var decls = std.array_list.Managed(Decl).init(self.arena);
    var decl_sources = std.array_list.Managed(DeclSource).init(self.arena);
    var stmts = std.array_list.Managed(Stmt).init(self.arena);
    var do_ctx = stmt.DoContext.init(self.arena);
    var param_ints = std.StringHashMap(i64).init(self.arena);
    var param_strings = std.StringHashMap(ast.Literal).init(self.arena);
    var array_names = std.StringHashMap(array_info.ArrayInfo).init(self.arena);
    var pending_no_arg_check = std.StringHashMap(void).init(self.arena);
    var spec_part_open = true;
    var implicit_part_closed = false;
    const implicit_program_recovery = header.kind == .program and std.mem.startsWith(u8, header.name, "__COL6FORGE_PROGRAM");
    var recovered_stmt_error = false;
    var saw_unexpected_end_recovery = false;
    var saw_program_unit_end = false;
    var recovered_executable_type_def = false;
    var deferred_contains_section = false;
    if (header.type_decl) |type_decl| {
        try decls.append(type_decl);
        try decl_sources.append(root_diagnostics.sourceFromLine(header_line));
    }
    while (self.index < self.lines.len) {
        const line = self.lines[self.index];
        root_diagnostics.noteFallbackForLine(self.diag_bag, line);
        if (spec_part_open and try no_arg_check.consumeNoArgCheckDirectiveLine(self.arena, line, &pending_no_arg_check)) {
            no_arg_check.applyPendingNoArgCheckToDecls(decls.items, &pending_no_arg_check);
            self.index += 1;
            continue;
        }
        if (invalidIoParenSyntaxMessage(line.text)) |io_paren_message| {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                io_paren_message,
                line.text,
            );
            self.index += 1;
            continue;
        }
        if (invalidIoErrLabelLine(line.text)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Invalid value for ERR= specifier",
                line.text,
            );
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expecting END statement",
                line.text,
            );
            self.index += 1;
            continue;
        }
        if (invalidIoStatusComponentLine(line.text)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expecting a variable at (1)",
                line.text,
            );
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expecting END PROGRAM statement",
                line.text,
            );
            self.index += 1;
            continue;
        }
        const tokens = self.tokensForIndex(self.index) catch |err| {
            root_diagnostics.setLexerOrLineDiagnostic(self.diag_bag, self.lex_diag_bag, line, err);
            return err;
        };
        if (header.kind == .function) {
            const result_name = header.result_name orelse header.name;
            if (derivedTypeDefinitionName(line.text)) |defined_name| {
                if (std.ascii.eqlIgnoreCase(defined_name, result_name)) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "GENERIC attribute conflicts with RESULT attribute",
                        line.text,
                    );
                    self.index += 1;
                    while (self.index < self.lines.len) {
                        const recovery_line = self.lines[self.index];
                        if (isEndTypeLine(recovery_line.text)) {
                            self.diag_bag.set(
                                recovery_line.span.start_line,
                                if (recovery_line.segments.len > 0) recovery_line.segments[0].column else 1,
                                catalog.parser.unexpected_token.code,
                                "Expecting END FUNCTION statement",
                                recovery_line.text,
                            );
                            self.index += 1;
                            break;
                        }
                        const trimmed_recovery = std.mem.trim(u8, recovery_line.text, " \t");
                        if (std.ascii.startsWithIgnoreCase(trimmed_recovery, "end function") or std.ascii.startsWithIgnoreCase(trimmed_recovery, "endfunction")) break;
                        self.index += 1;
                    }
                    continue;
                }
            }
        }
        var stmt_lp = LineParser.init(line, tokens);
        if (recovered_executable_type_def) {
            if (isEndTypeLine(line.text)) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "Expecting END PROGRAM statement",
                    line.text,
                );
                recovered_executable_type_def = false;
                self.index += 1;
                continue;
            }
            if (lineHasTypeParameterAttribute(line.text)) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "KIND or LEN attribute is not allowed outside a TYPE definition",
                    line.text,
                );
                self.index += 1;
                continue;
            }
        }
        if (!spec_part_open and !do_ctx.isInsideBlock() and looksLikeExecutableDerivedTypeDefinition(line.text)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Unexpected derived type declaration",
                line.text,
            );
            recovered_executable_type_def = true;
            self.index += 1;
            continue;
        }
        if (skip_duplicate_header and decls.items.len == 0 and stmts.items.len == 0) {
            if (root_header.isDuplicateProgramUnitTokens(self.arena, line, tokens, header)) {
                self.index += 1;
                continue;
            }
        }
        if (!do_ctx.hasPending()) {
            if (enum_block.isEndEnum(line, tokens)) {
                enum_block.noteOrphanEndEnum(self.diag_bag, line, header.kind);
                saw_program_unit_end = true;
                self.index += 1;
                break;
            }
            if (stmt_lp.isKeywordSplit("CONTAINS")) {
                try stmts.append(root_control.makeContainsStmt(line));
                self.index += 1;
                deferred_contains_section = true;
                break;
            }
            if (root_predicates.isEndSelectTokens(line, tokens)) {
                root_control.noteUnexpectedProgramUnitEnd(self.diag_bag, line, header.kind);
                self.index += 1;
                break;
            }
            if (root_predicates.isProgramUnitEndTokens(line, tokens) or
                (stmt_lp.isKeywordSplit("END") and
                    !root_control.isEndDoLine(stmt_lp) and
                    !root_control.isEndIfLine(stmt_lp) and
                    !root_control.isEndBlockLine(stmt_lp)))
            {
                if (do_ctx.topIsBlockConstruct())
                    return root_control.rejectProgramUnitEndInsideBlock(self.diag_bag, line);
                if (header.kind == .program and endStatementNamesOtherUnitKind(line.text)) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Expecting END PROGRAM statement; Unexpected end of file",
                        line.text,
                    );
                }
                saw_program_unit_end = true;
                if (implicit_program_recovery and recovered_stmt_error) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Unexpected END statement",
                        line.text,
                    );
                    saw_unexpected_end_recovery = true;
                }
                if (headerLineStartsModuleProcedure(header_line) and !isEndProcedureTokens(line, tokens)) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Expecting END PROCEDURE statement",
                        line.text,
                    );
                }
                self.index += 1;
                break;
            }
        }
        if (enum_block.isEnumStart(line, tokens)) {
            if (spec_part_open) {
                implicit_part_closed = true;
                try enum_block.parse(self, &decls, &decl_sources, &param_ints);
            } else {
                enum_block.noteUnexpectedEnum(self.diag_bag, line);
                self.index += 1;
            }
            continue;
        }
        if (enum_block.isEnumeratorStart(line, tokens)) {
            enum_block.noteOrphanEnumerator(self.diag_bag, line);
            self.index += 1;
            continue;
        }
        if (misplacedUnitKeywordMessage(stmt_lp)) |misplaced_message| {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                misplaced_message,
                line.text,
            );
            self.index += 1;
            continue;
        }
        if (firstTokenEquals(stmt_lp, "BLOCK") and stmt_lp.tokens.len -| stmt_lp.index == 2 and secondTokenKind(stmt_lp) == .identifier) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Unclassifiable statement at (1)",
                line.text,
            );
            self.index += 1;
            continue;
        }
        if (mangledDerivedTypeHeader(stmt_lp)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Mangled derived type definition at (1)",
                line.text,
            );
            self.index += 1;
            while (self.index < self.lines.len) {
                const end_line = self.lines[self.index];
                const end_tokens = self.tokensForIndex(self.index) catch {
                    self.index += 1;
                    continue;
                };
                const is_end = root_predicates.isDerivedTypeEndTokens(end_line, end_tokens);
                self.index += 1;
                if (is_end) {
                    if (header.kind == .program) {
                        self.diag_bag.set(
                            end_line.span.start_line,
                            if (end_line.segments.len > 0) end_line.segments[0].column else 1,
                            catalog.parser.unexpected_token.code,
                            "Expecting END PROGRAM statement",
                            end_line.text,
                        );
                    }
                    break;
                }
            }
            continue;
        }
        if (spec_part_open and root_predicates.isDerivedTypeStartTokens(line, tokens)) {
            implicit_part_closed = true;
            const decl_node = self.parseDerivedTypeDef() catch |err| {
                if (err == error.DuplicateAbstractAttribute) return err;
                root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, stmt_lp, err);
                return err;
            };
            try decls.append(decl_node);
            try decl_sources.append(root_diagnostics.sourceFromLine(line));
            continue;
        }
        if ((spec_part_open or header.kind == .block_data) and root_predicates.isInterfaceStartTokens(line, tokens)) {
            if (header.kind == .block_data) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "INTERFACE statement is not allowed inside of BLOCK DATA",
                    line.text,
                );
                self.index += 1;
                while (self.index < self.lines.len) {
                    const inner_line = self.lines[self.index];
                    const inner_tokens = self.tokensForIndex(self.index) catch {
                        self.index += 1;
                        continue;
                    };
                    self.index += 1;
                    var inner_lp = LineParser.init(inner_line, inner_tokens);
                    if (inner_lp.isKeywordSplit("ENDINTERFACE")) break;
                    if (inner_lp.consumeKeyword("END") and inner_lp.consumeKeyword("INTERFACE")) break;
                }
                continue;
            }
            implicit_part_closed = true;
            const decl_node = self.parseInterfaceBlock() catch |err| {
                root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, stmt_lp, err);
                return err;
            };
            try decls.append(decl_node);
            try decl_sources.append(root_diagnostics.sourceFromLine(line));
            continue;
        }
        if (decl.isDeclarationStart(stmt_lp) and hasStrayColonInDeclaratorList(line.text)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Invalid character '':'' in name",
                line.text,
            );
            self.index += 1;
            continue;
        }
        if ((spec_part_open or do_ctx.isInsideBlock() or
            (header.kind == .program and spec_part_open == false and looksLikeTypeDeclaration(stmt_lp))) and
            (decl.isDeclarationStart(stmt_lp) or stmt_lp.isKeywordSplit("GENERIC")) and
            !lineLooksLikeStatementFunction(stmt_lp))
        {
            if (!spec_part_open and header.kind == .program and looksLikeObsolescentStarLengthDeclaration(stmt_lp)) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "data declaration statement at (1) cannot appear after executable statements",
                    line.text,
                );
            }
            var decl_node = decl.parseDecl(&stmt_lp, self.arena) catch |err| {
                root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, stmt_lp, err);
                if (err == error.MissingName and std.mem.indexOfScalar(u8, line.text, '%') != null) {
                    self.index += 1;
                    continue;
                }
                if (err == error.UnexpectedToken and root_diagnostics.isUnclassifiableDeclLine(line.text)) {
                    self.index += 1;
                    continue;
                }
                if (err == error.UnexpectedToken and containsUnclosedTypeSpec(line.text)) {
                    self.index += 1;
                    continue;
                }
                if (err == error.InvalidIntentAttribute or err == error.InvalidAttributeName) {
                    self.index += 1;
                    continue;
                }
                if (err == error.UnexpectedToken and isCharacterDeclarationLine(line.text)) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Syntax error in CHARACTER declaration",
                        line.text,
                    );
                    self.index += 1;
                    continue;
                }
                if (err == error.UnexpectedToken and parenImbalanceMessage(line.text) != null) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        parenImbalanceMessage(line.text).?,
                        line.text,
                    );
                    self.index += 1;
                    continue;
                }
                return err;
            };
            if (decl_node == .implicit and implicit_part_closed) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "IMPLICIT statement cannot follow a data declaration statement",
                    line.text,
                );
                return error.UnexpectedToken;
            }
            if (decl_node != .implicit and decl_node != .import) implicit_part_closed = true;
            if (do_ctx.isInsideBlock() and saveDeclSpecifiesCommonBlock(decl_node)) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "SAVE of a COMMON block is not allowed in a BLOCK construct",
                    line.text,
                );
                return error.UnexpectedToken;
            }
            no_arg_check.applyPendingNoArgCheck(&decl_node, &pending_no_arg_check);
            if (decl_node == .parameter) {
                try root_spec_eval.recordParamInts(&param_ints, decl_node.parameter.assigns);
                try root_spec_eval.recordParamStrings(&param_strings, decl_node.parameter.assigns);
            }
            try root_spec_eval.recordArrayNames(self.arena, &array_names, decl_node, &param_ints);
            try root_decl_diagnostics.noteDeclaratorInitializerShapeDiagnostics(
                self.arena,
                self.diag_bag,
                line,
                decl_node,
                &param_ints,
                &array_names,
            );
            try decls.append(decl_node);
            try decl_sources.append(root_diagnostics.sourceFromLine(line));
            self.index += 1;
            continue;
        }
        if (failImageLineKind(stmt_lp)) |fail_kind| {
            // FAIL IMAGE is an image-control statement. It takes no arguments;
            // accepting it as a no-op keeps well-formed code accepted without
            // pretending to implement coarray image failure.
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                if (fail_kind == .malformed)
                    "Syntax error in FAIL IMAGE statement at (1)"
                else
                    "FAIL IMAGE statement is not supported by this compiler",
                line.text,
            );
            try stmts.append(.{
                .label = line.label,
                .node = .{ .cont = {} },
                .source_line = line.span.start_line,
                .source_column = if (line.segments.len > 0) line.segments[0].column else 1,
                .source_text = line.text,
            });
            self.index += 1;
            continue;
        }
        if (root_diagnostics.isUnclassifiableDeclLine(line.text) and !decl.isDeclarationStart(stmt_lp)) {
            self.diag_bag.set(
                line.span.start_line,
                if (line.segments.len > 0) line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Unclassifiable statement at (1)",
                line.text,
            );
            self.index += 1;
            continue;
        }
        const stmt_start_index = self.index;
        var stmt_node = stmt.parseStatementWithDiagnostics(
            self.arena,
            self.lines,
            &self.index,
            &do_ctx,
            &param_ints,
            &param_strings,
            &array_names,
            self.diag_bag,
            self.lex_diag_bag,
        ) catch |err| {
            if (!self.diag_bag.has()) {
                const err_line = root_diagnostics.lineAtIndexOrLast(self.lines, self.index, line);
                const err_col = if (err_line.segments.len > 0) err_line.segments[0].column else 1;
                if (err == error.UnexpectedToken and lineBeginsWithEndKeyword(err_line.text)) {
                    // An END statement that does not match any open construct is
                    // recovered as the expected end of the enclosing unit, or of
                    // the innermost still-open DO/BLOCK construct.
                    const open_keyword = do_ctx.openConstructKeyword();
                    const expected_end = if (open_keyword) |keyword|
                        if (std.ascii.eqlIgnoreCase(keyword, "DO"))
                            if (lineBeginsWithEndBlock(err_line.text))
                                "Expecting END DO statement; Unexpected end of file"
                            else
                                "END DO statement expected; Unexpected end of file"
                        else if (lineBeginsWithEndBlock(err_line.text))
                            "Syntax error in END BLOCK statement; Expecting END BLOCK statement; Unexpected end of file"
                        else
                            std.fmt.allocPrint(self.arena, "Expecting END {s} statement; Unexpected end of file", .{keyword}) catch expectedEndStatementOnly(header.kind)
                    else if (lineBeginsWithEndBlock(err_line.text))
                        "Syntax error in END BLOCK statement; Expecting END BLOCK statement; Unexpected end of file"
                    else
                        std.fmt.allocPrint(self.arena, "{s}; Unexpected end of file", .{expectedEndStatementOnly(header.kind)}) catch expectedEndStatementOnly(header.kind);
                    self.diag_bag.set(
                        err_line.span.start_line,
                        err_col,
                        catalog.parser.unexpected_token.code,
                        expected_end,
                        err_line.text,
                    );
                    self.index += 1;
                    try stmts.append(.{
                        .label = line.label,
                        .node = .{ .cont = {} },
                        .source_line = line.span.start_line,
                        .source_column = if (line.segments.len > 0) line.segments[0].column else 1,
                        .source_text = line.text,
                    });
                    continue;
                } else if (err == error.UnexpectedEOF) {
                    self.diag_bag.set(
                        err_line.span.start_line,
                        err_col,
                        catalog.parser.unexpected_eof.code,
                        expectedEndStatementMessage(self.arena, header.kind),
                        err_line.text,
                    );
                } else if (err == error.UnexpectedToken and root_diagnostics.isUnclassifiableDeclLine(err_line.text)) {
                    self.diag_bag.set(
                        err_line.span.start_line,
                        err_col,
                        catalog.parser.unexpected_token.code,
                        "Unclassifiable statement at (1)",
                        err_line.text,
                    );
                } else if (err == error.UnexpectedToken and parenImbalanceMessage(err_line.text) != null) {
                    self.diag_bag.set(
                        err_line.span.start_line,
                        err_col,
                        catalog.parser.unexpected_token.code,
                        parenImbalanceMessage(err_line.text).?,
                        err_line.text,
                    );
                } else {
                    root_diagnostics.setParseDiagnosticForLine(self.diag_bag, err_line, err_line.span.start_line, err_col, err);
                }
            }
            if (self.index == stmt_start_index and self.diag_bag.has() and err == error.UnexpectedToken) {
                recovered_stmt_error = true;
                self.index += 1;
                try stmts.append(.{
                    .label = line.label,
                    .node = .{ .cont = {} },
                    .source_line = line.span.start_line,
                    .source_column = if (line.segments.len > 0) line.segments[0].column else 1,
                    .source_text = line.text,
                });
                continue;
            }
            return err;
        };
        root_diagnostics.stampStmtSource(&stmt_node, line);
        if (spec_part_open and !root_control.stmtKeepsSpecificationPartOpen(stmt_node)) {
            spec_part_open = false;
        }
        try stmts.append(stmt_node);
    }
    if (do_ctx.openConstructKeyword()) |open_kw| {
        const tail = if (self.lines.len == 0) null else self.lines[@min(self.index, self.lines.len - 1)];
        if (tail) |tail_line| {
            const message = if (std.ascii.eqlIgnoreCase(open_kw, "DO"))
                "END DO statement expected; Unexpected end of file"
            else
                std.fmt.allocPrint(self.arena, "Expecting END {s} statement; Unexpected end of file", .{open_kw}) catch "Expecting END statement; Unexpected end of file";
            self.diag_bag.set(
                tail_line.span.start_line,
                if (tail_line.segments.len > 0) tail_line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                message,
                tail_line.text,
            );
        }
    }
    if (implicit_program_recovery and recovered_stmt_error and saw_unexpected_end_recovery and self.lines.len != 0) {
        const eof_line = self.lines[self.lines.len - 1];
        self.diag_bag.set(
            eof_line.span.start_line,
            if (eof_line.segments.len > 0) eof_line.segments[0].column else 1,
            catalog.parser.unexpected_eof.code,
            expectedEndStatementMessage(self.arena, header.kind),
            eof_line.text,
        );
    }
    if (!saw_program_unit_end and !deferred_contains_section and self.lines.len != 0) {
        const eof_line = self.lines[self.lines.len - 1];
        self.diag_bag.set(
            eof_line.span.start_line,
            if (eof_line.segments.len > 0) eof_line.segments[0].column else 1,
            catalog.parser.unexpected_eof.code,
            expectedEndStatementMessage(self.arena, header.kind),
            eof_line.text,
        );
    }

    validateStatementLabelKinds(self, stmts.items);
    if (header.kind == .program and deferred_contains_section and decls.items.len != 0 and
        decls.items[0] == .procedure and decls.items[0].procedure.interface == .none)
    {
        const first_source = root_diagnostics.sourceFromLine(header_line);
        const trimmed_first = std.mem.trim(u8, first_source.text, " \t");
        if (std.ascii.startsWithIgnoreCase(trimmed_first, "procedure")) {
            var tail_idx = self.lines.len;
            while (tail_idx > 0) {
                tail_idx -= 1;
                if (std.mem.trim(u8, self.lines[tail_idx].text, " \t").len != 0) break;
            }
            const end_source = if (self.lines.len != 0) root_diagnostics.sourceFromLine(self.lines[tail_idx]) else first_source;
            self.diag_bag.set(
                end_source.line,
                if (end_source.column == 0) 1 else end_source.column,
                catalog.parser.unexpected_token.code,
                "Two main PROGRAMs in this file",
                end_source.text,
            );
        }
    }
    const stored_stmts = try stmts.toOwnedSlice();

    var unit = ProgramUnit{
        .kind = header.kind,
        .name = header.name,
        .source = root_diagnostics.sourceFromLine(header_line),
        .end_source = if (self.index > 0) root_diagnostics.sourceFromLine(self.lines[self.index - 1]) else .{},
        .is_module_procedure = header.is_module_procedure,
        .pure = header.pure,
        .elemental = header.elemental,
        .recursive = header.recursive,
        .bind_c = header.bind_c,
        .bind_name = header.bind_name,
        .result_name = header.result_name,
        .args = header.args,
        .alt_return_dummy_count = header.alt_return_dummy_count,
        .decls = try decls.toOwnedSlice(),
        .decl_sources = try decl_sources.toOwnedSlice(),
        .use_imports = try root_prelude.collectUseImports(self.arena, stored_stmts),
        .stmts = stored_stmts,
        .expr_sources = try self.expr_capture.sliceFrom(expr_mark),
    };
    unit = try self.importUsedModulePreludes(unit);
    return unit;
}

fn expectedEndStatementOnly(kind: ast.ProgramUnitKind) []const u8 {
    return switch (kind) {
        .program => "Expecting END PROGRAM statement",
        .subroutine => "Expecting END SUBROUTINE statement",
        .function => "Expecting END FUNCTION statement",
        .module => "Expecting END MODULE statement",
        .block_data => "Expecting END BLOCK DATA statement",
    };
}

const FailImageLineKind = enum { bare, malformed };

fn failImageLineKind(lp: LineParser) ?FailImageLineKind {
    var probe = lp;
    if (!probe.consumeKeyword("FAIL")) return null;
    if (!probe.consumeKeyword("IMAGE")) return null;
    return if (probe.peek() == null) .bare else .malformed;
}

fn lineBeginsWithEndBlock(text: []const u8) bool {
    var idx: usize = 0;
    while (idx < text.len and (text[idx] == ' ' or text[idx] == '\t')) : (idx += 1) {}
    const rest = text[idx..];
    if (rest.len < 9 or !std.ascii.eqlIgnoreCase(rest[0..9], "end block")) {
        if (rest.len < 8 or !std.ascii.eqlIgnoreCase(rest[0..8], "endblock")) return false;
    }
    return true;
}

fn lineBeginsWithEndKeyword(text: []const u8) bool {
    var idx: usize = 0;
    while (idx < text.len and (text[idx] == ' ' or text[idx] == '\t')) : (idx += 1) {}
    const rest = text[idx..];
    if (rest.len < 3 or !std.ascii.eqlIgnoreCase(rest[0..3], "end")) return false;
    if (rest.len == 3) return true;
    if (!std.ascii.isAlphanumeric(rest[3]) and rest[3] != '_') return true;
    for ([_][]const u8{ "endsubroutine", "endfunction", "endprogram", "endmodule", "endblock", "endinterface", "endtype", "enddo", "endif" }) |joined| {
        if (rest.len >= joined.len and std.ascii.eqlIgnoreCase(rest[0..joined.len], joined)) return true;
    }
    return false;
}

fn expectedEndStatementMessage(arena: std.mem.Allocator, kind: ast.ProgramUnitKind) []const u8 {
    const expected = expectedEndStatementOnly(kind);
    return std.fmt.allocPrint(arena, "{s}; Unexpected end of file", .{expected}) catch "Unexpected end of file";
}

fn saveDeclSpecifiesCommonBlock(decl_node: Decl) bool {
    if (decl_node != .save) return false;
    for (decl_node.save.items) |item| {
        if (item == .common) return true;
    }
    return false;
}

pub fn importUsedModulePreludes(self: anytype, unit: ProgramUnit) !ProgramUnit {
    const selected = try root_prelude.importPreludeDecls(
        self.arena,
        &.{},
        &.{},
        unit.use_imports,
        &self.module_preludes,
        self.diag_bag,
    );
    return root_prelude.prependDecls(self.arena, unit, selected.decls, selected.decl_sources);
}

pub fn moduleHeaderName(self: anytype, line_index: usize) ![]const u8 {
    const line = self.lines[line_index];
    const tokens = try self.tokensForIndex(line_index);
    var lp = LineParser.init(line, tokens);
    if (!lp.consumeKeyword("MODULE")) return error.ExpectedProgramUnit;
    return lp.readName(self.arena) orelse error.MissingName;
}

pub fn parseInterfaceBlock(self: anytype) anyerror!Decl {
    return interface_block.parseInterfaceBlock(self);
}

fn moduleSpecPartExecutableMessage(lp: LineParser) ?[]const u8 {
    const first = lp.peek() orelse return null;
    if (first.kind != .identifier) return null;
    const text = lp.tokenText(first);
    if (std.ascii.eqlIgnoreCase(text, "STOP") or std.ascii.eqlIgnoreCase(text, "ERROR")) {
        return "Unexpected STOP statement in MODULE";
    }
    const executable = [_][]const u8{
        "SELECT", "ASSOCIATE", "DO",       "IF",       "WHERE",      "PRINT",
        "READ",   "WRITE",     "CALL",     "RETURN",   "EXIT",       "CYCLE",
        "GOTO",   "GO",        "ASSIGN",   "ALLOCATE", "DEALLOCATE", "NULLIFY",
        "OPEN",   "CLOSE",     "INQUIRE",  "REWIND",   "BACKSPACE",  "ENDFILE",
        "FLUSH",  "PAUSE",     "CONTINUE",
    };
    for (executable) |keyword| {
        if (std.ascii.eqlIgnoreCase(text, keyword)) {
            return "Executable statement cannot appear in this scope; a module specification part cannot contain executable constructs";
        }
    }
    return null;
}

fn misplacedUnitKeywordMessage(lp: LineParser) ?[]const u8 {
    if (firstTokenEquals(lp, "SEQUENCE")) return "Unexpected SEQUENCE statement";
    if (firstTokenEquals(lp, "ELSE") or firstTokenEquals(lp, "ELSEIF")) return "Unexpected ELSE statement";
    if (firstTokenEquals(lp, "BLOCKDATA")) return "Unexpected BLOCK DATA statement";
    if (firstTokenEquals(lp, "BLOCK") and secondTokenEquals(lp, "DATA")) return "Unexpected BLOCK DATA statement";
    if (firstTokenEquals(lp, "PROGRAM")) return "Unexpected PROGRAM statement";
    return null;
}

fn firstTokenEquals(lp: LineParser, keyword: []const u8) bool {
    if (lp.index >= lp.tokens.len) return false;
    const tok = lp.tokens[lp.index];
    if (tok.kind != .identifier) return false;
    return std.ascii.eqlIgnoreCase(lp.tokenText(tok), keyword);
}

fn secondTokenEquals(lp: LineParser, keyword: []const u8) bool {
    const next_index = lp.index + 1;
    if (next_index >= lp.tokens.len) return false;
    const tok = lp.tokens[next_index];
    if (tok.kind != .identifier) return false;
    return std.ascii.eqlIgnoreCase(lp.tokenText(tok), keyword);
}

fn mangledDerivedTypeHeader(lp: LineParser) bool {
    if (lp.tokens.len -| lp.index != 1) return false;
    const tok = lp.tokens[lp.index];
    if (tok.kind != .identifier) return false;
    const text = lp.tokenText(tok);
    if (text.len <= 4) return false;
    return std.ascii.startsWithIgnoreCase(text, "type");
}

fn secondTokenKind(lp: LineParser) ?lexer.TokenKind {
    const next_index = lp.index + 1;
    if (next_index >= lp.tokens.len) return null;
    return lp.tokens[next_index].kind;
}

fn containsUnclosedTypeSpec(text: []const u8) bool {
    const trimmed = std.mem.trim(u8, text, " \t");
    if (!std.ascii.startsWithIgnoreCase(trimmed, "type") and !std.ascii.startsWithIgnoreCase(trimmed, "class")) return false;
    const open = std.mem.indexOfScalar(u8, trimmed, '(') orelse return false;
    return std.mem.indexOfScalar(u8, trimmed[open..], ')') == null;
}

fn looksLikeTypeDeclaration(lp: anytype) bool {
    var probe = lp;
    const tok = probe.peek() orelse return false;
    if (tok.kind != .identifier) return false;
    const text = probe.tokenText(tok);
    const names = [_][]const u8{ "integer", "real", "character", "logical", "complex", "double", "type", "class", "byte" };
    for (names) |name| {
        if (std.ascii.eqlIgnoreCase(text, name)) return true;
    }
    return false;
}
fn looksLikeObsolescentStarLengthDeclaration(lp: anytype) bool {
    var probe = lp;
    const first = probe.peek() orelse return false;
    if (first.kind != .identifier) return false;
    const text = probe.tokenText(first);
    const names = [_][]const u8{ "integer", "real", "character", "logical", "complex", "double" };
    var known = false;
    for (names) |name| {
        if (std.ascii.eqlIgnoreCase(text, name)) {
            known = true;
            break;
        }
    }
    if (!known) return false;
    _ = probe.next();
    if (std.ascii.eqlIgnoreCase(text, "double")) {
        const second = probe.peek() orelse return false;
        if (second.kind == .identifier and std.ascii.eqlIgnoreCase(probe.tokenText(second), "precision")) _ = probe.next();
    }
    const next = probe.peek() orelse return false;
    return next.kind == .star;
}

fn hasStrayColonInDeclaratorList(text: []const u8) bool {
    var depth: usize = 0;
    var idx: usize = 0;
    var quote: u8 = 0;
    while (idx < text.len) : (idx += 1) {
        const ch = text[idx];
        if (quote != 0) {
            if (ch == quote) quote = 0;
            continue;
        }
        if (ch == 34 or ch == 39) {
            quote = ch;
            continue;
        }
        if (ch == '!') break;
        if (ch == '(' or ch == '[') depth += 1;
        if (ch == ')' or ch == ']') {
            if (depth > 0) depth -= 1;
        }
        if (depth != 0 or ch != ':') continue;
        const next_is_colon = idx + 1 < text.len and text[idx + 1] == ':';
        if (next_is_colon) {
            idx += 1;
            continue;
        }
        return true;
    }
    return false;
}

fn isCharacterDeclarationLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 9) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..9], "character")) return false;
    if (trimmed.len == 9) return true;
    const next = trimmed[9];
    return next == 32 or next == 9 or next == 40 or next == 44;
}

fn parenImbalanceMessage(text: []const u8) ?[]const u8 {
    var opens: isize = 0;
    var closes: isize = 0;
    var quote: u8 = 0;
    var idx: usize = 0;
    while (idx < text.len) : (idx += 1) {
        const ch = text[idx];
        if (quote != 0) {
            if (ch == quote) quote = 0;
            continue;
        }
        switch (ch) {
            '\'', '"' => quote = ch,
            '(' => opens += 1,
            ')' => closes += 1,
            else => {},
        }
    }
    if (opens > closes) return "Missing ')' in statement";
    if (closes > opens) return "Missing '(' in statement";
    return null;
}

fn validateStatementLabelKinds(self: anytype, stmts: []ast.Stmt) void {
    var format_labels = std.StringHashMap(void).init(self.arena);
    var exec_labels = std.StringHashMap(usize).init(self.arena);
    for (stmts) |stmt_item| {
        const label = stmt_item.label orelse continue;
        if (stmt_item.node == .format) {
            format_labels.put(label, {}) catch {};
        } else {
            exec_labels.put(label, stmt_item.source_line) catch {};
        }
    }
    for (stmts) |stmt_item| {
        if (stmt_item.node == .format) continue;
        const label = stmt_item.label orelse continue;
        if (!format_labels.contains(label)) continue;
        const message = std.fmt.allocPrint(self.arena, "Label {s} at (1) already referenced as a format label", .{label}) catch "Label already referenced as a format label";
        self.diag_bag.set(
            if (stmt_item.source_line == 0) 1 else stmt_item.source_line,
            if (stmt_item.source_column == 0) 1 else stmt_item.source_column,
            catalog.parser.unexpected_token.code,
            message,
            stmt_item.source_text,
        );
    }
    for (stmts) |stmt_item| {
        if (stmt_item.node != .write) continue;
        const ref = switch (stmt_item.node.write.format) {
            .label => |label| label,
            else => continue,
        };
        if (exec_labels.get(ref)) |target_line| {
            if (target_line != 0 and stmt_item.source_line != 0 and target_line >= stmt_item.source_line) continue;
        } else continue;
        const message = std.fmt.allocPrint(self.arena, "Label {s} at (1) previously used as branch target", .{ref}) catch "Label previously used as branch target";
        self.diag_bag.set(
            if (stmt_item.source_line == 0) 1 else stmt_item.source_line,
            if (stmt_item.source_column == 0) 1 else stmt_item.source_column,
            catalog.parser.unexpected_token.code,
            message,
            stmt_item.source_text,
        );
    }
}

fn malformedCharacterTypeSpecRequiresInit(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 9) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..9], "character")) return false;
    var idx: usize = 9;
    while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
    if (idx >= trimmed.len or trimmed[idx] != 40) return false;
    idx += 1;
    var depth: usize = 1;
    var item_start = idx;
    while (idx < trimmed.len) : (idx += 1) {
        const ch = trimmed[idx];
        if (ch == 40) depth += 1;
        if (ch == 41) {
            depth -= 1;
            if (depth == 0) return characterTypeSpecItemIsEmpty(trimmed[item_start..idx]);
        }
        if (depth == 1 and ch == 44) {
            if (characterTypeSpecItemIsEmpty(trimmed[item_start..idx])) return true;
            item_start = idx + 1;
        }
    }
    return false;
}

fn characterTypeSpecItemIsEmpty(item: []const u8) bool {
    const trimmed = std.mem.trim(u8, item, " \t");
    if (trimmed.len == 0) return true;
    if (std.mem.indexOfScalar(u8, trimmed, 61)) |eq| {
        const value = std.mem.trim(u8, trimmed[eq + 1 ..], " \t");
        return value.len == 0;
    }
    return false;
}

fn endStatementNamesOtherUnitKind(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const names = [_][]const u8{ "endfunction", "endsubroutine", "endmodule", "endblockdata" };
    for (names) |name| {
        if (trimmed.len < name.len) continue;
        if (!std.ascii.eqlIgnoreCase(trimmed[0..name.len], name)) continue;
        return true;
    }
    if (trimmed.len >= 3 and std.ascii.eqlIgnoreCase(trimmed[0..3], "end")) {
        var idx: usize = 3;
        while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
        const rest = trimmed[idx..];
        const kinds = [_][]const u8{ "function", "subroutine", "module", "blockdata" };
        for (kinds) |kind| {
            if (rest.len < kind.len) continue;
            if (std.ascii.eqlIgnoreCase(rest[0..kind.len], kind)) return true;
        }
    }
    return false;
}

fn looksLikeExecutableDerivedTypeDefinition(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 5) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..4], "type")) return false;
    if (trimmed.len > 4 and (trimmed[4] != 32 and trimmed[4] != 9)) return false;
    if (std.mem.indexOf(u8, trimmed, "::") != null) return false;
    if (std.mem.indexOfScalar(u8, trimmed, 61) != null) return false;
    var idx: usize = 4;
    while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
    const rest = trimmed[idx..];
    if (rest.len == 0) return false;
    if (std.ascii.startsWithIgnoreCase(rest, "is")) return false;
    return true;
}

fn isEndTypeLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 3) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..3], "end")) return false;
    var idx: usize = 3;
    while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
    const rest = trimmed[idx..];
    if (!std.ascii.startsWithIgnoreCase(rest, "type")) return false;
    if (rest.len > 4 and (rest[4] != 32 and rest[4] != 9)) return false;
    return true;
}

fn lineHasTypeParameterAttribute(text: []const u8) bool {
    var lower_buf: [512]u8 = undefined;
    if (text.len > lower_buf.len) return false;
    for (text, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..text.len];
    return std.mem.indexOf(u8, lower, "kind ::") != null or std.mem.indexOf(u8, lower, "len ::") != null;
}

fn duplicateAttributeHeaderMessage(text: []const u8) ?[]const u8 {
    var tokens_buf: [8][]const u8 = undefined;
    var count: usize = 0;
    var it = std.mem.tokenizeAny(u8, std.mem.trimStart(u8, text, " \t"), " \t");
    while (it.next()) |token| {
        if (count >= tokens_buf.len) break;
        tokens_buf[count] = token;
        count += 1;
    }
    if (count < 3) return null;
    const first = tokens_buf[0];
    if (!std.ascii.eqlIgnoreCase(first, tokens_buf[1])) return null;
    if (!std.ascii.eqlIgnoreCase(tokens_buf[2], "subroutine") and !std.ascii.eqlIgnoreCase(tokens_buf[2], "function")) return null;
    if (std.ascii.eqlIgnoreCase(first, "pure")) return "Duplicate PURE attribute specified";
    if (std.ascii.eqlIgnoreCase(first, "elemental")) return "Duplicate ELEMENTAL attribute";
    if (std.ascii.eqlIgnoreCase(first, "recursive")) return "Duplicate RECURSIVE attribute";
    return null;
}

fn startsWithEndSubroutine(text: []const u8) bool {
    return std.ascii.startsWithIgnoreCase(text, "end subroutine") or std.ascii.startsWithIgnoreCase(text, "endsubroutine");
}

fn looksLikeDataDeclaration(text: []const u8) bool {
    if (text.len == 0) return false;
    const first = text[0];
    return std.ascii.isAlphabetic(first);
}

fn derivedTypeDefinitionName(text: []const u8) ?[]const u8 {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (!std.ascii.startsWithIgnoreCase(trimmed, "type")) return null;
    if (trimmed.len > 4 and (trimmed[4] != 32 and trimmed[4] != 9)) return null;
    const rest = std.mem.trimStart(u8, trimmed[4..], " \t");
    if (rest.len == 0) return null;
    if (std.ascii.startsWithIgnoreCase(rest, "is")) return null;
    if (std.mem.indexOf(u8, rest, "::") != null) return null;
    if (std.mem.indexOfScalar(u8, rest, 40) != null) return null;
    var end: usize = 0;
    while (end < rest.len and (std.ascii.isAlphanumeric(rest[end]) or rest[end] == '_')) : (end += 1) {}
    if (end == 0) return null;
    const tail = std.mem.trimStart(u8, rest[end..], " \t");
    if (tail.len != 0 and tail[0] != 33) return null;
    return rest[0..end];
}

fn invalidIoStatusComponentLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const keywords = [_][]const u8{ "backspace", "flush", "rewind", "endfile" };
    var matched = false;
    for (keywords) |keyword| {
        if (!std.ascii.startsWithIgnoreCase(trimmed, keyword)) continue;
        if (trimmed.len > keyword.len and trimmed[keyword.len] != 32 and trimmed[keyword.len] != 9 and trimmed[keyword.len] != 40) continue;
        matched = true;
        break;
    }
    if (!matched) return false;
    var lower_buf: [512]u8 = undefined;
    if (text.len > lower_buf.len) return false;
    for (text, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..text.len];
    if (std.mem.indexOf(u8, lower, "iostat=") == null) return false;
    return std.mem.indexOf(u8, lower, "%kind") != null or std.mem.indexOf(u8, lower, "%len") != null;
}

fn invalidIoErrLabelLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const keywords = [_][]const u8{ "backspace", "flush", "rewind", "endfile" };
    var matched = false;
    for (keywords) |keyword| {
        if (!std.ascii.startsWithIgnoreCase(trimmed, keyword)) continue;
        if (trimmed.len > keyword.len and trimmed[keyword.len] != 32 and trimmed[keyword.len] != 9 and trimmed[keyword.len] != 40) continue;
        matched = true;
        break;
    }
    if (!matched) return false;
    var lower_buf: [512]u8 = undefined;
    if (text.len > lower_buf.len) return false;
    for (text, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..text.len];
    const err_index = std.mem.indexOf(u8, lower, "err=") orelse return false;
    const rest = std.mem.trimStart(u8, lower[err_index + 4 ..], " \t");
    return rest.len == 0 or rest[0] == 33;
}

fn invalidIoParenSyntaxMessage(text: []const u8) ?[]const u8 {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const keywords = [_][]const u8{ "rewind", "flush", "backspace", "endfile" };
    for (keywords) |keyword| {
        if (!std.ascii.startsWithIgnoreCase(trimmed, keyword)) continue;
        if (trimmed.len <= keyword.len) return null;
        var idx = keyword.len;
        while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
        if (idx >= trimmed.len or trimmed[idx] != 40) return null;
        idx += 1;
        while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
        if (idx >= trimmed.len) return null;
        if (trimmed[idx] != 40 and trimmed[idx] != 45) return null;
        if (std.ascii.eqlIgnoreCase(keyword, "endfile")) return "Expecting END SUBROUTINE statement";
        return if (std.ascii.eqlIgnoreCase(keyword, "rewind"))
            "Syntax error in REWIND statement"
        else if (std.ascii.eqlIgnoreCase(keyword, "flush"))
            "Syntax error in FLUSH statement"
        else
            "Syntax error in BACKSPACE statement";
    }
    return null;
}
