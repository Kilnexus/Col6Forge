const std = @import("std");
const baseline = @import("../contracts/duplicate_baseline.zig");
const catalog = @import("../contracts/catalog.zig");
const facts = @import("../facts.zig");
const duplicate_pass = @import("../passes/duplicates.zig");
const project = @import("../project.zig");

pub fn run(allocator: std.mem.Allocator, io: std.Io, args: []const []const u8) !void {
    var check = false;
    var root: []const u8 = "src";
    var top: usize = 25;
    var min_normalized_len: usize = 96;
    var mode: facts.FingerprintMode = .ast;
    var selected_domain: ?project.Domain = null;
    var selected_path_prefix: ?[]const u8 = null;

    var idx: usize = 0;
    while (idx < args.len) : (idx += 1) {
        const arg = args[idx];
        if (std.mem.eql(u8, arg, "--check")) {
            check = true;
        } else if (std.mem.eql(u8, arg, "--root")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            root = args[idx];
        } else if (std.mem.eql(u8, arg, "--top")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            top = try std.fmt.parseInt(usize, args[idx], 10);
        } else if (std.mem.eql(u8, arg, "--min-normalized-len")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            min_normalized_len = try std.fmt.parseInt(usize, args[idx], 10);
        } else if (std.mem.eql(u8, arg, "--fingerprint")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            mode = parseMode(args[idx]) orelse return error.InvalidFingerprintMode;
        } else if (std.mem.eql(u8, arg, "--domain")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            selected_domain = parseDomain(args[idx]) orelse return error.InvalidDomain;
        } else if (std.mem.eql(u8, arg, "--path-prefix")) {
            idx += 1;
            if (idx >= args.len) return error.MissingArgumentValue;
            selected_path_prefix = args[idx];
        } else {
            std.log.err("unknown duplicates argument: {s}", .{arg});
            return error.InvalidArgument;
        }
    }
    if (check and args.len != 1) return error.DuplicateCheckTakesNoFilters;

    var snapshot = try project.ProjectSnapshot.loadCwd(allocator, io, .{});
    defer snapshot.deinit();
    if (check) return checkBaseline(allocator, &snapshot);

    const root_prefix = try normalizedRootPrefix(allocator, root);
    defer allocator.free(root_prefix);
    const clusters = try duplicate_pass.findClusters(allocator, &snapshot, root_prefix, min_normalized_len, mode);
    defer duplicate_pass.deinitClusters(allocator, clusters);

    var shown: usize = 0;
    for (clusters) |cluster| {
        if (!matchesFilters(&snapshot, cluster, selected_domain, selected_path_prefix)) continue;
        if (shown == top) break;
        shown += 1;
        std.log.info(
            "cluster {d}: body_hash=0x{x}, members={d}, normalized_len={d}, fingerprint={s}",
            .{ shown, cluster.body_hash, cluster.members.len, cluster.normalized_len, @tagName(mode) },
        );
        reportMembers(&snapshot, cluster);
    }
    std.log.info(
        "duplicate scan complete: {d} cluster(s), {d} shown, files={d}, reads={d}, AST parses={d}",
        .{ clusters.len, shown, snapshot.files.items.len, snapshot.stats.files_read, snapshot.stats.ast_parses },
    );
}

fn checkBaseline(allocator: std.mem.Allocator, snapshot: *const project.ProjectSnapshot) !void {
    try catalog.validate();
    const policy = catalog.duplicateBudgetPolicy();
    var evaluation = try duplicate_pass.evaluateBudget(allocator, snapshot, policy);
    defer evaluation.deinit();

    for (evaluation.blocking_violations) |violation| {
        const cluster = evaluation.blocking[violation.cluster_index];
        if (violation.allowed) |allowed| {
            std.log.err(
                "duplicate cluster exceeded baseline: body_hash=0x{x}, members={d}/{d}, normalized_len={d}/{d}",
                .{ cluster.body_hash, cluster.members.len, allowed.max_members, cluster.normalized_len, allowed.normalized_len },
            );
        } else {
            std.log.err("unexpected duplicate cluster: body_hash=0x{x}, members={d}, normalized_len={d}", .{ cluster.body_hash, cluster.members.len, cluster.normalized_len });
        }
        reportMembers(snapshot, cluster);
    }
    if (evaluation.blocking_growth) |growth| {
        std.log.err("{s} duplicate budget grew: {d} > {d}", .{ @tagName(policy.blocking_mode), growth.actual, growth.maximum });
    }
    if (evaluation.advisory_growth) |growth| {
        std.log.err("{s} advisory duplicate budget grew: {d} > {d}", .{ @tagName(policy.advisory_mode), growth.actual, growth.maximum });
    }
    if (evaluation.hasViolations()) return error.DuplicateBaselineViolation;

    std.log.info(
        "duplicate baseline passed: {s}={d}/{d}, {s} advisory={d}/{d}, reads={d}, AST parses={d}",
        .{
            @tagName(policy.blocking_mode),
            evaluation.blocking.len,
            baseline.allowed_clusters.len,
            @tagName(policy.advisory_mode),
            evaluation.advisory.len,
            baseline.advisory_baseline_cluster_count,
            snapshot.stats.files_read,
            snapshot.stats.ast_parses,
        },
    );
}

fn reportMembers(snapshot: *const project.ProjectSnapshot, cluster: duplicate_pass.Cluster) void {
    for (cluster.members) |member| {
        const file = snapshot.file(member.file);
        std.log.info(
            "  - {s}:{d} fn {s}",
            .{ file.path, file.lineNumber(member.fingerprint.declaration_start), file.slice(member.fingerprint.name) },
        );
    }
}

fn matchesFilters(
    snapshot: *const project.ProjectSnapshot,
    cluster: duplicate_pass.Cluster,
    selected_domain: ?project.Domain,
    selected_path_prefix: ?[]const u8,
) bool {
    if (selected_domain) |domain| {
        var found = false;
        for (cluster.members) |member| {
            if (snapshot.file(member.file).domain == domain) {
                found = true;
                break;
            }
        }
        if (!found) return false;
    }
    if (selected_path_prefix) |prefix| {
        var found = false;
        for (cluster.members) |member| {
            if (std.mem.startsWith(u8, snapshot.file(member.file).path, prefix)) {
                found = true;
                break;
            }
        }
        if (!found) return false;
    }
    return true;
}

fn parseMode(value: []const u8) ?facts.FingerprintMode {
    if (std.mem.eql(u8, value, "lexical")) return .lexical;
    if (std.mem.eql(u8, value, "ast")) return .ast;
    return null;
}

fn parseDomain(value: []const u8) ?project.Domain {
    inline for (@typeInfo(project.Domain).@"enum".field_values) |value_int| {
        const domain: project.Domain = @fromBackingInt(@intCast(value_int));
        if (std.mem.eql(u8, value, domain.label())) return domain;
    }
    return null;
}

fn normalizedRootPrefix(allocator: std.mem.Allocator, root: []const u8) ![]u8 {
    const trimmed = std.mem.trimEnd(u8, root, "/\\");
    return std.fmt.allocPrint(allocator, "{s}/", .{trimmed});
}
