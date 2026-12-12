const std = @import("std");
const facts = @import("facts.zig");
const project = @import("project.zig");

pub const ConstraintClass = enum {
    a_static_forbidden,
    b_unified_model,
    c_structured_diagnostic,
    d_behavior_boundary,
    e_process,
    f_review,
    internal_architecture,
};

pub const Visibility = enum {
    public,
    internal,
};

pub const Enforcement = enum {
    blocking,
    advisory,
    manual,
};

pub const Gate = enum {
    project_contracts,
    unit_tests,
    integration_tests,
    semantic_tests,
    codegen_tests,
    golden,
    diagnostic_golden,
    abi_regression,
    verify,
    path_based_ci,
    pr_checklist,
    review_checklist,
};

pub const Parent = union(enum) {
    none,
    contract: []const u8,
};

/// A semantic source selection. `source_tree` means `src/**`; it is not a
/// scanner exemption. `partition` names a root whose delegated subtrees are
/// governed by their own route contracts.
pub const Scope = union(enum) {
    all_scanned,
    source_tree,
    domain: project.Domain,
    prefix: []const u8,
    exact: []const u8,
    partition: TreePartition,

    pub fn matches(self: Scope, path: []const u8, domain: project.Domain) bool {
        return switch (self) {
            .all_scanned => true,
            .source_tree => std.mem.startsWith(u8, path, "src/"),
            .domain => |expected| domain == expected,
            .prefix => |prefix| std.mem.startsWith(u8, path, prefix),
            .exact => |exact| std.mem.eql(u8, path, exact),
            .partition => |partition| partition.matches(path),
        };
    }
};

pub const TreePartition = struct {
    root: []const u8,
    delegated_subtrees: []const []const u8,

    pub fn matches(self: TreePartition, path: []const u8) bool {
        if (!std.mem.startsWith(u8, path, self.root)) return false;
        for (self.delegated_subtrees) |subtree| {
            if (std.mem.startsWith(u8, path, subtree)) return false;
        }
        return true;
    }
};

pub const Region = enum {
    all,
    production,
};

pub const TextPolicy = struct {
    scope: Scope,
    region: Region,
    needle: []const u8,
};

/// The named text may occur only in the exact owning files. This replaces
/// whole-file bypass lists with a policy-local ownership statement.
pub const OwnedTextPolicy = struct {
    scope: Scope,
    region: Region,
    needle: []const u8,
    owners: []const []const u8,
};

pub const MemberAccessPolicy = struct {
    scope: Scope,
    path: []const u8,
};

pub const ImportFragmentPolicy = struct {
    scope: Scope,
    fragment: []const u8,
};

pub const DependencyPolicy = struct {
    from: []const project.Domain,
    forbidden_targets: []const project.Domain,
};

pub const CallPolicy = struct {
    scope: Scope,
    symbol: []const u8,
};

pub const RouteRequirement = union(enum) {
    import: []const u8,
    alias: struct {
        import_fragment: []const u8,
        path: []const u8,
    },
    call: struct {
        import_fragment: []const u8,
        path: []const u8,
    },
    alias_path: []const u8,
    call_path: []const u8,
};

pub const RoutePresence = enum {
    when_used,
    required,
};

pub const SymbolRoutePolicy = struct {
    scope: Scope,
    symbol: []const u8,
    owners: []const []const u8,
    requirement: RouteRequirement,
    presence: RoutePresence = .when_used,
};

pub const DefinitionOwnerPolicy = struct {
    scope: Scope,
    symbol: []const u8,
    kind: facts.DefinitionKind,
    owner: []const u8,
};

pub const BareErrorCodePolicy = struct {
    scope: Scope,
    region: Region,
    catalog_owner: []const u8,
};

pub const FileBudgetPolicy = struct {
    scope: Scope,
    max_lines: usize,
};

/// A ratchet over token sequences: the pattern may occur at most
/// `max_occurrences` times in the selected region. Patterns are Zig token texts,
/// so formatting never changes the count and comments and strings never match.
pub const TokenBudgetPolicy = struct {
    scope: Scope,
    region: Region,
    tokens: []const []const u8,
    max_occurrences: usize,
};

/// A ratchet over comment words: the words may occur at most `max_occurrences`
/// times in comments of the selected region, never in code or strings.
pub const CommentBudgetPolicy = struct {
    scope: Scope,
    region: Region,
    needles: []const []const u8,
    max_occurrences: usize,
};

