//! Program unit body parsing: declaration/specification part, statement part,
//! and the recovery diagnostics that keep a malformed unit body parseable.
//!
//! `units.zig` owns unit containers and unit headers; the body of a single
//! program unit lives here so that the container walk and the body walk stay
//! independently readable.

const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const catalog = @import("../../../../common/error_catalog.zig");
const logical_line = @import("../../../logical_line.zig");
const context = @import("../../token_stream.zig");
const decl = @import("../../decl/mod.zig");
const stmt = @import("../../stmt/mod.zig");
const array_info = @import("../../array_info.zig");
const root_header = @import("../header.zig");
const root_prelude = @import("../prelude.zig");
const root_predicates = @import("../predicates.zig");
const root_diagnostics = @import("../diagnostics.zig");
const root_decl_diagnostics = @import("../decl_diagnostics.zig");
const root_control = @import("../control_helpers.zig");
const root_spec_eval = @import("../spec_eval.zig");
const no_arg_check = @import("no_arg_check.zig");
const enum_block = @import("enum_block.zig");
const line_checks = @import("line_checks.zig");
const submodule_validation = @import("submodule_validation.zig");

const ProgramUnit = ast.ProgramUnit;
const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const Stmt = ast.Stmt;
const LineParser = context.LineParser;
const ProgramUnitHeader = root_header.ProgramUnitHeader;
const containsUnclosedTypeSpec = line_checks.containsUnclosedTypeSpec;
const derivedTypeDefinitionName = line_checks.derivedTypeDefinitionName;
const endStatementNamesOtherUnitKind = line_checks.endStatementNamesOtherUnitKind;
const expectedEndStatementMessage = line_checks.expectedEndStatementMessage;
const expectedEndStatementOnly = line_checks.expectedEndStatementOnly;
const failImageLineKind = line_checks.failImageLineKind;
const firstTokenEquals = line_checks.firstTokenEquals;
const hasStrayColonInDeclaratorList = line_checks.hasStrayColonInDeclaratorList;
const invalidIoErrLabelLine = line_checks.invalidIoErrLabelLine;
const invalidIoParenSyntaxMessage = line_checks.invalidIoParenSyntaxMessage;
const invalidIoStatusComponentLine = line_checks.invalidIoStatusComponentLine;
const isCharacterDeclarationLine = line_checks.isCharacterDeclarationLine;
const isEndTypeLine = line_checks.isEndTypeLine;
const lineBeginsWithEndBlock = line_checks.lineBeginsWithEndBlock;
const lineBeginsWithEndKeyword = line_checks.lineBeginsWithEndKeyword;
const lineHasTypeParameterAttribute = line_checks.lineHasTypeParameterAttribute;
const lineLooksLikeStatementFunction = line_checks.lineLooksLikeStatementFunction;
const looksLikeExecutableDerivedTypeDefinition = line_checks.looksLikeExecutableDerivedTypeDefinition;
const looksLikeObsolescentStarLengthDeclaration = line_checks.looksLikeObsolescentStarLengthDeclaration;
const looksLikeTypeDeclaration = line_checks.looksLikeTypeDeclaration;
const mangledDerivedTypeHeader = line_checks.mangledDerivedTypeHeader;
const misplacedUnitKeywordMessage = line_checks.misplacedUnitKeywordMessage;
const parenImbalanceMessage = line_checks.parenImbalanceMessage;
const saveDeclSpecifiesCommonBlock = line_checks.saveDeclSpecifiesCommonBlock;
const secondTokenKind = line_checks.secondTokenKind;
const headerLineStartsModuleProcedure = submodule_validation.headerLineStartsModuleProcedure;
const isEndProcedureTokens = submodule_validation.isEndProcedureTokens;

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
        const diag_count_before = self.diag_bag.count();
        const scope_depth_before = do_ctx.scopeDepth();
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
            // First-error recovery: the parser used to abort the whole unit on
            // the first statement that failed, so only one diagnostic reached
            // the user. Once the failing statement produced a diagnostic, skip
            // the offending line, restore the construct stack and keep going.
            // A program that parses cleanly never takes this path.
            const recoverable = err != error.OutOfMemory and err != error.InternalParserState;
            if (recoverable and self.diag_bag.count() == diag_count_before) {
                root_diagnostics.setParseDiagnosticFromStream(self.diag_bag, line, stmt_lp, err);
            }
            if (recoverable and self.diag_bag.count() > diag_count_before) {
                recovered_stmt_error = true;
                do_ctx.unwindTo(scope_depth_before);
                do_ctx.clearPending();
                if (self.index <= stmt_start_index) self.index = stmt_start_index + 1;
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
