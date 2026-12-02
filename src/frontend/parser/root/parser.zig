const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const logical_line = @import("../../logical_line.zig");
const lexer = @import("../../lexer.zig");
const context = @import("../token_stream.zig");
const parse_diag = @import("../diagnostic.zig");
const decl = @import("../decl/mod.zig");
const expr = @import("../expr.zig");
const root_header = @import("header.zig");
const root_prelude = @import("prelude.zig");
const root_predicates = @import("predicates.zig");
const root_expand = @import("expand.zig");
const root_identity_validation = @import("identity_validation.zig");
const root_units = @import("units.zig");
const root_diagnostics = @import("diagnostics.zig");
const root_control = @import("control_helpers.zig");

const Program = ast.Program;
const LexicalOwnerKind = ast.LexicalOwnerKind;
const ProgramUnit = ast.ProgramUnit;
const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const LineParser = context.LineParser;
const ProgramUnitHeader = root_header.ProgramUnitHeader;
const ModulePreludeMap = root_prelude.ModulePreludeMap;

pub const Options = struct {
    default_module_private: bool = false,
    /// Legacy Cray POINTER(pointer, pointee) syntax is a gfortran extension that
    /// requires -fcray-pointer; without it the syntax is rejected.
    cray_pointer: bool = false,
};

pub fn parseProgram(arena_allocator: std.mem.Allocator, lines: []logical_line.LogicalLine) !Program {
    var diag_bag = parse_diag.Bag.init(arena_allocator);
    defer diag_bag.deinit();
    return parseProgramWithDiagnostics(arena_allocator, lines, &diag_bag);
}

pub fn parseProgramWithDiagnostics(
    arena_allocator: std.mem.Allocator,
    lines: []logical_line.LogicalLine,
    diag_bag: *parse_diag.Bag,
) !Program {
    return parseProgramWithKnownModulesAndDiagnostics(arena_allocator, lines, &.{}, diag_bag);
}

pub fn parseProgramWithKnownModulesAndDiagnostics(
    arena_allocator: std.mem.Allocator,
    lines: []logical_line.LogicalLine,
    known_modules: []const root_prelude.KnownModulePrelude,
    diag_bag: *parse_diag.Bag,
) !Program {
    return parseProgramWithKnownModulesOptionsAndDiagnostics(arena_allocator, lines, known_modules, .{}, diag_bag);
}

pub fn parseProgramWithKnownModulesOptionsAndDiagnostics(
    arena_allocator: std.mem.Allocator,
    lines: []logical_line.LogicalLine,
    known_modules: []const root_prelude.KnownModulePrelude,
    options: Options,
    diag_bag: *parse_diag.Bag,
) !Program {
    diag_bag.clear();
    var lex_diag_bag = lexer.Bag.init(arena_allocator);
    defer lex_diag_bag.deinit();

    const token_cache = try arena_allocator.alloc(?[]lexer.Token, lines.len);
    @memset(token_cache, null);
    var expr_capture = expr.SourceCapture.init(arena_allocator);
    const prev_capture = expr.pushSourceCapture(&expr_capture);
    defer expr.restoreSourceCapture(prev_capture);
    var module_preludes = ModulePreludeMap.initContext(arena_allocator, .{});
    for (known_modules) |known| {
        try module_preludes.put(known.name, known.prelude);
    }
    var parser = Parser{
        .arena = arena_allocator,
        .lines = lines,
        .token_cache = token_cache,
        .index = 0,
        .block_data_counter = 0,
        .implicit_program_counter = 0,
        .pending_owner_name = null,
        .pending_owner_kind = null,
        .pending_owner_decls = null,
        .pending_owner_decl_sources = null,
        .pending_owner_args = null,
        .in_submodule_spec_part = false,
        .orphan_contains_section = false,
        .default_module_private = options.default_module_private,
        .module_preludes = module_preludes,
        .expr_capture = &expr_capture,
        .diag_bag = diag_bag,
        .lex_diag_bag = &lex_diag_bag,
    };
    parser.validateStatementLabels();
    const program = try parser.parseProgram();
    const expanded = try root_expand.expandEntries(arena_allocator, program, diag_bag);
    if (!options.cray_pointer) validateCrayPointerOption(arena_allocator, expanded, diag_bag);
    root_identity_validation.validate(expanded, diag_bag);
    validateModuleNameProcedureUses(expanded, diag_bag);
    return expanded;
}

