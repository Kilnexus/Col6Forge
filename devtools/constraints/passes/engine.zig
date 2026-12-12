const std = @import("std");
const catalog = @import("../contracts/catalog.zig");
const contract = @import("../contract.zig");
const duplicates = @import("duplicates.zig");
const facts = @import("../facts.zig");
const finding = @import("../finding.zig");
const graph_mod = @import("../graph.zig");
const project = @import("../project.zig");
const budget_scan = @import("../budget_scan.zig");
const reachability_pass = @import("reachability.zig");
const indexed_symbols = @import("indexed_symbols.zig");

pub const Stats = struct {
    policies_run: usize = 0,
    text_file_checks: usize = 0,
    fact_checks: usize = 0,
    token_checks: usize = 0,
};

pub fn run(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    error_docs: anytype,
) !Stats {
    var stats: Stats = .{};
    var forbidden_calls: std.ArrayList(indexed_symbols.PolicyContext) = .empty;
    defer forbidden_calls.deinit(allocator);
    var forbidden_members: std.ArrayList(indexed_symbols.PolicyContext) = .empty;
    defer forbidden_members.deinit(allocator);
    var routes: std.ArrayList(indexed_symbols.PolicyContext) = .empty;
    defer routes.deinit(allocator);
    var owners: std.ArrayList(indexed_symbols.PolicyContext) = .empty;
    defer owners.deinit(allocator);

    for (catalog.all, 0..) |_, contract_idx| {
        const contract_spec = &catalog.all[contract_idx];
        for (contract_spec.policies, 0..) |_, policy_idx| {
            const policy_spec = &contract_spec.policies[policy_idx];
            stats.policies_run += 1;
            switch (policy_spec.policy) {
                .forbidden_call => try forbidden_calls.append(allocator, .{ .contract_spec = contract_spec, .policy_spec = policy_spec }),
                .forbidden_member_access => try forbidden_members.append(allocator, .{ .contract_spec = contract_spec, .policy_spec = policy_spec }),
                .symbol_route => try routes.append(allocator, .{ .contract_spec = contract_spec, .policy_spec = policy_spec }),
                .definition_owner => try owners.append(allocator, .{ .contract_spec = contract_spec, .policy_spec = policy_spec }),
                else => try applyPolicy(
                    allocator,
                    snapshot,
                    graph,
                    findings,
                    &stats,
                    contract_spec,
                    policy_spec,
                    error_docs,
                ),
            }
        }
    }
    try indexed_symbols.run(
        allocator,
        snapshot,
        graph,
        findings,
        &stats.fact_checks,
        forbidden_calls.items,
        forbidden_members.items,
        routes.items,
        owners.items,
    );
    findings.sort(snapshot);
    return stats;
}

