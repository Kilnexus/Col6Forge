const std = @import("std");

pub fn allocArgs(allocator: std.mem.Allocator, args_src: std.process.Args) ![][]const u8 {
    var it = try std.process.Args.Iterator.initAllocator(args_src, allocator);
    defer it.deinit();

    var args: std.ArrayList([]const u8) = .empty;
    errdefer {
        for (args.items) |arg| allocator.free(arg);
        args.deinit(allocator);
    }

    while (it.next()) |arg| {
        try appendOwnedArg(allocator, &args, arg);
    }

    return args.toOwnedSlice(allocator);
}

pub fn freeArgs(allocator: std.mem.Allocator, args: [][]const u8) void {
    for (args) |arg| allocator.free(arg);
    allocator.free(args);
}

fn appendOwnedArg(
    allocator: std.mem.Allocator,
    args: *std.ArrayList([]const u8),
    arg: []const u8,
) !void {
    const owned = try allocator.dupe(u8, arg);
    errdefer allocator.free(owned);
    try args.append(allocator, owned);
}

test "argument copy is freed when list growth fails" {
    var failing = std.testing.FailingAllocator.init(std.testing.allocator, .{ .fail_index = 1 });
    var args: std.ArrayList([]const u8) = .empty;
    defer {
        for (args.items) |arg| failing.allocator().free(arg);
        args.deinit(failing.allocator());
    }

    try std.testing.expectError(error.OutOfMemory, appendOwnedArg(failing.allocator(), &args, "constraints"));
    try std.testing.expect(failing.has_induced_failure);
    try std.testing.expectEqual(failing.allocated_bytes, failing.freed_bytes);
}
