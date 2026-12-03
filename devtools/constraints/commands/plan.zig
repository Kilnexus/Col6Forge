const std = @import("std");
const catalog = @import("../contracts/catalog.zig");
const contract = @import("../contract.zig");
const project = @import("../project.zig");

pub fn run(allocator: std.mem.Allocator, io: std.Io, paths: []const []const u8) !void {
    try catalog.validate();

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    const writer = &out.writer;
    try writer.writeAll("Project contract plan\n\n");

    var selected: usize = 0;
    for (catalog.all) |item| {
        if (!activationMatches(item.activation, paths)) continue;
        selected += 1;
        try writer.print("- {s}: {s} [{s}]\n", .{ item.id, item.summary, contract.enforcementLabel(item.enforcement) });
        try writer.writeAll("  primary: ");
        try renderGates(writer, item.primary_gates);
        try writer.writeAll("\n");
    }
    try writer.print("\nSelected {d} of {d} contracts.\n", .{ selected, catalog.all.len });
    try writer.flush();
    try std.Io.File.stdout().writeStreamingAll(io, writer.buffered());
}

fn activationMatches(activation: contract.Activation, paths: []const []const u8) bool {
    if (paths.len == 0) return true;
    return switch (activation) {
        .always => true,
        .paths => |scopes| blk: {
            for (paths) |raw_path| {
                var buffer: [std.fs.max_path_bytes]u8 = undefined;
                if (raw_path.len > buffer.len) continue;
                @memcpy(buffer[0..raw_path.len], raw_path);
                const path = buffer[0..raw_path.len];
                for (path) |*ch| {
                    if (ch.* == '\\') ch.* = '/';
                }
                const domain = project.classifyDomain(path) orelse continue;
                for (scopes) |scope| {
                    if (scope.matches(path, domain)) break :blk true;
                }
            }
            break :blk false;
        },
    };
}

fn renderGates(writer: *std.Io.Writer, gates: []const contract.Gate) !void {
    for (gates, 0..) |gate, idx| {
        if (idx != 0) try writer.writeAll(", ");
        try writer.writeAll(contract.gateLabel(gate));
    }
}
