const std = @import("std");
const catalog = @import("../contracts/catalog.zig");
const contract = @import("../contract.zig");
const facts = @import("../facts.zig");
const finding = @import("../finding.zig");
const graph_mod = @import("../graph.zig");
const project = @import("../project.zig");

pub const PolicyContext = struct {
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
};

const RouteState = struct {
    first_call: ?facts.ByteSpan = null,
    first_alias: ?facts.ByteSpan = null,
    call_path_violation: ?facts.ByteSpan = null,
    alias_path_violation: ?facts.ByteSpan = null,
};

const SymbolIndex = std.StringHashMapUnmanaged(std.ArrayList(usize));

pub fn run(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    findings: *finding.List,
    fact_checks: *usize,
    forbidden_calls: []const PolicyContext,
    forbidden_members: []const PolicyContext,
    routes: []const PolicyContext,
    owners: []const PolicyContext,
) !void {
    var call_index: SymbolIndex = .{};
    defer deinitSymbolIndex(allocator, &call_index);
    var member_index: SymbolIndex = .{};
    defer deinitSymbolIndex(allocator, &member_index);
    var route_index: SymbolIndex = .{};
    defer deinitSymbolIndex(allocator, &route_index);
    var owner_index: SymbolIndex = .{};
    defer deinitSymbolIndex(allocator, &owner_index);

    for (forbidden_calls, 0..) |context, idx| {
        try indexSymbol(allocator, &call_index, context.policy_spec.policy.forbidden_call.symbol, idx);
    }
    for (forbidden_members, 0..) |context, idx| {
        const path = context.policy_spec.policy.forbidden_member_access.path;
        try indexSymbol(allocator, &member_index, firstPathSegment(path), idx);
    }
    for (routes, 0..) |context, idx| {
        try indexSymbol(allocator, &route_index, context.policy_spec.policy.symbol_route.symbol, idx);
    }
    for (owners, 0..) |context, idx| {
        try indexSymbol(allocator, &owner_index, context.policy_spec.policy.definition_owner.symbol, idx);
    }

    const route_states = try allocator.alloc(RouteState, routes.len);
    defer allocator.free(route_states);
    const route_scope_seen = try allocator.alloc(bool, routes.len);
    defer allocator.free(route_scope_seen);
    const call_seen = try allocator.alloc(bool, forbidden_calls.len);
    defer allocator.free(call_seen);
    const member_seen = try allocator.alloc(bool, forbidden_members.len);
    defer allocator.free(member_seen);
    const owner_counts = try allocator.alloc(usize, owners.len);
    defer allocator.free(owner_counts);
    @memset(route_scope_seen, false);
    @memset(owner_counts, 0);

    for (snapshot.files.items, 0..) |*file, file_idx| {
        for (route_states) |*state| state.* = .{};
        @memset(call_seen, false);
        @memset(member_seen, false);
        const id = fileId(file_idx);

        for (file.facts.member_accesses) |access| {
            fact_checks.* += 1;
            const indices = member_index.get(firstPathSegment(access.canonical)) orelse continue;
            for (indices.items) |policy_idx| {
                if (member_seen[policy_idx]) continue;
                const context = forbidden_members[policy_idx];
                const policy = context.policy_spec.policy.forbidden_member_access;
                if (!policy.scope.matches(file.path, file.domain) or !matchesAccessPath(access.canonical, policy.path)) continue;
                member_seen[policy_idx] = true;
                try appendSourceFinding(findings, context.contract_spec, context.policy_spec, id, access.source);
            }
        }

        for (file.facts.calls) |call| {
            fact_checks.* += 1;
            const symbol = call.callee.basename();
            if (call_index.get(symbol)) |indices| {
                for (indices.items) |policy_idx| {
                    const context = forbidden_calls[policy_idx];
                    const policy = context.policy_spec.policy.forbidden_call;
                    if (call_seen[policy_idx] or !policy.scope.matches(file.path, file.domain)) continue;
                    call_seen[policy_idx] = true;
                    try appendSourceFinding(findings, context.contract_spec, context.policy_spec, id, call.expression);
                }
            }
            if (route_index.get(symbol)) |indices| {
                for (indices.items) |policy_idx| {
                    const context = routes[policy_idx];
                    const policy = context.policy_spec.policy.symbol_route;
                    if (!routeApplies(file, policy)) continue;
                    noteCall(&route_states[policy_idx], policy.symbol, policy.requirement, call);
                }
            }
        }

        for (file.facts.aliases) |alias| {
            fact_checks.* += 1;
            const symbol = file.slice(alias.name);
            if (route_index.get(symbol)) |indices| {
                for (indices.items) |policy_idx| {
                    const context = routes[policy_idx];
                    const policy = context.policy_spec.policy.symbol_route;
                    if (!routeApplies(file, policy)) continue;
                    noteAlias(&route_states[policy_idx], policy.requirement, alias);
                }
            }
        }

        for (routes, 0..) |context, policy_idx| {
            const state = route_states[policy_idx];
            const policy = context.policy_spec.policy.symbol_route;
            if (policy.scope.matches(file.path, file.domain)) route_scope_seen[policy_idx] = true;
            if (!routeApplies(file, policy)) continue;
            const import_satisfied = if (requiredImport(policy.requirement) != null)
                hasRequiredImport(snapshot, graph, id, file, policy)
            else
                true;
            if (routeViolation(state, policy.requirement, policy.presence, import_satisfied)) |span| {
                try appendSourceFinding(findings, context.contract_spec, context.policy_spec, id, span);
            }
        }

        for (file.facts.definitions) |definition| {
            fact_checks.* += 1;
            const symbol = file.slice(definition.name);
            const indices = owner_index.get(symbol) orelse continue;
            for (indices.items) |policy_idx| {
                const context = owners[policy_idx];
                const policy = context.policy_spec.policy.definition_owner;
                if (definition.kind != policy.kind or !policy.scope.matches(file.path, file.domain)) continue;
                if (std.mem.eql(u8, file.path, policy.owner)) {
                    owner_counts[policy_idx] += 1;
                    if (owner_counts[policy_idx] > 1) {
                        try appendSourceFinding(findings, context.contract_spec, context.policy_spec, id, definition.name);
                    }
                } else {
                    try appendSourceFinding(findings, context.contract_spec, context.policy_spec, id, definition.name);
                }
            }
        }
    }

    for (routes, 0..) |context, policy_idx| {
        const policy = context.policy_spec.policy.symbol_route;
        if (policy.presence != .required or route_scope_seen[policy_idx]) continue;
        try appendProjectFinding(findings, context.contract_spec, context.policy_spec, 0, 1);
    }

    for (owners, 0..) |context, policy_idx| {
        if (owner_counts[policy_idx] != 0) continue;
        const policy = context.policy_spec.policy.definition_owner;
        if (snapshot.findFile(policy.owner)) |owner_file| {
            try appendSourceFinding(findings, context.contract_spec, context.policy_spec, owner_file, .{ .start = 0, .end = 0 });
        } else {
            try appendProjectFinding(findings, context.contract_spec, context.policy_spec, 0, 1);
        }
    }
}

