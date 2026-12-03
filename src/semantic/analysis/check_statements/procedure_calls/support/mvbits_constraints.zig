const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");
const static_shapes = @import("../../static_shapes.zig");

pub fn checkShapeConformance(self: *context.Context, args: []const ast.CallArg) !void {
    const from = nthOrKeywordActual(args, 0, "from") orelse return;
    const to = nthOrKeywordActual(args, 3, "to") orelse return;

    const from_shape = static_shapes.staticShapeForExpr(self, from) orelse return;
    const to_shape = static_shapes.staticShapeForExpr(self, to) orelse return;
    if (sameShape(from_shape, to_shape)) return;
    return expr_diagnostics.emitExprKindDiagnostic(self, to, .assignment_mismatch, "Different shape");
}

fn nthOrKeywordActual(args: []const ast.CallArg, position: usize, keyword_name: []const u8) ?*ast.Expr {
    for (args) |actual| {
        if (actual != .expr) continue;
        const keyword = actual.expr.keyword orelse continue;
        if (std.ascii.eqlIgnoreCase(keyword, keyword_name)) return actual.expr.value;
    }

    var positional_idx: usize = 0;
    for (args) |actual| {
        if (actual != .expr) continue;
        if (actual.expr.keyword != null) continue;
        if (positional_idx == position) return actual.expr.value;
        positional_idx += 1;
    }
    return null;
}

fn sameShape(lhs: []const i64, rhs: []const i64) bool {
    if (lhs.len != rhs.len) return false;
    for (lhs, rhs) |left, right| {
        if (left != right) return false;
    }
    return true;
}
