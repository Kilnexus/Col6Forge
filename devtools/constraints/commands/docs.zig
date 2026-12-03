const std = @import("std");
const catalog = @import("../contracts/catalog.zig");
const contract = @import("../contract.zig");

pub const default_path = "docs/constraints.md";

pub fn run(
    allocator: std.mem.Allocator,
    io: std.Io,
    args: []const []const u8,
) !void {
    var write = false;
    var check = false;
    var path: []const u8 = default_path;

    var idx: usize = 0;
    while (idx < args.len) : (idx += 1) {
        const arg = args[idx];
        if (std.mem.eql(u8, arg, "--write")) {
            write = true;
        } else if (std.mem.eql(u8, arg, "--check")) {
            check = true;
        } else if (std.mem.eql(u8, arg, "--path")) {
            idx += 1;
            if (idx >= args.len) return error.MissingPathArgument;
            path = args[idx];
        } else {
            std.log.err("unknown docs argument: {s}", .{arg});
            return error.InvalidArgument;
        }
    }
    if (write == check) return error.SelectExactlyOneDocsMode;

    const rendered = try render(allocator);
    defer allocator.free(rendered);
    if (check) return checkCurrent(allocator, io, path, rendered);

    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = path,
        .data = rendered,
    });
    std.log.info("wrote {s} from {d} project contracts", .{ path, catalog.all.len });
}

pub fn checkDefault(allocator: std.mem.Allocator, io: std.Io) !void {
    const rendered = try render(allocator);
    defer allocator.free(rendered);
    try checkCurrent(allocator, io, default_path, rendered);
}

pub fn render(allocator: std.mem.Allocator) ![]u8 {
    try catalog.validate();

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    const writer = &out.writer;

    try writer.writeAll(
        \\# Compiler Project Contracts
        \\
        \\This document is generated from the single Project Contract registry in `devtools/constraints/contracts/catalog.zig`.
        \\Contract metadata, static policies, behavior gates, CI activation, and documentation are defined together in that registry.
        \\
    );
    try writer.print(
        "The registry currently contains **{d} contracts** and **{d} executable policies**. The checker builds one project snapshot, reads every selected Zig file once, parses every selected Zig file once, and runs typed passes over the resulting facts and import graph.\n\n",
        .{ catalog.all.len, catalog.policyCount() },
    );

    try writer.writeAll("## Public Contracts\n\n");
    for (catalog.all) |item| {
        if (item.visibility != .public) continue;
        try renderContract(writer, item);
    }

    try writer.writeAll("## Internal Enforcement Contracts\n\n");
    try writer.writeAll("Internal contracts bind mechanical policies to their public parent without creating a second registry.\n\n");
    for (catalog.all) |item| {
        if (item.visibility != .internal) continue;
        try renderContract(writer, item);
    }

    try writer.flush();
    return allocator.dupe(u8, writer.buffered());
}

fn renderContract(writer: *std.Io.Writer, item: contract.Contract) !void {
    try writer.print("### {s}: {s}\n\n", .{ item.id, item.summary });
    try writer.print("- Class: {s}\n", .{contract.classLabel(item.class)});
    try writer.print("- Enforcement: {s}\n", .{contract.enforcementLabel(item.enforcement)});
    switch (item.parent) {
        .none => {},
        .contract => |parent| try writer.print("- Parent: {s}\n", .{parent}),
    }
    try writer.writeAll("- Primary Gates: ");
    try renderGates(writer, item.primary_gates);
    try writer.writeAll("\n- Secondary Gates: ");
    try renderGates(writer, item.secondary_gates);
    try writer.writeAll("\n");
    try writer.print("- Direct Static Policies: {d}\n", .{item.policies.len});
    const child_policies = catalog.childPolicyCount(item.id);
    if (child_policies != 0) try writer.print("- Child Enforcement Policies: {d}\n", .{child_policies});
    try writer.print("- Rationale: {s}\n\n", .{item.rationale});

    if (item.policies.len != 0) {
        try writer.writeAll("Policies:\n\n");
        for (item.policies) |policy| {
            try writer.print("- `{s}` (`{s}`): {s}\n", .{ policy.id, @tagName(policy.policy), policy.title });
        }
        try writer.writeAll("\n");
    }
}

fn renderGates(writer: *std.Io.Writer, gates: []const contract.Gate) !void {
    if (gates.len == 0) {
        try writer.writeAll("none");
        return;
    }
    for (gates, 0..) |gate, idx| {
        if (idx != 0) try writer.writeAll(", ");
        try writer.writeAll(contract.gateLabel(gate));
    }
}

fn checkCurrent(
    allocator: std.mem.Allocator,
    io: std.Io,
    path: []const u8,
    rendered: []const u8,
) !void {
    const current = std.Io.Dir.cwd().readFileAlloc(io, path, allocator, .limited(8 * 1024 * 1024)) catch |err| {
        if (err == error.OutOfMemory) return error.OutOfMemory;
        std.log.err("cannot read generated contract documentation {s}: {t}", .{ path, err });
        return error.GeneratedContractDocsMissing;
    };
    defer allocator.free(current);
    if (std.mem.eql(u8, current, rendered)) return;
    std.log.err("{s} is out of date; run `zig build constraints-docs -j1`", .{path});
    return error.GeneratedContractDocsOutOfDate;
}

test "generated docs check propagates allocation failure" {
    var failing = std.testing.FailingAllocator.init(std.testing.allocator, .{ .fail_index = 0 });
    try std.testing.expectError(
        error.OutOfMemory,
        checkCurrent(failing.allocator(), std.testing.io, "build.zig", ""),
    );
    try std.testing.expect(failing.has_induced_failure);
}
