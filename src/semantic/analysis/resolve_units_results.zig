const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");

pub fn validateAssumedCharacterLengths(ctx: *context.Context) !void {
    for (ctx.symbols.items) |sym| {
        if (!sym.isCharacter()) continue;
        if (sym.effectiveCharLenKind() != .assumed) continue;
        if (sym.storage == .dummy) continue;
        if (sym.kind == .parameter) continue;
        if (sym.kind == .function) {
            if (invalidAssumedCharacterResultOwner(ctx)) |owner_role| {
                if (findTypeDeclSource(ctx, sym.name)) |decl_source| {
                    ctx.setCurrentDeclSource(decl_source);
                    ctx.setDiagnosticDetailed(
                        if (decl_source.line == 0) 1 else decl_source.line,
                        if (decl_source.column == 0) 1 else decl_source.column,
                        catalog.semantic.invalid_char_len.code,
                        try std.fmt.allocPrint(ctx.arena, "{s} result must not be assumed length", .{owner_role}),
                        decl_source.text,
                        &.{.{ .text = "Only external CHARACTER function results may use assumed length in this form." }},
                        &.{.{ .text = "Declare a constant CHARACTER length for the contained procedure result, or move the function out as an external procedure." }},
                    );
                }
                return error.InvalidCharLen;
            }
            continue;
        }
        if (findTypeDeclSource(ctx, sym.name)) |decl_source| {
            ctx.setCurrentDeclSource(decl_source);
            ctx.setDiagnosticDetailed(
                if (decl_source.line == 0) 1 else decl_source.line,
                if (decl_source.column == 0) 1 else decl_source.column,
                catalog.semantic.invalid_char_len.code,
                "assumed character length is only valid for dummy arguments or function results",
                decl_source.text,
                &.{.{ .text = "An assumed CHARACTER length declaration outside a dummy argument or function result is not semantically valid." }},
                &.{.{ .text = "Use a constant CHARACTER length, or make the entity a dummy argument, POINTER, ALLOCATABLE, or function result." }},
            );
        } else {
            ctx.setCurrentDeclSource(findTypeDeclSource(ctx, sym.name));
        }
        return error.InvalidCharLen;
    }
}

pub fn validateFunctionResultDeclConstraints(ctx: *context.Context) !void {
    if (ctx.unit.kind != .function) return;
    const result_name = ctx.unit.result_name orelse ctx.unit.name;

    var decl_idx: usize = 0;
    while (decl_idx < ctx.unit.decls.len) : (decl_idx += 1) {
        const decl = ctx.unit.decls[decl_idx];
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                    const decl_source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
                    if (ctx.unit.elemental and (type_decl.allocatable or type_decl.pointer)) {
                        ctx.setDiagnosticDetailed(
                            if (decl_source.line == 0) 1 else decl_source.line,
                            if (decl_source.column == 0) 1 else decl_source.column,
                            catalog.semantic.duplicate_declaration.code,
                            "elemental function result shall not have an ALLOCATABLE or POINTER attribute",
                            decl_source.text,
                            &.{.{ .text = "F2018 C15100: an elemental function result must be a scalar, non-allocatable, non-pointer entity." }},
                            &.{.{ .text = "Remove ALLOCATABLE or POINTER from the elemental function result declaration." }},
                        );
                        return error.DuplicateDeclaration;
                    }
                    if (hasDeferredShapeResult(item.dims) and !type_decl.allocatable and !type_decl.pointer) {
                        ctx.setDiagnosticDetailed(
                            if (decl_source.line == 0) 1 else decl_source.line,
                            if (decl_source.column == 0) 1 else decl_source.column,
                            catalog.semantic.duplicate_declaration.code,
                            "cannot have a deferred shape",
                            decl_source.text,
                            &.{.{ .text = "A function result may not have deferred shape unless it is POINTER or ALLOCATABLE." }},
                            &.{.{ .text = "Make the result explicit-shape or mark it POINTER/ALLOCATABLE." }},
                        );
                        return error.DuplicateDeclaration;
                    }
                    if (!type_decl.polymorphic) continue;
                    const derived_name = type_decl.derived_type_name orelse continue;
                    const derived_info = symbols_mod.lookupDerivedType(ctx, derived_name) orelse continue;
                    if (!derived_info.sequence and !derived_info.bind_c) continue;
                    ctx.setDiagnosticDetailed(
                        if (decl_source.line == 0) 1 else decl_source.line,
                        if (decl_source.column == 0) 1 else decl_source.column,
                        catalog.semantic.unexpected_type_decl.code,
                        "is not extensible",
                        decl_source.text,
                        &.{.{ .text = "A polymorphic CLASS result must name an extensible derived type." }},
                        &.{.{ .text = "Remove SEQUENCE/BIND(C), or make the result nonpolymorphic." }},
                    );
                    return error.UnexpectedTypeDecl;
                }
            },
            .dimension => |dimension_decl| {
                for (dimension_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                    if (!hasDeferredShapeResult(item.dims) or dimension_decl.allocatable or dimension_decl.pointer) continue;
                    const decl_source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
                    ctx.setDiagnosticDetailed(
                        if (decl_source.line == 0) 1 else decl_source.line,
                        if (decl_source.column == 0) 1 else decl_source.column,
                        catalog.semantic.duplicate_declaration.code,
                        "cannot have a deferred shape",
                        decl_source.text,
                        &.{.{ .text = "A function result may not have deferred shape unless it is POINTER or ALLOCATABLE." }},
                        &.{.{ .text = "Make the result explicit-shape or mark it POINTER/ALLOCATABLE." }},
                    );
                    return error.DuplicateDeclaration;
                }
            },
            else => {},
        }
    }
}

fn hasDeferredShapeResult(dims: []*ast.Expr) bool {
    if (dims.len == 0) return false;
    for (dims) |dim| {
        switch (dim.*) {
            .dim_range => |range| {
                if (range.assumed_shape and range.lower == null) continue;
                return false;
            },
            else => return false,
        }
    }
    return true;
}

fn invalidAssumedCharacterResultOwner(ctx: *context.Context) ?[]const u8 {
    const owner_kind = ctx.unit.owner_kind orelse return null;
    return switch (owner_kind) {
        .module => "module procedure",
        .procedure => "internal function",
    };
}

fn findTypeDeclSource(ctx: *context.Context, target_name: []const u8) ?ast.DeclSource {
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .type_decl) continue;
        const type_decl = decl.type_decl;
        for (type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, target_name)) continue;
            if (decl_idx < ctx.unit.decl_sources.len) return ctx.unit.decl_sources[decl_idx];
            return null;
        }
    }
    return null;
}
