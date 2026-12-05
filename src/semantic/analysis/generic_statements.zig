const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");

/// Validate the F2018 GENERIC statement: the generic name may not repeat one of
/// its specific procedures, may not clash with the name of the enclosing program
/// unit, and may not denote an entity that already has a type.
pub fn validateGenericStatements(ctx: *context.Context) !void {
    var first_error: ?anyerror = null;
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .interface_block) continue;
        const interface_block = decl.interface_block;
        if (interface_block.procedure_headers.len != 0) continue;
        if (interface_block.module_procedures.len != 0) continue;
        if (interface_block.specific_procedures.len == 0) continue;
        const generic_name = interface_block.name orelse continue;
        const source: ast.DeclSource = if (decl_idx < ctx.unit.decl_sources.len)
            ctx.unit.decl_sources[decl_idx]
        else
            .{};

        for (interface_block.specific_procedures) |specific_name| {
            if (!std.ascii.eqlIgnoreCase(specific_name, generic_name)) continue;
            const message = std.fmt.allocPrint(
                ctx.arena,
                "GENERIC name '{s}' at (1) conflicts with that of a specific procedure in its own generic list",
                .{generic_name},
            ) catch "conflicts with that of a specific procedure";
            emit(ctx, source, message);
            if (first_error == null) first_error = error.DuplicateDeclaration;
            break;
        }

        if (unitNameConflicts(ctx.unit, generic_name)) {
            const unit_kind = unitKindName(ctx.unit.kind);
            const message = std.fmt.allocPrint(
                ctx.arena,
                "Generic name '{s}' at (1) clashes with the name of an entity: the enclosing {s} '{s}'",
                .{ generic_name, unit_kind, ctx.unit.name },
            ) catch "clashes with the name of an entity";
            emit(ctx, source, message);
            emit(ctx, ctx.unit.source, message);
            if (first_error == null) first_error = error.DuplicateDeclaration;
        }

        if (symbols_mod.findSymbolIndex(ctx, generic_name)) |symbol_idx| {
            const symbol = ctx.symbols.items[symbol_idx];
            if ((symbol.kind == .variable or symbol.kind == .parameter) and
                (symbol.type_explicit or declarationSourceFor(ctx, generic_name) != null))
            {
                const message = std.fmt.allocPrint(
                    ctx.arena,
                    "Symbol '{s}' at (1) has a type, which conflicts with its use as a generic name",
                    .{generic_name},
                ) catch "has a type";
                emit(ctx, source, message);
                if (declarationSourceFor(ctx, generic_name)) |decl_source| {
                    emit(ctx, decl_source, message);
                }
                if (first_error == null) first_error = error.DuplicateDeclaration;
            }
        }
    }
    if (first_error) |err| {
        if (!ctx.usesExplicitDiagnosticBag()) return err;
        return err;
    }
}

fn unitNameConflicts(unit: ast.ProgramUnit, name: []const u8) bool {
    if (!std.ascii.eqlIgnoreCase(unit.name, name)) return false;
    return unit.kind == .module or unit.kind == .program or unit.kind == .subroutine or unit.kind == .function;
}

fn unitKindName(kind: ast.ProgramUnitKind) []const u8 {
    return switch (kind) {
        .module => "MODULE",
        .program => "PROGRAM",
        .subroutine => "SUBROUTINE",
        .function => "FUNCTION",
        .block_data => "BLOCK DATA",
    };
}

fn declarationSourceFor(ctx: *context.Context, name: []const u8) ?ast.DeclSource {
    for (ctx.unit.decls, 0..) |decl, idx| {
        const declares = switch (decl) {
            .type_decl => |type_decl| blk: {
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) break :blk true;
                }
                break :blk false;
            },
            else => false,
        };
        if (!declares) continue;
        if (idx < ctx.unit.decl_sources.len) return ctx.unit.decl_sources[idx];
        return .{};
    }
    return null;
}

fn emit(ctx: *context.Context, source: ast.DeclSource, message: []const u8) void {
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
    );
}