pub const Parser = struct {
    arena: std.mem.Allocator,
    lines: []logical_line.LogicalLine,
    token_cache: []?[]lexer.Token,
    index: usize,
    block_data_counter: usize,
    implicit_program_counter: usize,
    pending_owner_name: ?[]const u8,
    pending_owner_kind: ?LexicalOwnerKind,
    pending_owner_decls: ?[]const Decl,
    pending_owner_decl_sources: ?[]const DeclSource,
    pending_owner_args: ?[]const []const u8,
    in_submodule_spec_part: bool,
    orphan_contains_section: bool,
    default_module_private: bool,
    module_preludes: ModulePreludeMap,
    expr_capture: *expr.SourceCapture,
    diag_bag: *parse_diag.Bag,
    lex_diag_bag: *lexer.Bag,

    pub fn tokensForIndex(self: *Parser, line_index: usize) ![]lexer.Token {
        if (self.token_cache[line_index]) |cached| return cached;
        const tokens = try lexer.lexLogicalLineWithDiagnostics(self.arena, self.lines[line_index], self.lex_diag_bag);
        self.token_cache[line_index] = tokens;
        return tokens;
    }

    fn maybeTokensForIndex(self: *Parser, line_index: usize) ?[]lexer.Token {
        return self.tokensForIndex(line_index) catch null;
    }

    pub fn isStandaloneEndAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isStandaloneEndTokens(line, tokens);
    }

    pub fn isProgramUnitEndAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isProgramUnitEndTokens(line, tokens);
    }

    pub fn isModuleEndAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isModuleEndTokens(line, tokens);
    }

    pub fn isSubmoduleEndAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isSubmoduleEndTokens(line, tokens);
    }

    fn isModuleHeaderAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isModuleHeaderTokens(line, tokens);
    }

    fn isSubmoduleHeaderAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isSubmoduleHeaderTokens(line, tokens);
    }

    fn lineStartsWithKeyword(self: *Parser, line_index: usize, keyword: []const u8) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        var lp = LineParser.init(line, tokens);
        return lp.consumeKeyword(keyword);
    }

    pub fn isContainsAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isContainsTokens(line, tokens);
    }

    pub fn isInterfaceStartAt(self: *Parser, line_index: usize) bool {
        const line = self.lines[line_index];
        const tokens = self.maybeTokensForIndex(line_index) orelse return false;
        return root_predicates.isInterfaceStartTokens(line, tokens);
    }

    fn validateStatementLabels(self: *Parser) void {
        for (self.lines) |line| {
            const label = line.label;
            if (label == null) {
                // Free-form normalization only extracts runs of at most five
                // digits, so an overlong label reaches the parser as statement
                // text. Diagnose it here before the statement parser trips over
                // the leading digits.
                var start: usize = 0;
                while (start < line.text.len and (line.text[start] == ' ' or line.text[start] == '\t')) : (start += 1) {}
                var end: usize = start;
                while (end < line.text.len and std.ascii.isDigit(line.text[end])) : (end += 1) {}
                if (end - start > 5 and end < line.text.len and
                    (line.text[end] == ' ' or line.text[end] == '\t'))
                {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.invalid_statement_label.code,
                        "Too many digits in statement label",
                        line.text,
                    );
                }
                continue;
            }
            if (label.?.len == 0) continue;
            var all_digits = true;
            for (label.?) |ch| {
                if (!std.ascii.isDigit(ch)) {
                    all_digits = false;
                    break;
                }
            }
            if (!all_digits) continue;
            const column = if (line.segments.len > 0) line.segments[0].column else 1;
            if (label.?.len > 5) {
                self.diag_bag.set(
                    line.span.start_line,
                    column,
                    catalog.parser.invalid_statement_label.code,
                    "Too many digits in statement label",
                    line.text,
                );
                continue;
            }
            var all_zero = true;
            for (label.?) |ch| {
                if (ch != '0') {
                    all_zero = false;
                    break;
                }
            }
            if (all_zero) {
                self.diag_bag.set(
                    line.span.start_line,
                    column,
                    catalog.parser.invalid_statement_label.code,
                    "Zero is not a valid statement label",
                    line.text,
                );
            }
        }
        self.validateReferencedStatementLabels();
    }

    fn validateReferencedStatementLabels(self: *Parser) void {
        var defined = std.StringHashMap(void).init(self.arena);
        for (self.lines) |line| {
            const label = line.label orelse continue;
            if (label.len == 0 or label.len > 5) continue;
            var all_digits = true;
            var all_zero = true;
            for (label) |ch| {
                if (!std.ascii.isDigit(ch)) all_digits = false;
                if (ch != '0') all_zero = false;
            }
            if (!all_digits or all_zero) continue;
            defined.put(label, {}) catch return;
        }
        for (self.lines) |line| {
            const trimmed = std.mem.trimStart(u8, line.text, " \t");
            const rest = gotoStatementTargets(trimmed) orelse continue;
            if (rest.len == 0) continue;
            if (!std.ascii.isDigit(rest[0]) and rest[0] != '(') continue;
            var index: usize = 0;
            while (index < rest.len) {
                while (index < rest.len and !std.ascii.isDigit(rest[index])) : (index += 1) {}
                const start = index;
                while (index < rest.len and std.ascii.isDigit(rest[index])) : (index += 1) {}
                if (start == index) break;
                const label = rest[start..index];
                if (label.len > 5) continue;
                var all_zero = true;
                for (label) |ch| {
                    if (ch != '0') all_zero = false;
                }
                if (all_zero) continue;
                if (defined.contains(label)) continue;
                const message = std.fmt.allocPrint(self.arena, "Label {s} referenced but not defined", .{label}) catch "Label referenced but not defined";
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.invalid_statement_label.code,
                    message,
                    line.text,
                );
            }
        }
    }

    fn gotoStatementTargets(trimmed: []const u8) ?[]const u8 {
        if (std.ascii.startsWithIgnoreCase(trimmed, "goto")) {
            return std.mem.trimStart(u8, trimmed[4..], " \t");
        }
        if (std.ascii.startsWithIgnoreCase(trimmed, "go")) {
            var rest = std.mem.trimStart(u8, trimmed[2..], " \t");
            if (!std.ascii.startsWithIgnoreCase(rest, "to")) return null;
            rest = rest[2..];
            return std.mem.trimStart(u8, rest, " \t");
        }
        return null;
    }

    fn parseProgram(self: *Parser) !Program {
        var units = std.array_list.Managed(ProgramUnit).init(self.arena);
        while (self.index < self.lines.len) {
            const current_line = self.lines[self.index];
            root_diagnostics.noteFallbackForLine(self.diag_bag, current_line);
            if (try self.rejectStatementLabelWithoutStatement(self.index)) {
                return error.UnexpectedToken;
            }
            if (self.isStandaloneEndAt(self.index)) {
                if (self.pending_owner_name != null) {
                    self.pending_owner_name = null;
                    self.pending_owner_kind = null;
                    self.pending_owner_decls = null;
                    self.pending_owner_decl_sources = null;
                    self.pending_owner_args = null;
                }
                self.index += 1;
                continue;
            }
            if (self.isProgramUnitEndAt(self.index)) {
                self.pending_owner_name = null;
                self.pending_owner_kind = null;
                self.pending_owner_decls = null;
                self.pending_owner_decl_sources = null;
                self.pending_owner_args = null;
                self.index += 1;
                continue;
            }
            if (self.isModuleEndAt(self.index)) {
                self.index += 1;
                continue;
            }
            if (self.isSubmoduleEndAt(self.index)) {
                self.index += 1;
                continue;
            }
            if (self.orphan_contains_section) {
                if (try orphanContainsMisplacedMessage(self, self.index)) |misplaced_message| {
                    const misplaced_line = self.lines[self.index];
                    self.diag_bag.set(
                        misplaced_line.span.start_line,
                        if (misplaced_line.segments.len > 0) misplaced_line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        misplaced_message,
                        misplaced_line.text,
                    );
                    self.index += 1;
                    continue;
                }
            }
            if (self.isModuleHeaderAt(self.index)) {
                try self.parseModuleContainer(&units);
                continue;
            }
            if (self.isSubmoduleHeaderAt(self.index)) {
                try self.parseSubmoduleContainer(&units);
                continue;
            }
            if (self.lineStartsWithKeyword(self.index, "SUBMODULE")) {
                const line = self.lines[self.index];
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "Syntax error in SUBMODULE statement",
                    line.text,
                );
                self.index += 1;
                continue;
            }
            if (self.isContainsAt(self.index)) {
                self.orphan_contains_section = true;
                self.index += 1;
                continue;
            }

            const unit_start_index = self.index;
            const unit = try self.parseProgramUnit();
            self.orphan_contains_section = false;
            try self.validateContainedProcedureNameAgainstHostDummies(unit);
            try self.validateContainedProcedureNameAgainstHostGenerics(unit);
            if (unit.is_module_procedure and self.pending_owner_name == null) {
                const header_line = self.lines[unit_start_index];
                self.diag_bag.set(
                    header_line.span.start_line,
                    if (header_line.segments.len > 0) header_line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "found outside of a module",
                    header_line.text,
                );
                for (unit.stmts) |stmt_node| {
                    switch (stmt_node.node) {
                        .assignment => self.diag_bag.set(
                            if (stmt_node.source_line == 0) 1 else stmt_node.source_line,
                            if (stmt_node.source_column == 0) 1 else stmt_node.source_column,
                            catalog.parser.unexpected_token.code,
                            "Unexpected assignment",
                            stmt_node.source_text,
                        ),
                        else => {},
                    }
                }
                if (self.index > 0) {
                    const end_line = self.lines[self.index - 1];
                    self.diag_bag.set(
                        end_line.span.start_line,
                        if (end_line.segments.len > 0) end_line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Expecting END PROGRAM statement",
                        end_line.text,
                    );
                }
            }
            try units.append(unit);
            if (root_control.unitHasContains(unit)) {
                self.pending_owner_name = unit.name;
                self.pending_owner_kind = .procedure;
                self.pending_owner_decls = unit.decls;
                self.pending_owner_decl_sources = unit.decl_sources;
                self.pending_owner_args = unit.args;
            }
        }
        if (self.orphan_contains_section and self.lines.len != 0) {
            const eof_line = self.lines[self.lines.len - 1];
            self.diag_bag.set(
                eof_line.span.start_line,
                if (eof_line.segments.len > 0) eof_line.segments[0].column else 1,
                catalog.parser.unexpected_eof.code,
                "Unexpected end of file",
                eof_line.text,
            );
        }
        return .{ .units = try units.toOwnedSlice() };
    }

    fn validateContainedProcedureNameAgainstHostGenerics(self: *Parser, unit: ProgramUnit) !void {
        if (unit.owner_name == null) return;
        const owner_decls = self.pending_owner_decls orelse return;
        for (owner_decls) |owner_decl| {
            if (owner_decl != .interface_block) continue;
            const interface_block = owner_decl.interface_block;
            const generic_name = interface_block.name orelse continue;
            if (!std.ascii.eqlIgnoreCase(generic_name, unit.name)) continue;
            if (interfaceBlockReferencesProcedure(interface_block, unit.name)) continue;
            self.diag_bag.set(
                if (unit.source.line == 0) 1 else unit.source.line,
                if (unit.source.column == 0) 1 else unit.source.column,
                catalog.semantic.duplicate_declaration.code,
                "already defined as a generic",
                unit.source.text,
            );
            if (self.index > 0) {
                const end_line = self.lines[self.index - 1];
                self.diag_bag.set(
                    end_line.span.start_line,
                    if (end_line.segments.len > 0) end_line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "Expecting END PROGRAM statement",
                    end_line.text,
                );
            }
            return error.UnexpectedToken;
        }
    }

    fn interfaceBlockReferencesProcedure(interface_block: ast.InterfaceBlock, name: []const u8) bool {
        for (interface_block.procedures) |procedure_name| {
            if (std.ascii.eqlIgnoreCase(procedure_name, name)) return true;
        }
        for (interface_block.specific_procedures) |procedure_name| {
            if (std.ascii.eqlIgnoreCase(procedure_name, name)) return true;
        }
        for (interface_block.module_procedures) |procedure_name| {
            if (std.ascii.eqlIgnoreCase(procedure_name, name)) return true;
        }
        for (interface_block.procedure_headers) |proc_header| {
            if (std.ascii.eqlIgnoreCase(proc_header.name, name)) return true;
        }
        return false;
    }

    fn validateContainedProcedureNameAgainstHostDummies(self: *Parser, unit: ProgramUnit) !void {
        if (unit.owner_name == null) return;
        const owner_args = self.pending_owner_args orelse return;
        for (owner_args) |arg_name| {
            if (!std.ascii.eqlIgnoreCase(arg_name, unit.name)) continue;
            self.diag_bag.set(
                if (unit.source.line == 0) 1 else unit.source.line,
                if (unit.source.column == 0) 1 else unit.source.column,
                catalog.semantic.duplicate_declaration.code,
                "contained procedure name conflicts with DUMMY argument",
                unit.source.text,
            );
            return error.UnexpectedToken;
        }
    }

    pub fn parseModuleContainer(self: *Parser, units: *std.array_list.Managed(ProgramUnit)) !void {
        return root_units.parseModuleContainer(self, units);
    }

    pub fn parseSubmoduleContainer(self: *Parser, units: *std.array_list.Managed(ProgramUnit)) !void {
        return root_units.parseSubmoduleContainer(self, units);
    }

    pub fn parseProgramUnit(self: *Parser) !ProgramUnit {
        return root_units.parseProgramUnit(self);
    }

    pub fn parseProgramUnitBody(
        self: *Parser,
        header: ProgramUnitHeader,
        skip_duplicate_header: bool,
        header_line: logical_line.LogicalLine,
        expr_mark: usize,
    ) !ProgramUnit {
        return root_units.parseProgramUnitBody(self, header, skip_duplicate_header, header_line, expr_mark);
    }

    pub fn importUsedModulePreludes(self: *Parser, unit: ProgramUnit) !ProgramUnit {
        return root_units.importUsedModulePreludes(self, unit);
    }

    pub fn syntheticProgramHeader(self: *Parser) !ProgramUnitHeader {
        const name = try std.fmt.allocPrint(self.arena, "__COL6FORGE_PROGRAM{d}", .{self.implicit_program_counter});
        self.implicit_program_counter += 1;
        return .{
            .kind = .program,
            .name = name,
            .is_module_procedure = false,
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
    }

    pub fn moduleHeaderName(self: *Parser, line_index: usize) ![]const u8 {
        return root_units.moduleHeaderName(self, line_index);
    }

    pub fn parseDerivedTypeDef(self: *Parser) !Decl {
        if (self.index >= self.lines.len) return error.UnexpectedEOF;
        const header_line = self.lines[self.index];
        const header_tokens = try self.tokensForIndex(self.index);
        var lp = LineParser.init(header_line, header_tokens);
        const header = root_header.parseDerivedTypeHeader(self.arena, &lp) catch |err| switch (err) {
            error.MissingDerivedTypeDoubleColon => {
                self.noteDerivedTypeHeaderRecovery(header_line, "Expected :: in TYPE definition");
                return err;
            },
            error.DuplicateAbstractAttribute => {
                self.noteDerivedTypeHeaderRecovery(header_line, "Duplicate ABSTRACT attribute");
                return err;
            },
            else => return err,
        };
        if (!header.parameter_list_closed) {
            self.diag_bag.set(
                header_line.span.start_line,
                if (header_line.segments.len > 0) header_line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expected parameter list",
                header_line.text,
            );
        }
        self.index += 1;
        var components = std.array_list.Managed(ast.TypeDecl).init(self.arena);
        var component_sources = std.array_list.Managed(DeclSource).init(self.arena);
        var procedure_components = std.array_list.Managed(ast.ProcedureDecl).init(self.arena);
        var procedure_component_sources = std.array_list.Managed(DeclSource).init(self.arena);
        var bindings = std.array_list.Managed(ast.TypeBoundProcedureBinding).init(self.arena);
        var final_subroutines = std.array_list.Managed([]const u8).init(self.arena);
        var in_contains = false;
        var sequence = false;
        var component_default_private = false;
        var saw_binding_stmt = false;
        var malformed_component_decl = false;

        while (self.index < self.lines.len) {
            const line = self.lines[self.index];
            root_diagnostics.noteFallbackForLine(self.diag_bag, line);
            const tokens = self.tokensForIndex(self.index) catch |err| {
                if (in_contains) {
                    const trimmed = std.mem.trim(u8, line.text, " \t");
                    if (std.mem.startsWith(u8, trimmed, "PROCEDURE")) {
                        self.diag_bag.set(
                            line.span.start_line,
                            if (line.segments.len > 0) line.segments[0].column else 1,
                            catalog.semantic.duplicate_declaration.code,
                            "Expected binding name",
                            line.text,
                        );
                        self.index += 1;
                        continue;
                    }
                }
                root_diagnostics.setLexerOrLineDiagnostic(self.diag_bag, self.lex_diag_bag, line, err);
                self.index += 1;
                continue;
            };
            if (try self.rejectStatementLabelWithoutStatement(self.index)) {
                return error.UnexpectedToken;
            }
            if (root_predicates.isSubmoduleHeaderTokens(line, tokens)) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "SUBMODULE declaration at this position is not allowed in a derived type definition",
                    line.text,
                );
                self.index += 1;
                continue;
            }
            if (self.in_submodule_spec_part) {
                noteInvalidSubmoduleVisibility(self.diag_bag, line, tokens);
            }
            if (root_predicates.isDerivedTypeEndTokens(line, tokens)) {
                if (malformed_component_decl) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Derived type component character length needs to be a constant specification",
                        line.text,
                    );
                }
                self.index += 1;
                const owned_components = try components.toOwnedSlice();
                const owned_component_sources = try component_sources.toOwnedSlice();
                return .{ .derived_type_def = .{
                    .name = header.name,
                    .source = .{
                        .line = header_line.span.start_line,
                        .column = if (header_line.segments.len > 0) header_line.segments[0].column else 1,
                        .text = header_line.text,
                    },
                    .end_source = root_diagnostics.sourceFromLine(line),
                    .parameters = try buildDerivedTypeParameters(
                        self.arena,
                        header.parameter_names,
                        owned_components,
                        owned_component_sources,
                    ),
                    .parameter_list_present = header.parameter_list_present,
                    .parent_name = header.parent_name,
                    .private = header.private,
                    .public = header.public,
                    .abstract = header.abstract,
                    .sequence = sequence,
                    .bind_c = header.bind_c,
                    .components = owned_components,
                    .component_sources = owned_component_sources,
                    .procedure_components = try procedure_components.toOwnedSlice(),
                    .procedure_component_sources = try procedure_component_sources.toOwnedSlice(),
                    .bindings = try bindings.toOwnedSlice(),
                    .final_subroutines = try final_subroutines.toOwnedSlice(),
                } };
            }
            var body_lp = LineParser.init(line, tokens);
            if (body_lp.consumeKeyword("CONTAINS")) {
                if (in_contains) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Already inside a CONTAINS block",
                        line.text,
                    );
                }
                in_contains = true;
                self.index += 1;
                continue;
            }
            if (!in_contains and body_lp.consumeKeyword("SEQUENCE") and body_lp.peek() == null) {
                sequence = true;
                self.index += 1;
                continue;
            }
            if (!in_contains and body_lp.consumeKeyword("DATA")) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "Unexpected DATA statement in derived type definition",
                    line.text,
                );
                self.index += 1;
                continue;
            }
            if (!in_contains and body_lp.consumeKeyword("PRIVATE") and body_lp.peek() == null) {
                component_default_private = true;
                self.index += 1;
                continue;
            }
            if (!in_contains and decl.isDeclarationStart(body_lp)) {
                var component_decl = decl.parseDecl(&body_lp, self.arena) catch |err| {
                    root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, body_lp, err);
                    self.index += 1;
                    continue;
                };
                while (body_lp.peekIs(.l_bracket) or body_lp.peekIs(.l_paren)) {
                    const open_kind: lexer.TokenKind = body_lp.peek().?.kind;
                    const close_kind: lexer.TokenKind = if (open_kind == .l_bracket) .r_bracket else .r_paren;
                    _ = body_lp.next();
                    var group_depth: usize = 1;
                    while (group_depth > 0 and body_lp.peek() != null) {
                        const group_tok = body_lp.next();
                        if (group_tok.kind == open_kind) group_depth += 1;
                        if (group_tok.kind == close_kind) group_depth -= 1;
                    }
                }
                if (!in_contains and body_lp.peek() != null) {
                    malformed_component_decl = true;
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "error in data declaration",
                        line.text,
                    );
                    self.index += 1;
                    continue;
                }
                if (component_decl == .type_decl) {
                    if (component_default_private and !component_decl.type_decl.public) component_decl.type_decl.private = true;
                    try components.append(component_decl.type_decl);
                    try component_sources.append(root_diagnostics.sourceFromLine(line));
                } else if (component_decl == .procedure) {
                    if (component_default_private and !component_decl.procedure.public) component_decl.procedure.private = true;
                    try procedure_components.append(component_decl.procedure);
                    try procedure_component_sources.append(root_diagnostics.sourceFromLine(line));
                }
            } else if (in_contains and decl.isDeclarationStart(body_lp) and !body_lp.isKeywordSplit("PROCEDURE")) {
                self.diag_bag.set(
                    line.span.start_line,
                    if (line.segments.len > 0) line.segments[0].column else 1,
                    catalog.parser.unexpected_token.code,
                    "Component declarations must precede CONTAINS",
                    line.text,
                );
            } else if (in_contains and body_lp.consumeKeyword("PRIVATE") and body_lp.peek() == null) {
                if (saw_binding_stmt) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.semantic.duplicate_declaration.code,
                        "must precede",
                        line.text,
                    );
                }
            } else if (in_contains and body_lp.isKeywordSplit("GENERIC")) {
                const type_bound_bindings = root_header.parseTypeBoundGenericBindings(self.arena, &body_lp) catch |err| {
                    root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, body_lp, err);
                    return err;
                };
                for (type_bound_bindings) |binding| {
                    var stored = binding;
                    stored.source = root_diagnostics.sourceFromLine(line);
                    noteTypeBoundBindingSyntaxError(self.diag_bag, line, stored);
                    try bindings.append(stored);
                }
                saw_binding_stmt = true;
            } else if (in_contains and body_lp.isKeywordSplit("FINAL")) {
                const final_names = root_header.parseTypeBoundFinalBindings(self.arena, &body_lp) catch |err| {
                    root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, body_lp, err);
                    return err;
                };
                for (final_names) |name| {
                    try final_subroutines.append(name);
                }
            } else if (in_contains and body_lp.isKeywordSplit("PROCEDURE")) {
                const type_bound_bindings = root_header.parseTypeBoundProcedureBindings(self.arena, &body_lp) catch |err| {
                    root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, body_lp, err);
                    return err;
                };
                for (type_bound_bindings) |binding| {
                    var stored = binding;
                    stored.source = root_diagnostics.sourceFromLine(line);
                    noteTypeBoundBindingSyntaxError(self.diag_bag, line, stored);
                    try bindings.append(stored);
                }
                saw_binding_stmt = true;
            }
            self.index += 1;
        }
        return error.UnexpectedEOF;
    }

    fn noteDerivedTypeHeaderRecovery(self: *Parser, header_line: logical_line.LogicalLine, message: []const u8) void {
        self.diag_bag.set(
            header_line.span.start_line,
            if (header_line.segments.len > 0) header_line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            message,
            header_line.text,
        );
        var scan_index = self.index + 1;
        while (scan_index < self.lines.len) : (scan_index += 1) {
            const scan_line = self.lines[scan_index];
            const scan_tokens = self.tokensForIndex(scan_index) catch continue;
            if (!root_predicates.isDerivedTypeEndTokens(scan_line, scan_tokens)) continue;
            self.diag_bag.set(
                scan_line.span.start_line,
                if (scan_line.segments.len > 0) scan_line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expecting END MODULE statement",
                scan_line.text,
            );
            return;
        }
    }

    fn rejectStatementLabelWithoutStatement(self: *Parser, line_index: usize) !bool {
        const line = self.lines[line_index];
        const label_only_comment = lineTextIsLabelOnlyComment(line.text);
        if (line.label == null and !label_only_comment) return false;
        const tokens = try self.tokensForIndex(line_index);
        if (tokens.len != 0 and !label_only_comment) return false;
        self.diag_bag.set(
            line.span.start_line,
            if (line.segments.len > 0) line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "Statement label without statement",
            line.text,
        );
        return true;
    }

    fn lineTextIsLabelOnlyComment(text: []const u8) bool {
        var idx: usize = 0;
        while (idx < text.len and (text[idx] == ' ' or text[idx] == '\t')) : (idx += 1) {}
        const digits_start = idx;
        while (idx < text.len and std.ascii.isDigit(text[idx])) : (idx += 1) {}
        if (idx == digits_start or idx - digits_start > 5) return false;
        while (idx < text.len and (text[idx] == ' ' or text[idx] == '\t')) : (idx += 1) {}
        return idx >= text.len or text[idx] == '!';
    }

    pub fn parseInterfaceBlock(self: *Parser) anyerror!Decl {
        return root_units.parseInterfaceBlock(self);
    }
};

