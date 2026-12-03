const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const parse_diag = @import("../diagnostic.zig");

pub fn noteConflicts(module_uses: []const ast.UseStmt, diag_bag: *parse_diag.Bag) void {
    for (module_uses, 0..) |current, current_index| {
        if (current.module_nature == .unspecified) continue;
        for (module_uses[0..current_index]) |previous| {
            if (!std.ascii.eqlIgnoreCase(previous.module_name, current.module_name) or
                previous.module_nature == .unspecified or
                previous.module_nature == current.module_nature) continue;
            const message = switch (previous.module_nature) {
                .intrinsic => "USE statement conflicts with intrinsic module of the same name",
                .non_intrinsic => "USE statement conflicts with non-intrinsic module of the same name",
                .unspecified => unreachable,
            };
            diag_bag.set(
                if (current.source.line == 0) 1 else current.source.line,
                if (current.source.column == 0) 1 else current.source.column,
                catalog.parser.generic.code,
                message,
                current.source.text,
            );
            break;
        }
    }
}
