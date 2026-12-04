const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const static_shapes = @import("../../static_shapes.zig");
const actual_keywords = @import("../../actual_keywords.zig");

pub fn checkExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) !void {
    if (!std.ascii.eqlIgnoreCase(name, "reshape")) return;
    // ORDER may be passed positionally (fourth) or by keyword; when PAD is
    // omitted the keyword argument arrives as the third element.
    const order_arg: ?*ast.Expr = if (args.len >= 4)
        args[3]
    else if (args.len == 3 and actual_keywords.exprHasOwnKeyword(self, args[2], "order"))
        args[2]
    else
        null;
    if (order_arg) |order| try checkOrder(self, args[1], order);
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
    if (resolve_expr.exprRank(self, order) != 1) {
        return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, "The rank of ORDER at (1) and SHAPE at (2) are different");
    }
    const order_values = static_shapes.staticIntVector(self, order);
    if (order_values) |values| {
        if (values.len != @as(usize, @intCast(@max(rank, 0)))) {
            return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, "The size of ORDER at (1) and the size of SHAPE at (2) are different");
        }
        var seen: u64 = 0;
        for (values) |dim| {
            if (dim < 1 or dim > rank) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Element with a value of {d} in ORDER at (1) must be in the range (1, ..., {d}) for the RESHAPE intrinsic near (2)",
                    .{ dim, rank },
                ) catch "ORDER contains an out-of-range dimension";
                return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, message);
            }
            const bit = @as(u64, 1) << @intCast(dim - 1);
            if (seen & bit != 0) {
                return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, "ORDER at (1) is not a permutation of the size of SHAPE at (2)");
            }
            seen |= bit;
        }
        return;
    }

    const order_count = static_shapes.staticElementCountForExpr(self, order) orelse return;
    if (order_count != rank) {
        return expr_diagnostics.emitExprKindDiagnostic(self, order, .invalid_argument, "The size of ORDER at (1) and the size of SHAPE at (2) are different");
    }
    if (order.* != .array_constructor) return;

    var seen: u64 = 0;
    for (order.array_constructor.items) |item| {
        const dim = static_shapes.staticIntValue(self, item) orelse return;
        if (dim < 1 or dim > rank) {
            return expr_diagnostics.emitExprKindDiagnostic(self, item, .invalid_argument, "ORDER at (1) is not a permutation of the size of SHAPE at (2)");
        }
        const bit = @as(u64, 1) << @intCast(dim - 1);
        if (seen & bit != 0) {
            return expr_diagnostics.emitExprKindDiagnostic(self, item, .invalid_argument, "ORDER at (1) is not a permutation of the size of SHAPE at (2)");
        }
        seen |= bit;
    }
}