fn buildDerivedTypeParameters(
    arena: std.mem.Allocator,
    names: []const []const u8,
    components: []const ast.TypeDecl,
    component_sources: []const ast.DeclSource,
) ![]const ast.DerivedTypeParameter {
    const parameters = try arena.alloc(ast.DerivedTypeParameter, names.len);
    for (names, 0..) |name, parameter_idx| {
        parameters[parameter_idx] = .{ .name = name };
        outer: for (components, 0..) |component, component_idx| {
            for (component.items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
                parameters[parameter_idx] = .{
                    .name = name,
                    .attribute = if (component.kind_parameter != component.len_parameter)
                        if (component.kind_parameter) .kind else .len
                    else
                        null,
                    .type_kind = component.type_kind,
                    .dims = item.dims,
                    .default_value = item.init,
                    .source = if (component_idx < component_sources.len) component_sources[component_idx] else .{},
                };
                break :outer;
            }
        }
    }
    return parameters;
}

fn noteTypeBoundBindingSyntaxError(
    diag_bag: *parse_diag.Bag,
    line: logical_line.LogicalLine,
    binding: ast.TypeBoundProcedureBinding,
) void {
    const message = binding.syntax_error_message orelse return;
    diag_bag.set(
        line.span.start_line,
        if (line.segments.len > 0) line.segments[0].column else 1,
        catalog.parser.unexpected_token.code,
        message,
        line.text,
    );
}

