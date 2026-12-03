const std = @import("std");
const input = @import("../../../../input.zig");

pub fn find(unit: input.ProgramUnit, name: []const u8) ?*input.Expr {
    for (unit.decls) |decl| switch (decl) {
        .type_decl => |type_decl| for (type_decl.items) |item| {
            if (std.ascii.eqlIgnoreCase(item.name, name)) return item.init;
        },
        .parameter => |parameter_decl| for (parameter_decl.assigns) |assign| {
            if (std.ascii.eqlIgnoreCase(assign.name, name)) return assign.value;
        },
        else => {},
    };
    return null;
}
