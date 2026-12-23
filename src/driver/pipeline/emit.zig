const std = @import("std");
const diag = @import("../../common/diagnostic.zig");
const logical_line = @import("../../frontend/logical_line.zig");
const parser = @import("../../frontend/parser/mod.zig");
const semantic = @import("../../semantic/mod.zig");
const hir = @import("../../hir/mod.zig");
const codegen = @import("../../codegen/mod.zig");
const profile_mod = @import("profile.zig");
const diagnostics = @import("diagnostics.zig");
const omp_declare_variant = @import("omp_declare_variant.zig");
const omp_minimal_directives = @import("omp_minimal_directives.zig");
const types = @import("types.zig");

pub fn emitLlvmModule(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    contents: []const u8,
    logical_lines: []logical_line.LogicalLine,
    options: types.PipelineOptions,
    diag_bag: *diag.Bag,
    profile: ?*profile_mod.PipelineProfile,
) ![]const u8 {
    if (logical_lines.len == 0) {
        const codegen_start = profile_mod.nowNs();
        var codegen_diag_bag = codegen.diagnostic.Bag.init(allocator);
        defer codegen_diag_bag.deinit();
        const output = codegen.emitModuleWithOptionsAndDiagnostics(
            allocator,
            hir.Program{ .target_layout = options.semantic_target_layout, .units = &.{}, .procedures = &.{} },
            input_path,
            .{
                .bounds_check = options.bounds_check,
                .sign_zero = options.sign_zero,
                .pause_mode = options.pause_mode,
                .target = options.target,
            },
            &codegen_diag_bag,
        ) catch |err| {
            if (profile) |p| {
                p.codegen_ns = profile_mod.elapsedNs(codegen_start);
                profile_mod.applyCodegenBreakdown(p);
                p.markFailure(.codegen);
            }
            diagnostics.setCodegenDiagnostic(diag_bag, &codegen_diag_bag, input_path, contents, err);
            return err;
        };
        if (profile) |p| {
            p.codegen_ns = profile_mod.elapsedNs(codegen_start);
            profile_mod.applyCodegenBreakdown(p);
        }
        return output;
    }
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    var parse_diag_bag = parser.diagnostic.Bag.init(arena.allocator());
    defer parse_diag_bag.deinit();
    const parse_start = profile_mod.nowNs();
    const program = parser.parseProgramWithKnownModulesOptionsAndDiagnostics(
        arena.allocator(),
        logical_lines,
        options.known_module_preludes,
        .{
            .default_module_private = options.default_module_private,
            .cray_pointer = options.cray_pointer,
        },
        &parse_diag_bag,
    ) catch |err| {
        if (profile) |p| {
            p.parse_ns = profile_mod.elapsedNs(parse_start);
            p.markFailure(.parse);
        }
        try diagnostics.setParseDiagnostic(diag_bag, &parse_diag_bag, input_path, contents, logical_lines, err);
        return err;
    };
    if (profile) |p| p.parse_ns = profile_mod.elapsedNs(parse_start);
    const parse_had_diagnostics = try diagnostics.appendParserDiagnostics(diag_bag, &parse_diag_bag, input_path, contents, logical_lines, error.UnexpectedToken);
    if (parse_had_diagnostics) {
        if (profile) |p| p.markFailure(.parse);
    }
    omp_minimal_directives.validatePreSemanticDirectiveCompatibility(arena.allocator(), program, input_path, contents, diag_bag) catch |err| {
        if (profile) |p| p.markFailure(.semantic);
        return err;
    };

    const source_declare_variant_adjust_args = try omp_declare_variant.collectDeclareVariantAdjustArgs(
        arena.allocator(),
        program,
        contents,
    );
    const declare_variant_adjust_args = try mergeDeclareVariantAdjustArgs(
        arena.allocator(),
        options.declare_variant_adjust_args,
        source_declare_variant_adjust_args,
    );

    var semantic_diag_bag = semantic.diagnostic.Bag.init(arena.allocator());
    defer semantic_diag_bag.deinit();
    const semantic_start = profile_mod.nowNs();
    const analysis = semantic.analyzeProgramWithKnownAndOptionsAndDiagnosticsToHir(
        arena.allocator(),
        program,
        options.known_function_types,
        options.known_procedure_sigs,
        .{
            .target_layout = options.semantic_target_layout,
            .range_check = options.range_check,
            .fbackslash = options.fbackslash,
            .implicit_none = options.implicit_none,
            .allow_argument_mismatch = options.allow_argument_mismatch,
            .allow_common_mismatch = options.allow_common_mismatch,
            .allow_invalid_boz = options.allow_invalid_boz,
            .pedantic = options.pedantic,
            .unsigned_enabled = options.unsigned_enabled,
            .f2003_std = options.f2003_std,
            .f2008_std = options.f2008_std,
            .realloc_lhs = options.realloc_lhs,
            .max_array_constructor_elements = options.max_array_constructor_elements,
            .dialect = options.dialect,
            .declare_variant_adjust_args = declare_variant_adjust_args,
        },
        &semantic_diag_bag,
    ) catch |err| {
        if (profile) |p| {
            p.semantic_ns = profile_mod.elapsedNs(semantic_start);
            p.markFailure(.semantic);
        }
        diagnostics.setSemanticDiagnostic(diag_bag, &semantic_diag_bag, input_path, contents, err);
        return err;
    };
    if (profile) |p| p.semantic_ns = profile_mod.elapsedNs(semantic_start);
    _ = diagnostics.appendSemanticDiagnostics(diag_bag, &semantic_diag_bag, input_path, contents);
    omp_declare_variant.validateDeclareVariantCompatibility(arena.allocator(), program, input_path, contents, diag_bag) catch |err| {
        if (profile) |p| p.markFailure(.semantic);
        return err;
    };
    omp_minimal_directives.validateMinimalDirectiveCompatibility(arena.allocator(), analysis.semantic, input_path, contents, diag_bag) catch |err| {
        if (profile) |p| p.markFailure(.semantic);
        return err;
    };
    if (parse_had_diagnostics) {
        return error.UnexpectedToken;
    }

    var codegen_diag_bag = codegen.diagnostic.Bag.init(allocator);
    defer codegen_diag_bag.deinit();
    const codegen_start = profile_mod.nowNs();
    const output = codegen.emitModuleWithOptionsAndDiagnostics(
        allocator,
        analysis.hir,
        input_path,
        .{
            .bounds_check = options.bounds_check,
            .sign_zero = options.sign_zero,
            .pause_mode = options.pause_mode,
            .target = options.target,
        },
        &codegen_diag_bag,
    ) catch |err| {
        if (profile) |p| {
            p.codegen_ns = profile_mod.elapsedNs(codegen_start);
            profile_mod.applyCodegenBreakdown(p);
            p.markFailure(.codegen);
        }
        diagnostics.setCodegenDiagnostic(diag_bag, &codegen_diag_bag, input_path, contents, err);
        return err;
    };
    if (profile) |p| {
        p.codegen_ns = profile_mod.elapsedNs(codegen_start);
        profile_mod.applyCodegenBreakdown(p);
    }
    return output;
}