fn noteInvalidSubmoduleVisibility(
    diag_bag: *parse_diag.Bag,
    line: logical_line.LogicalLine,
    tokens: []lexer.Token,
) void {
    var lp = LineParser.init(line, tokens);
    if (lp.consumeKeyword("PRIVATE") and lp.peek() == null) {
        diag_bag.set(
            line.span.start_line,
            if (line.segments.len > 0) line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "PRIVATE statement",
            line.text,
        );
        return;
    }
    lp = LineParser.init(line, tokens);
    if (lp.consumeKeyword("PUBLIC") and lp.peek() == null) {
        diag_bag.set(
            line.span.start_line,
            if (line.segments.len > 0) line.segments[0].column else 1,
            catalog.parser.unexpected_token.code,
            "PUBLIC statement",
            line.text,
        );
        return;
    }

    var scan = LineParser.init(line, tokens);
    _ = scan.next();
    while (scan.peek()) |tok| {
        _ = scan.next();
        if (tok.kind != .identifier) continue;
        const text = scan.tokenText(tok);
        if (std.ascii.eqlIgnoreCase(text, "PRIVATE")) {
            diag_bag.set(line.span.start_line, tok.column, catalog.parser.unexpected_token.code, "PRIVATE attribute", line.text);
            return;
        }
        if (std.ascii.eqlIgnoreCase(text, "PUBLIC")) {
            diag_bag.set(line.span.start_line, tok.column, catalog.parser.unexpected_token.code, "PUBLIC attribute", line.text);
            return;
        }
    }
}

