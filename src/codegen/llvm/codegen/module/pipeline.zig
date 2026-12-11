const std = @import("std");
const input = @import("../../../input.zig");
const codegen_diag = @import("../../../diagnostic.zig");
const context = @import("../context/mod.zig");
const builder_mod = @import("../builder.zig");
const stmts = @import("../../stmts/function.zig");
const breakdown_mod = @import("breakdown.zig");
const common_blocks = @import("common_blocks.zig");
const format_maps_mod = @import("format_maps.zig");
const fallbacks = @import("fallbacks.zig");
const intrinsic_wrappers = @import("intrinsic_wrappers.zig");
const unit_prep = @import("unit_prep.zig");

const Program = input.HirProgram;
pub const CodegenOptions = context.CodegenOptions;

fn isWasmTarget(target: ?[]const u8) bool {
    const t = target orelse return false;
    return std.mem.startsWith(u8, t, "wasm32") or std.mem.startsWith(u8, t, "wasm64");
}

fn fallbackUnitForSourceName(program: Program, source_name: []const u8) input.ProgramUnit {
    return if (program.units.len == 0) .{
        .kind = .program,
        .name = source_name,
        .bind_name = null,
        .result_name = null,
        .args = &.{},
        .decls = &.{},
        .decl_sources = &.{},
        .stmts = &.{},
        .expr_sources = &.{},
    } else program.units[0].syntax;
}

pub fn emitModule(
    allocator: std.mem.Allocator,
    program: Program,
    source_name: []const u8,
    options: CodegenOptions,
) ![]const u8 {
    var diag_bag = codegen_diag.Bag.init(allocator);
    defer diag_bag.deinit();
    return emitModuleWithDiagnostics(allocator, program, source_name, options, &diag_bag);
}

pub fn emitModuleWithDiagnostics(
    allocator: std.mem.Allocator,
    program: Program,
    source_name: []const u8,
    options: CodegenOptions,
    diag_bag: *codegen_diag.Bag,
) ![]const u8 {
    var writer_alloc: std.Io.Writer.Allocating = .init(allocator);
    errdefer writer_alloc.deinit();
    try emitModuleToWriterWithDiagnostics(&writer_alloc.writer, allocator, program, source_name, options, diag_bag);
    return try writer_alloc.toOwnedSlice();
}

pub fn emitModuleToWriter(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: Program,
    source_name: []const u8,
    options: CodegenOptions,
) !void {
    var diag_bag = codegen_diag.Bag.init(allocator);
    defer diag_bag.deinit();
    return emitModuleToWriterWithDiagnostics(writer, allocator, program, source_name, options, &diag_bag);
}

