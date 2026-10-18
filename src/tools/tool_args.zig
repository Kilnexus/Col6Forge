const std = @import("std");
const zig_api = @import("Col6Forge").zig_api;

/// Prints the parse errors shared by runner CLIs whose argument errors are only
/// a missing value, an unknown flag, or an invalid timeout value.
pub fn printMinimalParseArgError(file: zig_api.File, parse_err: anytype) !void {
    var buffer: [512]u8 = undefined;
    var writer = file.writer(&buffer);
    switch (parse_err) {
        .missing_value => |flag| try writer.interface.print("error: missing value for flag {s}\n", .{flag}),
        .unknown_flag => |flag| try writer.interface.print("error: unknown flag: {s}\n", .{flag}),
        .invalid_timeout => |value| try writer.interface.print("error: invalid timeout value: {s}\n", .{value}),
    }
    try writer.interface.flush();
}

pub fn allocArgs(allocator: std.mem.Allocator, args_src: std.process.Args) ![][]const u8 {
    var it = try std.process.Args.Iterator.initAllocator(args_src, allocator);
    defer it.deinit();

    var args: std.ArrayList([]const u8) = .empty;
    errdefer {
        for (args.items) |arg| allocator.free(arg);
        args.deinit(allocator);
    }

    while (it.next()) |arg| {
        try args.append(allocator, try allocator.dupe(u8, arg));
    }

    return args.toOwnedSlice(allocator);
}

pub fn freeArgs(allocator: std.mem.Allocator, args: [][]const u8) void {
    for (args) |arg| allocator.free(arg);
    allocator.free(args);
}