fn hasContainedProcedureNamed(program: Program, name: []const u8) bool {
    for (program.units) |unit| {
        if (unit.owner_name == null) continue;
        if (!std.ascii.eqlIgnoreCase(unit.name, name)) continue;
        return true;
    }
    return false;
}

fn validateModuleNameProcedureUses(program: Program, diag_bag: *parse_diag.Bag) void {
    for (program.units) |module_unit| {
        if (module_unit.kind != .module) continue;
        var mismatch_lines: [64]usize = undefined;
        var mismatch_count: usize = 0;
        for (program.units) |unit| {
            if (unit.kind == .module) continue;
            for (unit.stmts) |stmt| {
                if (stmt.node != .call) continue;
                const call = stmt.node.call;
                if (!std.ascii.eqlIgnoreCase(call.name, module_unit.name)) continue;
                if (hasContainedProcedureNamed(program, call.name)) continue;
                const line = if (call.source.line != 0) call.source.line else stmt.source_line;
                if (line == 0) continue;
                var duplicate = false;
                for (mismatch_lines[0..mismatch_count]) |seen| {
                    if (seen == line) duplicate = true;
                }
                if (duplicate) continue;
                if (mismatch_count >= mismatch_lines.len) break;
                mismatch_lines[mismatch_count] = line;
                mismatch_count += 1;
            }
        }
        if (mismatch_count == 0) continue;
        if (module_unit.source.line != 0) {
            diag_bag.set(
                module_unit.source.line,
                if (module_unit.source.column == 0) 1 else module_unit.source.column,
                catalog.semantic.duplicate_declaration.code,
                "is already being used as a MODULE",
                module_unit.source.text,
            );
        }
        for (mismatch_lines[0..mismatch_count]) |line| {
            diag_bag.set(line, 1, catalog.semantic.duplicate_declaration.code, "is already being used as a MODULE", "");
        }
    }
}

