const contract = @import("../contract.zig");

fn route(
    comptime id: []const u8,
    comptime title: []const u8,
    comptime scope: contract.Scope,
    comptime symbol: []const u8,
    comptime owners: []const []const u8,
    comptime requirement: contract.RouteRequirement,
) contract.PolicySpec {
    const presence: contract.RoutePresence = switch (scope) {
        .exact => .required,
        else => .when_used,
    };
    return routeWithPresence(id, title, scope, symbol, owners, requirement, presence);
}

fn routeWithPresence(
    comptime id: []const u8,
    comptime title: []const u8,
    comptime scope: contract.Scope,
    comptime symbol: []const u8,
    comptime owners: []const []const u8,
    comptime requirement: contract.RouteRequirement,
    comptime presence: contract.RoutePresence,
) contract.PolicySpec {
    return .{
        .id = id,
        .title = title,
        .policy = .{ .symbol_route = .{
            .scope = scope,
            .symbol = symbol,
            .owners = owners,
            .requirement = requirement,
            .presence = presence,
        } },
    };
}

const io_binary_title = "io_binary_v runtime helper use must stay behind the shared facade";
const io_binary_scope: contract.Scope = .{ .prefix = "src/runtime/col6forge_rt/io_binary_v/" };
const io_binary_owner = &.{"src/runtime/col6forge_rt/io_binary_v/shared.zig"};

const implied_alias_title = "implied-do helper use must import the shared helper module and bind aliases to the owner";
const implied_import_title = "implied-do helper use must import the shared helper module";
const codegen_io_scope: contract.Scope = .{ .prefix = "src/codegen/llvm/stmts/io/" };
const implied_owner = &.{"src/codegen/llvm/stmts/io/implied_helpers.zig"};

const runtime_scope: contract.Scope = .{ .partition = .{
    .root = "src/runtime/col6forge_rt/",
    .delegated_subtrees = &.{
        "src/runtime/col6forge_rt/io_binary_v/",
        "src/runtime/col6forge_rt/io_list_read/",
    },
} };

const io_list_scope: contract.Scope = .{ .prefix = "src/runtime/col6forge_rt/io_list_read/" };
const io_list_owner = &.{"src/runtime/col6forge_rt/io_list_read/shared.zig"};

