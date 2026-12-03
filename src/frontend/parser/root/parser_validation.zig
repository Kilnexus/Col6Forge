// Parser validation and warning helpers that inspect finished program units:
// derived-type parameter binding, type-bound binding syntax, submodule
// visibility, module/name procedure use, and the Cray pointer gate. Extracted
// from parser.zig to keep that file inside the architecture line budget; the
// function bodies are unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const logical_line = @import("../../logical_line.zig");
const lexer = @import("../../lexer.zig");
const context = @import("../token_stream.zig");
const parse_diag = @import("../diagnostic.zig");

const Program = ast.Program;
const DeclSource = ast.DeclSource;
const LineParser = context.LineParser;

pub fn buildDerivedTypeParameters(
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

pub fn noteTypeBoundBindingSyntaxError(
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

pub fn noteInvalidSubmoduleVisibility(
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

pub fn validateModuleNameProcedureUses(program: Program, diag_bag: *parse_diag.Bag) void {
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
pub fn validateCrayPointerOption(allocator: std.mem.Allocator, program: Program, diag_bag: *parse_diag.Bag) void {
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