pub fn emitLlvmModuleToWriter(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    contents: []const u8,
    logical_lines: []logical_line.LogicalLine,
    writer: anytype,
    options: types.PipelineOptions,
    diag_bag: *diag.Bag,
    profile: ?*profile_mod.PipelineProfile,
) !void {
    if (logical_lines.len == 0) {
        const codegen_start = profile_mod.nowNs();
        var codegen_diag_bag = codegen.diagnostic.Bag.init(allocator);
        defer codegen_diag_bag.deinit();
        codegen.emitModuleToWriterWithOptionsAndDiagnostics(
            writer,
            allocator,
            hir.Program{ .target_layout = options.semantic_target_layout, .units = &.{}, .procedures = &.{} },
            input_path,
            .{
                .bounds_check = options.bounds_check,
                .sign_zero = options.sign_zero,
                .pause_mode = options.pause_mode,
                .target = options.target,
            },
            &codegen_diag_bag,
        ) catch |err| {
            if (profile) |p| {
                p.codegen_ns = profile_mod.elapsedNs(codegen_start);
                profile_mod.applyCodegenBreakdown(p);
                p.markFailure(.codegen);
            }
            diagnostics.setCodegenDiagnostic(diag_bag, &codegen_diag_bag, input_path, contents, err);
            return err;
        };
        if (profile) |p| {
            p.codegen_ns = profile_mod.elapsedNs(codegen_start);
            profile_mod.applyCodegenBreakdown(p);
        }
        return;
    }
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    var parse_diag_bag = parser.diagnostic.Bag.init(arena.allocator());
    defer parse_diag_bag.deinit();
    const parse_start = profile_mod.nowNs();
    const program = parser.parseProgramWithKnownModulesOptionsAndDiagnostics(
        arena.allocator(),
        logical_lines,
        options.known_module_preludes,
        .{
            .default_module_private = options.default_module_private,
            .cray_pointer = options.cray_pointer,
        },
        &parse_diag_bag,
    ) catch |err| {
        if (profile) |p| {
            p.parse_ns = profile_mod.elapsedNs(parse_start);
            p.markFailure(.parse);
        }
        try diagnostics.setParseDiagnostic(diag_bag, &parse_diag_bag, input_path, contents, logical_lines, err);
        return err;
    };
    if (profile) |p| p.parse_ns = profile_mod.elapsedNs(parse_start);
    const parse_had_diagnostics = try diagnostics.appendParserDiagnostics(diag_bag, &parse_diag_bag, input_path, contents, logical_lines, error.UnexpectedToken);
    if (parse_had_diagnostics) {
        if (profile) |p| p.markFailure(.parse);
    }
    omp_minimal_directives.validatePreSemanticDirectiveCompatibility(arena.allocator(), program, input_path, contents, diag_bag) catch |err| {
        if (profile) |p| p.markFailure(.semantic);
        return err;
    };

    var semantic_diag_bag = semantic.diagnostic.Bag.init(arena.allocator());
    defer semantic_diag_bag.deinit();
    const semantic_start = profile_mod.nowNs();
    const source_declare_variant_adjust_args = try omp_declare_variant.collectDeclareVariantAdjustArgs(
        arena.allocator(),
        program,
        contents,
    );
    const declare_variant_adjust_args = try mergeDeclareVariantAdjustArgs(
        arena.allocator(),
        options.declare_variant_adjust_args,
        source_declare_variant_adjust_args,
    );

    const analysis = semantic.analyzeProgramWithKnownAndOptionsAndDiagnosticsToHir(
        arena.allocator(),
        program,
        options.known_function_types,
        options.known_procedure_sigs,
        .{
            .target_layout = options.semantic_target_layout,
            .range_check = options.range_check,
            .fbackslash = options.fbackslash,
            .implicit_none = options.implicit_none,
            .allow_argument_mismatch = options.allow_argument_mismatch,
            .allow_common_mismatch = options.allow_common_mismatch,
            .allow_invalid_boz = options.allow_invalid_boz,
            .pedantic = options.pedantic,
            .unsigned_enabled = options.unsigned_enabled,
            .f2003_std = options.f2003_std,
            .f2008_std = options.f2008_std,
            .realloc_lhs = options.realloc_lhs,
            .max_array_constructor_elements = options.max_array_constructor_elements,
            .dialect = options.dialect,
            .declare_variant_adjust_args = declare_variant_adjust_args,
        },
        &semantic_diag_bag,
    ) catch |err| {
        if (profile) |p| {
            p.semantic_ns = profile_mod.elapsedNs(semantic_start);
            p.markFailure(.semantic);
        }
        diagnostics.setSemanticDiagnostic(diag_bag, &semantic_diag_bag, input_path, contents, err);
        return err;
    };
    if (profile) |p| p.semantic_ns = profile_mod.elapsedNs(semantic_start);
    _ = diagnostics.appendSemanticDiagnostics(diag_bag, &semantic_diag_bag, input_path, contents);
    omp_declare_variant.validateDeclareVariantCompatibility(arena.allocator(), program, input_path, contents, diag_bag) catch |err| {
        if (profile) |p| p.markFailure(.semantic);
        return err;
    };
    omp_minimal_directives.validateMinimalDirectiveCompatibility(arena.allocator(), analysis.semantic, input_path, contents, diag_bag) catch |err| {
        if (profile) |p| p.markFailure(.semantic);
        return err;
    };
    if (parse_had_diagnostics) {
        return error.UnexpectedToken;
    }

    var codegen_diag_bag = codegen.diagnostic.Bag.init(allocator);
    defer codegen_diag_bag.deinit();
    const codegen_start = profile_mod.nowNs();
    codegen.emitModuleToWriterWithOptionsAndDiagnostics(
        writer,
        allocator,
        analysis.hir,
        input_path,
        .{
            .bounds_check = options.bounds_check,
            .sign_zero = options.sign_zero,
            .pause_mode = options.pause_mode,
            .target = options.target,
        },
        &codegen_diag_bag,
    ) catch |err| {
        if (profile) |p| {
            p.codegen_ns = profile_mod.elapsedNs(codegen_start);
            profile_mod.applyCodegenBreakdown(p);
            p.markFailure(.codegen);
        }
        diagnostics.setCodegenDiagnostic(diag_bag, &codegen_diag_bag, input_path, contents, err);
        return err;
    };
    if (profile) |p| {
        p.codegen_ns = profile_mod.elapsedNs(codegen_start);
        profile_mod.applyCodegenBreakdown(p);
    }
    return;
}

