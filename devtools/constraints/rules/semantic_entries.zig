const model = @import("../model.zig");

const UsageSpec = struct {
    id: []const u8,
    symbol_name: []const u8,
    import_fragment: ?[]const u8 = null,
    call_path: ?[]const u8 = null,
    alias_path: ?[]const u8 = null,
};

fn buildUsageRules(
    comptime title: []const u8,
    comptime scope: model.Scope,
    comptime specs: []const UsageSpec,
    comptime excluded_exact_paths: []const []const u8,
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
        };
    }
    return rules;
}

const procedure_calls_facade = "src/semantic/analysis/check_statements/procedure_calls/support.zig";
const procedure_calls_actuals = "src/semantic/analysis/check_statements/procedure_calls/support/actuals.zig";
const procedure_calls_intrinsics = "src/semantic/analysis/check_statements/procedure_calls/support/intrinsics.zig";
const array_actuals_entry = "src/codegen/llvm/codegen/expression/call/array_actuals.zig";

const procedure_actual_specs = [_]UsageSpec{
    .{ .id = "AR-SEM-ENTRY-001", .symbol_name = "checkProcedureActualArg", .import_fragment = "support/actuals.zig", .alias_path = "actuals.checkProcedureActualArg" },
    .{ .id = "AR-SEM-ENTRY-002", .symbol_name = "checkProcedureActualSigCompatibility", .import_fragment = "support/actuals.zig", .alias_path = "actuals.checkProcedureActualSigCompatibility" },
    .{ .id = "AR-SEM-ENTRY-003", .symbol_name = "checkDataActualArgCompatibility", .import_fragment = "support/actuals.zig", .alias_path = "actuals.checkDataActualArgCompatibility" },
};

const iso_c_specs = [_]UsageSpec{
    .{ .id = "AR-SEM-ENTRY-004", .symbol_name = "checkCFPointerCallConstraints", .import_fragment = "support/intrinsics.zig", .alias_path = "intrinsics.checkCFPointerCallConstraints" },
    .{ .id = "AR-SEM-ENTRY-005", .symbol_name = "checkCFProcPointerCallConstraints", .import_fragment = "support/intrinsics.zig", .alias_path = "intrinsics.checkCFProcPointerCallConstraints" },
    .{ .id = "AR-SEM-ENTRY-006", .symbol_name = "isIsoCBindingDerivedType", .import_fragment = "support/intrinsics.zig", .alias_path = "intrinsics.isIsoCBindingDerivedType" },
};

const transfer_specs = [_]UsageSpec{
    .{ .id = "AR-SEM-ENTRY-007", .symbol_name = "analyzeIntrinsicTransferActual", .import_fragment = "array_actuals/intrinsics/transfer.zig", .call_path = "transfer_intrinsics.analyzeIntrinsicTransferActual" },
};

const allow_argument_mismatch_rules = [_]model.AuditRule{
    .{
        .id = "AR-SEM-ENTRY-008",
        .title = "allow_argument_mismatch must stay on the explicit pipeline option chain",
        .kind = .forbidden_text,
        .scope = .{ .prefix = "src/" },
        .needle = "allow_argument_mismatch",
        .exclude_tests = true,
        .excluded_exact_paths = &.{
            "src/driver/pipeline/types.zig",
            "src/driver/pipeline/emit.zig",
            "src/tools/gcc_dg_runner/directives.zig",
            "src/tools/gcc_dg_runner/process.zig",
            "src/semantic/split/api/analyze.zig",
            "src/semantic/split/api/types.zig",
            "src/semantic/analysis/context.zig",
            "src/semantic/analysis/check_statements/procedure_calls/support/implicit_external.zig",
        },
    },
};

const procedure_actual_rules = buildUsageRules(
    "procedure actual matching must stay behind the shared actuals entrypoints",
    .{ .prefix = procedure_calls_facade },
    procedure_actual_specs[0..],
    &.{procedure_calls_actuals},
);

const iso_c_rules = buildUsageRules(
    "ISO C binding checks must stay behind the shared intrinsic checker entrypoints",
    .{ .prefix = procedure_calls_facade },
    iso_c_specs[0..],
    &.{procedure_calls_intrinsics},
);

const transfer_rules = buildUsageRules(
    "TRANSFER array actual lowering must stay behind the shared transfer intrinsic entrypoint",
    .{ .prefix = array_actuals_entry },
    transfer_specs[0..],
    &.{"src/codegen/llvm/codegen/expression/call/array_actuals/intrinsics/transfer.zig"},
);

pub const file_rules =
    procedure_actual_rules ++
    iso_c_rules ++
    transfer_rules ++
    allow_argument_mismatch_rules;
