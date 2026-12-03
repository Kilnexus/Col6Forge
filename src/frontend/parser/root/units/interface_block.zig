const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const catalog = @import("../../../../common/error_catalog.zig");
const context = @import("../../token_stream.zig");
const stmt = @import("../../stmt/mod.zig");
const root_header = @import("../header.zig");
const root_interface = @import("../interface.zig");
const root_diagnostics = @import("../diagnostics.zig");
const bind_recovery = @import("bind_recovery.zig");
const submodule_validation = @import("submodule_validation.zig");

const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const LineParser = context.LineParser;
const lineHasModuleProcedurePrefix = submodule_validation.lineHasModuleProcedurePrefix;
const noteInvalidModuleProcedureInterfaceBodyLines = submodule_validation.noteInvalidModuleProcedureInterfaceBodyLines;
const noteInvalidModuleProcedureInterfaceBodyDecls = submodule_validation.noteInvalidModuleProcedureInterfaceBodyDecls;

pub fn parseInterfaceBlock(self: anytype) anyerror!Decl {
    if (self.index >= self.lines.len) return error.UnexpectedEOF;
    const header_line = self.lines[self.index];
    const header_tokens = try self.tokensForIndex(self.index);
    var lp = LineParser.init(header_line, header_tokens);
    const is_abstract = lp.consumeKeyword("ABSTRACT");
    if (!lp.consumeKeyword("INTERFACE")) return error.UnexpectedToken;
    var invalid_named_abstract = false;
    if (is_abstract) {
        var lookahead = lp;
        if (stmt.action_stmt.consumeDoubleColon(&lookahead)) {
            invalid_named_abstract = true;
            _ = lookahead.readName(self.arena);
            lp = lookahead;
        }
    }
    const interface_name = if (invalid_named_abstract) null else try root_interface.parseInterfaceGenericName(self.arena, &lp);
    self.index += 1;
    var module_procedures = std.array_list.Managed([]const u8).init(self.arena);
    var module_procedure_sources = std.array_list.Managed(DeclSource).init(self.arena);
    var specific_procedures = std.array_list.Managed([]const u8).init(self.arena);
    var specific_procedure_sources = std.array_list.Managed(DeclSource).init(self.arena);
    var procedures = std.array_list.Managed([]const u8).init(self.arena);
    var procedure_sources = std.array_list.Managed(DeclSource).init(self.arena);
    var procedure_headers = std.array_list.Managed(ast.InterfaceProcedure).init(self.arena);
    var deferred_error: ?anyerror = null;

    while (self.index < self.lines.len) {
        const line = self.lines[self.index];
        root_diagnostics.noteFallbackForLine(self.diag_bag, line);
        const tokens = try self.tokensForIndex(self.index);
        switch (try root_interface.classifyInterfaceEnd(self.arena, line, tokens, interface_name)) {
            .valid => {
                if (invalid_named_abstract) {
                    self.diag_bag.set(
                        header_line.span.start_line,
                        1,
                        catalog.parser.unexpected_token.code,
                        "Syntax error in ABSTRACT INTERFACE statement",
                        header_line.text,
                    );
                    self.diag_bag.set(
                        line.span.start_line,
                        1,
                        catalog.parser.unexpected_token.code,
                        "Expecting END MODULE statement",
                        line.text,
                    );
                }
                self.index += 1;
                if (deferred_error) |err| return err;
                return .{ .interface_block = .{
                    .abstract = is_abstract,
                    .name = interface_name,
                    .module_procedures = try module_procedures.toOwnedSlice(),
                    .module_procedure_sources = try module_procedure_sources.toOwnedSlice(),
                    .specific_procedures = try specific_procedures.toOwnedSlice(),
                    .specific_procedure_sources = try specific_procedure_sources.toOwnedSlice(),
                    .procedures = try procedures.toOwnedSlice(),
                    .procedure_sources = try procedure_sources.toOwnedSlice(),
                    .procedure_headers = try procedure_headers.toOwnedSlice(),
                } };
            },
            .invalid_end_interface => {
                root_interface.noteInvalidInterfaceEnd(self.diag_bag, line, interface_name);
                self.index += 1;
                continue;
            },
            .other_end_stmt => {
                root_interface.noteMissingInterfaceEnd(self.diag_bag, line);
                self.index += 1;
                continue;
            },
            .none => {},
        }
        var body_lp = LineParser.init(line, tokens);
        if (body_lp.consumeKeyword("MODULE") and body_lp.consumeKeyword("PROCEDURE")) {
            _ = stmt.action_stmt.consumeDoubleColon(&body_lp);
            while (true) {
                const procedure_name = body_lp.readName(self.arena) orelse return error.MissingName;
                try module_procedures.append(procedure_name);
                try module_procedure_sources.append(.{
                    .line = line.span.start_line,
                    .column = 1,
                    .text = line.text,
                });
                if (!body_lp.consume(.comma)) break;
            }
        } else if (body_lp.consumeKeyword("PROCEDURE")) {
            _ = stmt.action_stmt.consumeDoubleColon(&body_lp);
            while (true) {
                const procedure_name = body_lp.readName(self.arena) orelse return error.MissingName;
                try specific_procedures.append(procedure_name);
                try specific_procedure_sources.append(.{
                    .line = line.span.start_line,
                    .column = 1,
                    .text = line.text,
                });
                if (!body_lp.consume(.comma)) break;
            }
        } else if (root_interface.consumeUnexpectedInterfaceStart(self.diag_bag, line, &body_lp)) {} else if (root_interface.consumeUnexpectedAttributeDeclaration(self.diag_bag, line, &body_lp)) {
            deferred_error = error.UnexpectedToken;
        } else {
            var block_data_counter: usize = 0;
            const line_has_module_prefix = lineHasModuleProcedurePrefix(line, tokens);
            const header = root_header.parseProgramUnitHeader(self.arena, &body_lp, &block_data_counter) catch |err| blk: {
                if (err == error.UnexpectedToken and bind_recovery.isBindCProcedureHeaderMissingParens(line, tokens)) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Missing required parentheses",
                        line.text,
                    );
                    deferred_error = error.UnexpectedToken;
                }
                break :blk null;
            };
            if (header != null) {
                if (bind_recovery.isBindCProcedureHeaderMissingParens(line, tokens)) {
                    self.diag_bag.set(
                        line.span.start_line,
                        if (line.segments.len > 0) line.segments[0].column else 1,
                        catalog.parser.unexpected_token.code,
                        "Missing required parentheses",
                        line.text,
                    );
                    deferred_error = error.UnexpectedToken;
                    self.index += 1;
                    continue;
                }
                const body_start_index = self.index + 1;
                const expr_mark = self.expr_capture.mark();
                self.index += 1;
                const proc_unit = try self.parseProgramUnitBody(header.?, true, line, expr_mark);
                const proc_source = root_diagnostics.sourceFromLine(line);
                const end_line = self.lines[self.index - 1];
                noteInvalidModuleProcedureInterfaceBodyLines(self, line_has_module_prefix, body_start_index, self.index - 1);
                noteInvalidModuleProcedureInterfaceBodyDecls(self.diag_bag, proc_unit);
                rejectInvalidInterfaceBodyStatements(self.diag_bag, proc_unit.stmts);
                try procedures.append(proc_unit.name);
                try procedure_sources.append(proc_source);
                var proc_header = root_interface.interfaceProcedureFromUnit(proc_unit, proc_source, .{
                    .line = end_line.span.start_line,
                    .column = 1,
                    .text = end_line.text,
                });
                proc_header.module_prefix = line_has_module_prefix;
                rejectDuplicateInterfaceProcedure(self.diag_bag, procedure_headers.items, proc_header, end_line);
                try procedure_headers.append(proc_header);
                continue;
            }
        }
        self.index += 1;
    }
    root_interface.noteUnexpectedInterfaceEof(self.diag_bag, self.lines[self.lines.len - 1]);
    return error.UnexpectedEOF;
}