fn applyPolicy(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    error_docs: anytype,
) !void {
    switch (policy_spec.policy) {
        .forbidden_text => |policy| try checkForbiddenText(snapshot, findings, stats, contract_spec, policy_spec, policy),
        .owned_text => |policy| try checkOwnedText(snapshot, findings, stats, contract_spec, policy_spec, policy),
        .forbidden_member_access => unreachable,
        .forbidden_import_fragment => |policy| try checkImportFragment(snapshot, findings, stats, contract_spec, policy_spec, policy),
        .forbidden_dependency => |policy| try checkDependencies(allocator, snapshot, graph, findings, stats, contract_spec, policy_spec, policy),
        .forbidden_call, .symbol_route, .definition_owner => unreachable,
        .bare_error_code => |policy| try checkBareErrorCodes(snapshot, findings, stats, contract_spec, policy_spec, policy),
        .catalog_integrity => try checkCatalog(findings, contract_spec, policy_spec, error_docs),
        .file_budget => |policy| try checkFileBudget(snapshot, findings, stats, contract_spec, policy_spec, policy),
        .token_budget => |policy| try checkCountBudget(allocator, snapshot, findings, stats, contract_spec, policy_spec, .{
            .scope = policy.scope,
            .region = policy.region,
            .measure = .{ .tokens = policy.tokens },
            .max_occurrences = policy.max_occurrences,
        }),
        .comment_budget => |policy| try checkCountBudget(allocator, snapshot, findings, stats, contract_spec, policy_spec, .{
            .scope = policy.scope,
            .region = policy.region,
            .measure = .{ .comments = policy.needles },
            .max_occurrences = policy.max_occurrences,
        }),
        .reachability => |policy| try reachability_pass.run(allocator, snapshot, graph, findings, &stats.fact_checks, contract_spec, policy_spec, policy),
        .module_shape => |policy| try checkModuleShape(snapshot, findings, stats, contract_spec, policy_spec, policy),
        .duplicate_budget => |policy| try checkDuplicateBudget(
            allocator,
            snapshot,
            findings,
            contract_spec,
            policy_spec,
            policy,
        ),
        .domain_coverage => {}, // ProjectSnapshot.load is the fail-closed enforcement point.
        .local_import_integrity => try checkLocalImports(snapshot, graph, findings, stats, contract_spec, policy_spec),
        .build_graph_integrity => |policy| try checkBuildGraphIntegrity(snapshot, graph, findings, stats, contract_spec, policy_spec, policy),
    }
}

fn checkDuplicateBudget(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.DuplicateBudgetPolicy,
) !void {
    var evaluation = try duplicates.evaluateBudget(allocator, snapshot, policy);
    defer evaluation.deinit();

    for (evaluation.blocking_violations) |violation| {
        const cluster = evaluation.blocking[violation.cluster_index];
        const first = cluster.members[0];
        try findings.append(.{
            .contract_id = contract_spec.id,
            .policy_id = policy_spec.id,
            .enforcement = contract_spec.enforcement,
            .primary = .{ .file = first.file, .span = first.fingerprint.name },
            .evidence = .{ .duplicate = .{
                .body_hash = cluster.body_hash,
                .members = cluster.members.len,
                .normalized_len = cluster.normalized_len,
            } },
        });
    }
    if (evaluation.blocking_growth) |growth| {
        try findings.append(.{
            .contract_id = contract_spec.id,
            .policy_id = policy_spec.id,
            .enforcement = contract_spec.enforcement,
            .evidence = .{ .count = .{
                .actual = growth.actual,
                .expected = growth.maximum,
            } },
        });
    }
    if (evaluation.advisory_growth) |growth| {
        try findings.append(.{
            .contract_id = contract_spec.id,
            .policy_id = policy_spec.id,
            .enforcement = contract_spec.enforcement,
            .evidence = .{ .count = .{
                .actual = growth.actual,
                .expected = growth.maximum,
            } },
        });
    }
}

fn checkLocalImports(
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
) !void {
    for (graph.edges.items) |edge| {
        stats.fact_checks += 1;
        switch (edge.target) {
            .missing_local => {
                const file = snapshot.file(edge.from);
                const import = file.facts.imports[edge.import_index];
                try appendSourceFinding(findings, contract_spec, policy_spec, edge.from, import.expression);
            },
            else => {},
        }
    }
    for (snapshot.files.items, 0..) |*file, file_idx| {
        for (file.facts.unsupported_imports) |span| {
            stats.fact_checks += 1;
            try appendSourceFinding(findings, contract_spec, policy_spec, fileId(file_idx), span);
        }
    }
}

