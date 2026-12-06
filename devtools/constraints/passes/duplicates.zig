const std = @import("std");
const baseline = @import("../contracts/duplicate_baseline.zig");
const contract = @import("../contract.zig");
const facts = @import("../facts.zig");
const project = @import("../project.zig");

pub const Member = struct {
    file: project.FileId,
    fingerprint: *const facts.FunctionFingerprint,
};

pub const Cluster = struct {
    body_hash: u64,
    normalized_len: usize,
    members: []Member,

    pub fn deinit(self: *Cluster, allocator: std.mem.Allocator) void {
        allocator.free(self.members);
        self.* = undefined;
    }
};

pub fn deinitClusters(allocator: std.mem.Allocator, clusters: []Cluster) void {
    for (clusters) |*cluster| cluster.deinit(allocator);
    allocator.free(clusters);
}

pub const BlockingViolation = struct {
    cluster_index: usize,
    allowed: ?baseline.AllowedCluster,
};

pub const CountGrowth = struct {
    actual: usize,
    maximum: usize,
};

pub const Evaluation = struct {
    gpa: std.mem.Allocator,
    blocking: []Cluster,
    advisory: []Cluster,
    blocking_violations: []BlockingViolation,
    blocking_growth: ?CountGrowth,
    advisory_growth: ?CountGrowth,

    pub fn deinit(self: *Evaluation) void {
        deinitClusters(self.gpa, self.blocking);
        deinitClusters(self.gpa, self.advisory);
        self.gpa.free(self.blocking_violations);
        self.* = undefined;
    }

    pub fn hasViolations(self: Evaluation) bool {
        return self.blocking_violations.len != 0 or
            self.blocking_growth != null or
            self.advisory_growth != null;
    }
};

pub fn findClusters(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    root_prefix: []const u8,
    min_normalized_len: usize,
    mode: facts.FingerprintMode,
) ![]Cluster {
    var functions: std.ArrayList(Member) = .empty;
    defer functions.deinit(allocator);

    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!std.mem.startsWith(u8, file.path, root_prefix)) continue;
        const file_id: project.FileId = @fromBackingInt(@intCast(@as(u32, @intCast(file_idx))));
        for (file.facts.fingerprints(mode)) |*fingerprint| {
            try functions.append(allocator, .{
                .file = file_id,
                .fingerprint = fingerprint,
            });
        }
    }
    std.mem.sort(Member, functions.items, snapshot, lessThanMember);

    var clusters: std.ArrayList(Cluster) = .empty;
    errdefer {
        for (clusters.items) |*cluster| cluster.deinit(allocator);
        clusters.deinit(allocator);
    }

    var group_start: usize = 0;
    while (group_start < functions.items.len) {
        var group_end = group_start + 1;
        while (group_end < functions.items.len and std.mem.eql(
            u8,
            functions.items[group_start].fingerprint.normalized_body,
            functions.items[group_end].fingerprint.normalized_body,
        )) : (group_end += 1) {}

        const group = functions.items[group_start..group_end];
        if (group.len > 1 and group[0].fingerprint.normalized_body.len >= min_normalized_len) {
            const members = try allocator.dupe(Member, group);
            errdefer allocator.free(members);
            try clusters.append(allocator, .{
                .body_hash = group[0].fingerprint.body_hash,
                .normalized_len = group[0].fingerprint.normalized_body.len,
                .members = members,
            });
        }
        group_start = group_end;
    }

    std.mem.sort(Cluster, clusters.items, snapshot, lessThanCluster);
    return clusters.toOwnedSlice(allocator);
}

