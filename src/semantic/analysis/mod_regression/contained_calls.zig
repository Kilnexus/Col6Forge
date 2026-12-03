const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const diag = @import("../../diagnostic.zig");
const free_form = @import("../../../frontend/free_form.zig");
const parser = @import("../../../frontend/parser/mod.zig");
const split_api = @import("../../split/api/mod.zig");

test "whole-array component actual preserves integer rank-one HIR for contained call" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program test\n" ++
        "  type t\n" ++
        "    integer :: i\n" ++
        "    integer :: j\n" ++
        "  end type\n" ++
        "  type (t) :: a(5)\n" ++
        "  call sub('one',a%j)\n" ++
        "contains\n" ++
        "  subroutine sub(key,a)\n" ++
        "    integer, intent(out) :: a(:)\n" ++
        "    character(*), intent(in) :: key\n" ++
        "    a = 1\n" ++
        "  end subroutine\n" ++
        "end program\n";

    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    const result = try split_api.analyzeProgramWithKnownAndOptionsAndDiagnosticsToHir(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &diag_bag,
    );
    try testing.expect(!diag_bag.has());
    try testing.expectEqual(@as(usize, 2), result.hir.units.len);

    const host = &result.hir.units[0];
    var call_count: usize = 0;
    var actual_expr: ?*ast.Expr = null;
    for (host.syntax.stmts) |stmt| {
        if (stmt.node != .call) continue;
        call_count += 1;
        const call = stmt.node.call;
        try testing.expectEqual(@as(usize, 2), call.args.len);
        try testing.expect(call.args[1] == .expr);
        actual_expr = call.args[1].expr.value;
    }
    try testing.expectEqual(@as(usize, 1), call_count);
    const component_expr = actual_expr orelse return error.TestExpectedEqual;
    try testing.expect(component_expr.* == .component);

    const info = host.exprInfo(component_expr) orelse return error.TestExpectedEqual;
    try testing.expectEqual(ast.TypeKind.integer, info.type_spec.lowered_kind);
    try testing.expectEqual(@as(usize, 1), info.rank);
}

test "whole-array component actual survives full program semantic analysis" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program test\n" ++
        "  type t\n" ++
        "    integer :: i\n" ++
        "    integer :: j\n" ++
        "  end type\n" ++
        "  type (t) :: a(5)\n" ++
        "  call sub('one',a%j)\n" ++
        "  call sub('two',a%i)\n" ++
        "contains\n" ++
        "  subroutine sub(key,a)\n" ++
        "    integer, intent(out) :: a(:)\n" ++
        "    character(*), intent(in) :: key\n" ++
        "    a = 1\n" ++
        "  end subroutine\n" ++
        "end program\n";

    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    _ = try split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &diag_bag,
    );
    try testing.expect(!diag_bag.has());
}

test "single-target generic assignment aliases contained procedure in anonymous host" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "implicit none\n" ++
        "\n" ++
        "type :: varying_string\n" ++
        "end type\n" ++
        "\n" ++
        "interface assignment(=)\n" ++
        "   procedure op_assign_VS_CH\n" ++
        "end interface\n" ++
        "\n" ++
        "contains\n" ++
        "\n" ++
        "subroutine op_assign_VS_CH (var, exp)\n" ++
        "  type(varying_string), intent(out) :: var\n" ++
        "  character(LEN=*), intent(in)      :: exp\n" ++
        "end subroutine\n" ++
        "\n" ++
        "subroutine split_CH (string)\n" ++
        "  type(varying_string) :: string\n" ++
        "  string = \"\"\n" ++
        "end subroutine\n" ++
        "\n" ++
        "end\n";

    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    _ = try split_api.analyzeProgram(arena.allocator(), program);
}