fn checkBuildGraphIntegrity(
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.BuildGraphPolicy,
) !void {
    const build_file = snapshot.findFile("build.zig");
    if (build_file != null and snapshot.build.roots.len == 0) {
        stats.fact_checks += 1;
        try appendSourceFinding(
            findings,
            contract_spec,
            policy_spec,
            build_file.?,
            .{ .start = 0, .end = 0 },
        );
    }
    for (policy.required_named_modules) |required_name| {
        stats.fact_checks += 1;
        var matches: usize = 0;
        for (snapshot.build.named_modules) |named_module| {
            if (std.mem.eql(u8, required_name, named_module.name)) matches += 1;
        }
        if (matches == 1) continue;
        try appendSourceFinding(
            findings,
            contract_spec,
            policy_spec,
            build_file orelse return error.ContractTargetMissing,
            .{ .start = 0, .end = 0 },
        );
    }
    for (snapshot.build.unsupported) |unsupported| {
        stats.fact_checks += 1;
        try appendSourceFinding(
            findings,
            contract_spec,
            policy_spec,
            build_file orelse return error.ContractTargetMissing,
            unsupported.span,
        );
    }
    for (snapshot.build.roots) |root_module| {
        const root_path = root_module.root_path orelse continue;
        stats.fact_checks += 1;
        if (snapshot.findFile(root_path) != null) continue;
        try appendSourceFinding(
            findings,
            contract_spec,
            policy_spec,
            build_file orelse return error.ContractTargetMissing,
            root_module.root_path_span.?,
        );
    }
    for (graph.edges.items) |edge| {
        stats.fact_checks += 1;
        switch (edge.target) {
            .invalid_named => {
                const file = snapshot.file(edge.from);
                const import = file.facts.imports[edge.import_index];
                try appendSourceFinding(
                    findings,
                    contract_spec,
                    policy_spec,
                    edge.from,
                    import.expression,
                );
            },
            else => {},
        }
    }
}

fn checkForbiddenText(
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.TextPolicy,
) !void {
    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!policy.scope.matches(file.path, file.domain)) continue;
        stats.text_file_checks += 1;
        if (findText(file, policy.needle, policy.region)) |span| {
            try appendSourceFinding(findings, contract_spec, policy_spec, fileId(file_idx), span);
        }
    }
}

fn checkOwnedText(
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.OwnedTextPolicy,
) !void {
    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!policy.scope.matches(file.path, file.domain)) continue;
        if (contract.isExactOwner(file.path, policy.owners)) continue;
        stats.text_file_checks += 1;
        if (findText(file, policy.needle, policy.region)) |span| {
            try appendSourceFinding(findings, contract_spec, policy_spec, fileId(file_idx), span);
        }
    }
}

fn checkImportFragment(
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.ImportFragmentPolicy,
) !void {
    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!policy.scope.matches(file.path, file.domain)) continue;
        for (file.facts.imports) |import| {
            stats.fact_checks += 1;
            if (std.mem.indexOf(u8, import.decoded, policy.fragment) == null) continue;
            try appendSourceFinding(findings, contract_spec, policy_spec, fileId(file_idx), import.expression);
            break;
        }
    }
}

fn checkDependencies(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.DependencyPolicy,
) !void {
    const witness = try allocator.alloc(?project.FileId, graph.vertexCount());
    defer allocator.free(witness);
    @memset(witness, null);
    var queue: std.ArrayList(project.FileId) = .empty;
    defer queue.deinit(allocator);

    for (snapshot.files.items, 0..) |file, file_idx| {
        if (!containsDomain(policy.forbidden_targets, file.domain)) continue;
        const id = fileId(file_idx);
        witness[file_idx] = id;
        try queue.append(allocator, id);
    }

    var cursor: usize = 0;
    while (cursor < queue.items.len) : (cursor += 1) {
        const target = queue.items[cursor];
        for (graph.importedBy(target)) |source| {
            stats.fact_checks += 1;
            const source_idx: usize = @backingInt(source);
            if (witness[source_idx] != null) continue;
            witness[source_idx] = witness[@backingInt(target)];
            try queue.append(allocator, source);
        }
    }

    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!containsDomain(policy.from, file.domain)) continue;
        const from = fileId(file_idx);
        for (graph.importsFrom(from)) |edge| {
            stats.fact_checks += 1;
            const to = switch (edge.target) {
                .file => |target| target,
                else => continue,
            };
            const forbidden = witness[@backingInt(to)] orelse continue;
            const import = file.facts.imports[edge.import_index];
            try findings.append(.{
                .contract_id = contract_spec.id,
                .policy_id = policy_spec.id,
                .enforcement = contract_spec.enforcement,
                .primary = .{ .file = from, .span = import.expression },
                .evidence = .{ .dependency = .{ .from = from, .to = forbidden } },
            });
            break;
        }
    }
}

