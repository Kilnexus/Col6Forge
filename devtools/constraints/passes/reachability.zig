//! Dead-code reachability: every scanned file must be reachable from a build
//! root through local imports. The allowance in the policy freezes today's
//! orphans, and a stale allowance (a file that is imported again) is reported as
//! advice so the debt cannot quietly stay in the contract.

const std = @import("std");
const contract = @import("../contract.zig");
const finding = @import("../finding.zig");
const graph_mod = @import("../graph.zig");
const project = @import("../project.zig");

pub fn run(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    fact_checks: *usize,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.ReachabilityPolicy,
) !void {
    const reachable = try reachableFiles(allocator, snapshot, graph);
    defer allocator.free(reachable);

    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!policy.scope.matches(file.path, file.domain)) continue;
        fact_checks.* += 1;
        const allowed = containsPath(policy.allowed_orphans, file.path);
        if (reachable[file_idx]) {
            if (!allowed) continue;
            // The file is imported now: the allowance is stale and should go.
            try findings.append(.{
                .contract_id = contract_spec.id,
                .policy_id = policy_spec.id,
                .enforcement = .advisory,
                .primary = .{ .file = fileId(file_idx), .span = .{ .start = 0, .end = 0 } },
            });
            continue;
        }
        if (allowed) continue;
        try findings.append(.{
            .contract_id = contract_spec.id,
            .policy_id = policy_spec.id,
            .enforcement = contract_spec.enforcement,
            .primary = .{ .file = fileId(file_idx), .span = .{ .start = 0, .end = 0 } },
        });
    }
}

/// Marks every file reachable from a build-root source file through local
/// imports. Roots whose path the build model could not resolve are skipped;
/// `build_graph_integrity` is the contract that reports them.
fn reachableFiles(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
) ![]bool {
    const visited = try allocator.alloc(bool, snapshot.files.items.len);
    @memset(visited, false);
    var queue: std.ArrayList(project.FileId) = .empty;
    defer queue.deinit(allocator);

    for (snapshot.build.roots) |root_module| {
        const path = root_module.root_path orelse continue;
        const id = snapshot.findFile(path) orelse continue;
        const index = fileIndex(id);
        if (visited[index]) continue;
        visited[index] = true;
        try queue.append(allocator, id);
    }

    var head: usize = 0;
    while (head < queue.items.len) : (head += 1) {
        for (graph.importsFrom(queue.items[head])) |edge| {
            const target = switch (edge.target) {
                .file => |id| id,
                else => continue,
            };
            const index = fileIndex(target);
            if (visited[index]) continue;
            visited[index] = true;
            try queue.append(allocator, target);
        }
    }
    return visited;
}

fn fileIndex(id: project.FileId) usize {
    return @intCast(@backingInt(id));
}

fn fileId(index: usize) project.FileId {
    return @fromBackingInt(@intCast(@as(u32, @intCast(index))));
}

fn containsPath(paths: []const []const u8, path: []const u8) bool {
    for (paths) |candidate| {
        if (std.mem.eql(u8, candidate, path)) return true;
    }
    return false;
}

test "reachability flags an orphan and advises a stale allowance" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/codegen");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const exe = b.addExecutable(.{
        \\        .name = "app",
        \\        .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig") }),
        \\    });
        \\    _ = exe;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const used = @import(\"codegen/used.zig\");\npub fn run() void { _ = used; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/codegen/used.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/codegen/orphan.zig",
        .data = "pub const value = 2;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var fact_checks: usize = 0;

    const contract_spec: contract.Contract = .{
        .id = "TEST-DEAD",
        .summary = "test",
        .rationale = "test",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .none,
        .primary_gates = &.{},
        .secondary_gates = &.{},
        .activation = .always,
        .policies = &.{},
    };
    const policy: contract.ReachabilityPolicy = .{
        .scope = .source_tree,
        .allowed_orphans = &.{"src/codegen/used.zig"},
    };
    const policy_spec: contract.PolicySpec = .{
        .id = "TEST-DEAD-001",
        .title = "test",
        .policy = .{ .reachability = policy },
    };

    try run(std.testing.allocator, &snapshot, &graph, &findings, &fact_checks, &contract_spec, &policy_spec, policy);
    try std.testing.expectEqual(@as(usize, 2), findings.items.items.len);

    var blocking_orphan = false;
    var advisory_stale = false;
    for (findings.items.items) |item| {
        const file = snapshot.file(item.primary.?.file);
        if (std.mem.eql(u8, file.path, "src/codegen/orphan.zig")) {
            blocking_orphan = item.enforcement == .blocking;
        } else if (std.mem.eql(u8, file.path, "src/codegen/used.zig")) {
            advisory_stale = item.enforcement == .advisory;
        }
    }
    try std.testing.expectEqual(true, blocking_orphan);
    try std.testing.expectEqual(true, advisory_stale);
}
