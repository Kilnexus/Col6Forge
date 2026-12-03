const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const static_shapes = @import("../../static_shapes.zig");

pub fn checkExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) !void {
    if (!std.ascii.eqlIgnoreCase(name, "reshape")) return;
    if (args.len >= 4) try checkOrder(self, args[1], args[3]);
    if (args.len != 2) return;
    const source_count = static_shapes.staticElementCountForExpr(self, args[0]) orelse return;
    const shape = static_shapes.staticIntVector(self, args[1]) orelse return;

    var result_count: i64 = 1;
    for (shape) |extent| {
        if (extent < 0) {
            return expr_diagnostics.emitExprKindDiagnostic(self, args[1], .invalid_argument, "RESHAPE SHAPE has negative element");
        }
        result_count = std.math.mul(i64, result_count, extent) catch return;
    }
    if (source_count < result_count) {
        return expr_diagnostics.emitExprKindDiagnostic(self, args[0], .invalid_argument, "not enough elements in RESHAPE source");
    }
}

fn checkOrder(self: *context.Context, shape: *ast.Expr, order: *ast.Expr) !void {
    const order_spec = try resolve_expr.exprTypeSpec(self, order);
    if (order_spec.lowered_kind != .integer) {
        return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, "RESHAPE ORDER argument must be INTEGER");
    }

    const rank = static_shapes.staticElementCountForExpr(self, shape) orelse return;
    const order_count = static_shapes.staticElementCountForExpr(self, order) orelse return;
    if (order_count != rank) {
        return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, "RESHAPE ORDER has wrong number of elements");
    }
    if (order.* != .array_constructor) return;

    var seen: u64 = 0;
    for (order.array_constructor.items) |item| {
        const dim = static_shapes.staticIntValue(self, item) orelse return;
        if (dim < 1 or dim > rank) {
            return expr_diagnostics.emitExprKindDiagnostic(self, item, .invalid_argument, "RESHAPE ORDER contains an out-of-range dimension");
        }
        const bit = @as(u64, 1) << @intCast(dim - 1);
        if (seen & bit != 0) {
            return expr_diagnostics.emitExprKindDiagnostic(self, item, .invalid_argument, "RESHAPE ORDER is not a valid permutation");
        }
        seen |= bit;
    }
}
