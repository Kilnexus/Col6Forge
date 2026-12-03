const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");

/// Emit a diagnostic positioned at an expression and return the given error.
pub fn emitExprDiagnostic(
    self: *context.Context,
    expr: *ast.Expr,
    code: []const u8,
    message: []const u8,
    err: anyerror,
) anyerror {
    const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        code,
        message,
        source.text,
    );
    return err;
}

pub const ExprDiagnosticKind = enum {
    assignment_mismatch,
    invalid_argument,
};

pub fn emitExprKindDiagnostic(
    self: *context.Context,
    expr: *ast.Expr,
    kind: ExprDiagnosticKind,
    message: []const u8,
) anyerror {
    return switch (kind) {
        .assignment_mismatch => emitExprDiagnostic(self, expr, catalog.semantic.assignment_type_mismatch.code, message, error.AssignmentTypeMismatch),
        .invalid_argument => emitExprDiagnostic(self, expr, catalog.semantic.invalid_argument_count.code, message, error.InvalidArgumentCount),
    };
}
