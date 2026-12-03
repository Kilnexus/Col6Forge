const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");

/// A function result may be typed only once. The typing can come from a type
/// prefix on the interface procedure header, a declaration of the function name
/// inside the interface body, a declaration of the RESULT variable, or an
/// ordinary declaration of the function name. Any second specification is an
/// error reported at the later site (gfortran: "already has basic type of").
pub fn validate(ctx: *context.Context) !void {
    var interface_typed = std.StringHashMap(void).init(ctx.arena);
    defer interface_typed.deinit();
    var prelude_interface_typed = std.StringHashMap(void).init(ctx.arena);
    defer prelude_interface_typed.deinit();
    var decl_typed = std.StringHashMap(void).init(ctx.arena);
    defer decl_typed.deinit();
    var first_error: ?anyerror = null;

    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        switch (decl) {
            .interface_block => |interface_block| {
                const imported_here = decl_idx < ctx.unit.prelude_decl_count;
                for (interface_block.procedure_headers) |header| {
                    if (header.kind != .function) continue;
                    const key = lowerKey(ctx, header.name) catch header.name;
                    if (headerHasExplicitType(header)) {
                        if (decl_typed.contains(key)) {
                            emitDuplicate(ctx, header.source, header.name, header.type_spec.?.type_kind);
                            const end_source = if (header.end_source.line != 0)
                                header.end_source
                            else
                                ast.DeclSource{
                                    .line = header.source.line + 1,
                                    .column = 1,
                                    .text = header.source.text,
                                };
                            emitExpectingEndInterface(ctx, end_source);
                            if (first_error == null) first_error = error.DuplicateDeclaration;
                        }
                        if (imported_here) {
                            prelude_interface_typed.put(key, {}) catch {};
                        } else {
                            if (imported_here) {
                                prelude_interface_typed.put(key, {}) catch {};
                            } else {
                                interface_typed.put(key, {}) catch {};
                            }
                        }
                    }
                    for (header.decls, 0..) |header_decl, header_decl_idx| {
                        if (header_decl != .type_decl) continue;
                        const type_decl = header_decl.type_decl;
                        const source: ast.DeclSource = if (header_decl_idx < header.decl_sources.len)
                            header.decl_sources[header_decl_idx]
                        else
                            header.source;
                        for (type_decl.items) |item| {
                            const types_result = header.result_name != null and
                                std.ascii.eqlIgnoreCase(item.name, header.result_name.?);
                            const types_function_name = std.ascii.eqlIgnoreCase(item.name, header.name);
                            if (!types_result and !types_function_name) continue;
                            if (decl_typed.contains(key)) {
                                emitDuplicate(ctx, source, item.name, type_decl.type_kind);
                                if (first_error == null) first_error = error.DuplicateDeclaration;
                            }
                            if (imported_here) {
                                prelude_interface_typed.put(key, {}) catch {};
                            } else {
                                interface_typed.put(key, {}) catch {};
                            }
                        }
                    }
                }
            },
            .type_decl => |type_decl| {
                const source: ast.DeclSource = if (decl_idx < ctx.unit.decl_sources.len)
                    ctx.unit.decl_sources[decl_idx]
                else
                    .{};
                for (type_decl.items) |item| {
                    const key = lowerKey(ctx, item.name) catch item.name;
                    if (declaresEnumerableSubroutine(ctx, item.name)) {
                        emitCannotHaveType(ctx, source, item.name);
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                        continue;
                    }
                    const is_own_result = isOwnFunctionResultDeclaration(ctx, item.name);
                    const typed_elsewhere = if (is_own_result)
                        interface_typed.contains(key)
                    else
                        interface_typed.contains(key) or prelude_interface_typed.contains(key);
                    if (typed_elsewhere) {
                        emitDuplicate(ctx, source, item.name, type_decl.type_kind);
                        if (first_error == null) first_error = error.DuplicateDeclaration;
                    }
                    decl_typed.put(key, {}) catch {};
                }
            },
            else => {},
        }
    }

    if (first_error) |err| {
        if (!ctx.usesExplicitDiagnosticBag()) return err;
        return err;
    }
}

fn isOwnFunctionResultDeclaration(ctx: *context.Context, name: []const u8) bool {
    return ctx.unit.kind == .function and std.ascii.eqlIgnoreCase(ctx.unit.name, name);
}

fn headerHasExplicitType(header: ast.InterfaceProcedure) bool {
    var rest = std.mem.trim(u8, header.source.text, " \t");
    const prefixes = [_][]const u8{
        "module", "pure", "impure", "elemental", "recursive", "non_recursive",
    };
    var changed = true;
    while (changed) {
        changed = false;
        for (prefixes) |prefix| {
            if (startsWithWordIgnoreCase(rest, prefix)) {
                rest = std.mem.trim(u8, rest[prefix.len..], " \t");
                changed = true;
            }
        }
    }
    const type_words = [_][]const u8{
        "integer",   "real", "double", "doubleprecision", "complex", "logical",
        "character", "type", "class",  "byte",
    };
    for (type_words) |word| {
        if (startsWithWordIgnoreCase(rest, word)) return true;
    }
    return false;
}

fn startsWithWordIgnoreCase(text: []const u8, word: []const u8) bool {
    if (text.len < word.len) return false;
    if (!std.ascii.eqlIgnoreCase(text[0..word.len], word)) return false;
    if (text.len == word.len) return true;
    const next = text[word.len];
    return next == ' ' or next == '\t' or next == '(' or next == '*';
}

fn lowerKey(ctx: *context.Context, name: []const u8) ![]const u8 {
    const dup = try ctx.arena.dupe(u8, name);
    for (dup) |*c| c.* = std.ascii.toLower(c.*);
    return dup;
}

fn emitDuplicate(ctx: *context.Context, source: ast.DeclSource, name: []const u8, kind: ast.TypeKind) void {
    const message = std.fmt.allocPrint(
        ctx.arena,
        "Symbol '{s}' at (1) already has basic type of {s}",
        .{ name, @tagName(kind) },
    ) catch "already has basic type of the procedure result";
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
    );
}

fn emitExpectingEndInterface(ctx: *context.Context, source: ast.DeclSource) void {
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.parser.unexpected_token.code,
        "Expecting END INTERFACE statement after invalid function result typing",
        source.text,
    );
}

fn declaresEnumerableSubroutine(ctx: *context.Context, name: []const u8) bool {
    for (ctx.unit.decls) |decl| {
        if (decl != .interface_block) continue;
        for (decl.interface_block.procedure_headers) |header| {
            if (header.kind != .subroutine) continue;
            if (!std.ascii.eqlIgnoreCase(header.name, name)) continue;
            return true;
        }
    }
    return false;
}

fn emitCannotHaveType(ctx: *context.Context, source: ast.DeclSource, name: []const u8) void {
    const message = std.fmt.allocPrint(
        ctx.arena,
        "Symbol '{s}' at (1) cannot have a type; the name is an interface procedure",
        .{name},
    ) catch "cannot have a type";
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
    );
}