fn indexSymbol(
    allocator: std.mem.Allocator,
    index: *SymbolIndex,
    symbol: []const u8,
    policy_idx: usize,
) !void {
    const result = try index.getOrPut(allocator, symbol);
    if (!result.found_existing) result.value_ptr.* = .empty;
    try result.value_ptr.append(allocator, policy_idx);
}

fn deinitSymbolIndex(allocator: std.mem.Allocator, index: *SymbolIndex) void {
    var it = index.valueIterator();
    while (it.next()) |indices| indices.deinit(allocator);
    index.deinit(allocator);
}

fn routeApplies(file: *const project.SourceFile, policy: contract.SymbolRoutePolicy) bool {
    return policy.scope.matches(file.path, file.domain) and !contract.isExactOwner(file.path, policy.owners);
}

fn noteCall(
    state: *RouteState,
    symbol: []const u8,
    requirement: contract.RouteRequirement,
    call: facts.Call,
) void {
    noteEarliest(&state.first_call, call.expression);
    const expected = switch (requirement) {
        .call => |value| value.path,
        .call_path => |value| value,
        .alias, .alias_path => symbol,
        .import => return,
    };
    if (!call.callee.complete or !std.mem.eql(u8, call.callee.canonical, expected)) {
        noteEarliest(&state.call_path_violation, call.expression);
    }
}

