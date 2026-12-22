const std = @import("std");
const ast = @import("../../../../input.zig");
const context = @import("../../../codegen/context/mod.zig");

const Context = context.Context;

fn staticInt(expr: *ast.Expr) ?i64 {
    if (expr.* != .literal or expr.literal.kind != .integer) return null;
    return std.fmt.parseInt(i64, expr.literal.text, 10) catch null;
}

fn staticExtent(dim: *ast.Expr) ?i64 {
    return switch (dim.*) {
        .dim_range => |range| blk: {
            if (range.stride != null) break :blk null;
            const upper = staticInt(range.upper) orelse break :blk null;
            const lower = if (range.lower) |lower_expr| staticInt(lower_expr) orelse break :blk null else 1;
            if (upper < lower) break :blk 0;
            break :blk upper - lower + 1;
        },
        else => staticInt(dim),
    };
}

fn staticLower(dim: *ast.Expr) ?i64 {
    return switch (dim.*) {
        .dim_range => |range| if (range.lower) |lower_expr| staticInt(lower_expr) else 1,
        else => 1,
    };
}

/// Expand a scalar component of a one-dimensional derived-type array. Keeping
/// this beside the other I/O expansion helpers prevents the main expansion
/// module from growing past its structural line budget.
pub fn flattenComponentArrayValues(
    ctx: *Context,
    allocator: std.mem.Allocator,
    comp: ast.ComponentExpr,
) !?[]*ast.Expr {
    if (comp.has_parens or comp.args.len != 0) return null;
    if (comp.base.* != .identifier) return null;
    const base_name = comp.base.identifier;
    const sym_opt = ctx.findSymbol(base_name);
    if (sym_opt == null) return null;
    const sym = sym_opt.?;
    if (sym.loweredKind() != .derived or sym.dims.len != 1) return null;
    const extent_opt = staticExtent(sym.dims[0]);
    if (extent_opt == null) return null;
    const extent = extent_opt.?;
    const lower_opt = staticLower(sym.dims[0]);
    if (lower_opt == null) return null;
    const lower = lower_opt.?;
    if (extent < 0) return null;
    const items = try allocator.alloc(*ast.Expr, @intCast(extent));
    for (items, 0..) |*item, idx| {
        const index_expr = try allocator.create(ast.Expr);
        index_expr.* = .{ .literal = .{ .kind = .integer, .text = try ctx.intLiteral(lower + @as(i64, @intCast(idx))) } };
        const base_expr = try allocator.create(ast.Expr);
        const args = try allocator.alloc(*ast.Expr, 1);
        args[0] = index_expr;
        base_expr.* = .{ .call_or_subscript = .{ .name = base_name, .args = args } };
        const comp_expr = try allocator.create(ast.Expr);
        comp_expr.* = .{ .component = .{ .base = base_expr, .name = comp.name, .args = &.{}, .has_parens = false } };
        item.* = comp_expr;
    }
    return items;
}

pub fn componentNeedsArrayExpansion(ctx: *Context, comp: ast.ComponentExpr) bool {
    if (comp.has_parens or comp.args.len != 0) return false;
    if (comp.base.* != .identifier) return false;
    const sym = ctx.findSymbol(comp.base.identifier) orelse return false;
    return sym.loweredKind() == .derived and sym.dims.len == 1;
}
