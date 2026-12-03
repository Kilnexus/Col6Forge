const std = @import("std");
const ast = @import("../ast/nodes.zig");

pub const Target = struct {
    module_name: []const u8,
    remote_name: []const u8,
};

pub const TargetIterator = struct {
    use_imports: []const ast.UseStmt,
    local_name: []const u8,
    index: usize = 0,

    pub fn next(self: *TargetIterator) ?Target {
        while (self.index < self.use_imports.len) {
            const use_stmt = self.use_imports[self.index];
            self.index += 1;
            const remote_name = remoteNameForLocal(use_stmt, self.local_name) orelse continue;
            return .{ .module_name = use_stmt.module_name, .remote_name = remote_name };
        }
        return null;
    }
};

pub fn targetIterator(use_imports: []const ast.UseStmt, local_name: []const u8) TargetIterator {
    return .{ .use_imports = use_imports, .local_name = local_name };
}

pub fn remoteNameForLocal(use_stmt: ast.UseStmt, local_name: []const u8) ?[]const u8 {
    for (use_stmt.only_items) |item| {
        if (item.generic_spec) continue;
        if (std.ascii.eqlIgnoreCase(item.local_name, local_name)) return item.remote_name;
    }
    if (use_stmt.has_only) return null;
    for (use_stmt.only_items) |item| {
        if (item.generic_spec) continue;
        if (!std.ascii.eqlIgnoreCase(item.local_name, item.remote_name) and
            std.ascii.eqlIgnoreCase(item.remote_name, local_name)) return null;
    }
    return local_name;
}

test "remoteNameForLocal respects ONLY and renames" {
    const use_stmt: ast.UseStmt = .{
        .module_name = "m",
        .has_only = true,
        .only_items = &.{.{ .local_name = "local", .remote_name = "remote" }},
    };
    try std.testing.expectEqualStrings("remote", remoteNameForLocal(use_stmt, "LOCAL").?);
    try std.testing.expect(remoteNameForLocal(use_stmt, "remote") == null);
}