fn noteAlias(state: *RouteState, requirement: contract.RouteRequirement, alias: facts.Alias) void {
    noteEarliest(&state.first_alias, alias.declaration);
    const expected = switch (requirement) {
        .alias => |value| value.path,
        .alias_path => |value| value,
        .call, .call_path => {
            noteEarliest(&state.alias_path_violation, alias.declaration);
            return;
        },
        .import => return,
    };
    if (!alias.target.complete or !std.mem.eql(u8, alias.target.canonical, expected)) {
        noteEarliest(&state.alias_path_violation, alias.declaration);
    }
}

fn noteEarliest(slot: *?facts.ByteSpan, span: facts.ByteSpan) void {
    if (slot.* == null or span.start < slot.*.?.start) slot.* = span;
}

fn routeViolation(
    state: RouteState,
    requirement: contract.RouteRequirement,
    presence: contract.RoutePresence,
    import_satisfied: bool,
) ?facts.ByteSpan {
    const missing: facts.ByteSpan = .{ .start = 0, .end = 0 };
    return switch (requirement) {
        .import => if (firstRouteObservation(state)) |observation|
            if (import_satisfied) null else observation
        else if (presence == .required and !import_satisfied)
            missing
        else
            null,
        .alias, .alias_path => if (firstRouteViolation(state)) |violation|
            violation
        else if (state.first_alias) |alias_span|
            if (!import_satisfied) alias_span else null
        else if (state.first_call) |call_span|
            call_span
        else if (presence == .required)
            missing
        else
            null,
        .call, .call_path => if (firstRouteViolation(state)) |violation|
            violation
        else if (state.first_call) |call_span|
            if (!import_satisfied) call_span else null
        else if (presence == .required)
            state.first_alias orelse missing
        else
            null,
    };
}

fn firstRouteObservation(state: RouteState) ?facts.ByteSpan {
    const call = state.first_call orelse return state.first_alias;
    const alias = state.first_alias orelse return call;
    return if (call.start < alias.start) call else alias;
}

fn firstRouteViolation(state: RouteState) ?facts.ByteSpan {
    const call = state.call_path_violation orelse return state.alias_path_violation;
    const alias = state.alias_path_violation orelse return call;
    return if (call.start < alias.start) call else alias;
}

const RequiredImport = struct {
    fragment: []const u8,
    binding: ?[]const u8,
};

fn requiredImport(requirement: contract.RouteRequirement) ?RequiredImport {
    return switch (requirement) {
        .import => |fragment| .{ .fragment = fragment, .binding = null },
        .alias => |value| .{ .fragment = value.import_fragment, .binding = firstPathSegment(value.path) },
        .call => |value| .{ .fragment = value.import_fragment, .binding = firstPathSegment(value.path) },
        .alias_path, .call_path => null,
    };
}

fn hasRequiredImport(
    snapshot: *const project.ProjectSnapshot,
    graph: *const graph_mod.Graph,
    id: project.FileId,
    file: *const project.SourceFile,
    policy: contract.SymbolRoutePolicy,
) bool {
    const required = requiredImport(policy.requirement) orelse return true;
    const edges = graph.importsFrom(id);
    std.debug.assert(edges.len == file.facts.imports.len);

    for (file.facts.imports, 0..) |import, import_idx| {
        if (required.binding) |binding| {
            const actual_binding = import.binding orelse continue;
            if (!std.mem.eql(u8, file.slice(actual_binding), binding)) continue;
        }

        if (policy.owners.len == 0) {
            if (!std.mem.eql(u8, import.decoded, required.fragment)) continue;
        } else {
            const edge = edges[import_idx];
            std.debug.assert(@as(usize, edge.import_index) == import_idx);
            const target = switch (edge.target) {
                .file => |target| target,
                else => continue,
            };
            if (!contract.isExactOwner(snapshot.file(target).path, policy.owners)) continue;
        }
        return true;
    }
    return false;
}

