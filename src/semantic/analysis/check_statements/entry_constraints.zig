const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const leaf_helpers = @import("leaf_helpers.zig");
const diagnostics = @import("diagnostics.zig");

pub fn validate(self: *context.Context, entry: ast.EntryStmt) !void {
    if (self.unit.kind != .function and self.unit.kind != .subroutine) {
        return error.InvalidEntryStatement;
    }
    if (self.unit.elemental) {
        return diagnostics.emitCurrentStmtConstraint(self, "ENTRY is prohibited in an elemental procedure");
    }
    var seen = std.StringHashMap(void).init(self.arena);
    for (entry.args) |arg_name| {
        const key = try leaf_helpers.lowerDup(self.arena, arg_name);
        if (seen.contains(key)) return error.InvalidEntryStatement;
        try seen.put(key, {});
    }
}