const policies = [_]contract.PolicySpec{
    route("AR-CALL-001", io_binary_title, io_binary_scope, "runtimeArgCount", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgCount" } }),
    route("AR-CALL-002", io_binary_title, io_binary_scope, "runtimeArgPtrAt", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgPtrAt" } }),
    route("AR-CALL-003", io_binary_title, io_binary_scope, "runtimeArgKindAt", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgKindAt" } }),
    route("AR-CALL-004", io_binary_title, io_binary_scope, "runtimeArgLenAt", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgLenAt" } }),
    route("AR-CALL-005", io_binary_title, io_binary_scope, "checkedAdd", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.checkedAdd" } }),
    route("AR-CALL-006", io_binary_title, io_binary_scope, "checkedMul", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.checkedMul" } }),
    route("AR-CALL-007", io_binary_title, io_binary_scope, "checkedMulI64", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.checkedMulI64" } }),
    route("AR-CALL-008", io_binary_title, io_binary_scope, "offsetBytes", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.offsetBytes" } }),
    route("AR-CALL-009", io_binary_title, io_binary_scope, "offsetConstBytes", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.offsetConstBytes" } }),
    route("AR-CALL-010", io_binary_title, io_binary_scope, "offsetIndex", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.offsetIndex" } }),
    route("AR-CALL-011", io_binary_title, io_binary_scope, "complexOffsetIndex", io_binary_owner, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.complexOffsetIndex" } }),

    route("AR-CALL-012", implied_alias_title, codegen_io_scope, "impliedLoopDim", implied_owner, .{ .alias = .{ .import_fragment = "implied_helpers.zig", .path = "implied_helpers.impliedLoopDim" } }),
    route("AR-CALL-013", implied_import_title, codegen_io_scope, "impliedStrideForDim", implied_owner, .{ .import = "implied_helpers.zig" }),
    route("AR-CALL-014", implied_import_title, codegen_io_scope, "impliedStrideForSymbolDim", implied_owner, .{ .import = "implied_helpers.zig" }),

    route("AR-CALL-015", "runtime argument helper use must import the shared helper module and bind aliases to runtime_args", runtime_scope, "runtimeArgCount", &.{"src/runtime/col6forge_rt/runtime_args.zig"}, .{ .alias = .{ .import_fragment = "runtime_args.zig", .path = "runtime_args.runtimeArgCount" } }),
    route("AR-CALL-016", "runtime argument helper use must import the shared helper module and bind aliases to runtime_args", runtime_scope, "runtimeArgPtrAt", &.{"src/runtime/col6forge_rt/runtime_args.zig"}, .{ .alias = .{ .import_fragment = "runtime_args.zig", .path = "runtime_args.runtimeArgPtrAt" } }),
    route("AR-CALL-017", "runtime argument helper use must import the shared helper module and bind aliases to runtime_args", runtime_scope, "runtimeArgKindAt", &.{"src/runtime/col6forge_rt/runtime_args.zig"}, .{ .alias = .{ .import_fragment = "runtime_args.zig", .path = "runtime_args.runtimeArgKindAt" } }),
    route("AR-CALL-018", "runtime argument helper use must import the shared helper module and bind aliases to runtime_args", runtime_scope, "runtimeArgLenAt", &.{"src/runtime/col6forge_rt/runtime_args.zig"}, .{ .alias = .{ .import_fragment = "runtime_args.zig", .path = "runtime_args.runtimeArgLenAt" } }),

    route("AR-CALL-019", "runtime memory helper use must import the shared helper module and bind aliases to runtime_memory", runtime_scope, "checkedAdd", &.{"src/runtime/col6forge_rt/runtime_memory.zig"}, .{ .alias = .{ .import_fragment = "runtime_memory.zig", .path = "runtime_memory.checkedAdd" } }),
    route("AR-CALL-020", "runtime memory helper use must import the shared helper module and bind aliases to runtime_memory", runtime_scope, "checkedMul", &.{"src/runtime/col6forge_rt/runtime_memory.zig"}, .{ .alias = .{ .import_fragment = "runtime_memory.zig", .path = "runtime_memory.checkedMul" } }),
    route("AR-CALL-021", "runtime memory helper use must import the shared helper module and bind aliases to runtime_memory", runtime_scope, "checkedMulI64", &.{"src/runtime/col6forge_rt/runtime_memory.zig"}, .{ .alias = .{ .import_fragment = "runtime_memory.zig", .path = "runtime_memory.checkedMulI64" } }),
    route("AR-CALL-022", "runtime memory helper use must import the shared helper module and bind aliases to runtime_memory", runtime_scope, "offsetBytes", &.{"src/runtime/col6forge_rt/runtime_memory.zig"}, .{ .alias = .{ .import_fragment = "runtime_memory.zig", .path = "runtime_memory.offsetBytes" } }),
    route("AR-CALL-023", "runtime memory helper use must import the shared helper module and bind aliases to runtime_memory", runtime_scope, "offsetConstBytes", &.{"src/runtime/col6forge_rt/runtime_memory.zig"}, .{ .alias = .{ .import_fragment = "runtime_memory.zig", .path = "runtime_memory.offsetConstBytes" } }),

    route("AR-CALL-024", "runtime stride helper use must import the shared helper module and bind aliases to runtime_stride", runtime_scope, "offsetIndex", &.{"src/runtime/col6forge_rt/runtime_stride.zig"}, .{ .alias = .{ .import_fragment = "runtime_stride.zig", .path = "runtime_stride.offsetIndex" } }),
    route("AR-CALL-025", "runtime stride helper use must import the shared helper module and bind aliases to runtime_stride", runtime_scope, "complexOffsetIndex", &.{"src/runtime/col6forge_rt/runtime_stride.zig"}, .{ .alias = .{ .import_fragment = "runtime_stride.zig", .path = "runtime_stride.complexOffsetIndex" } }),

    route("AR-CALL-026", "runtime text helper use must import the shared helper module and bind aliases to runtime_text", runtime_scope, "cstrlen", &.{"src/runtime/col6forge_rt/runtime_text.zig"}, .{ .alias = .{ .import_fragment = "runtime_text.zig", .path = "runtime_text.cstrlen" } }),
    route("AR-CALL-027", "runtime text helper use must import the shared helper module and bind aliases to runtime_text", runtime_scope, "cstrnlen", &.{"src/runtime/col6forge_rt/runtime_text.zig"}, .{ .alias = .{ .import_fragment = "runtime_text.zig", .path = "runtime_text.cstrnlen" } }),
    route("AR-CALL-028", "runtime text helper use must import the shared helper module and bind aliases to runtime_text", runtime_scope, "cstrlenRaw", &.{"src/runtime/col6forge_rt/runtime_text.zig"}, .{ .alias = .{ .import_fragment = "runtime_text.zig", .path = "runtime_text.cstrlenRaw" } }),
    route("AR-CALL-029", "runtime text helper use must import the shared helper module and bind aliases to runtime_text", runtime_scope, "asCStr", &.{"src/runtime/col6forge_rt/runtime_text.zig"}, .{ .alias = .{ .import_fragment = "runtime_text.zig", .path = "runtime_text.asCStr" } }),
    route("AR-CALL-030", "runtime text helper use must import the shared helper module and bind aliases to runtime_text", runtime_scope, "asConstCStr", &.{"src/runtime/col6forge_rt/runtime_text.zig"}, .{ .alias = .{ .import_fragment = "runtime_text.zig", .path = "runtime_text.asConstCStr" } }),

    route("AR-CALL-031", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "runtimeArgCount", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgCount" } }),
    route("AR-CALL-032", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "runtimeArgPtrAt", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgPtrAt" } }),
    route("AR-CALL-033", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "runtimeArgKindAt", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgKindAt" } }),
    route("AR-CALL-034", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "runtimeArgLenAt", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.runtimeArgLenAt" } }),
    route("AR-CALL-035", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "checkedAdd", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.checkedAdd" } }),
    route("AR-CALL-036", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "checkedMul", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.checkedMul" } }),
    route("AR-CALL-037", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "checkedMulI64", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.checkedMulI64" } }),
    route("AR-CALL-038", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "offsetBytes", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.offsetBytes" } }),
    route("AR-CALL-039", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "offsetIndex", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.offsetIndex" } }),
    route("AR-CALL-040", "io_list_read shared helper use must import the shared facade module and bind aliases to shared", io_list_scope, "complexOffsetIndex", io_list_owner, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.complexOffsetIndex" } }),

    route("AR-CALL-068", "list-directed implied stride alias must bind to implied_helpers", .{ .exact = "src/codegen/llvm/stmts/io/list_directed.zig" }, "impliedStrideForDim", &.{}, .{ .alias_path = "implied_helpers.impliedStrideForSymbolDim" }),
    route("AR-CALL-069", "streaming implied stride alias must bind to implied_helpers", .{ .exact = "src/codegen/llvm/stmts/io/direct/streaming.zig" }, "impliedStrideForDim", &.{}, .{ .alias_path = "implied_helpers.impliedStrideForSymbolDim" }),
    route("AR-CALL-070", "special write implied stride alias must bind to implied_helpers", .{ .exact = "src/codegen/llvm/stmts/io/formatted/special_write.zig" }, "impliedStrideForDim", &.{}, .{ .alias_path = "implied_helpers.impliedStrideForSymbolDim" }),
    route("AR-CALL-071", "unformatted implied stride alias must bind to implied_helpers", .{ .exact = "src/codegen/llvm/stmts/io/unformatted.zig" }, "impliedStrideForDim", &.{}, .{ .alias_path = "implied_helpers.impliedStrideForDims" }),

    route("AR-CALL-072", "verify runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/verify_runner.zig" }, "parseArgs", &.{}, .{ .alias = .{ .import_fragment = "verify_runner/cli.zig", .path = "cli.parseArgs" } }),
    route("AR-CALL-073", "verify runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/verify_runner.zig" }, "processCase", &.{}, .{ .alias = .{ .import_fragment = "verify_runner/process.zig", .path = "process_mod.processCase" } }),
    route("AR-CALL-074", "blas runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/blas_runner.zig" }, "compileReference", &.{}, .{ .alias = .{ .import_fragment = "blas_runner/build_helpers.zig", .path = "build_helpers.compileReference" } }),
    route("AR-CALL-075", "blas runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/blas_runner.zig" }, "Comparator", &.{}, .{ .alias = .{ .import_fragment = "blas_runner/io_compare.zig", .path = "io_compare.Comparator" } }),
    route("AR-CALL-076", "gcc dg runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/gcc_dg_runner.zig" }, "parseArgs", &.{}, .{ .alias = .{ .import_fragment = "gcc_dg_runner/cli.zig", .path = "cli.parseArgs" } }),
    route("AR-CALL-077", "gcc dg runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/gcc_dg_runner.zig" }, "collectRunnableCases", &.{}, .{ .alias = .{ .import_fragment = "gcc_dg_runner/directives.zig", .path = "directives.collectRunnableCases" } }),
    route("AR-CALL-078", "gcc dg runner root entry must stay wired through dedicated submodules", .{ .exact = "src/tools/gcc_dg_runner.zig" }, "processCase", &.{}, .{ .alias = .{ .import_fragment = "gcc_dg_runner/process.zig", .path = "process_mod.processCase" } }),

    route("AR-CALL-079", "array actual validation must stay behind the shared array-actual module", .{ .prefix = "src/codegen/llvm/codegen/expression/" }, "validatedArrayActual", &.{"src/codegen/llvm/codegen/expression/call/shared.zig"}, .{ .alias = .{ .import_fragment = "shared.zig", .path = "shared.validatedArrayActual" } }),
    route("AR-CALL-080", "character value plan validation must stay behind the shared character module", .{ .prefix = "src/codegen/llvm/codegen/expression/dispatch/" }, "validatedCharacterValuePlan", &.{"src/codegen/llvm/codegen/expression/dispatch/shared.zig"}, .{ .call = .{ .import_fragment = "shared.zig", .path = "shared.validatedCharacterValuePlan" } }),
    route("AR-CALL-081", "storage model helper use must stay behind the storage_model module", .source_tree, "buildUnitCommonBlocks", &.{"src/semantic/split/storage_model.zig"}, .{ .call_path = "storage_model.buildUnitCommonBlocks" }),
    route("AR-CALL-082", "storage model helper use must stay behind the storage_model module", .source_tree, "deinitCommonBlocks", &.{"src/semantic/split/storage_model.zig"}, .{ .call_path = "storage_model.deinitCommonBlocks" }),
    route("AR-CALL-083", "storage model helper use must stay behind the storage_model module", .source_tree, "buildUnitEquivalenceGroups", &.{"src/semantic/split/storage_model.zig"}, .{ .call_path = "storage_model.buildUnitEquivalenceGroups" }),
    route("AR-CALL-084", "storage model helper use must stay behind the storage_model module", .source_tree, "deinitEquivalenceGroups", &.{"src/semantic/split/storage_model.zig"}, .{ .call_path = "storage_model.deinitEquivalenceGroups" }),
    route("AR-CALL-085", "codegen module pipeline must consume shared prelude metadata entrypoints", .{ .exact = "src/codegen/llvm/codegen/module/pipeline.zig" }, "collectPreludeState", &.{}, .{ .call = .{ .import_fragment = "unit_prep.zig", .path = "unit_prep.collectPreludeState" } }),
    route("AR-CALL-086", "codegen module pipeline must consume shared prelude metadata entrypoints", .{ .exact = "src/codegen/llvm/codegen/module/pipeline.zig" }, "prepareCodegenUnitWithOwnerDecls", &.{}, .{ .call = .{ .import_fragment = "unit_prep.zig", .path = "unit_prep.prepareCodegenUnitWithOwnerDecls" } }),

    route("AR-SEM-ENTRY-001", "procedure actual matching must stay behind the shared actuals entrypoints", .{ .exact = "src/semantic/analysis/check_statements/procedure_calls/support.zig" }, "checkProcedureActualArg", &.{"src/semantic/analysis/check_statements/procedure_calls/support/actuals.zig"}, .{ .alias = .{ .import_fragment = "support/actuals.zig", .path = "actuals.checkProcedureActualArg" } }),
    route("AR-SEM-ENTRY-002", "procedure actual matching must stay behind the shared actuals entrypoints", .{ .exact = "src/semantic/analysis/check_statements/procedure_calls/support.zig" }, "checkProcedureActualSigCompatibility", &.{"src/semantic/analysis/check_statements/procedure_calls/support/actuals.zig"}, .{ .alias = .{ .import_fragment = "support/actuals.zig", .path = "actuals.checkProcedureActualSigCompatibility" } }),
    route("AR-SEM-ENTRY-003", "procedure actual matching must stay behind the shared actuals entrypoints", .{ .exact = "src/semantic/analysis/check_statements/procedure_calls/support.zig" }, "checkDataActualArgCompatibility", &.{"src/semantic/analysis/check_statements/procedure_calls/support/actuals.zig"}, .{ .alias = .{ .import_fragment = "support/actuals.zig", .path = "actuals.checkDataActualArgCompatibility" } }),
    route("AR-SEM-ENTRY-004", "ISO C binding checks must stay behind the shared intrinsic checker entrypoints", .{ .exact = "src/semantic/analysis/check_statements/procedure_calls/support.zig" }, "checkCFPointerCallConstraints", &.{"src/semantic/analysis/check_statements/procedure_calls/support/intrinsics.zig"}, .{ .alias = .{ .import_fragment = "support/intrinsics.zig", .path = "intrinsics.checkCFPointerCallConstraints" } }),
    route("AR-SEM-ENTRY-005", "ISO C binding checks must stay behind the shared intrinsic checker entrypoints", .{ .exact = "src/semantic/analysis/check_statements/procedure_calls/support.zig" }, "checkCFProcPointerCallConstraints", &.{"src/semantic/analysis/check_statements/procedure_calls/support/intrinsics.zig"}, .{ .alias = .{ .import_fragment = "support/intrinsics.zig", .path = "intrinsics.checkCFProcPointerCallConstraints" } }),
    route("AR-SEM-ENTRY-006", "ISO C binding checks must stay behind the shared intrinsic checker entrypoints", .{ .exact = "src/semantic/analysis/check_statements/procedure_calls/support.zig" }, "isIsoCBindingDerivedType", &.{"src/semantic/analysis/check_statements/procedure_calls/support/intrinsics.zig"}, .{ .alias = .{ .import_fragment = "support/intrinsics.zig", .path = "intrinsics.isIsoCBindingDerivedType" } }),
    route("AR-SEM-ENTRY-007", "TRANSFER array actual lowering must stay behind the shared transfer intrinsic entrypoint", .{ .exact = "src/codegen/llvm/codegen/expression/call/array_actuals.zig" }, "analyzeIntrinsicTransferActual", &.{"src/codegen/llvm/codegen/expression/call/array_actuals/intrinsics/transfer.zig"}, .{ .call = .{ .import_fragment = "array_actuals/intrinsics/transfer.zig", .path = "transfer_intrinsics.analyzeIntrinsicTransferActual" } }),
};

const array_routes = [_]contract.PolicySpec{ policies[51], policies[65] };

fn child(
    comptime id: []const u8,
    comptime summary: []const u8,
    comptime parent: []const u8,
    comptime child_policies: []const contract.PolicySpec,
) contract.Contract {
    return .{
        .id = id,
        .summary = summary,
        .rationale = "AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.",
        .class = .internal_architecture,
        .visibility = .internal,
        .enforcement = .blocking,
        .parent = .{ .contract = parent },
        .primary_gates = &.{.project_contracts},
        .secondary_gates = &.{.review_checklist},
        .activation = .always,
        .policies = child_policies,
    };
}

pub const all = [_]contract.Contract{
    child("PC-SHARED-IMPLEMENTATION-ROUTES", "Runtime, I/O, and runner helpers stay behind their shared facade routes.", "DC-F-001", policies[0..51]),
    child("PC-ARRAY-PLAN-ROUTES", "ArrayActualPlan validation and TRANSFER lowering stay on shared routes.", "DC-B-004", array_routes[0..]),
    child("PC-CHARACTER-PLAN-ROUTES", "CharacterValuePlan validation stays on its shared route.", "DC-B-005", policies[52..53]),
    child("PC-STORAGE-MODEL-ROUTES", "COMMON and EQUIVALENCE storage decisions stay on storage_model routes.", "DC-B-007", policies[53..57]),
    child("PC-UNIT-PREP-ROUTES", "Codegen prelude metadata stays on unit_prep routes.", "DC-D-002", policies[57..59]),
    child("PC-SEMANTIC-ENTRY-ROUTES", "Procedure actual and ISO C compatibility stay behind semantic entry routes.", "DC-B-001", policies[59..65]),
};
