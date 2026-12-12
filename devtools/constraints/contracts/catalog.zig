const std = @import("std");
const contract = @import("../contract.zig");
const owners = @import("owners.zig");
const public = @import("public.zig");
const routes = @import("routes.zig");
const static = @import("static.zig");

pub const all = public.all ++ static.all ++ owners.all ++ routes.all;

/// 184 migrated file policies + one project policy + four named
/// specialized rules + duplicate/domain snapshot invariants + local import,
/// Build-root, and context-aware named-module graph integrity + ten rot
/// ratchets + one dead-code reachability rule.
pub const expected_policy_count: usize = 204;

pub const PolicyRef = struct {
    contract_spec: *const contract.Contract,
    policy_spec: *const contract.PolicySpec,
};

pub fn validate() !void {
    if (policyCount() != expected_policy_count) return error.IncompleteContractMigration;

    for (all, 0..) |item, idx| {
        try validateContract(item);
        for (all[idx + 1 ..]) |other| {
            if (std.mem.eql(u8, item.id, other.id)) return error.DuplicateContractId;
        }
        switch (item.parent) {
            .none => {},
            .contract => |parent_id| {
                if (findContract(parent_id) == null) return error.UnknownParentContract;
                if (std.mem.eql(u8, item.id, parent_id)) return error.SelfParentContract;
            },
        }
    }

    var duplicate_budget_policies: usize = 0;
    for (all, 0..) |item, contract_idx| {
        for (item.policies, 0..) |policy, policy_idx| {
            try validatePolicy(policy);
            switch (policy.policy) {
                .duplicate_budget => duplicate_budget_policies += 1,
                else => {},
            }
            for (item.policies[policy_idx + 1 ..]) |other| {
                if (std.mem.eql(u8, policy.id, other.id)) return error.DuplicatePolicyId;
            }
            for (all[contract_idx + 1 ..]) |other_contract| {
                for (other_contract.policies) |other_policy| {
                    if (std.mem.eql(u8, policy.id, other_policy.id)) return error.DuplicatePolicyId;
                }
            }
        }
    }
    if (duplicate_budget_policies != 1) return error.ExpectedOneDuplicateBudgetPolicy;
}

pub fn policyCount() usize {
    var count: usize = 0;
    for (all) |item| count += item.policies.len;
    return count;
}

pub fn childPolicyCount(parent_id: []const u8) usize {
    var count: usize = 0;
    for (all) |item| switch (item.parent) {
        .none => {},
        .contract => |candidate| {
            if (std.mem.eql(u8, candidate, parent_id)) count += item.policies.len;
        },
    };
    return count;
}

pub fn findContract(id: []const u8) ?*const contract.Contract {
    for (all, 0..) |item, idx| {
        if (std.mem.eql(u8, item.id, id)) return &all[idx];
    }
    return null;
}

pub fn findPolicy(id: []const u8) ?PolicyRef {
    for (all, 0..) |item, contract_idx| {
        for (item.policies, 0..) |policy, policy_idx| {
            if (std.mem.eql(u8, policy.id, id)) return .{
                .contract_spec = &all[contract_idx],
                .policy_spec = &all[contract_idx].policies[policy_idx],
            };
        }
    }
    return null;
}

pub fn duplicateBudgetPolicy() contract.DuplicateBudgetPolicy {
    for (all) |item| {
        for (item.policies) |spec| switch (spec.policy) {
            .duplicate_budget => |policy| return policy,
            else => {},
        };
    }
    unreachable;
}

fn validateContract(item: contract.Contract) !void {
    if (item.id.len == 0 or item.summary.len == 0 or item.rationale.len == 0) {
        return error.IncompleteContract;
    }
    if (item.primary_gates.len == 0) return error.ContractMissingPrimaryGate;
    for (item.primary_gates) |primary| {
        for (item.secondary_gates) |secondary| {
            if (primary == secondary) return error.DuplicateContractGateRole;
        }
    }
    if (item.visibility == .public and !std.mem.startsWith(u8, item.id, "DC-")) {
        return error.InvalidPublicContractId;
    }
    if (item.visibility == .internal and !std.mem.startsWith(u8, item.id, "PC-")) {
        return error.InvalidInternalContractId;
    }
}

