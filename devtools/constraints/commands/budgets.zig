//! Reports how the count ratchets stand: total occurrences per policy, the
//! ceiling, and the files that own the debt. The gate is `check`; this view
//! exists so a budget can be paid down, tightened, and shown in a CI summary.

const std = @import("std");
const budget_scan = @import("../budget_scan.zig");
const catalog = @import("../contracts/catalog.zig");
const contract = @import("../contract.zig");
const project = @import("../project.zig");

const FileCount = struct {
    path: []const u8,
    count: usize,
};

const Budget = struct {
    scope: contract.Scope,
    region: contract.Region,
    measure: budget_scan.Measure,
    max_occurrences: usize,
};

const Measurement = struct {
    total: usize = 0,
    files: []FileCount = &.{},

    fn deinit(self: *Measurement, allocator: std.mem.Allocator) void {
        allocator.free(self.files);
        self.* = undefined;
    }
};

const Entry = struct {
    contract_id: []const u8,
    policy_id: []const u8,
    budget: Budget,
    measured: Measurement,
};

const Mode = enum { text, markdown };

pub fn run(allocator: std.mem.Allocator, io: std.Io, args: []const []const u8) !void {
    var top: usize = 5;
    var mode: Mode = .text;
    var only_policy: ?[]const u8 = null;
    var idx: usize = 0;
    while (idx < args.len) : (idx += 1) {
        const arg = args[idx];
        if (std.mem.eql(u8, arg, "--policy")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            only_policy = args[idx];
        } else if (std.mem.eql(u8, arg, "--top")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            top = try std.fmt.parseInt(usize, args[idx], 10);
        } else if (std.mem.eql(u8, arg, "--format")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            mode = parseMode(args[idx]) orelse return error.InvalidFormat;
        } else {
            std.log.err("unknown budgets argument: {s}", .{arg});
            return error.InvalidArgument;
        }
    }
    try catalog.validate();

    var snapshot = try project.ProjectSnapshot.loadCwd(allocator, io, .{});
    defer snapshot.deinit();

    var entries: std.ArrayList(Entry) = .empty;
    defer {
        for (entries.items) |*entry| entry.measured.deinit(allocator);
        entries.deinit(allocator);
    }
    for (catalog.all) |contract_spec| {
        for (contract_spec.policies) |policy_spec| {
            const budget = budgetOf(policy_spec) orelse continue;
            if (only_policy) |id| {
                if (!std.mem.eql(u8, id, policy_spec.id)) continue;
            }
            try entries.append(allocator, .{
                .contract_id = contract_spec.id,
                .policy_id = policy_spec.id,
                .budget = budget,
                .measured = try measure(allocator, &snapshot, budget),
            });
        }
    }
    if (entries.items.len == 0) {
        std.log.err("no count budget matched the request", .{});
        return error.UnknownCountBudget;
    }

    switch (mode) {
        .text => for (entries.items) |*entry| reportText(entry, top),
        .markdown => try reportMarkdown(allocator, io, entries.items, top),
    }
}

fn parseMode(value: []const u8) ?Mode {
    if (std.mem.eql(u8, value, "text")) return .text;
    if (std.mem.eql(u8, value, "markdown")) return .markdown;
    return null;
}

fn budgetOf(policy_spec: contract.PolicySpec) ?Budget {
    return switch (policy_spec.policy) {
        .token_budget => |policy| .{
            .scope = policy.scope,
            .region = policy.region,
            .measure = .{ .tokens = policy.tokens },
            .max_occurrences = policy.max_occurrences,
        },
        .comment_budget => |policy| .{
            .scope = policy.scope,
            .region = policy.region,
            .measure = .{ .comments = policy.needles },
            .max_occurrences = policy.max_occurrences,
        },
        else => null,
    };
}

fn measure(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    budget: Budget,
) !Measurement {
    var files: std.ArrayList(FileCount) = .empty;
    errdefer files.deinit(allocator);
    var total: usize = 0;
    for (snapshot.files.items) |*file| {
        if (!budget_scan.appliesTo(budget.scope, budget.region, file)) continue;
        var counted = try budget_scan.scanFile(allocator, file, budget.measure, budget.region);
        defer counted.deinit(allocator);
        if (counted.total == 0) continue;
        total += counted.total;
        try files.append(allocator, .{ .path = file.path, .count = counted.total });
    }
    std.mem.sort(FileCount, files.items, {}, lessThan);
    return .{ .total = total, .files = try files.toOwnedSlice(allocator) };
}

fn reportText(entry: *const Entry, top: usize) void {
    std.log.info("[{s}/{s}] occurrences={d}, budget={d}, {s}", .{
        entry.contract_id,
        entry.policy_id,
        entry.measured.total,
        entry.budget.max_occurrences,
        if (entry.measured.total > entry.budget.max_occurrences) "OVER BUDGET" else "within budget",
    });
    const shown = @min(top, entry.measured.files.len);
    for (entry.measured.files[0..shown]) |entry_file| {
        std.log.info("  {d:>4}  {s}", .{ entry_file.count, entry_file.path });
    }
}

fn reportMarkdown(
    allocator: std.mem.Allocator,
    io: std.Io,
    entries: []const Entry,
    top: usize,
) !void {
    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    const writer = &out.writer;

    try writer.writeAll("## Contract count ratchets\n\n| policy | occurrences | budget | status |\n|---|---:|---:|---|\n");
    for (entries) |*entry| {
        try writer.print("| `{s}/{s}` | {d} | {d} | {s} |\n", .{
            entry.contract_id,
            entry.policy_id,
            entry.measured.total,
            entry.budget.max_occurrences,
            if (entry.measured.total > entry.budget.max_occurrences) "over budget" else "within budget",
        });
    }

    try writer.writeAll("\n### Where the debt sits\n\n");
    for (entries) |*entry| {
        if (entry.measured.total == 0) continue;
        try writer.print("- `{s}` ({d}/{d}): ", .{ entry.policy_id, entry.measured.total, entry.budget.max_occurrences });
        const shown = @min(top, entry.measured.files.len);
        for (entry.measured.files[0..shown], 0..) |entry_file, index| {
            if (index != 0) try writer.writeAll(", ");
            try writer.print("`{s}` ({d})", .{ entry_file.path, entry_file.count });
        }
        try writer.writeAll("\n");
    }
    try writer.flush();
    try std.Io.File.stdout().writeStreamingAll(io, writer.buffered());
}

fn lessThan(_: void, lhs: FileCount, rhs: FileCount) bool {
    if (lhs.count != rhs.count) return lhs.count > rhs.count;
    return std.mem.order(u8, lhs.path, rhs.path) == .lt;
}