fn matchesAccessPath(path: []const u8, expected_prefix: []const u8) bool {
    if (!std.mem.startsWith(u8, path, expected_prefix)) return false;
    return path.len == expected_prefix.len or path[expected_prefix.len] == '.';
}

fn firstPathSegment(path: []const u8) []const u8 {
    const dot = std.mem.indexOfScalar(u8, path, '.') orelse return path;
    return path[0..dot];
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

test "member access matching is segment-boundary aware" {
    try std.testing.expect(matchesAccessPath("sym.compat.type_kind", "sym.compat"));
    try std.testing.expect(matchesAccessPath("sym.char_len_kind", "sym.char_len_kind"));
    try std.testing.expect(!matchesAccessPath("sym.char_len_kind", "sym.char_len"));
}

test "route observation distinguishes required paths and rejects masked alternatives" {
    var call_state: RouteState = .{};
    noteCall(&call_state, "run", .{ .call_path = "shared.run" }, .{
        .expression = .{ .start = 4, .end = 10 },
        .callee = .{ .source = .{ .start = 4, .end = 10 }, .canonical = "local.run" },
    });
    try std.testing.expect(routeViolation(call_state, .{ .call_path = "shared.run" }, .when_used, true) != null);

    var masked_alias_state: RouteState = .{};
    noteAlias(&masked_alias_state, .{ .alias_path = "shared.run" }, .{
        .declaration = .{ .start = 12, .end = 20 },
        .name = .{ .start = 12, .end = 15 },
        .target = .{ .source = .{ .start = 16, .end = 20 }, .canonical = "shared.run" },
    });
    noteCall(&masked_alias_state, "run", .{ .alias_path = "shared.run" }, .{
        .expression = .{ .start = 24, .end = 30 },
        .callee = .{ .source = .{ .start = 24, .end = 30 }, .canonical = "evil.run" },
    });
    try std.testing.expect(routeViolation(masked_alias_state, .{ .alias_path = "shared.run" }, .required, true) != null);

    const missing_required = routeViolation(.{}, .{ .alias_path = "shared.run" }, .required, true).?;
    try std.testing.expectEqual(@as(u32, 0), missing_required.start);
    try std.testing.expectEqualStrings("owner.zig", requiredImport(.{ .import = "owner.zig" }).?.fragment);
}

test "required exact routes fail when their target file is absent" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{ .sub_path = "src/main.zig", .data = "pub fn main() void {}\n" });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var fact_checks: usize = 0;
    const route_ref = catalog.findPolicy("AR-CALL-072").?;
    const routes = [_]PolicyContext{.{ .contract_spec = route_ref.contract_spec, .policy_spec = route_ref.policy_spec }};

    try run(std.testing.allocator, &snapshot, &graph, &findings, &fact_checks, &.{}, &.{}, &routes, &.{});
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    try std.testing.expectEqualStrings("AR-CALL-072", findings.items.items[0].policy_id);
    try std.testing.expect(findings.items.items[0].primary == null);
}

test "route imports bind the expected name to the expected module" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/tools/verify_runner");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/tools/verify_runner.zig",
        .data =
        \\const cli = @import("evil.zig");
        \\const decoy = @import("verify_runner/cli.zig");
        \\const parseArgs = cli.parseArgs;
        \\pub fn main() void { _ = decoy; parseArgs(); }
        \\
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{ .sub_path = "src/tools/evil.zig", .data = "pub fn parseArgs() void {}\n" });
    try tmp.dir.writeFile(std.testing.io, .{ .sub_path = "src/tools/verify_runner/cli.zig", .data = "pub fn parseArgs() void {}\n" });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    var findings = finding.List.init(std.testing.allocator);
    defer findings.deinit();
    var fact_checks: usize = 0;
    const route_ref = catalog.findPolicy("AR-CALL-072").?;
    const routes = [_]PolicyContext{.{ .contract_spec = route_ref.contract_spec, .policy_spec = route_ref.policy_spec }};

    try run(std.testing.allocator, &snapshot, &graph, &findings, &fact_checks, &.{}, &.{}, &routes, &.{});
    try std.testing.expectEqual(@as(usize, 1), findings.items.items.len);
    try std.testing.expectEqualStrings("AR-CALL-072", findings.items.items[0].policy_id);
}
