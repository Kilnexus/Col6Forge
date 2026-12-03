const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const leaf_helpers = @import("../../leaf_helpers.zig");

pub fn checkExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) !void {
    if (!std.ascii.eqlIgnoreCase(name, "same_type_as") and
        !std.ascii.eqlIgnoreCase(name, "extends_type_of")) return;
    if (!leaf_helpers.callNameIsIntrinsic(self, name)) return;

    for (args) |arg| {
        const spec = try resolve_expr.exprTypeSpec(self, arg);
        if (spec.lowered_kind != .derived) {
            const message = try std.fmt.allocPrint(
                self.arena,
                "Argument to {s} cannot be of type {s}",
                .{ name, @tagName(spec.lowered_kind) },
            );
            return expr_diagnostics.emitExprKindDiagnostic(self, arg, .invalid_argument, message);
        }
        const derived_name = spec.derived_type_name orelse continue;
        const derived = resolve_symbols.lookupDerivedType(self, derived_name) orelse continue;
        if (derived.sequence or derived.bind_c) {
            return expr_diagnostics.emitExprKindDiagnostic(self, arg, .invalid_argument, "argument must be of an extensible type");
        }
    }
}