fn validatePolicy(spec: contract.PolicySpec) !void {
    if (spec.id.len == 0 or spec.title.len == 0) return error.IncompletePolicy;
    switch (spec.policy) {
        .forbidden_text => |policy| {
            if (policy.needle.len == 0) return error.EmptyTextNeedle;
        },
        .owned_text => |policy| {
            if (policy.needle.len == 0 or policy.owners.len == 0) return error.IncompleteTextOwnership;
            try validateExactPaths(policy.owners);
        },
        .forbidden_member_access => |policy| if (policy.path.len == 0) return error.EmptyMemberPath,
        .forbidden_import_fragment => |policy| if (policy.fragment.len == 0) return error.EmptyImportFragment,
        .forbidden_dependency => |policy| {
            if (policy.from.len == 0 or policy.forbidden_targets.len == 0) return error.IncompleteDependencyPolicy;
        },
        .forbidden_call => |policy| if (policy.symbol.len == 0) return error.EmptyCallSymbol,
        .symbol_route => |policy| {
            if (policy.symbol.len == 0) return error.EmptyRouteSymbol;
            try validateExactPaths(policy.owners);
            if (policy.presence == .required) switch (policy.scope) {
                .exact => {},
                else => return error.RequiredRouteMustHaveExactScope,
            };
            switch (policy.requirement) {
                .import => |value| if (value.len == 0) return error.EmptyRouteImport,
                .alias => |value| if (value.import_fragment.len == 0 or value.path.len == 0) return error.IncompleteAliasRoute,
                .call => |value| if (value.import_fragment.len == 0 or value.path.len == 0) return error.IncompleteCallRoute,
                .alias_path => |value| if (value.len == 0) return error.EmptyAliasRoute,
                .call_path => |value| if (value.len == 0) return error.EmptyCallRoute,
            }
        },
        .definition_owner => |policy| {
            if (policy.symbol.len == 0 or policy.owner.len == 0) return error.IncompleteDefinitionOwner;
        },
        .bare_error_code => |policy| if (policy.catalog_owner.len == 0) return error.MissingErrorCatalogOwner,
        .file_budget => |policy| if (policy.max_lines == 0) return error.InvalidFileBudget,
        .token_budget => |policy| {
            if (policy.tokens.len == 0) return error.EmptyTokenBudgetPattern;
            for (policy.tokens) |token_text| {
                if (token_text.len == 0) return error.EmptyTokenBudgetPattern;
            }
        },
        .comment_budget => |policy| {
            if (policy.needles.len == 0) return error.EmptyCommentBudgetPattern;
            for (policy.needles) |needle| {
                if (needle.len == 0) return error.EmptyCommentBudgetPattern;
            }
        },
        .reachability => |policy| try validateExactPaths(policy.allowed_orphans),
        .module_shape => |policy| switch (policy) {
            .no_definitions => |paths| try validateExactPaths(paths),
            .test_aggregator => |paths| try validateExactPaths(paths),
            .thin_entry => |entries| {
                if (entries.len == 0) return error.EmptyThinEntryPolicy;
                for (entries) |entry| {
                    if (entry.path.len == 0 or entry.allowed_functions.len == 0) return error.IncompleteThinEntry;
                    for (entry.allowed_functions) |allowed| {
                        if (allowed.name.len == 0 or allowed.max_lines == 0) return error.IncompleteAllowedFunction;
                    }
                }
            },
        },
        .duplicate_budget => |policy| {
            if (policy.root_prefix.len == 0 or policy.min_normalized_len == 0) return error.InvalidDuplicateBudget;
            if (policy.blocking_mode == policy.advisory_mode) return error.DuplicateFingerprintModes;
        },
        .build_graph_integrity => |policy| {
            if (policy.required_named_modules.len == 0) return error.MissingRequiredNamedModule;
            for (policy.required_named_modules, 0..) |name, idx| {
                if (name.len == 0) return error.EmptyRequiredNamedModule;
                for (policy.required_named_modules[idx + 1 ..]) |other| {
                    if (std.mem.eql(u8, name, other)) return error.DuplicateRequiredNamedModule;
                }
            }
        },
        .catalog_integrity, .domain_coverage, .local_import_integrity => {},
    }
}

fn validateExactPaths(paths: []const []const u8) !void {
    for (paths, 0..) |path, idx| {
        if (path.len == 0 or std.fs.path.isAbsolute(path)) return error.InvalidExactPath;
        for (paths[idx + 1 ..]) |other| {
            if (std.mem.eql(u8, path, other)) return error.DuplicateExactPath;
        }
    }
}

test "project contract catalog is complete and valid" {
    try validate();
    try std.testing.expectEqual(expected_policy_count, policyCount());
    try std.testing.expect(findContract("DC-A-001") != null);
    try std.testing.expect(findPolicy("AR-OWN-060") != null);
    try std.testing.expect(findPolicy("PC-DUP-001") != null);
    try std.testing.expect(findPolicy("PC-BUILD-001") != null);
    _ = duplicateBudgetPolicy();
    const required_route = findPolicy("AR-CALL-072").?.policy_spec.policy.symbol_route;
    try std.testing.expectEqual(contract.RoutePresence.required, required_route.presence);
}
