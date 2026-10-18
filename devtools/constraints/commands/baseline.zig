const std = @import("std");
const catalog = @import("../contracts/catalog.zig");
const duplicate_pass = @import("../passes/duplicates.zig");
const project = @import("../project.zig");

const baseline_path = "devtools/constraints/contracts/duplicate_baseline.zig";

pub fn run(allocator: std.mem.Allocator, io: std.Io, args: []const []const u8) !void {
    try validateArgs(args);
    try catalog.validate();
    const policy = catalog.duplicateBudgetPolicy();

    var snapshot = try project.ProjectSnapshot.loadCwd(allocator, io, .{});
    defer snapshot.deinit();
    var evaluation = try duplicate_pass.evaluateBudget(allocator, &snapshot, policy);
    defer evaluation.deinit();

    try refuseGrowth(evaluation);
    const rendered = try render(allocator, evaluation.blocking, evaluation.advisory);
    defer allocator.free(rendered);

    const current_file = snapshot.findFile(baseline_path) orelse return error.BaselineSourceMissingFromSnapshot;
    const current = snapshot.file(current_file).source;
    if (std.mem.eql(u8, current, rendered)) {
        std.log.info("duplicate baseline already up to date: {s}={d}, {s}={d}", .{
            @tagName(policy.blocking_mode),
            evaluation.blocking.len,
            @tagName(policy.advisory_mode),
            evaluation.advisory.len,
        });
        return;
    }
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = baseline_path, .data = rendered });
    std.log.info("wrote reduced duplicate baseline: {s}={d}, {s}={d}", .{
        @tagName(policy.blocking_mode),
        evaluation.blocking.len,
        @tagName(policy.advisory_mode),
        evaluation.advisory.len,
    });
}

fn validateArgs(args: []const []const u8) !void {
    if (args.len == 1 and std.mem.eql(u8, args[0], "--write")) return;
    return error.BaselineAcceptsOnlyWrite;
}

fn refuseGrowth(evaluation: duplicate_pass.Evaluation) !void {
    if (!evaluation.hasViolations()) return;
    for (evaluation.blocking_violations) |violation| {
        const cluster = evaluation.blocking[violation.cluster_index];
        if (violation.allowed == null) {
            std.log.err("refusing new blocking cluster in baseline: 0x{x}", .{cluster.body_hash});
        } else {
            std.log.err("refusing expanded or changed blocking cluster in baseline: 0x{x}", .{cluster.body_hash});
        }
    }
    if (evaluation.blocking_growth) |growth| {
        std.log.err("refusing blocking duplicate cluster growth: {d}/{d}", .{ growth.actual, growth.maximum });
    }
    if (evaluation.advisory_growth) |growth| {
        std.log.err("refusing advisory duplicate cluster growth: {d}/{d}", .{ growth.actual, growth.maximum });
    }
    return error.DuplicateBaselineGrowthRefused;
}

fn render(
    allocator: std.mem.Allocator,
    blocking: []const duplicate_pass.Cluster,
    advisory: []const duplicate_pass.Cluster,
) ![]u8 {
    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    const writer = &out.writer;
    try writer.print("pub const advisory_baseline_cluster_count: usize = {d};\n\n", .{advisory.len});
    try writer.writeAll(
        \\pub const AllowedCluster = struct {
        \\    body_hash: u64,
        \\    max_members: usize,
        \\    normalized_len: usize,
        \\};
        \\
        \\pub const allowed_clusters = [_]AllowedCluster{
        \\
    );
    for (blocking) |cluster| {
        try writer.print(
            "    .{{ .body_hash = 0x{x}, .max_members = {d}, .normalized_len = {d} }},\n",
            .{ cluster.body_hash, cluster.members.len, cluster.normalized_len },
        );
    }
    try writer.writeAll("};\n");
    try writer.flush();
    return allocator.dupe(u8, writer.buffered());
}

test "baseline writer accepts only the fixed write command" {
    try validateArgs(&.{"--write"});
    try std.testing.expectError(error.BaselineAcceptsOnlyWrite, validateArgs(&.{}));
    try std.testing.expectError(
        error.BaselineAcceptsOnlyWrite,
        validateArgs(&.{ "--write", "--min-normalized-len", "999999" }),
    );
    try std.testing.expectError(
        error.BaselineAcceptsOnlyWrite,
        validateArgs(&.{ "--write", "--fingerprint", "ast" }),
    );
    try std.testing.expectError(
        error.BaselineAcceptsOnlyWrite,
        validateArgs(&.{ "--write", "--root", "devtools" }),
    );
}
