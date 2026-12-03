const std = @import("std");
const Col6Forge = @import("Col6Forge");
const catalog = @import("../contracts/catalog.zig");
const docs = @import("docs.zig");
const engine = @import("../passes/engine.zig");
const finding = @import("../finding.zig");
const graph_mod = @import("../graph.zig");
const project = @import("../project.zig");

pub fn run(allocator: std.mem.Allocator, io: std.Io, args: []const []const u8) !void {
    if (args.len != 0) return error.CheckTakesNoArguments;
    try catalog.validate();

    var snapshot = try project.ProjectSnapshot.loadCwd(allocator, io, .{});
    defer snapshot.deinit();

    var graph = try graph_mod.Graph.build(allocator, &snapshot);
    defer graph.deinit();

    var findings = finding.List.init(allocator);
    defer findings.deinit();
    const pass_stats = try engine.run(
        allocator,
        &snapshot,
        &graph,
        &findings,
        Col6Forge.error_catalog.allDocs(),
    );

    for (findings.items.items) |item| reportFinding(&snapshot, item);
    try docs.checkDefault(allocator, io);

    const blocking = findings.blockingCount();
    if (blocking != 0) {
        std.log.err(
            "project contract check failed: {d} blocking finding(s), {d} total",
            .{ blocking, findings.items.items.len },
        );
        return error.ProjectContractViolation;
    }

    std.log.info(
        "project contracts passed: files={d}, reads={d}, AST parses={d}, walks={d}, graph edges={d}, policies={d}, fact checks={d}",
        .{
            snapshot.files.items.len,
            snapshot.stats.files_read,
            snapshot.stats.ast_parses,
            snapshot.stats.tree_walks,
            graph.edges.items.len,
            pass_stats.policies_run,
            pass_stats.fact_checks,
        },
    );
}

fn reportFinding(snapshot: *const project.ProjectSnapshot, item: finding.Finding) void {
    const policy = catalog.findPolicy(item.policy_id);
    const title = if (policy) |ref| ref.policy_spec.title else "unknown policy";
    if (item.primary) |source| {
        const file = snapshot.file(source.file);
        const line = file.lineNumber(source.span.start);
        switch (item.evidence) {
            .limit => |limit| std.log.err(
                "{s}:{d}: [{s}/{s}] {s}: actual={d}, maximum={d}",
                .{ file.path, line, item.contract_id, item.policy_id, title, limit.actual, limit.maximum },
            ),
            .dependency => |dependency| std.log.err(
                "{s}:{d}: [{s}/{s}] {s}: forbidden dependency to {s}",
                .{ file.path, line, item.contract_id, item.policy_id, title, snapshot.file(dependency.to).path },
            ),
            .duplicate => |duplicate| std.log.err(
                "{s}:{d}: [{s}/{s}] {s}: body_hash=0x{x}, members={d}, normalized_len={d}",
                .{ file.path, line, item.contract_id, item.policy_id, title, duplicate.body_hash, duplicate.members, duplicate.normalized_len },
            ),
            else => std.log.err(
                "{s}:{d}: [{s}/{s}] {s}",
                .{ file.path, line, item.contract_id, item.policy_id, title },
            ),
        }
        return;
    }

    switch (item.evidence) {
        .count => |count| std.log.err(
            "[{s}/{s}] {s}: actual={d}, expected={d}",
            .{ item.contract_id, item.policy_id, title, count.actual, count.expected },
        ),
        .duplicate => |duplicate| std.log.err(
            "[{s}/{s}] {s}: body_hash=0x{x}, members={d}, normalized_len={d}",
            .{ item.contract_id, item.policy_id, title, duplicate.body_hash, duplicate.members, duplicate.normalized_len },
        ),
        else => std.log.err("[{s}/{s}] {s}", .{ item.contract_id, item.policy_id, title }),
    }
}
