const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const procedure_constraints = @import("../../procedure_constraints.zig");
const diagnostics = @import("../../procedure_call_diagnostics.zig");

pub fn checkActual(
    self: *context.Context,
    callee_name: ?[]const u8,
    formal: context.Context.ProcedureSig.ArgSig,
    actual_expr: *ast.Expr,
) anyerror!void {
    if (!formal.pointer) return;
    if (diagnostics.exprIsParenthesizedAtSource(self, actual_expr)) {
        return diagnostics.emitProcedureActualCallDiagnostic(
            self,
            callee_name,
            formal.name,
            actual_expr,
            error.InvalidArgumentCount,
            "must be a pointer or a valid target",
        );
    }
    const valid_actual = expr_attributes.isPointerEntity(self, actual_expr) or
        (formal.intent == .in and expr_attributes.isCAddressableDataTarget(self, actual_expr));
    if (!valid_actual) {
        return diagnostics.emitProcedureActualCallDiagnostic(
            self,
            callee_name,
            formal.name,
            actual_expr,
            error.InvalidArgumentCount,
            "must be a pointer",
        );
    }
    if (!procedure_constraints.pureProcedureUsesImpurePointerTarget(self, actual_expr)) return;
    return diagnostics.emitProcedureActualCallDiagnostic(
        self,
        callee_name,
        formal.name,
        actual_expr,
        error.InvalidArgumentCount,
        if (formal.intent == .out or formal.intent == .inout)
            "cannot appear in a variable definition context"
        else
            "Procedure argument is local to a PURE procedure and has the POINTER attribute",
    );
}