fn checkBareErrorCodes(
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.BareErrorCodePolicy,
) !void {
    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!policy.scope.matches(file.path, file.domain)) continue;
        if (std.mem.eql(u8, file.path, policy.catalog_owner)) continue;
        if (policy.region == .production and contract.isTestPath(file.path)) continue;
        stats.text_file_checks += 1;

        var idx: usize = 0;
        while (idx + 7 < file.source.len) : (idx += 1) {
            if (file.source[idx] != '"' or file.source[idx + 1] != 'C' or file.source[idx + 2] != 'F') continue;
            if (!std.ascii.isDigit(file.source[idx + 3]) or
                !std.ascii.isDigit(file.source[idx + 4]) or
                !std.ascii.isDigit(file.source[idx + 5]) or
                !std.ascii.isDigit(file.source[idx + 6]) or
                file.source[idx + 7] != '"') continue;
            if (policy.region == .production and file.facts.containsTestOffset(@intCast(idx))) continue;
            try appendSourceFinding(findings, contract_spec, policy_spec, fileId(file_idx), .{
                .start = @intCast(idx),
                .end = @intCast(idx + 8),
            });
        }
    }
}

fn checkCatalog(
    findings: *finding.List,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    docs: anytype,
) !void {
    for (docs, 0..) |entry, idx| {
        if (entry.stage.len == 0 or entry.info.code.len == 0 or entry.info.message.len == 0) {
            try appendProjectFinding(findings, contract_spec, policy_spec, idx, idx + 1);
        }
        if (idx > 0 and std.mem.order(u8, docs[idx - 1].info.code, entry.info.code) != .lt) {
            try appendProjectFinding(findings, contract_spec, policy_spec, idx, idx + 1);
        }
        for (docs[idx + 1 ..], idx + 1..) |other, other_idx| {
            if (std.mem.eql(u8, entry.info.code, other.info.code)) {
                try appendProjectFinding(findings, contract_spec, policy_spec, other_idx, idx);
            }
        }
    }
}

fn checkFileBudget(
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.FileBudgetPolicy,
) !void {
    for (snapshot.files.items, 0..) |*file, file_idx| {
        if (!policy.scope.matches(file.path, file.domain)) continue;
        stats.fact_checks += 1;
        const lines = file.lineCount();
        if (lines <= policy.max_lines) continue;
        try findings.append(.{
            .contract_id = contract_spec.id,
            .policy_id = policy_spec.id,
            .enforcement = contract_spec.enforcement,
            .primary = .{ .file = fileId(file_idx), .span = .{ .start = 0, .end = 0 } },
            .evidence = .{ .limit = .{ .actual = lines, .maximum = policy.max_lines } },
        });
    }
}

/// One ratchet: a scope, a region, what to count, and the ceiling allowed now.
const CountBudget = struct {
    scope: contract.Scope,
    region: contract.Region,
    measure: budget_scan.Measure,
    max_occurrences: usize,
};

/// A count ratchet compares the whole selected region against one ceiling, so
/// the finding has no primary source: the offender is the sum, and
/// `constraints budgets` names the files that own it.
fn checkCountBudget(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    budget: CountBudget,
) !void {
    var total: usize = 0;
    for (snapshot.files.items) |*file| {
        if (!budget_scan.appliesTo(budget.scope, budget.region, file)) continue;
        stats.token_checks += 1;
        var counted = try budget_scan.scanFile(allocator, file, budget.measure, budget.region);
        defer counted.deinit(allocator);
        total += counted.total;
    }
    if (total <= budget.max_occurrences) return;
    try findings.append(.{
        .contract_id = contract_spec.id,
        .policy_id = policy_spec.id,
        .enforcement = contract_spec.enforcement,
        .evidence = .{ .count = .{ .actual = total, .expected = budget.max_occurrences } },
    });
}

