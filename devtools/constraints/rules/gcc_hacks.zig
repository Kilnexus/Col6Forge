const model = @import("../model.zig");

const compiler_case_needles = [_][]const u8{
    "tests/gcc-tests",
    "gfortran.dg/",
    "c_ptr_tests_",
    "c_loc_tests_",
    "assumed_type_",
    "inline_sum_",
};

fn buildRules(
    comptime id_prefix: []const u8,
    comptime title: []const u8,
    comptime scope: model.Scope,
    comptime needles: []const []const u8,
) [needles.len]model.AuditRule {
    var rules: [needles.len]model.AuditRule = undefined;
    inline for (needles, 0..) |needle, idx| {
        rules[idx] = .{
            .id = id_prefix ++ comptimeNumber(idx + 1),
            .title = title,
            .kind = .forbidden_text,
            .scope = scope,
            .needle = needle,
            .exclude_tests = true,
        };
    }
    return rules;
}

fn comptimeNumber(comptime value: usize) []const u8 {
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

const frontend_rules = buildRules(
    "AR-GCC-FE-",
    "frontend production code must not key behavior on GCC case paths",
    .{ .prefix = "src/frontend/" },
    compiler_case_needles[0..],
);

const semantic_rules = buildRules(
    "AR-GCC-SE-",
    "semantic production code must not key behavior on GCC case paths",
    .{ .prefix = "src/semantic/" },
    compiler_case_needles[0..],
);

const codegen_rules = buildRules(
    "AR-GCC-CG-",
    "codegen production code must not key behavior on GCC case paths",
    .{ .prefix = "src/codegen/" },
    compiler_case_needles[0..],
);

const tool_case_rules = buildRules(
    "AR-GCC-TL-",
    "tool production code must not key behavior on individual GCC case names",
    .{ .prefix = "src/tools/" },
    compiler_case_needles[2..],
);

pub const file_rules =
    frontend_rules ++
    semantic_rules ++
    codegen_rules ++
    tool_case_rules;
