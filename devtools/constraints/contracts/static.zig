const contract = @import("../contract.zig");

const source_architecture_policies = [_]contract.PolicySpec{
    .{
        .id = "AR-TXT-001",
        .title = "source doc dependency",
        .policy = .{ .owned_text = .{
            .scope = .source_tree,
            .region = .all,
            .needle = "docs/errors.md",
            .owners = &.{"src/tools/error_catalog_docgen.zig"},
        } },
    },
    .{ .id = "AR-TXT-010", .title = "compat mirror read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .semantic }, .path = "sym.compat" } } },
    .{ .id = "AR-TXT-011", .title = "compat mirror read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .semantic }, .path = "symbol.compat" } } },
    .{ .id = "AR-TXT-012", .title = "compat mirror read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .codegen }, .path = "sym.compat" } } },
    .{ .id = "AR-TXT-013", .title = "compat mirror read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .codegen }, .path = "symbol.compat" } } },
    .{ .id = "AR-TXT-014", .title = "legacy symbol field read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .semantic }, .path = "sym.type_kind" } } },
    .{ .id = "AR-TXT-015", .title = "legacy symbol field read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .semantic }, .path = "sym.char_len" } } },
    .{ .id = "AR-TXT-016", .title = "legacy symbol field read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .semantic }, .path = "sym.char_len_kind" } } },
    .{ .id = "AR-TXT-017", .title = "legacy symbol field read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .codegen }, .path = "sym.type_kind" } } },
    .{ .id = "AR-TXT-018", .title = "legacy symbol field read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .codegen }, .path = "sym.char_len" } } },
    .{ .id = "AR-TXT-019", .title = "legacy symbol field read", .policy = .{ .forbidden_member_access = .{ .scope = .{ .domain = .codegen }, .path = "sym.char_len_kind" } } },
    .{
        .id = "AR-TXT-020",
        .title = "direct Symbol literal",
        .policy = .{ .owned_text = .{
            .scope = .{ .domain = .semantic },
            .region = .all,
            .needle = "Symbol{",
            .owners = &.{"src/semantic/symbol/entity.zig"},
        } },
    },
    .{
        .id = "AR-TXT-021",
        .title = "direct Symbol literal",
        .policy = .{ .owned_text = .{
            .scope = .{ .domain = .codegen },
            .region = .all,
            .needle = "Symbol{",
            .owners = &.{"src/semantic/symbol/entity.zig"},
        } },
    },
    .{ .id = "AR-TXT-026", .title = "codegen const resolver must not scan AST declarations", .policy = .{ .forbidden_member_access = .{ .scope = .{ .exact = "src/codegen/llvm/codegen/context/support/const_eval.zig" }, .path = "ctx.unit.decls" } } },
    .{ .id = "AR-TXT-027", .title = "codegen const resolver must not reintroduce mirrored prelude fallback helper", .policy = .{ .forbidden_text = .{ .scope = .{ .exact = "src/codegen/llvm/codegen/context/support/const_eval.zig" }, .region = .all, .needle = "resolveMirroredPreludeParameterConstValue" } } },

    .{ .id = "AR-TXT-002", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitWriteFormatted" } } },
    .{ .id = "AR-TXT-003", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitReadFormatted" } } },
    .{ .id = "AR-TXT-004", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitSpecialFormattedWrite" } } },
    .{ .id = "AR-TXT-005", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitWriteDynamicFormat" } } },
    .{ .id = "AR-TXT-006", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitReadDynamicFormat" } } },
    .{ .id = "AR-TXT-007", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "streamFormatSource" } } },
    .{ .id = "AR-TXT-008", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitWriteFormattedStreamPrepared" } } },
    .{ .id = "AR-TXT-009", .title = "legacy formatted entry call", .policy = .{ .forbidden_call = .{ .scope = .source_tree, .symbol = "emitReadFormattedStreamPrepared" } } },

    .{ .id = "AR-IMP-001", .title = "semantic layer must not import driver code", .policy = .{ .forbidden_dependency = .{ .from = &.{.semantic}, .forbidden_targets = &.{.driver} } } },
    .{ .id = "AR-IMP-002", .title = "codegen layer must not import driver code", .policy = .{ .forbidden_dependency = .{ .from = &.{.codegen}, .forbidden_targets = &.{.driver} } } },
    .{
        .id = "AR-IMP-005",
        .title = "compiler mainline must not import tooling code",
        .policy = .{ .forbidden_dependency = .{
            .from = &.{ .root_entry, .ast, .common, .format, .frontend, .semantic, .hir, .codegen, .driver, .runtime, .scratch },
            .forbidden_targets = &.{.tools},
        } },
    },
    .{
        .id = "AR-SEM-ENTRY-008",
        .title = "allow_argument_mismatch must stay on the explicit pipeline option chain",
        .policy = .{ .owned_text = .{
            .scope = .source_tree,
            .region = .production,
            .needle = "allow_argument_mismatch",
            .owners = &.{
                "src/driver/pipeline/types.zig",
                "src/driver/pipeline/emit.zig",
                "src/tools/gcc_dg_runner/directives.zig",
                "src/tools/gcc_dg_runner/process.zig",
                "src/semantic/split/api/analyze.zig",
                "src/semantic/split/api/types.zig",
                "src/semantic/analysis/context.zig",
                "src/semantic/analysis/check_statements/procedure_calls/support/implicit_external.zig",
            },
        } },
    },
};

const external_case_policies = [_]contract.PolicySpec{
    .{ .id = "AR-GCC-FE-001", .title = "frontend production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/frontend/" }, .region = .production, .needle = "tests/gcc-tests" } } },
    .{ .id = "AR-GCC-FE-002", .title = "frontend production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/frontend/" }, .region = .production, .needle = "gfortran.dg/" } } },
    .{ .id = "AR-GCC-FE-003", .title = "frontend production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/frontend/" }, .region = .production, .needle = "c_ptr_tests_" } } },
    .{ .id = "AR-GCC-FE-004", .title = "frontend production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/frontend/" }, .region = .production, .needle = "c_loc_tests_" } } },
    .{ .id = "AR-GCC-FE-005", .title = "frontend production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/frontend/" }, .region = .production, .needle = "assumed_type_" } } },
    .{ .id = "AR-GCC-FE-006", .title = "frontend production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/frontend/" }, .region = .production, .needle = "inline_sum_" } } },
    .{ .id = "AR-GCC-SE-001", .title = "semantic production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/semantic/" }, .region = .production, .needle = "tests/gcc-tests" } } },
    .{ .id = "AR-GCC-SE-002", .title = "semantic production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/semantic/" }, .region = .production, .needle = "gfortran.dg/" } } },
    .{ .id = "AR-GCC-SE-003", .title = "semantic production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/semantic/" }, .region = .production, .needle = "c_ptr_tests_" } } },
    .{ .id = "AR-GCC-SE-004", .title = "semantic production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/semantic/" }, .region = .production, .needle = "c_loc_tests_" } } },
    .{ .id = "AR-GCC-SE-005", .title = "semantic production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/semantic/" }, .region = .production, .needle = "assumed_type_" } } },
    .{ .id = "AR-GCC-SE-006", .title = "semantic production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/semantic/" }, .region = .production, .needle = "inline_sum_" } } },
    .{ .id = "AR-GCC-CG-001", .title = "codegen production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/codegen/" }, .region = .production, .needle = "tests/gcc-tests" } } },
    .{ .id = "AR-GCC-CG-002", .title = "codegen production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/codegen/" }, .region = .production, .needle = "gfortran.dg/" } } },
    .{ .id = "AR-GCC-CG-003", .title = "codegen production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/codegen/" }, .region = .production, .needle = "c_ptr_tests_" } } },
    .{ .id = "AR-GCC-CG-004", .title = "codegen production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/codegen/" }, .region = .production, .needle = "c_loc_tests_" } } },
    .{ .id = "AR-GCC-CG-005", .title = "codegen production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/codegen/" }, .region = .production, .needle = "assumed_type_" } } },
    .{ .id = "AR-GCC-CG-006", .title = "codegen production code must not key behavior on GCC case paths", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/codegen/" }, .region = .production, .needle = "inline_sum_" } } },
    .{ .id = "AR-GCC-TL-001", .title = "tool production code must not key behavior on individual GCC case names", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/tools/" }, .region = .production, .needle = "c_ptr_tests_" } } },
    .{ .id = "AR-GCC-TL-002", .title = "tool production code must not key behavior on individual GCC case names", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/tools/" }, .region = .production, .needle = "c_loc_tests_" } } },
    .{ .id = "AR-GCC-TL-003", .title = "tool production code must not key behavior on individual GCC case names", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/tools/" }, .region = .production, .needle = "assumed_type_" } } },
    .{ .id = "AR-GCC-TL-004", .title = "tool production code must not key behavior on individual GCC case names", .policy = .{ .forbidden_text = .{ .scope = .{ .prefix = "src/tools/" }, .region = .production, .needle = "inline_sum_" } } },
};

const diagnostic_policies = [_]contract.PolicySpec{
    .{ .id = "AR-TXT-022", .title = "bare error code literal", .policy = .{ .bare_error_code = .{ .scope = .source_tree, .region = .production, .catalog_owner = "src/common/error_catalog.zig" } } },
    .{ .id = "AR-IMP-003", .title = "semantic analysis must not import compat diagnostic storage", .policy = .{ .forbidden_import_fragment = .{ .scope = .{ .prefix = "src/semantic/analysis" }, .fragment = "compat_diagnostic_storage.zig" } } },
    .{ .id = "AR-IMP-004", .title = "codegen must not import compat diagnostic storage", .policy = .{ .forbidden_import_fragment = .{ .scope = .{ .domain = .codegen }, .fragment = "compat_diagnostic_storage.zig" } } },
    .{ .id = "AR-IMP-006", .title = "driver must not import compat diagnostic storage", .policy = .{ .forbidden_import_fragment = .{ .scope = .{ .domain = .driver }, .fragment = "compat_diagnostic_storage.zig" } } },
    .{ .id = "AR-IMP-007", .title = "tools must not import compat diagnostic storage", .policy = .{ .forbidden_import_fragment = .{ .scope = .{ .domain = .tools }, .fragment = "compat_diagnostic_storage.zig" } } },
    .{ .id = "AR-IMP-008", .title = "frontend parser must not import compat diagnostic storage", .policy = .{ .forbidden_import_fragment = .{ .scope = .{ .prefix = "src/frontend/parser/" }, .fragment = "compat_diagnostic_storage.zig" } } },
    .{ .id = "AR-TXT-023", .title = "driver must not publish compat diagnostics", .policy = .{ .forbidden_call = .{ .scope = .{ .domain = .driver }, .symbol = "publishCompatFromBag" } } },
    .{ .id = "AR-TXT-024", .title = "tools must not publish compat diagnostics", .policy = .{ .forbidden_call = .{ .scope = .{ .domain = .tools }, .symbol = "publishCompatFromBag" } } },
    .{ .id = "AR-TXT-025", .title = "frontend parser must not publish compat diagnostics", .policy = .{ .forbidden_call = .{ .scope = .{ .prefix = "src/frontend/parser/" }, .symbol = "publishCompatFromBag" } } },
};

const catalog_policies = [_]contract.PolicySpec{
    .{ .id = "AR-CAT-001", .title = "error catalog consistency", .policy = .{ .catalog_integrity = {} } },
};

const structure_policies = [_]contract.PolicySpec{
    .{ .id = "AR-LINE-001", .title = "single code files must stay within the hard line budget", .policy = .{ .file_budget = .{ .scope = .all_scanned, .max_lines = 1000 } } },
    .{
        .id = "AR-AST-001",
        .title = "facade entry must stay implementation-free",
        .policy = .{ .module_shape = .{ .no_definitions = &.{
            "src/semantic/analysis/mod.zig",
            "src/semantic/tests/legacy_common_equivalence_tests.zig",
            "src/codegen/llvm/codegen/module/tests.zig",
            "src/codegen/llvm/codegen/expression/tests/mod.zig",
            "src/frontend/parser/root/tests.zig",
            "src/frontend/parser/stmt/tests.zig",
            "src/driver/pipeline/tests.zig",
        } } },
    },
    .{
        .id = "AR-AST-002",
        .title = "thin entry must keep only approved thin local functions",
        .policy = .{ .module_shape = .{ .thin_entry = &.{
            .{ .path = "src/tools/verify_runner.zig", .allowed_functions = &.{.{ .name = "main", .max_lines = 180 }} },
            .{ .path = "src/tools/gcc_dg_runner.zig", .allowed_functions = &.{.{ .name = "main", .max_lines = 120 }} },
        } } },
    },
    .{
        .id = "AR-AST-003",
        .title = "test aggregator entry must stay import-and-test only",
        .policy = .{ .module_shape = .{ .test_aggregator = &.{
            "src/codegen/llvm/codegen/module/tests.zig",
            "src/codegen/llvm/codegen/expression/tests/mod.zig",
            "src/frontend/parser/root/tests.zig",
            "src/frontend/parser/stmt/tests.zig",
            "src/driver/pipeline/tests.zig",
            "src/semantic/tests/legacy_common_equivalence_tests.zig",
        } } },
    },
    .{ .id = "PC-DOMAIN-001", .title = "every scanned source file must have one architecture domain", .policy = .{ .domain_coverage = {} } },
    .{ .id = "PC-IMPORT-001", .title = "imports must be literal and local Zig imports must resolve inside the project snapshot", .policy = .{ .local_import_integrity = {} } },
    .{ .id = "PC-BUILD-001", .title = "Build roots and required local named-module wiring must be static, covered, and unambiguous", .policy = .{ .build_graph_integrity = .{
        .required_named_modules = &.{"Col6Forge"},
    } } },
};

const duplicate_policies = [_]contract.PolicySpec{
    .{ .id = "PC-DUP-001", .title = "duplicate fingerprint budgets must not grow", .policy = .{ .duplicate_budget = .{
        .root_prefix = "src/",
        .min_normalized_len = 120,
        .blocking_mode = .lexical,
        .advisory_mode = .ast,
    } } },
};

/// Dead code is invisible rot: nothing imports it, nothing fails, and it keeps
/// compiling against APIs that no longer matter. The allowance is the debt that
/// exists today; a stale entry is reported as advice.
const reachability_policies = [_]contract.PolicySpec{
    .{ .id = "DEAD-ORPHAN", .title = "every source file must be reachable from a build root", .policy = .{ .reachability = .{
        .scope = .source_tree,
        .allowed_orphans = &.{},
    } } },
};
/// Rot ratchets: the pattern may stay in the tree only up to the recorded
/// ceiling, so a new silent failure or debug leftover has to be paid for. The
/// ceilings are measured with `constraints budgets` and may only go down.
const rot_policies = [_]contract.PolicySpec{
    .{ .id = "ROT-QUIET-FAILURE", .title = "a catch arm that swallows its error must not grow", .policy = .{ .token_budget = .{
        .scope = .source_tree,
        .region = .production,
        .tokens = &.{ "catch", "{", "}" },
        .max_occurrences = 108,
    } } },
    .{ .id = "ROT-HIDDEN-FAILURE", .title = "a catch arm may not assert a failure away", .policy = .{ .token_budget = .{
        .scope = .source_tree,
        .region = .production,
        .tokens = &.{ "catch", "unreachable" },
        .max_occurrences = 13,
    } } },
    .{ .id = "ROT-DEBUG-PRINT-SEMANTIC", .title = "semantic analysis must not ship debug printing", .policy = .{ .token_budget = .{
        .scope = .{ .prefix = "src/semantic/" },
        .region = .production,
        .tokens = &.{ "std", ".", "debug", ".", "print" },
        .max_occurrences = 0,
    } } },
    .{ .id = "ROT-DEBUG-PRINT-CODEGEN", .title = "code generation must not ship debug printing", .policy = .{ .token_budget = .{
        .scope = .{ .prefix = "src/codegen/" },
        .region = .production,
        .tokens = &.{ "std", ".", "debug", ".", "print" },
        .max_occurrences = 0,
    } } },
    .{ .id = "ROT-PANIC", .title = "a panic is reserved for unrecoverable runtime contract violations", .policy = .{ .token_budget = .{
        .scope = .source_tree,
        .region = .production,
        .tokens = &.{"@panic"},
        .max_occurrences = 1,
    } } },
    .{ .id = "ROT-TODO", .title = "unfinished-work markers may only shrink", .policy = .{ .comment_budget = .{
        .scope = .source_tree,
        .region = .production,
        .needles = &.{ "TODO", "FIXME", "HACK", "XXX" },
        .max_occurrences = 0,
    } } },
    .{ .id = "ROT-ORELSE-SEMANTIC", .title = "a silent null fallback in semantic analysis must not grow", .policy = .{ .token_budget = .{
        .scope = .{ .prefix = "src/semantic/" },
        .region = .production,
        .tokens = &.{ "orelse", "return", "null" },
        .max_occurrences = 454,
    } } },
    .{ .id = "ROT-ORELSE-CODEGEN", .title = "a silent null fallback in code generation must not grow", .policy = .{ .token_budget = .{
        .scope = .{ .prefix = "src/codegen/" },
        .region = .production,
        .tokens = &.{ "orelse", "return", "null" },
        .max_occurrences = 442,
    } } },
    .{ .id = "ROT-ORELSE-DRIVER", .title = "a silent null fallback in the driver must not grow", .policy = .{ .token_budget = .{
        .scope = .{ .prefix = "src/driver/" },
        .region = .production,
        .tokens = &.{ "orelse", "return", "null" },
        .max_occurrences = 16,
    } } },
    .{ .id = "ROT-ORELSE-RUNTIME", .title = "a silent null fallback in the runtime must not grow", .policy = .{ .token_budget = .{
        .scope = .{ .prefix = "src/runtime/" },
        .region = .production,
        .tokens = &.{ "orelse", "return", "null" },
        .max_occurrences = 51,
    } } },
};

pub const all = [_]contract.Contract{
    .{
        .id = "PC-SOURCE-ARCHITECTURE",
        .summary = "Source dependencies, legacy entries, and compatibility reads must stay on their owned architecture paths.",
        .rationale = "AST-backed dependency, member-access, call, and exact text ownership facts prevent old paths from regaining decision power without exempting entire files.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-F-001" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.review_checklist},
        .activation = .always,
        .policies = source_architecture_policies[0..],
    },
    .{
        .id = "PC-EXTERNAL-CASE-COUPLING",
        .summary = "Production compiler behavior must not key on external test-case paths or names.",
        .rationale = "External suites expose missing invariants; their filenames are not a semantic API and must never become one.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-E-001" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{ .path_based_ci, .review_checklist },
        .activation = .always,
        .policies = external_case_policies[0..],
    },
    .{
        .id = "PC-DIAGNOSTIC-BOUNDARY",
        .summary = "Diagnostic compatibility storage and literal error identifiers must not regain authority.",
        .rationale = "The explicit Diagnostic Bag and source catalog remain authoritative only when hidden storage, publish shims, and unowned literals are structurally rejected.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-C-003" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.diagnostic_golden},
        .activation = .always,
        .policies = diagnostic_policies[0..],
    },
    .{
        .id = "PC-ERROR-CATALOG",
        .summary = "The error catalog must remain complete, unique, and ordered.",
        .rationale = "Generated documentation and stable diagnostics depend on one mechanically validated catalog.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-C-002" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.integration_tests},
        .activation = .always,
        .policies = catalog_policies[0..],
    },
    .{
        .id = "PC-MODULE-STRUCTURE",
        .summary = "Scanned files, Build roots, named imports, facades, and aggregators must preserve their declared module shapes.",
        .rationale = "Build wiring and source shape are extracted from the same single-parse snapshot, so dynamic roots, uncovered files, ambiguous module contexts, and implementation-heavy facades fail closed.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-A-001" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.review_checklist},
        .activation = .always,
        .policies = structure_policies[0..],
    },
    .{
        .id = "PC-DUPLICATE-BUDGET",
        .summary = "Lexical blocking and AST advisory duplicate budgets must not grow.",
        .rationale = "Both fingerprints are computed from the single project snapshot; advisory growth is blocking and baseline refresh refuses growth.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-A-002" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.review_checklist},
        .activation = .always,
        .policies = duplicate_policies[0..],
    },
    .{
        .id = "PC-ROT-BUDGET",
        .summary = "Quiet failures and debug leftovers may only shrink.",
        .rationale = "A swallowed error or a debug print survives review because nothing counts it; a token-level ratchet makes the count reviewable and blocks the next one.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-A-001" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.review_checklist},
        .activation = .always,
        .policies = rot_policies[0..],
    },
    .{
        .id = "PC-DEAD-CODE",
        .summary = "Every scanned source file must be reachable from a build root.",
        .rationale = "A file nothing imports keeps compiling against stale APIs and hides real ownership; freezing today's orphans makes the next one a gate failure while the debt is paid down.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = "DC-F-001" },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.review_checklist},
        .activation = .always,
        .policies = reachability_policies[0..],
    },
};