fn checkModuleShape(
    snapshot: *const project.ProjectSnapshot,
    findings: *finding.List,
    stats: *Stats,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    policy: contract.ModuleShapePolicy,
) !void {
    switch (policy) {
        .no_definitions => |paths| for (paths) |path| {
            const id = snapshot.findFile(path) orelse return error.ContractTargetMissing;
            const file = snapshot.file(id);
            for (file.facts.definitions) |definition| {
                stats.fact_checks += 1;
                if (definition.kind == .binding) continue;
                try appendSourceFinding(findings, contract_spec, policy_spec, id, definition.name);
            }
        },
        .test_aggregator => |paths| for (paths) |path| {
            const id = snapshot.findFile(path) orelse return error.ContractTargetMissing;
            const file = snapshot.file(id);
            for (file.facts.root_declarations) |declaration| {
                stats.fact_checks += 1;
                if (declaration.kind == .test_decl or declaration.kind == .import_alias) continue;
                try appendSourceFinding(findings, contract_spec, policy_spec, id, declaration.span);
            }
        },
        .thin_entry => |entries| for (entries) |entry| {
            const id = snapshot.findFile(entry.path) orelse return error.ContractTargetMissing;
            const file = snapshot.file(id);
            for (file.facts.definitions) |definition| {
                if (definition.kind != .function) continue;
                stats.fact_checks += 1;
                const name = file.slice(definition.name);
                const allowed = findAllowedFunction(entry.allowed_functions, name) orelse {
                    try appendSourceFinding(findings, contract_spec, policy_spec, id, definition.name);
                    continue;
                };
                const line_count = declarationLineCount(file, definition.declaration);
                if (line_count > allowed.max_lines) {
                    try findings.append(.{
                        .contract_id = contract_spec.id,
                        .policy_id = policy_spec.id,
                        .enforcement = contract_spec.enforcement,
                        .primary = .{ .file = id, .span = definition.name },
                        .evidence = .{ .limit = .{ .actual = line_count, .maximum = allowed.max_lines } },
                    });
                }
            }
        },
    }
}

fn findText(file: *const project.SourceFile, needle: []const u8, region: contract.Region) ?facts.ByteSpan {
    if (region == .production and contract.isTestPath(file.path)) return null;
    var cursor: usize = 0;
    while (std.mem.indexOf(u8, file.source[cursor..], needle)) |relative| {
        const idx = cursor + relative;
        if (region == .all or !file.facts.containsTestOffset(@intCast(idx))) return .{
            .start = @intCast(idx),
            .end = @intCast(idx + needle.len),
        };
        cursor = idx + needle.len;
    }
    return null;
}

fn matchesAccessPath(path: []const u8, expected_prefix: []const u8) bool {
    if (!std.mem.startsWith(u8, path, expected_prefix)) return false;
    return path.len == expected_prefix.len or path[expected_prefix.len] == '.';
}

fn firstPathSegment(path: []const u8) []const u8 {
    const dot = std.mem.indexOfScalar(u8, path, '.') orelse return path;
    return path[0..dot];
}

fn containsDomain(domains: []const project.Domain, value: project.Domain) bool {
    for (domains) |domain| if (domain == value) return true;
    return false;
}

fn findAllowedFunction(allowed: []const contract.AllowedFunction, name: []const u8) ?contract.AllowedFunction {
    for (allowed) |item| if (std.mem.eql(u8, item.name, name)) return item;
    return null;
}

fn declarationLineCount(file: *const project.SourceFile, span: facts.ByteSpan) usize {
    if (span.end <= span.start) return 0;
    return file.lineNumber(span.end - 1) - file.lineNumber(span.start) + 1;
}

