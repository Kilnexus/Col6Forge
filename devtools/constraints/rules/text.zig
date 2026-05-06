const model = @import("../model.zig");
const helpers = @import("helpers.zig");

const compiler_case_needles = [_][]const u8{
    "tests/gcc-tests",
    "gfortran.dg/",
    "c_ptr_tests_",
    "c_loc_tests_",
    "assumed_type_",
    "inline_sum_",
};

const core_text_rules = [_]model.AuditRule{
    .{
        .id = "AR-TXT-001",
        .title = "source doc dependency",
        .kind = .forbidden_text,
        .needle = "docs/errors.md",
    },
    .{
        .id = "AR-TXT-010",
        .title = "compat mirror read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .semantic },
        .needle = "sym.compat",
    },
    .{
        .id = "AR-TXT-011",
        .title = "compat mirror read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .semantic },
        .needle = "symbol.compat",
    },
    .{
        .id = "AR-TXT-012",
        .title = "compat mirror read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .codegen },
        .needle = "sym.compat",
    },
    .{
        .id = "AR-TXT-013",
        .title = "compat mirror read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .codegen },
        .needle = "symbol.compat",
    },
    .{
        .id = "AR-TXT-014",
        .title = "legacy symbol field read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .semantic },
        .needle = "sym.type_kind",
    },
    .{
        .id = "AR-TXT-015",
        .title = "legacy symbol field read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .semantic },
        .needle = "sym.char_len",
    },
    .{
        .id = "AR-TXT-016",
        .title = "legacy symbol field read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .semantic },
        .needle = "sym.char_len_kind",
    },
    .{
        .id = "AR-TXT-017",
        .title = "legacy symbol field read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .codegen },
        .needle = "sym.type_kind",
    },
    .{
        .id = "AR-TXT-018",
        .title = "legacy symbol field read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .codegen },
        .needle = "sym.char_len",
    },
    .{
        .id = "AR-TXT-019",
        .title = "legacy symbol field read",
        .kind = .forbidden_member_access_path,
        .scope = .{ .domain = .codegen },
        .needle = "sym.char_len_kind",
    },
    .{
        .id = "AR-TXT-020",
        .title = "direct Symbol literal",
        .kind = .forbidden_text,
        .scope = .{ .domain = .semantic },
        .needle = "Symbol{",
    },
    .{
        .id = "AR-TXT-021",
        .title = "direct Symbol literal",
        .kind = .forbidden_text,
        .scope = .{ .domain = .codegen },
        .needle = "Symbol{",
    },
    .{
        .id = "AR-TXT-022",
        .title = "bare error code literal",
        .kind = .bare_error_code_literal,
        .exclude_tests = true,
        .excluded_exact_paths = &.{"src/common/error_catalog.zig"},
    },
    .{
        .id = "AR-TXT-026",
        .title = "codegen const resolver must not scan AST declarations",
        .kind = .forbidden_member_access_path,
        .scope = .{ .prefix = "src/codegen/llvm/codegen/context/support/const_eval.zig" },
        .needle = "ctx.unit.decls",
    },
    .{
        .id = "AR-TXT-027",
        .title = "codegen const resolver must not reintroduce mirrored prelude fallback helper",
        .kind = .forbidden_text,
        .scope = .{ .prefix = "src/codegen/llvm/codegen/context/support/const_eval.zig" },
        .needle = "resolveMirroredPreludeParameterConstValue",
    },
};

const frontend_gcc_case_rules = helpers.buildForbiddenTextNeedleRules(
    "AR-GCC-FE-",
    "frontend production code must not key behavior on GCC case paths",
    .{ .prefix = "src/frontend/" },
    compiler_case_needles[0..],
    true,
);

const semantic_gcc_case_rules = helpers.buildForbiddenTextNeedleRules(
    "AR-GCC-SE-",
    "semantic production code must not key behavior on GCC case paths",
    .{ .prefix = "src/semantic/" },
    compiler_case_needles[0..],
    true,
);

const codegen_gcc_case_rules = helpers.buildForbiddenTextNeedleRules(
    "AR-GCC-CG-",
    "codegen production code must not key behavior on GCC case paths",
    .{ .prefix = "src/codegen/" },
    compiler_case_needles[0..],
    true,
);

const tool_gcc_case_rules = helpers.buildForbiddenTextNeedleRules(
    "AR-GCC-TL-",
    "tool production code must not key behavior on individual GCC case names",
    .{ .prefix = "src/tools/" },
    compiler_case_needles[2..],
    true,
);

pub const file_rules =
    core_text_rules ++
    frontend_gcc_case_rules ++
    semantic_gcc_case_rules ++
    codegen_gcc_case_rules ++
    tool_gcc_case_rules;
