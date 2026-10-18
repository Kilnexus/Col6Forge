const std = @import("std");
const ast = @import("../ast/nodes.zig");
const hir = @import("../hir/mod.zig");
const context = @import("analysis/context.zig");
const resolve_expr = @import("analysis/resolve_expr.zig");
const symbols = @import("symbol/mod.zig");

pub fn lowerUnit(
    arena: std.mem.Allocator,
    ctx: *context.Context,
    semantic_unit: symbols.SemanticUnit,
) !hir.Unit {
    var expressions = std.array_list.Managed(hir.ExprInfo).init(arena);
    var it = ctx.expr_type_spec_cache.iterator();
    while (it.next()) |entry| {
        const key = entry.key_ptr.*;
        const expr: *ast.Expr = @ptrFromInt(key);
        try expressions.append(.{
            .syntax = expr,
            .type_spec = entry.value_ptr.*,
            .rank = resolve_expr.exprRank(ctx, expr),
            .const_value = ctx.const_eval_cache.get(key) orelse null,
            .source = ctx.sourceForExpr(expr) orelse .{},
            .resolution = ctx.ref_kind_index.get(key) orelse .unknown,
            .symbol_index = ctx.ref_symbol_index.get(key),
        });
    }

    return .{
        .syntax = ctx.unit,
        .semantic = semantic_unit,
        .expressions = try expressions.toOwnedSlice(),
    };
}

pub fn lowerNamedProcedures(
    arena: std.mem.Allocator,
    procedures: *const std.StringHashMap(context.Context.ProcedureSig),
) ![]hir.NamedProcedure {
    var named = std.array_list.Managed(hir.NamedProcedure).init(arena);
    var it = procedures.iterator();
    while (it.next()) |entry| {
        try named.append(.{
            .name = entry.key_ptr.*,
            .signature = entry.value_ptr.*,
        });
    }
    return named.toOwnedSlice();
}