/// Legacy Cray POINTER(pointer, pointee) declarations are only enabled by
/// -fcray-pointer, matching the gfortran extension gate.
fn validateCrayPointerOption(allocator: std.mem.Allocator, program: Program, diag_bag: *parse_diag.Bag) void {
    for (program.units) |unit| {
        for (unit.decls, 0..) |decl_node, decl_idx| {
            if (decl_node != .type_decl) continue;
            const type_decl = decl_node.type_decl;
            if (type_decl.cray_pointee_names.len == 0) continue;
            const source = if (decl_idx < unit.decl_sources.len) unit.decl_sources[decl_idx] else DeclSource{};
            const line = if (source.line == 0) 1 else source.line;
            const column = if (source.column == 0) 1 else source.column;
            for (type_decl.items) |item| {
                const message = std.fmt.allocPrint(
                    allocator,
                    "Cray pointer '{s}' at (1) requires '-fcray-pointer'",
                    .{item.name},
                ) catch "Cray pointer at (1) requires '-fcray-pointer'";
                diag_bag.set(line, column, catalog.parser.cray_pointer_disabled.code, message, source.text);
            }
        }
    }
}

fn orphanContainsMisplacedMessage(self: *Parser, line_index: usize) !?[]const u8 {
    const line = self.lines[line_index];
    const tokens = try self.tokensForIndex(line_index);
    var lp = LineParser.init(line, tokens);
    if (lp.isKeywordSplit("USE")) return "Unexpected USE statement in CONTAINS section";
    if (lp.isKeywordSplit("IMPLICIT")) {
        if (std.ascii.indexOfIgnoreCase(line.text, "none") != null) {
            return "Unexpected IMPLICIT NONE statement in CONTAINS section";
        }
        return "Unexpected IMPLICIT statement in CONTAINS section";
    }
    if (lp.isKeywordSplit("MODULE") or root_predicates.isModuleHeaderTokens(line, tokens)) {
        var scan = lp;
        _ = scan.consumeKeyword("MODULE");
        if (scan.isKeywordSplit("PROCEDURE") or scan.isKeywordSplit("SUBROUTINE") or scan.isKeywordSplit("FUNCTION")) return null;
        return "Unexpected MODULE statement in CONTAINS section";
    }
    return null;
}