fn rejectInvalidInterfaceBodyStatements(diag_bag: anytype, stmts: []const ast.Stmt) void {
    for (stmts) |body_stmt| {
        const message: []const u8 = switch (body_stmt.node) {
            .assignment => |assign| if (assign.target.* == .call_or_subscript)
                "Statement function cannot appear within an interface block"
            else
                continue,
            .data, .format, .entry => "Statement cannot appear within an interface block",
            else => continue,
        };
        diag_bag.set(
            if (body_stmt.source_line == 0) 1 else body_stmt.source_line,
            if (body_stmt.source_column == 0) 1 else body_stmt.source_column,
            catalog.parser.unexpected_token.code,
            message,
            body_stmt.source_text,
        );
    }
}

fn rejectDuplicateInterfaceProcedure(
    diag_bag: anytype,
    prior_headers: []const ast.InterfaceProcedure,
    header: ast.InterfaceProcedure,
    end_line: @import("../../../logical_line.zig").LogicalLine,
) void {
    for (prior_headers) |prior| {
        if (!std.ascii.eqlIgnoreCase(prior.name, header.name)) continue;
        if (prior.module_prefix == header.module_prefix and !prior.bind_c and !header.bind_c) return;
        if (header.kind == .subroutine) {
            diag_bag.set(
                if (header.source.line == 0) 1 else header.source.line,
                if (header.source.column == 0) 1 else header.source.column,
                catalog.parser.unexpected_token.code,
                "EXTERNAL attribute conflicts with a previous declaration",
                header.source.text,
            );
            diag_bag.set(
                end_line.span.start_line,
                if (end_line.segments.len > 0) end_line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Expecting END INTERFACE statement",
                end_line.text,
            );
        } else {
            diag_bag.set(
                end_line.span.start_line,
                if (end_line.segments.len > 0) end_line.segments[0].column else 1,
                catalog.parser.unexpected_token.code,
                "Duplicate EXTERNAL attribute",
                end_line.text,
            );
        }
        return;
    }
}
