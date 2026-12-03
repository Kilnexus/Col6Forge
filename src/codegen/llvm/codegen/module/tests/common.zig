pub const std = @import("std");
pub const ast = @import("../../../../../ast/nodes.zig");
pub const input = @import("../../../../input.zig");
pub const catalog = @import("../../../../../common/error_catalog.zig");
pub const codegen_diag = @import("../../../../diagnostic.zig");
pub const fixed_form = @import("../../../../../frontend/fixed_form.zig");
pub const free_form = @import("../../../../../frontend/free_form.zig");
pub const parser = @import("../../../../../frontend/parser/mod.zig");
pub const split_api = @import("../../../../../semantic/split/api/mod.zig");
pub const codegen = @import("../mod.zig");
pub const fallbacks = @import("../fallbacks.zig");
pub const test_support = @import("../test_support.zig");

pub fn emitModule(
    allocator: std.mem.Allocator,
    program: input.Program,
    sem_program: input.sema.SemanticProgram,
    source_name: []const u8,
    options: codegen.CodegenOptions,
) ![]const u8 {
    var hir_arena = std.heap.ArenaAllocator.init(allocator);
    defer hir_arena.deinit();
    const hir_program = try testHirProgram(hir_arena.allocator(), program, sem_program, options);
    return codegen.emitModule(allocator, hir_program, source_name, options);
}

pub fn emitModuleToWriter(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: input.Program,
    sem_program: input.sema.SemanticProgram,
    source_name: []const u8,
    options: codegen.CodegenOptions,
) !void {
    var hir_arena = std.heap.ArenaAllocator.init(allocator);
    defer hir_arena.deinit();
    const hir_program = try testHirProgram(hir_arena.allocator(), program, sem_program, options);
    return codegen.emitModuleToWriter(writer, allocator, hir_program, source_name, options);
}

pub fn emitModuleToWriterWithDiagnostics(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: input.Program,
    sem_program: input.sema.SemanticProgram,
    source_name: []const u8,
    options: codegen.CodegenOptions,
    diag_bag: *codegen_diag.Bag,
) !void {
    var hir_arena = std.heap.ArenaAllocator.init(allocator);
    defer hir_arena.deinit();
    const hir_program = try testHirProgram(hir_arena.allocator(), program, sem_program, options);
    return codegen.emitModuleToWriterWithDiagnostics(writer, allocator, hir_program, source_name, options, diag_bag);
}

pub fn analyzeDeclarationsOnly(allocator: std.mem.Allocator, program: input.Program) !input.sema.SemanticProgram {
    const saved_stmts = try allocator.alloc([]input.Stmt, program.units.len);
    for (program.units, 0..) |unit, idx| {
        saved_stmts[idx] = unit.stmts;
        program.units[idx].stmts = &.{};
    }
    defer for (program.units, saved_stmts) |*unit, stmts| {
        unit.stmts = stmts;
    };
    return split_api.analyzeProgram(allocator, program);
}

pub fn outputHasI32MulBy(output: []const u8, factor: i64) bool {
    var suffix_buf: [32]u8 = undefined;
    const suffix = std.fmt.bufPrint(&suffix_buf, ", {d}", .{factor}) catch return false;
    var lines = std.mem.splitScalar(u8, output, '\n');
    while (lines.next()) |line| {
        if (std.mem.indexOf(u8, line, " = mul i32 ") != null and std.mem.endsWith(u8, line, suffix)) return true;
    }
    return false;
}

fn testHirProgram(
    allocator: std.mem.Allocator,
    program: input.Program,
    sem_program: input.sema.SemanticProgram,
    options: codegen.CodegenOptions,
) !input.HirProgram {
    if (program.units.len != sem_program.units.len) return error.MissingSemanticUnit;

    const units = try allocator.alloc(input.HirUnit, program.units.len);
    for (program.units, sem_program.units, units) |unit, sem_unit, *hir_unit| {
        hir_unit.* = .{
            .syntax = unit,
            .semantic = sem_unit,
            .expressions = &.{},
        };
    }

    const procedures = try allocator.alloc(input.hir.NamedProcedure, options.known_procedure_sigs.len);
    for (options.known_procedure_sigs, procedures) |known, *procedure| {
        procedure.* = .{
            .name = known.name,
            .signature = .{
                .kind = known.kind,
                .arg_count = known.arg_count,
                .alt_return_count = known.alt_return_count,
                .args = known.args,
                .pure = known.pure,
                .elemental = known.elemental,
                .is_pointer = known.is_pointer,
                .result_rank = known.result_rank,
                .result_type_spec = known.result_type_spec,
                .result_shape_signature = known.result_shape_signature,
                .result_allocatable = known.result_allocatable,
                .result_contiguous = known.result_contiguous,
                .result_procedure_pointer = known.result_procedure_pointer,
                .actual_requires_explicit_interface = known.actual_requires_explicit_interface,
                .definition_known_from_current_program = known.definition_known_from_current_program,
            },
        };
    }

    return .{
        .target_layout = options.target_layout,
        .units = units,
        .procedures = procedures,
    };
}
pub const setCodegenDiagForUnit = fallbacks.setCodegenDiagForUnit;
pub const makeIdentExpr = test_support.makeIdentExpr;
pub const makeLiteralExpr = test_support.makeLiteralExpr;
pub const makeLocalArraySymbol = test_support.makeLocalArraySymbol;
pub const makeLocalScalarSymbol = test_support.makeLocalScalarSymbol;
pub const makeLocalCharacterSymbol = test_support.makeLocalCharacterSymbol;
pub const makeIntrinsicFunctionSymbol = test_support.makeIntrinsicFunctionSymbol;
pub const makeSourceRef = test_support.makeSourceRef;