pub fn evaluateBudget(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    policy: contract.DuplicateBudgetPolicy,
) !Evaluation {
    try validateBaseline();

    const blocking = try findClusters(
        allocator,
        snapshot,
        policy.root_prefix,
        policy.min_normalized_len,
        policy.blocking_mode,
    );
    errdefer deinitClusters(allocator, blocking);

    const advisory = try findClusters(
        allocator,
        snapshot,
        policy.root_prefix,
        policy.min_normalized_len,
        policy.advisory_mode,
    );
    errdefer deinitClusters(allocator, advisory);

    var violations: std.ArrayList(BlockingViolation) = .empty;
    defer violations.deinit(allocator);
    for (blocking, 0..) |cluster, cluster_index| {
        const allowed = findAllowed(cluster.body_hash) orelse {
            try violations.append(allocator, .{ .cluster_index = cluster_index, .allowed = null });
            continue;
        };
        if (cluster.members.len > allowed.max_members or cluster.normalized_len != allowed.normalized_len) {
            try violations.append(allocator, .{ .cluster_index = cluster_index, .allowed = allowed });
        }
    }

    return .{
        .gpa = allocator,
        .blocking = blocking,
        .advisory = advisory,
        .blocking_violations = try violations.toOwnedSlice(allocator),
        .blocking_growth = if (blocking.len > baseline.allowed_clusters.len) .{
            .actual = blocking.len,
            .maximum = baseline.allowed_clusters.len,
        } else null,
        .advisory_growth = if (advisory.len > baseline.advisory_baseline_cluster_count) .{
            .actual = advisory.len,
            .maximum = baseline.advisory_baseline_cluster_count,
        } else null,
    };
}

pub fn validateBaseline() !void {
    for (baseline.allowed_clusters, 0..) |entry, idx| {
        if (entry.max_members < 2 or entry.normalized_len == 0) return error.InvalidDuplicateBaselineEntry;
        for (baseline.allowed_clusters[idx + 1 ..]) |other| {
            if (entry.body_hash == other.body_hash) return error.DuplicateBaselineHash;
        }
    }
}

fn findAllowed(body_hash: u64) ?baseline.AllowedCluster {
    for (baseline.allowed_clusters) |entry| {
        if (entry.body_hash == body_hash) return entry;
    }
    return null;
}

fn lessThanMember(snapshot: *const project.ProjectSnapshot, lhs: Member, rhs: Member) bool {
    const body_order = std.mem.order(u8, lhs.fingerprint.normalized_body, rhs.fingerprint.normalized_body);
    if (body_order != .eq) return body_order == .lt;
    const path_order = std.mem.order(u8, snapshot.file(lhs.file).path, snapshot.file(rhs.file).path);
    if (path_order != .eq) return path_order == .lt;
    return lhs.fingerprint.declaration_start < rhs.fingerprint.declaration_start;
}

fn lessThanCluster(snapshot: *const project.ProjectSnapshot, lhs: Cluster, rhs: Cluster) bool {
    if (lhs.members.len != rhs.members.len) return lhs.members.len > rhs.members.len;
    if (lhs.normalized_len != rhs.normalized_len) return lhs.normalized_len > rhs.normalized_len;
    if (lhs.body_hash != rhs.body_hash) return lhs.body_hash < rhs.body_hash;
    return std.mem.order(
        u8,
        snapshot.file(lhs.members[0].file).path,
        snapshot.file(rhs.members[0].file).path,
    ) == .lt;
}

test "duplicate baseline is structurally valid" {
    try validateBaseline();
}

test "budget evaluation takes its scan configuration from the contract" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data =
        \\fn alpha(value: i32) i32 { return value + 1; }
        \\fn beta(input: i32) i32 { return input + 2; }
        \\
        ,
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();

    var included = try evaluateBudget(std.testing.allocator, &snapshot, .{
        .root_prefix = "src/",
        .min_normalized_len = 1,
        .blocking_mode = .lexical,
        .advisory_mode = .ast,
    });
    defer included.deinit();
    try std.testing.expectEqual(@as(usize, 1), included.blocking.len);
    try std.testing.expectEqual(@as(usize, 1), included.advisory.len);

    var excluded = try evaluateBudget(std.testing.allocator, &snapshot, .{
        .root_prefix = "src/semantic/",
        .min_normalized_len = 1,
        .blocking_mode = .lexical,
        .advisory_mode = .ast,
    });
    defer excluded.deinit();
    try std.testing.expectEqual(@as(usize, 0), excluded.blocking.len);
    try std.testing.expectEqual(@as(usize, 0), excluded.advisory.len);
}
