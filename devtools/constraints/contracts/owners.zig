const contract = @import("../contract.zig");
const facts = @import("../facts.zig");

fn owner(
    comptime id: []const u8,
    comptime title: []const u8,
    comptime scope: contract.Scope,
    comptime symbol: []const u8,
    comptime kind: facts.DefinitionKind,
    comptime path: []const u8,
) contract.PolicySpec {
    return .{
        .id = id,
        .title = title,
        .policy = .{ .definition_owner = .{
            .scope = scope,
            .symbol = symbol,
            .kind = kind,
            .owner = path,
        } },
    };
}

const policies = [_]contract.PolicySpec{
    owner("AR-OWN-001", "StringContext type owner", .{ .domain = .common }, "StringContext", .type_struct, "src/common/case_insensitive.zig"),
    owner("AR-OWN-027", "procedure pass argument index helper owner", .{ .domain = .common }, "procedurePassArgIndex", .function, "src/common/procedure_pass.zig"),
    owner("AR-OWN-031", "type declaration type-spec helper owner", .{ .domain = .common }, "typeSpecFromTypeDecl", .function, "src/common/type_specs.zig"),
    owner("AR-OWN-032", "procedure type-spec helper owner", .{ .domain = .common }, "typeSpecFromProcedureType", .function, "src/common/type_specs.zig"),
    owner("AR-OWN-041", "compiler Diagnostic type owner", .{ .domain = .common }, "Diagnostic", .type_struct, "src/common/diagnostic.zig"),

    owner("AR-OWN-051", "TypeSpec type owner", .source_tree, "TypeSpec", .type_struct, "src/semantic/type_spec.zig"),
    owner("AR-OWN-052", "KnownFunctionType type owner", .source_tree, "KnownFunctionType", .type_struct, "src/semantic/split/api/types.zig"),
    owner("AR-OWN-053", "KnownProcedureSig type owner", .source_tree, "KnownProcedureSig", .type_struct, "src/semantic/split/api/types.zig"),
    owner("AR-OWN-029", "parser end-keyword helper owner", .{ .domain = .frontend }, "isEndKeywordLine", .function, "src/frontend/parser/stmt/helpers.zig"),

    owner("AR-OWN-002", "ArrayActualPlan type owner", .{ .domain = .codegen }, "ArrayActualPlan", .type_struct, "src/codegen/llvm/codegen/expression/call/shared.zig"),
    owner("AR-OWN-003", "CharacterValuePlan type owner", .{ .domain = .codegen }, "CharacterValuePlan", .type_struct, "src/codegen/llvm/codegen/expression/dispatch/shared.zig"),
    owner("AR-OWN-004", "PreparedExecutionFormatPlan type owner", .{ .domain = .codegen }, "PreparedExecutionFormatPlan", .type_union, "src/codegen/llvm/stmts/io/formatted/context.zig"),
    owner("AR-OWN-044", "validated array actual helper owner", .{ .domain = .codegen }, "validatedArrayActual", .function, "src/codegen/llvm/codegen/expression/call/shared.zig"),
    owner("AR-OWN-045", "validated character value plan helper owner", .{ .domain = .codegen }, "validatedCharacterValuePlan", .function, "src/codegen/llvm/codegen/expression/dispatch/shared.zig"),
    owner("AR-OWN-046", "prepared execution format plan helper owner", .{ .domain = .codegen }, "prepareExecutionFormatPlan", .function, "src/codegen/llvm/stmts/io/formatted/context.zig"),
    owner("AR-OWN-054", "codegen prelude collection helper owner", .{ .domain = .codegen }, "collectPreludeState", .function, "src/codegen/llvm/codegen/module/unit_prep.zig"),
    owner("AR-OWN-055", "codegen owner-decl prelude merge helper owner", .{ .domain = .codegen }, "prepareCodegenUnitWithOwnerDecls", .function, "src/codegen/llvm/codegen/module/unit_prep.zig"),
    owner("AR-OWN-056", "codegen explicit interface prelude signature installer owner", .{ .domain = .codegen }, "installExplicitInterfaceProcedureSigs", .function, "src/codegen/llvm/codegen/module/unit_prep.zig"),

    owner("AR-OWN-042", "PipelineOptions type owner", .source_tree, "PipelineOptions", .type_struct, "src/driver/pipeline/types.zig"),
    owner("AR-OWN-043", "PipelineResult type owner", .source_tree, "PipelineResult", .type_struct, "src/driver/pipeline/types.zig"),

    owner("AR-OWN-005", "semantic test DiagCapture owner", .{ .domain = .semantic }, "DiagCapture", .type_struct, "src/semantic/tests/helpers.zig"),
    owner("AR-OWN-006", "intrinsic assignment compatibility helper owner", .{ .domain = .semantic }, "intrinsicAssignmentTypeCompatible", .function, "src/semantic/analysis/check_statements/mod.zig"),
    owner("AR-OWN-028", "single-note source diagnostic helper owner", .{ .domain = .semantic }, "setSingleNoteHelpSourceDiagnostic", .function, "src/semantic/analysis/resolve_specs/interfaces/diagnostics.zig"),
    owner("AR-OWN-033", "procedure shape-signature helper owner", .{ .domain = .semantic }, "shapeSignatureForDims", .function, "src/semantic/split/api/procedure_inference/shape_signatures.zig"),
    owner("AR-OWN-057", "known procedure seed helper owner", .{ .domain = .semantic }, "seedKnownProcedures", .function, "src/semantic/split/api/analyze.zig"),
    owner("AR-OWN-058", "program procedure inference helper owner", .{ .domain = .semantic }, "inferProgramProcedures", .function, "src/semantic/split/api/analyze.zig"),
    owner("AR-OWN-059", "explicit interface installation helper owner", .{ .domain = .semantic }, "installExplicitInterfaceProcedures", .function, "src/semantic/split/api/interfaces.zig"),
    owner("AR-OWN-060", "single-target generic interface installation helper owner", .{ .domain = .semantic }, "installSingleTargetGenericInterfaces", .function, "src/semantic/split/api/interfaces.zig"),

    owner("AR-OWN-047", "storage model common block builder owner", .source_tree, "buildUnitCommonBlocks", .function, "src/semantic/split/storage_model.zig"),
    owner("AR-OWN-048", "storage model common block deinit owner", .source_tree, "deinitCommonBlocks", .function, "src/semantic/split/storage_model.zig"),
    owner("AR-OWN-049", "storage model equivalence group builder owner", .source_tree, "buildUnitEquivalenceGroups", .function, "src/semantic/split/storage_model.zig"),
    owner("AR-OWN-050", "storage model equivalence group deinit owner", .source_tree, "deinitEquivalenceGroups", .function, "src/semantic/split/storage_model.zig"),

    owner("AR-OWN-007", "implied-do identifier scan helper owner", .{ .domain = .codegen }, "exprContainsIdentifier", .function, "src/codegen/llvm/stmts/io/implied_helpers.zig"),
    owner("AR-OWN-008", "implied-do dimension helper owner", .{ .domain = .codegen }, "impliedLoopDim", .function, "src/codegen/llvm/stmts/io/implied_helpers.zig"),
    owner("AR-OWN-009", "implied-do symbol stride helper owner", .{ .domain = .codegen }, "impliedStrideForSymbolDim", .function, "src/codegen/llvm/stmts/io/implied_helpers.zig"),
    owner("AR-OWN-010", "implied-do extent stride helper owner", .{ .domain = .codegen }, "impliedStrideForDims", .function, "src/codegen/llvm/stmts/io/implied_helpers.zig"),
    owner("AR-OWN-030", "stream chunk loop helper owner", .{ .domain = .codegen }, "emitChunkedStream", .function, "src/codegen/llvm/stmts/io/stream_chunks.zig"),
    owner("AR-OWN-034", "collapsed range subscript helper owner", .{ .domain = .codegen }, "emitCollapsedRangeSubscriptValue", .function, "src/codegen/llvm/stmts/io/expansion/collapsed_sections.zig"),
    owner("AR-OWN-035", "collapsed substring section helper owner", .{ .domain = .codegen }, "emitCollapsedSubstringSectionValue", .function, "src/codegen/llvm/stmts/io/expansion/collapsed_sections.zig"),
    owner("AR-OWN-036", "collapsed whole-array fallback helper owner", .{ .domain = .codegen }, "emitCollapsedUnknownCountWholeArrayValue", .function, "src/codegen/llvm/stmts/io/expansion/collapsed_sections.zig"),
    owner("AR-OWN-037", "io array element count helper owner", .{ .domain = .codegen }, "emitArrayElemCountI32", .function, "src/codegen/llvm/stmts/io/array_helpers.zig"),
    owner("AR-OWN-038", "llvm memset helper owner", .{ .domain = .codegen }, "emitMemsetByte", .function, "src/codegen/llvm/shared/memory_intrinsics.zig"),
    owner("AR-OWN-039", "llvm memcpy helper owner", .{ .domain = .codegen }, "emitMemcpyBytes", .function, "src/codegen/llvm/shared/memory_intrinsics.zig"),
    owner("AR-OWN-040", "array shape equality check helper owner", .{ .domain = .codegen }, "emitRequireEqualExtents", .function, "src/codegen/llvm/shared/array_shape_checks.zig"),

    owner("AR-OWN-011", "runtime argument count helper owner", .{ .domain = .runtime }, "runtimeArgCount", .function, "src/runtime/col6forge_rt/runtime_args.zig"),
    owner("AR-OWN-012", "runtime argument pointer helper owner", .{ .domain = .runtime }, "runtimeArgPtrAt", .function, "src/runtime/col6forge_rt/runtime_args.zig"),
    owner("AR-OWN-013", "runtime argument kind helper owner", .{ .domain = .runtime }, "runtimeArgKindAt", .function, "src/runtime/col6forge_rt/runtime_args.zig"),
    owner("AR-OWN-014", "runtime argument length helper owner", .{ .domain = .runtime }, "runtimeArgLenAt", .function, "src/runtime/col6forge_rt/runtime_args.zig"),

    owner("AR-OWN-015", "runtime checked add helper owner", .{ .domain = .runtime }, "checkedAdd", .function, "src/runtime/col6forge_rt/runtime_memory.zig"),
    owner("AR-OWN-016", "runtime checked multiply helper owner", .{ .domain = .runtime }, "checkedMul", .function, "src/runtime/col6forge_rt/runtime_memory.zig"),
    owner("AR-OWN-017", "runtime checked i64 multiply helper owner", .{ .domain = .runtime }, "checkedMulI64", .function, "src/runtime/col6forge_rt/runtime_memory.zig"),
    owner("AR-OWN-018", "runtime mutable byte offset helper owner", .{ .domain = .runtime }, "offsetBytes", .function, "src/runtime/col6forge_rt/runtime_memory.zig"),
    owner("AR-OWN-019", "runtime const byte offset helper owner", .{ .domain = .runtime }, "offsetConstBytes", .function, "src/runtime/col6forge_rt/runtime_memory.zig"),

    owner("AR-OWN-020", "runtime element offset helper owner", .{ .domain = .runtime }, "offsetIndex", .function, "src/runtime/col6forge_rt/runtime_stride.zig"),
    owner("AR-OWN-021", "runtime complex element offset helper owner", .{ .domain = .runtime }, "complexOffsetIndex", .function, "src/runtime/col6forge_rt/runtime_stride.zig"),

    owner("AR-OWN-022", "runtime c string length helper owner", .{ .domain = .runtime }, "cstrlen", .function, "src/runtime/col6forge_rt/runtime_text.zig"),
    owner("AR-OWN-023", "runtime bounded c string length helper owner", .{ .domain = .runtime }, "cstrnlen", .function, "src/runtime/col6forge_rt/runtime_text.zig"),
    owner("AR-OWN-024", "runtime raw c string length helper owner", .{ .domain = .runtime }, "cstrlenRaw", .function, "src/runtime/col6forge_rt/runtime_text.zig"),
    owner("AR-OWN-025", "runtime mutable c string cast helper owner", .{ .domain = .runtime }, "asCStr", .function, "src/runtime/col6forge_rt/runtime_text.zig"),
    owner("AR-OWN-026", "runtime const c string cast helper owner", .{ .domain = .runtime }, "asConstCStr", .function, "src/runtime/col6forge_rt/runtime_text.zig"),
};

