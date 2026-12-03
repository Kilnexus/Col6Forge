const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const procedure_constraints = @import("../../procedure_constraints.zig");
const diagnostics = @import("../../procedure_call_diagnostics.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");

pub fn checkActual(
    self: *context.Context,
    callee_name: ?[]const u8,
    formal: context.Context.ProcedureSig.ArgSig,
    actual_expr: *ast.Expr,
) anyerror!void {
    if (!formal.pointer) return;
    if ((formal.intent == .out or formal.intent == .inout) and actualIsIntentInPointerDummy(self, actual_expr)) {
        return diagnostics.emitProcedureActualCallDiagnostic(
            self,
            callee_name,
            formal.name,
            actual_expr,
            error.InvalidArgumentCount,
            "INTENT(IN) in pointer association context (actual argument to INTENT = OUT/INOUT dummy)",
        );
    }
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

fn actualIsIntentInPointerDummy(self: *context.Context, expr: *ast.Expr) bool {
    const name = switch (expr.*) {
        .identifier => |identifier| identifier,
        else => return false,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    if (!sym.is_pointer or sym.storage != .dummy) return false;
    for (self.unit.decls) |decl| {
        switch (decl) {
            .intent => |intent_decl| {
                if (intent_decl.kind != .in) continue;
                for (intent_decl.names) |declared| {
                    if (std.ascii.eqlIgnoreCase(declared, name)) return true;
                }
            },
            .type_decl => |type_decl| {
                const intent_kind = type_decl.intent orelse continue;
                if (intent_kind != .in) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}
