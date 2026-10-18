const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const fixed_form = @import("../../frontend/fixed_form.zig");
const parser = @import("../../frontend/parser/mod.zig");

const api = @import("../split/api/mod.zig");
const helpers = @import("helpers.zig");
const analyzeProgram = api.analyzeProgram;
const analyzeProgramWithOptions = api.analyzeProgramWithOptions;
const analyzeProgramWithDiagnostics = helpers.analyzeProgramWithDiagnostics;
const DiagCapture = helpers.DiagCapture;

test "semantic reports CF3123 for nested logical IF" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      LOGICAL B,C\n" ++
        "      INTEGER A\n" ++
        "      IF (C) A=1\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    var program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 1), program.units.len);
    try testing.expectEqual(@as(usize, 1), program.units[0].stmts.len);
    try testing.expect(program.units[0].stmts[0].node == .if_single);

    const inner_condition = try arena.allocator().create(ast.Expr);
    inner_condition.* = .{ .identifier = "B" };
    const inner_if = try arena.allocator().create(ast.StmtNode);
    inner_if.* = .{ .if_single = .{
        .condition = inner_condition,
        .stmt = program.units[0].stmts[0].node.if_single.stmt,
    } };
    program.units[0].stmts[0].node.if_single.stmt = inner_if;
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.InvalidLogicalIfNesting, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqualStrings("CF3123", diag.code);
}

test "semantic reports CF3124 for non-character OPEN control type" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      OPEN(UNIT=10,ACCESS=1)\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.InvalidIoControlType, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqual(@as(usize, 2), diag.line);
    try testing.expectEqual(@as(usize, 27), diag.column);
    try testing.expect(std.mem.eql(u8, diag.code, "CF3124"));
    try testing.expect(std.mem.eql(u8, diag.line_text, "OPEN(UNIT=10,ACCESS=1)"));
}

test "semantic reports CF3125 for invalid OPEN control literal value" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      OPEN(UNIT=10,ACCESS='RANDOM')\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.InvalidIoControlValue, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqual(@as(usize, 2), diag.line);
    try testing.expectEqual(@as(usize, 27), diag.column);
    try testing.expect(std.mem.eql(u8, diag.code, "CF3125"));
    try testing.expect(std.mem.eql(u8, diag.line_text, "OPEN(UNIT=10,ACCESS='RANDOM')"));
}

test "semantic accepts OPEN control literal with trailing blanks" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      OPEN(UNIT=10,STATUS='OLD       ')\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    _ = try analyzeProgram(arena.allocator(), program);
}

test "semantic reports CF3130 for INTEGER IF condition" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER I\n" ++
        "      IF (I) I=1\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.InvalidConditionType, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqual(@as(usize, 3), diag.line);
    try testing.expectEqual(@as(usize, 11), diag.column);
    try testing.expect(std.mem.eql(u8, diag.code, "CF3130"));
    try testing.expect(std.mem.eql(u8, diag.line_text, "IF (I) I=1"));
}

test "semantic reports CF3130 for REAL DO WHILE condition" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      REAL R\n" ++
        "      DO WHILE (R)\n" ++
        "      CONTINUE\n" ++
        "      END DO\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.InvalidConditionType, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqual(@as(usize, 3), diag.line);
    try testing.expectEqual(@as(usize, 17), diag.column);
    try testing.expect(std.mem.eql(u8, diag.code, "CF3130"));
    try testing.expect(std.mem.eql(u8, diag.line_text, "DO WHILE (R)"));
}

test "semantic rejects REAL DO control variable" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      REAL I\n" ++
        "      DO 10 I = 1, 3\n" ++
        "   10 CONTINUE\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.AssignmentTypeMismatch, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqual(@as(usize, 3), diag.line);
    try testing.expectEqualStrings("CF3184", diag.code);
    try testing.expectEqualStrings("DO variable must be a scalar INTEGER", diag.message);
    try testing.expect(std.mem.eql(u8, diag.line_text, "DO 10 I = 1, 3"));
}

test "semantic rejects compile-time zero DO step" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER I\n" ++
        "      DO 10 I = 1, 3, 0\n" ++
        "   10 CONTINUE\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    try testing.expectError(error.AssignmentTypeMismatch, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag = try diag_capture.take();
    defer diag_capture.release(diag);
    try testing.expectEqual(@as(usize, 3), diag.line);
    try testing.expect(std.mem.eql(u8, diag.code, "CF3108"));
    try testing.expectEqualStrings("DO step must not be zero", diag.message);
}

test "semantic f77 dialect lowers integer DO with real bounds and step" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      INTEGER I, ACC\n" ++
        "      ACC = 0\n" ++
        "      DO 10 I = 6.7, 9.325D0\n" ++
        "         ACC = ACC + I\n" ++
        "10    CONTINUE\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    _ = try analyzeProgramWithOptions(arena.allocator(), program, .{ .dialect = .f77_legacy });

    const stmts = program.units[0].stmts;
    try testing.expect(stmts.len >= 7);
    var found_do_while = false;
    for (stmts) |stmt| {
        if (stmt.node == .do_while) {
            found_do_while = true;
            break;
        }
    }
    try testing.expect(found_do_while);
}

test "semantic lowers ASSOCIATE blocks into their bodies" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S(A)\n" ++
        "      INTEGER A(4)\n" ++
        "      ASSOCIATE (X => A(2))\n" ++
        "        X = 42\n" ++
        "      END ASSOCIATE\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    _ = try analyzeProgram(arena.allocator(), program);

    const stmts = program.units[0].stmts;
    try testing.expectEqual(@as(usize, 1), stmts.len);
    try testing.expect(stmts[0].node == .assignment);
    try testing.expect(stmts[0].node.assignment.target.* == .call_or_subscript);
}