pub fn emitModuleToWriterWithDiagnostics(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: Program,
    source_name: []const u8,
    options: CodegenOptions,
    diag_bag: *codegen_diag.Bag,
) !void {
    diag_bag.clear();
    breakdown_mod.clearLastBreakdownSample();
    var timings: breakdown_mod.CodegenBreakdownSample = .{};
    const total_start = breakdown_mod.nowNs();
    defer {
        timings.total_ns = breakdown_mod.elapsedNs(total_start);
        breakdown_mod.storeLastBreakdownSample(timings);
    }

    const prelude_start = breakdown_mod.nowNs();
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const scratch = arena.allocator();

    var effective_options = options;
    effective_options.target_layout = program.target_layout;

    var builder = builder_mod.Builder(@TypeOf(writer)).initWithOptions(writer, .{
        .lower_common_as_weak = isWasmTarget(effective_options.target),
    });
    try builder.moduleHeader(source_name);

    var decls = std.StringHashMap(context.IRDecl).init(scratch);
    defer decls.deinit();
    var defined = std.StringHashMap(void).init(scratch);
    defer defined.deinit();
    var known_procedure_sigs = context.CaseInsensitiveStringHashMap(input.sema.KnownProcedureSig).initContext(scratch, .{});
    defer known_procedure_sigs.deinit();

    var prelude_state = unit_prep.collectPreludeState(
        scratch,
        program,
        &defined,
        &known_procedure_sigs,
    ) catch |err| {
        breakdown_mod.markFailure(&timings, .prelude);
        if (err == error.MultipleProgramUnits) {
            const info = codegen_diag.codegenErrorInfo(err);
            diag_bag.set(1, 1, info.code, info.message, "");
        } else {
            fallbacks.setCodegenDiagForUnit(diag_bag, fallbackUnitForSourceName(program, source_name), err);
        }
        return err;
    };
    defer prelude_state.deinit();
    timings.prelude_ns = breakdown_mod.elapsedNs(prelude_start);

    const common_start = breakdown_mod.nowNs();
    var common_map = try common_blocks.buildCommonBlocks(scratch, program, effective_options);
    defer common_map.deinit();
    try common_blocks.emitCommonGlobals(&builder, &common_map);
    timings.common_layouts_ns = breakdown_mod.elapsedNs(common_start);

    var string_pool = context.StringPool.init(scratch);
    defer string_pool.deinit();
    var intrinsic_wrapper_map = std.StringHashMap(context.IntrinsicWrapperKind).init(scratch);
    defer intrinsic_wrapper_map.deinit();

    for (program.units) |hir_unit| {
        const unit = hir_unit.syntax;
        if (unit.kind == .module) continue;
        fallbacks.noteFallbackForUnit(diag_bag, unit);

        const format_start = breakdown_mod.nowNs();
        const sem_unit = &hir_unit.semantic;
        var unit_formats = format_maps_mod.buildFormatMaps(scratch, &builder, unit, diag_bag) catch |err| {
            breakdown_mod.markFailure(&timings, .format_maps);
            fallbacks.setCodegenDiagForUnit(diag_bag, unit, err);
            return err;
        };
        timings.format_maps_ns += breakdown_mod.elapsedNs(format_start);

        const unit_emit_start = breakdown_mod.nowNs();
        const codegen_unit = try unit_prep.prepareCodegenUnitWithOwnerDecls(scratch, program, unit);
        var ctx = try context.Context.init(
            scratch,
            source_name,
            codegen_unit,
            sem_unit,
            &decls,
            &defined,
            &unit_formats.labels,
            &unit_formats.inline_items,
            &string_pool,
            &intrinsic_wrapper_map,
            &known_procedure_sigs,
            effective_options,
            diag_bag,
        );
        defer ctx.deinit();
        try ctx.installHirExpressions(hir_unit.expressions);
        stmts.emitFunction(&ctx, &builder) catch |err| {
            breakdown_mod.markFailure(&timings, .unit_emit);
            if (!ctx.hasDiagnostic()) {
                if (ctx.current_source) |source| {
                    ctx.setDiagnosticFromSource(source, err);
                } else if (ctx.current_stmt) |stmt| {
                    ctx.setDiagnosticFromStmt(stmt, err);
                } else {
                    fallbacks.setCodegenDiagForUnit(diag_bag, unit, err);
                }
            }
            return err;
        };
        timings.unit_emit_ns += breakdown_mod.elapsedNs(unit_emit_start);
    }

    const wrappers_start = breakdown_mod.nowNs();
    try intrinsic_wrappers.emitIntrinsicWrappers(&builder, &intrinsic_wrapper_map, effective_options);
    timings.intrinsic_wrappers_ns = breakdown_mod.elapsedNs(wrappers_start);

    const strings_start = breakdown_mod.nowNs();
    for (string_pool.items.items) |entry| {
        try builder.globalString(entry.name, entry.bytes);
    }
    timings.string_globals_ns = breakdown_mod.elapsedNs(strings_start);

    const main_start = breakdown_mod.nowNs();
    if (prelude_state.program_mangled) |entry_name| {
        try builder.defineStartWithRet(.i32, "main");
        try builder.defineEnd();
        try builder.entryLabel();
        for (prelude_state.block_data_mangled.items) |block_name| {
            try builder.callTyped(null, .void, block_name, &.{});
        }
        try builder.callTyped(null, .void, entry_name, &.{});
        try builder.retValue(.i32, "0");
        try builder.functionEnd();
    } else {
        // A source file without a main program (a module or subroutine library
        // built on its own) still has to link as an executable, which is what the
        // `dg-do link` tests expect and what gfortran's driver provides. The
        // definition is weak so that several such objects can be linked together.
        try builder.defineWeakStartWithRet(.i32, "main");
        try builder.defineEnd();
        try builder.entryLabel();
        try builder.retValue(.i32, "0");
        try builder.functionEnd();
    }
    timings.entry_main_ns = breakdown_mod.elapsedNs(main_start);

    const decls_start = breakdown_mod.nowNs();
    var decl_it = decls.iterator();
    while (decl_it.next()) |entry| {
        const decl = entry.value_ptr.*;
        const name = entry.key_ptr.*;
        try builder.declare(name, decl.ret_type, decl.sig, decl.varargs);
    }
    timings.decls_ns = breakdown_mod.elapsedNs(decls_start);
}
