const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const context = @import("context.zig");
const statements = @import("resolve_statements.zig");

/// Bind the USE statements of the current unit before declaration resolution.
///
/// A module's specification part is represented by declarations, so its USE
/// statements never reach `unit.stmts`: they only exist in `unit.use_imports`.
/// Binding them here makes intrinsic-module constants such as
/// `use iso_fortran_env, only: wp => real64` real module entities that are
/// exported, visible to contained procedures through host association, and
/// importable from other program units.
pub fn preinstallUseImports(self: *context.Context) !void {
    if (self.use_imports_preinstalled) return;
    for (self.unit.stmts) |stmt| {
        if (stmt.node != .use_stmt) continue;
        try statements.installUseImports(self, stmt.node.use_stmt);
    }
    if (self.unit.kind == .module and !useStatementsInStmts(self.unit)) {
        for (self.unit.use_imports) |use_stmt| {
            try statements.installUseImports(self, use_stmt);
        }
    }
    self.use_imports_preinstalled = true;
}

fn useStatementsInStmts(unit: ast.ProgramUnit) bool {
    for (unit.stmts) |stmt| {
        if (stmt.node == .use_stmt) return true;
    }
    return false;
}
