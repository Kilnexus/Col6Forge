const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const fixed_form = @import("../../frontend/fixed_form.zig");
const parser = @import("../../frontend/parser/mod.zig");
const hir = @import("../../hir/mod.zig");
const api = @import("../split/api/mod.zig");
const helpers = @import("helpers.zig");

const DiagCapture = helpers.DiagCapture;
const analyzeProgramToHir = api.analyzeProgramWithKnownAndOptionsAndDiagnosticsToHir;
const expectParseErrorInvariant = helpers.expectParseErrorInvariant;

const CallActual = struct {
    expr: *ast.Expr,
    inside_logical_if: bool,
};

fn firstCallActual(unit: *const hir.Unit) ?CallActual {
    for (unit.syntax.stmts) |stmt| {
        const call, const inside_logical_if = switch (stmt.node) {
            .call => |call| .{ call, false },
            .if_single => |if_single| switch (if_single.stmt.*) {
                .call => |call| .{ call, true },
                else => continue,
            },
            else => continue,
        };
        if (call.args.len == 0 or call.args[0] != .expr) continue;
        return .{
            .expr = call.args[0].expr.value,
            .inside_logical_if = inside_logical_if,
        };
    }
    return null;
}

fn expectCallActualHirInvariant(
    source: []const u8,
    expected_callee: []const u8,
    expected_type: ast.TypeKind,
    expected_rank: usize,
    expected_intrinsic: bool,
    expected_inside_logical_if: bool,
) !void {
    const testing = std.testing;
    const allocator = testing.allocator;

    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    const result = try analyzeProgramToHir(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &diag_capture.bag,
    );
    try diag_capture.expectNone();
    try testing.expectEqual(@as(usize, 1), result.hir.units.len);

    const unit = &result.hir.units[0];
    const actual = firstCallActual(unit) orelse return error.TestExpectedEqual;
    try testing.expectEqual(expected_inside_logical_if, actual.inside_logical_if);
    try testing.expect(actual.expr.* == .call_or_subscript);
    try testing.expect(std.ascii.eqlIgnoreCase(actual.expr.call_or_subscript.name, expected_callee));

    const info = unit.exprInfo(actual.expr) orelse return error.TestExpectedEqual;
    try testing.expectEqual(expected_type, info.type_spec.lowered_kind);
    try testing.expectEqual(expected_rank, info.rank);
    try testing.expectEqual(hir.Resolution.call, info.resolution);
    const symbol_index = info.symbol_index orelse return error.TestExpectedEqual;
    try testing.expectEqual(expected_intrinsic, unit.semantic.symbols[symbol_index].is_intrinsic);

    for (unit.semantic.symbols) |sym| {
        try testing.expect(!sym.is_generated_temp);
        try testing.expect(!std.mem.startsWith(u8, sym.name, "__cf_conv_arr_"));
    }
}

test "invariant array lowering 01 REAL(array) keeps typed rank-one HIR" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A(3)\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "REAL", .real, 1, true, false);
}

test "invariant array lowering 02 DBLE(array) keeps typed rank-one HIR" {
    const source =
        "      SUBROUTINE S\n" ++
        "      REAL A(3)\n" ++
        "      CALL U(DBLE(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "DBLE", .double_precision, 1, true, false);
}

test "invariant array lowering 03 INT(array) keeps typed rank-one HIR" {
    const source =
        "      SUBROUTINE S\n" ++
        "      REAL A(3)\n" ++
        "      CALL U(INT(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "INT", .integer, 1, true, false);
}

test "invariant array lowering 04 scalar conversion stays scalar in HIR" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "REAL", .real, 0, true, false);
}

test "invariant array lowering 05 EXTERNAL shadow of REAL is not intrinsic" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A(3)\n" ++
        "      EXTERNAL REAL,U\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "REAL", .real, 0, false, false);
}

test "invariant array lowering 06 statement-function shadow is not intrinsic" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A(3)\n" ++
        "      REAL(X)=X\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "REAL", .real, 0, false, false);
}

test "invariant array lowering 07 LOGICAL IF keeps syntax and rank-one HIR" {
    const source =
        "      SUBROUTINE S\n" ++
        "      REAL A(3)\n" ++
        "      IF (.TRUE.) CALL U(DBLE(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "DBLE", .double_precision, 1, true, true);
}

test "invariant array lowering 08 conversion over array expression is rank one" {
    const source =
        "      SUBROUTINE S\n" ++
        "      REAL A(3),B(3)\n" ++
        "      CALL U(INT(A+B))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "INT", .integer, 1, true, false);
}

test "invariant array lowering 09 conversion on assumed-size array is rejected" {
    const testing = std.testing;
    const allocator = testing.allocator;
    const source =
        "      SUBROUTINE S(A)\n" ++
        "      INTEGER A(*)\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";

    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(
        error.InvalidArgumentCount,
        analyzeProgramToHir(arena.allocator(), program, &.{}, &.{}, .{}, &diag_capture.bag),
    );
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqualStrings(catalog.semantic.invalid_argument_count.code, diag.code);
    try testing.expect(std.mem.indexOf(u8, diag.message, "upper bound in the last dimension") != null);
}

test "invariant array lowering 10 conversion on array section is rank one" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A(3)\n" ++
        "      CALL U(REAL(A(1:3)))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "REAL", .real, 1, true, false);
}

test "invariant array lowering 11 declaration bounds reject triplet stride" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A(1:5:2)\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";
    try expectParseErrorInvariant(source, error.UnexpectedToken, "CF2017");
}

test "invariant array lowering 12 conversion on deferred-shape array is rank one" {
    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER A(:)\n" ++
        "      CALL U(REAL(A))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "REAL", .real, 1, true, false);
}

test "invariant array lowering 13 LOGICAL IF expression conversion stays typed" {
    const source =
        "      SUBROUTINE S\n" ++
        "      REAL A(3),B(3)\n" ++
        "      IF (.TRUE.) CALL U(INT(A+B))\n" ++
        "      END\n";
    try expectCallActualHirInvariant(source, "INT", .integer, 1, true, true);
}
