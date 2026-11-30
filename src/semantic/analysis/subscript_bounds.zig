const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const resolve_symbols = @import("resolve_symbols.zig");
const resolve_const = @import("resolve_const.zig");
const resolve_expr = @import("resolve_expr.zig");
const literal_utils = @import("../evaluator/literals.zig");

pub fn validateExpr(self: *context.Context, expr: *ast.Expr) !void {
    switch (expr.*) {
        .call_or_subscript => |call| {
            for (call.args) |arg| try validateExpr(self, arg);
            const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return;
            const sym = self.symbols.items[idx];
            if (sym.dims.len == 0) return;
            try rejectVectorSubscriptOutOfBounds(self, sym, call.args);
        },
        .array_constructor => |ctor| {
            for (ctor.items) |item| try validateExpr(self, item);
        },
        .binary => |bin| {
            try validateExpr(self, bin.left);
            try validateExpr(self, bin.right);
        },
        .unary => |un| try validateExpr(self, un.expr),
        .complex_literal => |lit| {
            try validateExpr(self, lit.real);
            try validateExpr(self, lit.imag);
        },
        .component => |comp| {
            try validateExpr(self, comp.base);
            for (comp.args) |arg| try validateExpr(self, arg);
        },
        .substring => |sub| {
            for (sub.args) |arg| try validateExpr(self, arg);
            if (sub.start) |start| try validateExpr(self, start);
            if (sub.end) |end| try validateExpr(self, end);
        },
        .implied_do => |implied| {
            try validateExpr(self, implied.start);
            try validateExpr(self, implied.end);
            if (implied.step) |step| try validateExpr(self, step);
            for (implied.items) |item| try validateExpr(self, item);
        },
        .dim_range => |range| {
            if (range.lower) |lower| try validateExpr(self, lower);
            try validateExpr(self, range.upper);
            if (range.stride) |stride| try validateExpr(self, stride);
        },
        else => {},
    }
}

fn rejectVectorSubscriptOutOfBounds(
    self: *context.Context,
    sym: symbols.Symbol,
    args: []const *ast.Expr,
) !void {
    for (args, 0..) |arg, dim_idx| {
        if (dim_idx >= sym.dims.len) return;
        if (resolve_expr.exprRank(self, arg) == 0) continue;
        const values = try collectConstantIntegerValues(self, arg);
        if (values.len == 0) continue;
        const bounds = constantDimensionBounds(self, sym.dims[dim_idx]) orelse continue;
        for (values) |value| {
            if (value >= bounds.lower and value <= bounds.upper) continue;
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.invalid_subscript_target.code,
                "Array reference out of bounds at (1)",
                source.text,
            );
            return error.InvalidSubscript;
        }
    }
}

fn collectConstantIntegerValues(self: *context.Context, expr: *ast.Expr) ![]const i64 {
    var values = std.array_list.Managed(i64).init(self.arena);
    switch (expr.*) {
        .literal => |lit| {
            if (lit.kind != .integer) return values.items;
            const value = literal_utils.parseInt(lit.text) catch return values.items;
            try values.append(value);
        },
        .array_constructor => |ctor| {
            for (ctor.items) |item| {
                const inner = try collectConstantIntegerValues(self, item);
                try values.appendSlice(inner);
            }
        },
        .identifier => |name| {
            const initializer = resolve_const.arrayInitializer(self, name) orelse return values.items;
            const inner = try collectConstantIntegerValues(self, @constCast(initializer));
            try values.appendSlice(inner);
        },
        .unary => |un| {
            if (un.op == .minus) {
                if (un.expr.* == .literal and un.expr.literal.kind == .integer) {
                    const value = literal_utils.parseInt(un.expr.literal.text) catch return values.items;
                    try values.append(-value);
                }
            }
        },
        else => {},
    }
    return values.items;
}

fn constantDimensionBounds(self: *context.Context, dim: *ast.Expr) ?struct { lower: i64, upper: i64 } {
    switch (dim.*) {
        .dim_range => |range| {
            const lower_value = if (range.lower) |lower_expr| blk: {
                const lower = (resolve_const.evalConst(self, lower_expr) catch null) orelse return null;
                break :blk switch (lower) {
                    .integer => |v| v,
                    else => return null,
                };
            } else 1;
            const upper = (resolve_const.evalConst(self, range.upper) catch null) orelse return null;
            const upper_value = switch (upper) {
                .integer => |v| v,
                else => return null,
            };
            return .{ .lower = lower_value, .upper = upper_value };
        },
        else => {
            const upper = (resolve_const.evalConst(self, dim) catch null) orelse return null;
            const upper_value = switch (upper) {
                .integer => |v| v,
                else => return null,
            };
            return .{ .lower = 1, .upper = upper_value };
        },
    }
}