fn appendSourceFinding(
    findings: *finding.List,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    file: project.FileId,
    span: facts.ByteSpan,
) !void {
    try findings.append(.{
        .contract_id = contract_spec.id,
        .policy_id = policy_spec.id,
        .enforcement = contract_spec.enforcement,
        .primary = .{ .file = file, .span = span },
        .evidence = .{ .source = .{ .file = file, .span = span } },
    });
}

fn appendProjectFinding(
    findings: *finding.List,
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
    actual: usize,
    expected: usize,
) !void {
    try findings.append(.{
        .contract_id = contract_spec.id,
        .policy_id = policy_spec.id,
        .enforcement = contract_spec.enforcement,
        .evidence = .{ .count = .{ .actual = actual, .expected = expected } },
    });
}

fn fileId(idx: usize) project.FileId {
    return @fromBackingInt(@intCast(@as(u32, @intCast(idx))));
}

test "forbidden dependencies include transitive local import paths" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/semantic");
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.createDirPath(std.testing.io, "src/driver");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/semantic/a.zig",
        .data = "const bridge = @import(\"../common/bridge.zig\");\npub fn use() void { _ = bridge; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/bridge.zig",
        .data = "const cycle = @import(\"cycle.zig\");\nconst driver = @import(\"../driver/api.zig\");\npub fn use() void { _ = cycle; _ = driver; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/cycle.zig",
        .data = "const bridge = @import(\"bridge.zig\");\npub fn use() void { _ = bridge; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/driver/api.zig",
        .data = "pub fn run() void {}\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};
    const policy_ref = catalog.findPolicy("AR-IMP-001").?;

    try checkDependencies(
        std.testing.allocator,
        &snapshot,
        &graph,
        &findings,
        &stats,
        policy_ref.contract_spec,
        policy_ref.policy_spec,
        policy_ref.policy_spec.policy.forbidden_dependency,
    );
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    const result = findings.items.items[0];
    try std.testing.expectEqual(snapshot.findFile("src/semantic/a.zig").?, result.primary.?.file);
    try std.testing.expectEqualStrings(
        "@import(\"../common/bridge.zig\")",
        snapshot.file(result.primary.?.file).slice(result.primary.?.span),
    );
    switch (result.evidence) {
        .dependency => |dependency| try std.testing.expectEqual(
            snapshot.findFile("src/driver/api.zig").?,
            dependency.to,
        ),
        else => return error.ExpectedDependencyEvidence,
    }
}

test "non-literal imports become blocking contract findings" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const dep = @import(\"dep\" ++ \".zig\");\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};
    const policy_ref = catalog.findPolicy("PC-IMPORT-001").?;

    try checkLocalImports(
        &snapshot,
        &graph,
        &findings,
        &stats,
        policy_ref.contract_spec,
        policy_ref.policy_spec,
    );
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    try std.testing.expectEqual(contract.Enforcement.blocking, findings.items.items[0].enforcement);
    try std.testing.expectEqualStrings("PC-IMPORT-001", findings.items.items[0].policy_id);
}

test "build graph integrity rejects dynamic wiring and uncovered roots" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.createDirPath(std.testing.io, "outside");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const module_name = "Col6Forge";
        \\    const root_path = "src/root.zig";
        \\    const mod = b.addModule(module_name, .{ .root_source_file = b.path(root_path) });
        \\    const outside = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("outside/tool.zig") }) });
        \\    _ = mod; _ = outside;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "outside/tool.zig",
        .data = "pub const value = 2;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};
    const policy_ref = catalog.findPolicy("PC-BUILD-001").?;

    try checkBuildGraphIntegrity(
        &snapshot,
        &graph,
        &findings,
        &stats,
        policy_ref.contract_spec,
        policy_ref.policy_spec,
        policy_ref.policy_spec.policy.build_graph_integrity,
    );
    try std.testing.expectEqual(@as(usize, 4), findings.items.items.len);
    const build_file = snapshot.findFile("build.zig").?;
    for (findings.items.items) |result| {
        try std.testing.expectEqualStrings("PC-BUILD-001", result.policy_id);
        try std.testing.expectEqual(contract.Enforcement.blocking, result.enforcement);
        try std.testing.expectEqual(build_file, result.primary.?.file);
    }
}

