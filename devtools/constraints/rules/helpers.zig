const model = @import("../model.zig");

pub const UsageSpec = struct {
    id: []const u8,
    symbol_name: []const u8,
    import_fragment: ?[]const u8 = null,
    call_path: ?[]const u8 = null,
    alias_path: ?[]const u8 = null,
};

pub fn buildUsageRules(
    comptime title: []const u8,
    comptime scope: model.Scope,
    comptime specs: []const UsageSpec,
    comptime excluded_exact_paths: []const []const u8,
    comptime excluded_path_prefixes: []const []const u8,
) [specs.len]model.AuditRule {
    var rules: [specs.len]model.AuditRule = undefined;
    inline for (specs, 0..) |spec, idx| {
        rules[idx] = .{
            .id = spec.id,
            .title = title,
            .kind = .owned_symbol_usage,
            .scope = scope,
            .needle = spec.import_fragment,
            .symbol_name = spec.symbol_name,
            .call_path = spec.call_path,
            .alias_path = spec.alias_path,
            .excluded_exact_paths = excluded_exact_paths,
            .excluded_path_prefixes = excluded_path_prefixes,
        };
    }
    return rules;
}

pub const OwnerSpec = struct {
    id: []const u8,
    title: []const u8,
    symbol_name: []const u8,
    definition_kind: model.DefinitionKind,
    owner_exact_path: []const u8,
};

pub fn buildOwnerRules(
    comptime scope: model.Scope,
    comptime specs: []const OwnerSpec,
) [specs.len]model.AuditRule {
    var rules: [specs.len]model.AuditRule = undefined;
    inline for (specs, 0..) |spec, idx| {
        rules[idx] = .{
            .id = spec.id,
            .title = spec.title,
            .kind = .owned_symbol_definition,
            .scope = scope,
            .symbol_name = spec.symbol_name,
            .owner_exact_path = spec.owner_exact_path,
            .definition_kind = spec.definition_kind,
        };
    }
    return rules;
}

pub fn buildForbiddenTextNeedleRules(
    comptime id_prefix: []const u8,
    comptime title: []const u8,
    comptime scope: model.Scope,
    comptime needles: []const []const u8,
    comptime exclude_tests: bool,
) [needles.len]model.AuditRule {
    var rules: [needles.len]model.AuditRule = undefined;
    inline for (needles, 0..) |needle, idx| {
        rules[idx] = .{
            .id = id_prefix ++ comptimeNumber3(idx + 1),
            .title = title,
            .kind = .forbidden_text,
            .scope = scope,
            .needle = needle,
            .exclude_tests = exclude_tests,
        };
    }
    return rules;
}

fn comptimeNumber3(comptime value: usize) []const u8 {
    return switch (value) {
        1 => "001",
        2 => "002",
        3 => "003",
        4 => "004",
        5 => "005",
        6 => "006",
        else => @compileError("extend rule id renderer"),
    };
}
