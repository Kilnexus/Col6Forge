const std = @import("std");
const input = @import("../../input.zig");
const codegen_diag = @import("../../diagnostic.zig");
const module = @import("module/mod.zig");

pub const CodegenOptions = module.CodegenOptions;
pub const CodegenSubStage = module.CodegenSubStage;
pub const CodegenBreakdownSample = module.CodegenBreakdownSample;

pub fn takeLastBreakdownSample() ?CodegenBreakdownSample {
    return module.takeLastBreakdownSample();
}

pub fn emitModule(
    allocator: std.mem.Allocator,
    program: input.Program,
    sem: input.sema.SemanticProgram,
    source_name: []const u8,
    options: CodegenOptions,
) ![]const u8 {
    return module.emitModule(allocator, program, sem, source_name, options);
}

pub fn emitModuleWithDiagnostics(
    allocator: std.mem.Allocator,
    program: input.Program,
    sem: input.sema.SemanticProgram,
    source_name: []const u8,
    options: CodegenOptions,
    diag_bag: *codegen_diag.Bag,
) ![]const u8 {
    return module.emitModuleWithDiagnostics(allocator, program, sem, source_name, options, diag_bag);
}

pub fn emitModuleToWriter(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: input.Program,
    sem: input.sema.SemanticProgram,
    source_name: []const u8,
    options: CodegenOptions,
) !void {
    return module.emitModuleToWriter(writer, allocator, program, sem, source_name, options);
}

pub fn emitModuleToWriterWithDiagnostics(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: input.Program,
    sem: input.sema.SemanticProgram,
    source_name: []const u8,
    options: CodegenOptions,
    diag_bag: *codegen_diag.Bag,
) !void {
    return module.emitModuleToWriterWithDiagnostics(writer, allocator, program, sem, source_name, options, diag_bag);
}
