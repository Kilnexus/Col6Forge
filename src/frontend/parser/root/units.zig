const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const logical_line = @import("../../logical_line.zig");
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
const submodule_validation = @import("units/submodule_validation.zig");
const interface_block = @import("units/interface_block.zig");
const enum_block = @import("units/enum_block.zig");
const line_checks = @import("units/line_checks.zig");
const program_unit_body = @import("units/program_unit_body.zig");

const ProgramUnit = ast.ProgramUnit;
const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const Stmt = ast.Stmt;
const LineParser = context.LineParser;
const ProgramUnitHeader = root_header.ProgramUnitHeader;
const duplicateAttributeHeaderMessage = line_checks.duplicateAttributeHeaderMessage;
const lineLooksLikeStatementFunction = line_checks.lineLooksLikeStatementFunction;
const looksLikeDataDeclaration = line_checks.looksLikeDataDeclaration;
const malformedCharacterTypeSpecRequiresInit = line_checks.malformedCharacterTypeSpecRequiresInit;
const moduleSpecPartExecutableMessage = line_checks.moduleSpecPartExecutableMessage;
const startsWithEndSubroutine = line_checks.startsWithEndSubroutine;
const validateSubmoduleNameAvailability = submodule_validation.validateSubmoduleNameAvailability;
const noteInvalidSubmoduleVisibility = submodule_validation.noteInvalidSubmoduleVisibility;
const noteMissingSubmoduleProcedure = submodule_validation.noteMissingSubmoduleProcedure;
const declsContainModuleProcedureInterface = submodule_validation.declsContainModuleProcedureInterface;
const validateSubmoduleVisibleGenericSpecificReuse = submodule_validation.validateSubmoduleVisibleGenericSpecificReuse;
const validateSubmoduleProcedureMatch = submodule_validation.validateSubmoduleProcedureMatch;
const formalCount = submodule_validation.formalCount;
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
        if (!parsing_internal) {
            if (try parseModuleContainedModuleProcedure(self, module_name, stored_decls)) |parsed| {
                var module_proc_unit = parsed;
                module_proc_unit.use_imports = try mergeUseImports(self.arena, stored_use_imports, module_proc_unit.use_imports);
                module_proc_unit.owner_name = module_name;
                module_proc_unit.owner_kind = .module;
                module_proc_unit.ancestor_module_names = module_ancestry;
                if (stored_decls.len != 0) {
                    module_proc_unit = try root_prelude.prependDecls(self.arena, module_proc_unit, stored_decls, stored_decl_sources);
                }
                try units.append(module_proc_unit);
                continue;
            }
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

fn parseModuleContainedModuleProcedure(
    self: anytype,
    module_name: []const u8,
    available_decls: []const Decl,
) !?ProgramUnit {
    if (self.index >= self.lines.len) return null;
    const line = self.lines[self.index];
    const tokens = self.tokensForIndex(self.index) catch return null;
    var lp = LineParser.init(line, tokens);
    if (!lp.consumeKeyword("MODULE")) return null;
    if (!lp.consumeKeyword("PROCEDURE")) return null;
    _ = stmt.action_stmt.consumeDoubleColon(&lp);
    const procedure_name = lp.readName(self.arena) orelse return null;
    const has_argument_list = if (lp.peek()) |tok| tok.kind == .l_paren else false;

    const proc_header = findInheritedInterfaceProcedure(available_decls, procedure_name);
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
        // gfortran also accepts this form for module procedures whose
        // interface is not in this module; treat the header as a plain
        // subroutine/function definition and let semantic analysis report
        // any real mismatch.
        self.diag_bag.set(
            line.span.start_line,
            if (line.segments.len > 0) line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "Expecting a matching interface for MODULE PROCEDURE",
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
    _ = module_name;
    const expr_mark = self.expr_capture.mark();
    self.index += 1;
    return try self.parseProgramUnitBody(header, false, line, expr_mark);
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
    return program_unit_body.parseProgramUnitBody(self, header, skip_duplicate_header, header_line, expr_mark);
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