test "build graph integrity reports unwired local named imports" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig") }) });
        \\    _ = mod; _ = main_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const Col6Forge = @import(\"Col6Forge\");\ntest { _ = Col6Forge; }\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};
    const policy_ref = catalog.findPolicy("PC-BUILD-001").?;

    try checkBuildGraphIntegrity(
        &snapshot,
        &graph,
        &findings,
        &stats,
        policy_ref.contract_spec,
        policy_ref.policy_spec,
        policy_ref.policy_spec.policy.build_graph_integrity,
    );
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    const result = findings.items.items[0];
    try std.testing.expectEqualStrings("PC-BUILD-001", result.policy_id);
    try std.testing.expectEqual(snapshot.findFile("src/main.zig").?, result.primary.?.file);
    try std.testing.expectEqualStrings(
        "@import(\"Col6Forge\")",
        snapshot.file(result.primary.?.file).slice(result.primary.?.span),
    );
}

test "build graph integrity rejects an empty compilation-root model" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void { _ = b; }
        ,
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};
    const policy_ref = catalog.findPolicy("PC-BUILD-001").?;

    try checkBuildGraphIntegrity(
        &snapshot,
        &graph,
        &findings,
        &stats,
        policy_ref.contract_spec,
        policy_ref.policy_spec,
        policy_ref.policy_spec.policy.build_graph_integrity,
    );
    try std.testing.expectEqual(@as(usize, 2), findings.items.items.len);
    try std.testing.expectEqual(snapshot.findFile("build.zig").?, findings.items.items[0].primary.?.file);
}

test "build graph integrity requires the repository named module seed" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const other = b.addModule("Other", .{ .root_source_file = b.path("src/root.zig") });
        \\    _ = other;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};
    const policy_ref = catalog.findPolicy("PC-BUILD-001").?;

    try checkBuildGraphIntegrity(
        &snapshot,
        &graph,
        &findings,
        &stats,
        policy_ref.contract_spec,
        policy_ref.policy_spec,
        policy_ref.policy_spec.policy.build_graph_integrity,
    );
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    try std.testing.expectEqual(snapshot.findFile("build.zig").?, findings.items.items[0].primary.?.file);
}

test "token budgets count production occurrences and ignore test blocks" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data =
        \\pub fn run() void {
        \\    _ = work() catch {};
        \\}
        \\test "quiet in tests" {
        \\    _ = work() catch {};
        \\    _ = other() catch { };
        \\}
        ,
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var stats: Stats = .{};

    const contract_spec: contract.Contract = .{
        .id = "TEST-ROT",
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
    const policy_spec: contract.PolicySpec = .{
        .id = "TEST-ROT-001",
        .title = "test",
        .policy = .{ .token_budget = .{
            .scope = .source_tree,
            .region = .production,
            .tokens = &.{ "catch", "{", "}" },
            .max_occurrences = 0,
        } },
    };

    try checkCountBudget(std.testing.allocator, &snapshot, &findings, &stats, &contract_spec, &policy_spec, .{
        .scope = .source_tree,
        .region = .production,
        .measure = .{ .tokens = &.{ "catch", "{", "}" } },
        .max_occurrences = 0,
    });
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    switch (findings.items.items[0].evidence) {
        .count => |count| {
            try std.testing.expectEqual(@as(usize, 1), count.actual);
            try std.testing.expectEqual(@as(usize, 0), count.expected);
        },
        else => return error.ExpectedCountEvidence,
    }
}