/// A structural reachability rule: every selected file must be reachable from a
/// build-root source file through local imports. `allowed_orphans` freezes the
/// debt that exists today; a stale entry is reported as advice, never silently
/// kept.
pub const ReachabilityPolicy = struct {
    scope: Scope,
    allowed_orphans: []const []const u8,
};

pub const AllowedFunction = struct {
    name: []const u8,
    max_lines: usize,
};

pub const ModuleShapePolicy = union(enum) {
    no_definitions: []const []const u8,
    test_aggregator: []const []const u8,
    thin_entry: []const ThinEntry,
};

pub const ThinEntry = struct {
    path: []const u8,
    allowed_functions: []const AllowedFunction,
};

pub const DuplicateBudgetPolicy = struct {
    root_prefix: []const u8,
    min_normalized_len: usize,
    blocking_mode: facts.FingerprintMode,
    advisory_mode: facts.FingerprintMode,
};

pub const BuildGraphPolicy = struct {
    required_named_modules: []const []const u8,
};

pub const Policy = union(enum) {
    forbidden_text: TextPolicy,
    owned_text: OwnedTextPolicy,
    forbidden_member_access: MemberAccessPolicy,
    forbidden_import_fragment: ImportFragmentPolicy,
    forbidden_dependency: DependencyPolicy,
    forbidden_call: CallPolicy,
    symbol_route: SymbolRoutePolicy,
    definition_owner: DefinitionOwnerPolicy,
    bare_error_code: BareErrorCodePolicy,
    catalog_integrity,
    file_budget: FileBudgetPolicy,
    token_budget: TokenBudgetPolicy,
    comment_budget: CommentBudgetPolicy,
    reachability: ReachabilityPolicy,
    module_shape: ModuleShapePolicy,
    duplicate_budget: DuplicateBudgetPolicy,
    domain_coverage,
    local_import_integrity,
    build_graph_integrity: BuildGraphPolicy,
};

pub const PolicySpec = struct {
    id: []const u8,
    title: []const u8,
    policy: Policy,
};

pub const Activation = union(enum) {
    always,
    paths: []const Scope,
};

pub const Contract = struct {
    id: []const u8,
    summary: []const u8,
    rationale: []const u8,
    class: ConstraintClass,
    visibility: Visibility,
    enforcement: Enforcement,
    parent: Parent,
    primary_gates: []const Gate,
    secondary_gates: []const Gate,
    activation: Activation,
    policies: []const PolicySpec,
};

pub fn isExactOwner(path: []const u8, owners: []const []const u8) bool {
    for (owners) |owner| {
        if (std.mem.eql(u8, path, owner)) return true;
    }
    return false;
}

pub fn isTestPath(path: []const u8) bool {
    return std.mem.indexOf(u8, path, "/tests/") != null or
        std.mem.endsWith(u8, path, "/tests.zig") or
        std.mem.endsWith(u8, path, "_tests.zig");
}

pub fn classLabel(class: ConstraintClass) []const u8 {
    return switch (class) {
        .a_static_forbidden => "A: Static Forbidden Pattern",
        .b_unified_model => "B: Unified Model Entry",
        .c_structured_diagnostic => "C: Structured Diagnostic",
        .d_behavior_boundary => "D: Behavior Boundary",
        .e_process => "E: Process Constraint",
        .f_review => "F: Review Constraint",
        .internal_architecture => "Internal Architecture",
    };
}

pub fn gateLabel(gate: Gate) []const u8 {
    return switch (gate) {
        .project_contracts => "project-contract check",
        .unit_tests => "unit tests",
        .integration_tests => "integration tests",
        .semantic_tests => "semantic tests",
        .codegen_tests => "codegen tests",
        .golden => "golden",
        .diagnostic_golden => "diagnostic golden",
        .abi_regression => "ABI regression",
        .verify => "verify",
        .path_based_ci => "path-based CI",
        .pr_checklist => "PR checklist",
        .review_checklist => "review checklist",
    };
}

pub fn enforcementLabel(enforcement: Enforcement) []const u8 {
    return switch (enforcement) {
        .blocking => "blocking",
        .advisory => "advisory",
        .manual => "non-automatic",
    };
}

test "tree partitions name delegated architecture subtrees" {
    const scope: Scope = .{ .partition = .{
        .root = "src/runtime/",
        .delegated_subtrees = &.{"src/runtime/facade/"},
    } };
    try std.testing.expect(scope.matches("src/runtime/core.zig", .runtime));
    try std.testing.expect(!scope.matches("src/runtime/facade/io.zig", .runtime));
}
