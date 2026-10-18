const std = @import("std");
const catalog = @import("../contracts/catalog.zig");
const contract = @import("../contract.zig");

pub fn run(allocator: std.mem.Allocator, io: std.Io, args: []const []const u8) !void {
    try catalog.validate();
    if (args.len != 1) return error.ExplainRequiresOneId;

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    const writer = &out.writer;

    if (catalog.findContract(args[0])) |item| {
        try renderContract(writer, item.*);
    } else if (catalog.findPolicy(args[0])) |ref| {
        try renderContract(writer, ref.contract_spec.*);
        try writer.print("\nPolicy {s}\n- Kind: {s}\n- Title: {s}\n", .{
            ref.policy_spec.id,
            @tagName(ref.policy_spec.policy),
            ref.policy_spec.title,
        });
    } else {
        std.log.err("unknown contract or policy id: {s}", .{args[0]});
        return error.UnknownContractId;
    }
    try writer.flush();
    try std.Io.File.stdout().writeStreamingAll(io, writer.buffered());
}

fn renderContract(writer: *std.Io.Writer, item: contract.Contract) !void {
    try writer.print("{s}: {s}\n", .{ item.id, item.summary });
    try writer.print("- Class: {s}\n", .{contract.classLabel(item.class)});
    try writer.print("- Enforcement: {s}\n", .{contract.enforcementLabel(item.enforcement)});
    switch (item.parent) {
        .none => {},
        .contract => |parent| try writer.print("- Parent: {s}\n", .{parent}),
    }
    try writer.print("- Direct Policies: {d}\n", .{item.policies.len});
    const child_policies = catalog.childPolicyCount(item.id);
    if (child_policies != 0) try writer.print("- Child Enforcement Policies: {d}\n", .{child_policies});
    try writer.print("- Rationale: {s}\n", .{item.rationale});
}
