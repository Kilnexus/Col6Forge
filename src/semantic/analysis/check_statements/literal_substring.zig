const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_const = @import("../resolve_const.zig");
const literal_utils = @import("../../evaluator/literals.zig");

const internal_literal_substring_name = "__col6forge_substring";

pub fn isLiteralSubstringCall(name: []const u8) bool {
    return std.mem.eql(u8, name, internal_literal_substring_name);
}

pub fn checkBounds(self: *context.Context, args: []*ast.Expr) anyerror!void {
    if (args.len < 3) return;
    try checkIntegerBound(self, args[1]);
    try checkIntegerBound(self, args[2]);
    try checkConstantBounds(self, args);
}

fn checkConstantBounds(self: *context.Context, args: []*ast.Expr) anyerror!void {
    const base_len = literalBaseLen(args[0]) orelse return;
    const base_len_i64: i64 = @intCast(base_len);
    const lower = constantInteger(self, args[1]) orelse 1;
    const upper = constantInteger(self, args[2]) orelse base_len_i64;
    // A substring whose upper bound is one less than its lower bound is empty
    // and valid regardless of the numeric range.
    if (upper == lower - 1) return;
    if (lower < 1) {
        return emitBoundDiagnostic(self, args[1], "Substring start index at (1) is outside the valid range");
    }
    if (upper > base_len_i64) {
        return emitBoundDiagnostic(self, args[2], "Substring end index at (1) exceeds the character length");
    }
}

fn literalBaseLen(expr_node: *ast.Expr) ?usize {
    return switch (expr_node.*) {
        .literal => |lit| switch (lit.kind) {
            .string, .hollerith => literal_utils.literalByteLen(lit),
            else => null,
        },
        else => null,
    };
}

fn constantInteger(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    const value = resolve_const.evalConst(self, expr_node) catch return null;
    return switch (value orelse return null) {
        .integer => |int_value| int_value,
        else => null,
    };
}

fn emitBoundDiagnostic(self: *context.Context, expr_node: *ast.Expr, message: []const u8) anyerror!void {
    const source = self.sourceForExpr(expr_node) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.invalid_subscript_type.code,
        message,
        source.text,
    );
    return error.InvalidSubscript;
}

fn checkIntegerBound(self: *context.Context, expr_node: *ast.Expr) anyerror!void {
    const spec = try resolve_expr.exprTypeSpec(self, expr_node);
    if (spec.lowered_kind == .integer) return;

    const source = self.sourceForExpr(expr_node) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.invalid_subscript_type.code,
        "must be of type INTEGER",
        source.text,
    );
    return error.InvalidSubscript;
}
