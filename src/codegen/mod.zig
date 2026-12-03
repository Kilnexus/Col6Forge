pub const ir = @import("ir.zig");
pub const llvm = @import("llvm/codegen/mod.zig");
pub const input = @import("input.zig");
pub const diagnostic = @import("diagnostic.zig");
const std = @import("std");
const catalog = @import("../common/error_catalog.zig");
const fixed_form = @import("../frontend/fixed_form.zig");
const parser = @import("../frontend/parser/mod.zig");
const sema = @import("../semantic/mod.zig");

pub const IRType = ir.IRType;
pub const CodegenOptions = llvm.CodegenOptions;
pub const CodegenSubStage = llvm.CodegenSubStage;
pub const CodegenBreakdownSample = llvm.CodegenBreakdownSample;

pub fn emitModule(allocator: @import("std").mem.Allocator, program: input.HirProgram, source_name: []const u8) ![]const u8 {
    var diag_bag = diagnostic.Bag.init(allocator);
    defer diag_bag.deinit();
    return emitModuleWithOptionsAndDiagnostics(allocator, program, source_name, .{}, &diag_bag);
}

pub fn emitModuleToWriter(writer: anytype, allocator: @import("std").mem.Allocator, program: input.HirProgram, source_name: []const u8) !void {
    var diag_bag = diagnostic.Bag.init(allocator);
    defer diag_bag.deinit();
    return emitModuleToWriterWithOptionsAndDiagnostics(writer, allocator, program, source_name, .{}, &diag_bag);
}

pub fn emitModuleWithOptions(
    allocator: @import("std").mem.Allocator,
    program: input.HirProgram,
    source_name: []const u8,
    options: CodegenOptions,
) ![]const u8 {
    var diag_bag = diagnostic.Bag.init(allocator);
    defer diag_bag.deinit();
    return emitModuleWithOptionsAndDiagnostics(allocator, program, source_name, options, &diag_bag);
}

pub fn emitModuleToWriterWithOptions(
    writer: anytype,
    allocator: @import("std").mem.Allocator,
    program: input.HirProgram,
    source_name: []const u8,
    options: CodegenOptions,
) !void {
    var diag_bag = diagnostic.Bag.init(allocator);
    defer diag_bag.deinit();
    return emitModuleToWriterWithOptionsAndDiagnostics(writer, allocator, program, source_name, options, &diag_bag);
}

pub fn emitModuleWithOptionsAndDiagnostics(
    allocator: std.mem.Allocator,
    program: input.HirProgram,
    source_name: []const u8,
    options: CodegenOptions,
    diag_bag: *diagnostic.Bag,
) ![]const u8 {
    diag_bag.clear();
    return llvm.emitModuleWithDiagnostics(allocator, program, source_name, options, diag_bag);
}

pub fn emitModuleToWriterWithOptionsAndDiagnostics(
    writer: anytype,
    allocator: std.mem.Allocator,
    program: input.HirProgram,
    source_name: []const u8,
    options: CodegenOptions,
    diag_bag: *diagnostic.Bag,
) !void {
    diag_bag.clear();
    return llvm.emitModuleToWriterWithDiagnostics(writer, allocator, program, source_name, options, diag_bag);
}

pub fn takeLastBreakdownSample() ?CodegenBreakdownSample {
    return llvm.takeLastBreakdownSample();
}

test "emitModuleWithOptionsAndDiagnostics keeps codegen diagnostics in explicit bag" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        \\      PROGRAM P
        \\      INTEGER I
        \\      CHARACTER C
        \\      I = LEN(C)
        \\      END
        \\
    ;
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();

    const program = try parser.parseProgram(arena.allocator(), lines);
    var sem_diag_bag = sema.diagnostic.Bag.init(arena.allocator());
    defer sem_diag_bag.deinit();
    const analysis = try sema.analyzeProgramWithKnownAndOptionsAndDiagnosticsToHir(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &sem_diag_bag,
    );

    // The codegen boundary must still diagnose malformed HIR even when the
    // frontend normally prevents it. Start from valid HIR, then inject an
    // invalid CHARACTER KIND argument without changing the source location.
    var len_call: ?*input.Expr = null;
    find_len: for (analysis.hir.units[0].expressions) |expr_info| {
        switch (expr_info.syntax.*) {
            .call_or_subscript => |call| {
                if (std.ascii.eqlIgnoreCase(call.name, "LEN")) {
                    len_call = expr_info.syntax;
                    break :find_len;
                }
            },
            else => {},
        }
    }
    const call_expr = len_call orelse return error.TestExpectedEqual;
    try testing.expectEqual(@as(usize, 1), call_expr.call_or_subscript.args.len);
    const extra_arg = try arena.allocator().create(input.Expr);
    extra_arg.* = .{ .literal = .{ .kind = .string, .text = "'B'" } };
    const malformed_args = try arena.allocator().alloc(*input.Expr, 2);
    malformed_args[0] = call_expr.call_or_subscript.args[0];
    malformed_args[1] = extra_arg;
    call_expr.call_or_subscript.args = malformed_args;

    var diag_bag = diagnostic.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    try testing.expectError(
        error.UnsupportedIntrinsicType,
        emitModuleWithOptionsAndDiagnostics(
            arena.allocator(),
            analysis.hir,
            "diag_explicit_codegen.f",
            .{},
            &diag_bag,
        ),
    );

    const diag = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag);
    try testing.expectEqualStrings(catalog.codegen.unsupported_intrinsic_type.code, diag.code);
    try testing.expectEqual(@as(usize, 4), diag.line);
}
