const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const decl_scan = @import("decl_scan.zig");
const decl_name_queries = @import("decl_name_queries.zig");

pub fn rejectUntypedFunctionResultImplicitNone(ctx: *context.Context) !void {
    if (ctx.unit.kind != .function) return;
    if (!decl_scan.implicitNoneActive(ctx)) return;
    const result_name = ctx.unit.result_name orelse ctx.unit.name;
    const idx = symbols_mod.findSymbolIndex(ctx, result_name) orelse return;
    const sym = ctx.symbols.items[idx];
    if (sym.type_explicit or sym.is_intrinsic) return;
    const source = ctx.unit.source;
    const message = std.fmt.allocPrint(
        ctx.arena,
        "Symbol '{s}' at (1) has no IMPLICIT type",
        .{result_name},
    ) catch "has no IMPLICIT type";
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

pub fn rejectDummyDerivedTypeConflict(ctx: *context.Context) !void {
    if (ctx.unit.kind != .subroutine and ctx.unit.kind != .function) return;
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .derived_type_def) continue;
        if (decl_idx < ctx.unit.prelude_decl_count) continue;
        if (decl_idx < ctx.unit.decl_sources.len and ctx.unit.decl_sources[decl_idx].owner_name != null) continue;
        const type_name = decl.derived_type_def.name;
        var is_dummy = false;
        for (ctx.unit.args) |arg_name| {
            if (std.ascii.eqlIgnoreCase(arg_name, type_name)) is_dummy = true;
        }
        if (!is_dummy) continue;
        const source = ctx.unit.source;
        const message = std.fmt.allocPrint(
            ctx.arena,
            "Dummy argument '{s}' at (1) cannot be a derived type",
            .{type_name},
        ) catch "Dummy argument cannot be a derived type";
        ctx.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        const decl_source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
        ctx.setDiagnostic(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.unexpected_type_decl.code,
            "Symbol cannot be a derived type and a dummy argument",
            decl_source.text,
        );
        const end_message = switch (ctx.unit.kind) {
            .subroutine => "Expecting END SUBROUTINE statement",
            .function => "Expecting END FUNCTION statement",
            else => "Expecting END statement",
        };
        const end_source = ctx.unit.end_source;
        ctx.setDiagnostic(
            if (end_source.line == 0) 1 else end_source.line,
            if (end_source.column == 0) 1 else end_source.column,
            catalog.parser.unexpected_token.code,
            end_message,
            end_source.text,
        );
        return error.UnexpectedTypeDecl;
    }
}

pub fn rejectUndeclaredDummyWithImplicitNone(ctx: *context.Context) !void {
    if (ctx.unit.kind != .subroutine and ctx.unit.kind != .function) return;
    if (!decl_scan.implicitNoneActive(ctx)) return;
    for (ctx.unit.args) |arg_name| {
        const idx = symbols_mod.findSymbolIndex(ctx, arg_name) orelse continue;
        const sym = ctx.symbols.items[idx];
        if (sym.type_explicit or sym.storage != .dummy) continue;
        if (sym.is_external or sym.is_pointer) continue;
        if (sym.kind == .function or sym.kind == .subroutine) continue;
        if (dummyIsProcedureArgument(ctx, arg_name)) continue;
        if (decl_scan.declaresNameLaterInCurrentUnit(ctx, arg_name)) continue;
        const source = ctx.unit.source;
        const message = std.fmt.allocPrint(
            ctx.arena,
            "Dummy argument '{s}' at (1) has no IMPLICIT type",
            .{arg_name},
        ) catch "has no IMPLICIT type";
        ctx.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        return error.UnexpectedTypeDecl;
    }
}

pub fn rejectPureDummyWithoutIntent(ctx: *context.Context) !void {
    if (!ctx.unit.pure) return;
    if (ctx.unit.kind != .function and ctx.unit.kind != .subroutine) return;
    if (ctx.unit.is_module_procedure) return;
    for (ctx.unit.args) |arg_name| {
        if (dummyHasIntentOrValueDeclaration(ctx, arg_name)) continue;
        if (dummyIsProcedureArgument(ctx, arg_name)) continue;
        if (decl_name_queries.declaratorIsPointer(ctx.unit, arg_name, .type_decl)) continue;
        const source = ctx.unit.source;
        const message = std.fmt.allocPrint(
            ctx.arena,
            "Dummy argument '{s}' at (1) of a PURE procedure must be INTENT(IN), INTENT(OUT) or INTENT(INOUT)",
            .{arg_name},
        ) catch "must be INTENT";
        ctx.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        return error.UnexpectedTypeDecl;
    }
}

fn dummyHasIntentOrValueDeclaration(ctx: *context.Context, name: []const u8) bool {
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
                    if (type_decl.intent != null or type_decl.value_attr) return true;
                }
            },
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
fn dummyIsProcedureArgument(ctx: *context.Context, name: []const u8) bool {
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .procedure => |procedure_decl| {
                for (procedure_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .interface_block => |interface_block| {
                for (interface_block.procedure_headers) |header| {
                    if (std.ascii.eqlIgnoreCase(header.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}
