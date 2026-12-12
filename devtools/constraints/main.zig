const std = @import("std");
const arg_utils = @import("args.zig");
const baseline = @import("commands/baseline.zig");
const budgets = @import("commands/budgets.zig");
const check = @import("commands/check.zig");
const docs = @import("commands/docs.zig");
const duplicates = @import("commands/duplicates.zig");
const explain = @import("commands/explain.zig");
const plan = @import("commands/plan.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const args = try arg_utils.allocArgs(allocator, init.minimal.args);
    defer arg_utils.freeArgs(allocator, args);

    if (args.len <= 1 or std.mem.eql(u8, args[1], "--help") or std.mem.eql(u8, args[1], "-h")) {
        try printHelp(init.io);
        return;
    }

    const command = args[1];
    const tail = args[2..];
    if (std.mem.eql(u8, command, "check")) return check.run(allocator, init.io, tail);
    if (std.mem.eql(u8, command, "docs")) return docs.run(allocator, init.io, tail);
    if (std.mem.eql(u8, command, "plan")) return plan.run(allocator, init.io, tail);
    if (std.mem.eql(u8, command, "explain")) return explain.run(allocator, init.io, tail);
    if (std.mem.eql(u8, command, "duplicates")) return duplicates.run(allocator, init.io, tail);
    if (std.mem.eql(u8, command, "baseline")) return baseline.run(allocator, init.io, tail);
    if (std.mem.eql(u8, command, "budgets")) return budgets.run(allocator, init.io, tail);

    std.log.err("unknown project contract command: {s}", .{command});
    try printHelp(init.io);
    return error.UnknownCommand;
}

fn printHelp(io: std.Io) !void {
    try std.Io.File.stdout().writeStreamingAll(io,
        \\Col6Forge Project Contract Engine
        \\
        \\Usage: constraints <command> [options]
        \\
        \\Commands:
        \\  check                         Run all blocking contracts and docs synchronization
        \\  docs --check|--write          Verify or generate docs/constraints.md
        \\  plan [changed-path ...]       Show contracts and CI gates selected by paths
        \\  explain <contract|policy-id>  Explain one contract or mechanical policy
        \\  duplicates [filters]          Inspect cached lexical/AST function fingerprints
        \\  duplicates --check            Enforce lexical and AST duplicate budgets
        \\  budgets [--policy <id>] [--format text|markdown]
        \\                                Show count ratchets and the files owning them
        \\  baseline --write              Refresh only a reduced duplicate baseline
        \\
    );
}