fn mergeDeclareVariantAdjustArgs(
    arena: std.mem.Allocator,
    configured: []const semantic.Context.DeclareVariantAdjustArg,
    discovered: []const semantic.Context.DeclareVariantAdjustArg,
) ![]const semantic.Context.DeclareVariantAdjustArg {
    if (configured.len == 0) return discovered;
    if (discovered.len == 0) return configured;
    const merged = try arena.alloc(semantic.Context.DeclareVariantAdjustArg, configured.len + discovered.len);
    @memcpy(merged[0..configured.len], configured);
    @memcpy(merged[configured.len..], discovered);
    return merged;
}

test "configured and discovered declare variant adjustments are both preserved" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const configured = [_]semantic.Context.DeclareVariantAdjustArg{.{
        .procedure_name = "configured",
        .arg_name = "x",
        .kind = .need_device_ptr,
    }};
    const discovered = [_]semantic.Context.DeclareVariantAdjustArg{.{
        .procedure_name = "discovered",
        .arg_name = "y",
        .kind = .need_device_addr,
    }};
    const merged = try mergeDeclareVariantAdjustArgs(arena.allocator(), &configured, &discovered);
    try std.testing.expectEqual(@as(usize, 2), merged.len);
    try std.testing.expectEqualStrings("configured", merged[0].procedure_name);
    try std.testing.expectEqualStrings("discovered", merged[1].procedure_name);
}
