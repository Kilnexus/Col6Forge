//! Reports how the count ratchets stand: total occurrences per policy, the
//! ceiling, and the files that own the debt. The gate is `check`; this view
//! exists so a budget can be paid down and then tightened.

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

pub fn run(allocator: std.mem.Allocator, io: std.Io, args: []const []const u8) !void {
    var top: usize = 5;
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
        } else {
            std.log.err("unknown budgets argument: {s}", .{arg});
            return error.InvalidArgument;
        }
    }
    try catalog.validate();

    var snapshot = try project.ProjectSnapshot.loadCwd(allocator, io, .{});
    defer snapshot.deinit();

    var reported: usize = 0;
    for (catalog.all) |contract_spec| {
        for (contract_spec.policies) |policy_spec| {
            const budget = budgetOf(policy_spec) orelse continue;
            if (only_policy) |id| {
                if (!std.mem.eql(u8, id, policy_spec.id)) continue;
            }
            reported += 1;
            try reportPolicy(allocator, &snapshot, contract_spec.id, policy_spec.id, budget, top);
        }
    }
    if (reported == 0) {
        std.log.err("no count budget matched the request", .{});
        return error.UnknownCountBudget;
    }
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

fn reportPolicy(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    contract_id: []const u8,
    policy_id: []const u8,
    budget: Budget,
    top: usize,
) !void {
    var files: std.ArrayList(FileCount) = .empty;
    defer files.deinit(allocator);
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

    std.log.info("[{s}/{s}] occurrences={d}, budget={d}, {s}", .{
        contract_id,
        policy_id,
        total,
        budget.max_occurrences,
        if (total > budget.max_occurrences) "OVER BUDGET" else "within budget",
    });
    const shown = @min(top, files.items.len);
    for (files.items[0..shown]) |entry| {
        std.log.info("  {d:>4}  {s}", .{ entry.count, entry.path });
    }
}

fn lessThan(_: void, lhs: FileCount, rhs: FileCount) bool {
    if (lhs.count != rhs.count) return lhs.count > rhs.count;
    return std.mem.order(u8, lhs.path, rhs.path) == .lt;
}
