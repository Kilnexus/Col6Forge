const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const constants = @import("../resolve_const.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const actual_keywords = @import("actual_keywords.zig");
const expr_diagnostics = @import("../expr_diagnostics.zig");

pub fn checkDefaultKindOverflow(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) !void {
    if (args.len == 0) return;
    if (!(std.ascii.eqlIgnoreCase(name, "shape") or std.ascii.eqlIgnoreCase(name, "size"))) return;
    if (!usesDefaultIntegerKind(self, name, args)) return;

    if (std.ascii.eqlIgnoreCase(name, "shape")) {
        const extents = arrayExtents(self, args[0]) orelse return;
        for (extents) |extent| {
            if (overflowsDefaultInteger(extent)) {
                return expr_diagnostics.emitExprKindDiagnostic(self, args[0], .invalid_argument, "SHAPE overflows its kind");
            }
        }
        return;
    }

    const extent = sizeResultExtent(self, args) orelse return;
    if (overflowsDefaultInteger(extent)) {
        return expr_diagnostics.emitExprKindDiagnostic(self, args[0], .invalid_argument, "SIZE overflows its kind");
    }
}

fn usesDefaultIntegerKind(self: *context.Context, name: []const u8, args: []*ast.Expr) bool {
    if (std.ascii.eqlIgnoreCase(name, "shape")) {
        if (args.len < 2) return true;
        return kindExprUsesDefaultKind(self, args[1]);
    }

    for (args[1..]) |arg| {
        if (actual_keywords.exprHasOwnKeyword(self, arg, "kind")) return kindExprUsesDefaultKind(self, arg);
    }
    if (args.len >= 3) return kindExprUsesDefaultKind(self, args[2]);
    return true;
}

fn kindExprUsesDefaultKind(self: *context.Context, expr: *ast.Expr) bool {
    const value = (constants.evalConst(self, expr) catch null) orelse return true;
    if (value != .integer) return true;
    return value.integer <= 4;
}

fn sizeResultExtent(self: *context.Context, args: []*ast.Expr) ?i64 {
    const extents = arrayExtents(self, args[0]) orelse return null;
    if (args.len >= 2 and !actual_keywords.exprHasOwnKeyword(self, args[1], "kind")) {
        const dim_value = (constants.evalConst(self, args[1]) catch null) orelse return null;
        if (dim_value != .integer) return null;
        const dim = std.math.cast(usize, dim_value.integer) orelse return null;
        if (dim == 0 or dim > extents.len) return null;
        return extents[dim - 1];
    }
    var total: i64 = 1;
    for (extents) |extent| {
        total = std.math.mul(i64, total, extent) catch return null;
    }
    return total;
}

fn arrayExtents(self: *context.Context, expr: *ast.Expr) ?[]const i64 {
    const name = switch (expr.*) {
        .identifier => |ident| ident,
        else => return null,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return null;
    const dims = self.symbols.items[idx].dims;
    if (dims.len == 0) return null;
    const out = self.arena.alloc(i64, dims.len) catch return null;
    for (dims, 0..) |dim, i| {
        out[i] = dimExtent(self, dim) orelse return null;
    }
    return out;
}

fn dimExtent(self: *context.Context, dim: *ast.Expr) ?i64 {
    return switch (dim.*) {
        .dim_range => |range| blk: {
            if (range.assumed_shape) break :blk null;
            const lower = if (range.lower) |lower_expr| constInteger(self, lower_expr) orelse break :blk null else 1;
            const upper = constInteger(self, range.upper) orelse break :blk null;
            const span = upper - lower + 1;
            break :blk if (span < 0) 0 else span;
        },
        else => constInteger(self, dim),
    };
}

fn constInteger(self: *context.Context, expr: *ast.Expr) ?i64 {
    const value = (constants.evalConst(self, expr) catch null) orelse return null;
    return switch (value) {
        .integer => |int| int,
        else => null,
    };
}

fn overflowsDefaultInteger(value: i64) bool {
    return value < std.math.minInt(i32) or value > std.math.maxInt(i32);
}
