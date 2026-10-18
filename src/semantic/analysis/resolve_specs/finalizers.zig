const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const helpers = @import("helpers.zig");

pub fn validate(self: *context.Context, derived: ast.DerivedTypeDef) ?anyerror {
    for (derived.final_subroutines) |name| {
        const qualified = std.fmt.allocPrint(self.arena, "{s}::{s}", .{ self.unit.name, name }) catch return error.OutOfMemory;
        const sig = symbols_mod.lookupKnownProcedureSig(self, qualified) orelse
            symbols_mod.lookupKnownProcedureSig(self, name) orelse continue;
        if (sig.kind != .subroutine or sig.args.len != 1 or sig.alt_return_count != 0) {
            helpers.setAttributeConflictDiagnostic(
                self,
                if (sig.kind == .subroutine)
                    "Argument of FINAL procedure must have exactly one argument"
                else
                    "FINAL procedure is not a SUBROUTINE",
            );
            return error.DuplicateDeclaration;
        }
        const arg = sig.args[0];
        if (arg.type_spec.lowered_kind == .derived and
            !arg.type_spec.polymorphic and
            arg.type_spec.derived_type_name != null and
            std.ascii.eqlIgnoreCase(arg.type_spec.derived_type_name.?, derived.name)) continue;
        const message = std.fmt.allocPrint(
            self.arena,
            "Argument of FINAL procedure '{s}' must be of type '{s}'",
            .{ name, derived.name },
        ) catch "Argument of FINAL procedure must be of type being finalized";
        helpers.setAttributeConflictDiagnostic(self, message);
        return error.DuplicateDeclaration;
    }
    return null;
}