const diagnostic_owners = [_]contract.PolicySpec{ policies[4], policies[20], policies[22] };
const known_signature_owners = [_]contract.PolicySpec{
    policies[6],
    policies[7],
    policies[23],
    policies[24],
    policies[25],
    policies[26],
    policies[27],
};
const array_plan_owners = [_]contract.PolicySpec{ policies[9], policies[12] };
const character_plan_owners = [_]contract.PolicySpec{ policies[10], policies[13] };
const format_plan_owners = [_]contract.PolicySpec{ policies[11], policies[14] };

fn child(
    comptime id: []const u8,
    comptime summary: []const u8,
    comptime parent: []const u8,
    comptime child_policies: []const contract.PolicySpec,
) contract.Contract {
    return .{
        .id = id,
        .summary = summary,
        .rationale = "The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.",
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
    child("PC-COMMON-DEFINITION-OWNERS", "Common compiler helpers have exact definition owners.", "DC-F-001", policies[0..4]),
    child("PC-DIAGNOSTIC-DEFINITION-OWNERS", "Diagnostic models and source helpers have exact definition owners.", "DC-C-001", diagnostic_owners[0..]),
    child("PC-TYPESPEC-DEFINITION-OWNER", "TypeSpec has one exact definition owner.", "DC-B-003", policies[5..6]),
    child("PC-KNOWN-SIGNATURE-DEFINITION-OWNERS", "Known cross-unit procedure metadata has exact definition owners.", "DC-B-010", known_signature_owners[0..]),
    child("PC-FRONTEND-DEFINITION-OWNERS", "Frontend shared helpers have exact definition owners.", "DC-F-001", policies[8..9]),
    child("PC-ARRAY-PLAN-DEFINITION-OWNERS", "ArrayActualPlan and its validator have exact definition owners.", "DC-B-004", array_plan_owners[0..]),
    child("PC-CHARACTER-PLAN-DEFINITION-OWNERS", "CharacterValuePlan and its validator have exact definition owners.", "DC-B-005", character_plan_owners[0..]),
    child("PC-FORMAT-PLAN-DEFINITION-OWNERS", "PreparedExecutionFormatPlan and its constructor have exact definition owners.", "DC-B-006", format_plan_owners[0..]),
    child("PC-UNIT-PREP-DEFINITION-OWNERS", "Codegen prelude preparation helpers have exact definition owners.", "DC-D-002", policies[15..18]),
    child("PC-PIPELINE-DEFINITION-OWNERS", "PipelineOptions and PipelineResult have exact definition owners.", "DC-B-002", policies[18..20]),
    child("PC-SEMANTIC-COMPATIBILITY-OWNER", "Intrinsic assignment compatibility has one semantic owner.", "DC-B-001", policies[21..22]),
    child("PC-STORAGE-MODEL-DEFINITION-OWNERS", "COMMON and EQUIVALENCE storage helpers have exact definition owners.", "DC-B-007", policies[28..32]),
    child("PC-SHARED-IMPLEMENTATION-DEFINITION-OWNERS", "Codegen and runtime shared helpers have exact definition owners.", "DC-F-001", policies[32..60]),
};
