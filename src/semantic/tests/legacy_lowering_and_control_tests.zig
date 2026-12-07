const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const fixed_form = @import("../../frontend/fixed_form.zig");
const free_form = @import("../../frontend/free_form.zig");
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

test "semantic lowers nested ASSOCIATE selector that uses an enclosing alias" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();

    const source =
        "program p\n" ++
        "  type :: t\n" ++
        "    integer :: i\n" ++
        "  end type\n" ++
        "  type(t) :: x\n" ++
        "  associate (a => x)\n" ++
        "    associate (b => a%i)\n" ++
        "      b = 1\n" ++
        "    end associate\n" ++
        "  end associate\n" ++
        "end program\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);
    _ = try analyzeProgram(arena.allocator(), program);

    const stmts = program.units[0].stmts;
    try testing.expectEqual(@as(usize, 1), stmts.len);
    try testing.expect(stmts[0].node == .assignment);
    const target = stmts[0].node.assignment.target;
    try testing.expect(target.* == .component);
    try testing.expectEqualStrings("i", target.component.name);
    try testing.expect(target.component.base.* == .identifier);
    try testing.expectEqualStrings("x", target.component.base.identifier);
}

test "semantic lowers ASSOCIATE alias array section onto the selector" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();

    const source =
        "program p\n" ++
        "  type :: t\n" ++
        "    integer, allocatable :: z(:)\n" ++
        "  end type\n" ++
        "  type(t) :: y\n" ++
        "  integer :: x(3)\n" ++
        "  associate (z => y%z)\n" ++
        "    x(:) = z(:)\n" ++
        "  end associate\n" ++
        "end program\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);
    _ = try analyzeProgram(arena.allocator(), program);

    const stmts = program.units[0].stmts;
    try testing.expectEqual(@as(usize, 1), stmts.len);
    try testing.expect(stmts[0].node == .assignment);
    const value = stmts[0].node.assignment.value;
    try testing.expect(value.* == .component);
    try testing.expectEqualStrings("z", value.component.name);
    try testing.expectEqual(@as(usize, 1), value.component.args.len);
    try testing.expect(value.component.args[0].* == .dim_range);
    try testing.expect(value.component.base.* == .identifier);
    try testing.expectEqualStrings("y", value.component.base.identifier);
}

test "semantic keeps CHARACTER substring semantics when lowering an alias" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();

    const source =
        "program p\n" ++
        "  character(8) :: s\n" ++
        "  associate (c => s)\n" ++
        "    print *, c(2:4)\n" ++
        "  end associate\n" ++
        "end program\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);
    _ = try analyzeProgram(arena.allocator(), program);

    const stmts = program.units[0].stmts;
    try testing.expectEqual(@as(usize, 1), stmts.len);
    try testing.expect(stmts[0].node == .write);
    const arg = stmts[0].node.write.args[0];
    try testing.expect(arg.* == .substring);
    try testing.expectEqualStrings("s", arg.substring.name);
    try testing.expect(arg.substring.start != null);
    try testing.expect(arg.substring.end != null);
}

test "semantic resolves host function result designator inside a contained procedure" {
    const testing = std.testing;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();

    const allocator = testing.allocator;
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    const lines = try free_form.normalizeFreeForm(
        allocator,
        "module grid_m\n" ++
            "  type :: grid\n" ++
            "    integer :: n\n" ++
            "  contains\n" ++
            "    procedure :: doit\n" ++
            "  end type\n" ++
            "contains\n" ++
            "  subroutine doit(self)\n" ++
            "    class(grid) :: self\n" ++
            "  end subroutine\n" ++
            "end module\n" ++
            "module field_m\n" ++
            "  use grid_m\n" ++
            "  type :: field\n" ++
            "    type(grid) :: mesh\n" ++
            "  end type\n" ++
            "contains\n" ++
            "  type(field) function make()\n" ++
            "    call k()\n" ++
            "  contains\n" ++
            "    subroutine k()\n" ++
            "      call make%mesh%doit()\n" ++
            "    end subroutine\n" ++
            "  end function\n" ++
            "end module\n",
    );
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);
    const sem = try helpers.analyzeProgramWithKnownAndDiagnostics(arena.allocator(), program, &.{}, &.{}, &diag_capture.bag);
    try diag_capture.expectNone();

    var found_inner = false;
    for (sem.units) |unit| {
        if (!std.ascii.eqlIgnoreCase(unit.name, "k")) continue;
        found_inner = true;
        var found_result = false;
        for (unit.symbols) |sym| {
            if (!std.ascii.eqlIgnoreCase(sym.name, "make")) continue;
            found_result = true;
            try testing.expect(sym.is_host_associated);
            try testing.expectEqual(ast.TypeKind.derived, sym.loweredKind());
            try testing.expectEqualStrings("field", sym.type_spec.derived_type_name.?);
            break;
        }
        try testing.expect(found_result);
        break;
    }
    try testing.expect(found_inner);
}

test "semantic marks use-associated module data host-associated in a program" {
    const testing = std.testing;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();

    const allocator = testing.allocator;
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    const lines = try free_form.normalizeFreeForm(
        allocator,
        "module m\n" ++
            "  integer :: i = 0\n" ++
            "contains\n" ++
            "  subroutine bump()\n" ++
            "    i = i + 1\n" ++
            "  end subroutine\n" ++
            "end module\n" ++
            "program p\n" ++
            "  use m\n" ++
            "  call bump()\n" ++
            "  if (i /= 1) stop 1\n" ++
            "end program\n",
    );
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);
    const sem = try helpers.analyzeProgramWithKnownAndDiagnostics(arena.allocator(), program, &.{}, &.{}, &diag_capture.bag);
    try diag_capture.expectNone();

    var found_program = false;
    for (sem.units) |unit| {
        if (unit.kind != .program) continue;
        found_program = true;
        var found_data = false;
        for (unit.symbols) |sym| {
            if (!std.ascii.eqlIgnoreCase(sym.name, "i")) continue;
            found_data = true;
            try testing.expect(sym.is_host_associated);
            try testing.expectEqualStrings("m", sym.host_owner_name.?);
            break;
        }
        try testing.expect(found_data);
    }
    try testing.expect(found_program);
}

test "semantic leaves plain external function references as procedures" {
    const testing = std.testing;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();

    const allocator = testing.allocator;
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();

    const lines = try free_form.normalizeFreeForm(
        allocator,
        "module m\n" ++
            "contains\n" ++
            "  subroutine outer()\n" ++
            "    call inner()\n" ++
            "  contains\n" ++
            "    subroutine inner()\n" ++
            "      real :: r\n" ++
            "      r = ext_fn()\n" ++
            "    end subroutine\n" ++
            "  end subroutine\n" ++
            "end module\n",
    );
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);
    const sem = try helpers.analyzeProgramWithKnownAndDiagnostics(arena.allocator(), program, &.{}, &.{}, &diag_capture.bag);
    try diag_capture.expectNone();

    var found_inner = false;
    for (sem.units) |unit| {
        if (!std.ascii.eqlIgnoreCase(unit.name, "inner")) continue;
        found_inner = true;
        var found_ext = false;
        for (unit.symbols) |sym| {
            if (!std.ascii.eqlIgnoreCase(sym.name, "ext_fn")) continue;
            found_ext = true;
            try testing.expect(!sym.is_host_associated);
            break;
        }
        try testing.expect(found_ext);
        break;
    }
    try testing.expect(found_inner);
}

test "semantic still rejects subscripting a derived-type scalar dummy" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();

    const source =
        "subroutine s(x)\n" ++
        "  type :: t\n" ++
        "    integer :: i\n" ++
        "  end type\n" ++
        "  type(t) :: x\n" ++
        "  integer :: n\n" ++
        "  n = x(1)\n" ++
        "end subroutine\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    try testing.expectError(error.InvalidSubscript, analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag));
    const diag_info = try diag_capture.take();
    defer diag_capture.release(diag_info);
    try testing.expectEqualStrings("CF3150", diag_info.code);
    try testing.expectEqualStrings("object is not subscriptable in this context", diag_info.message);
}

test "semantic accepts a shared assumed-size dummy declared before an ENTRY" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();

    const source =
        "subroutine sub(a, b)\n" ++
        "  use iso_c_binding\n" ++
        "  implicit none\n" ++
        "  character(len=1, kind=c_char) :: a(*), b\n" ++
        "  character(len=1, kind=c_char) :: x, y\n" ++
        "  value :: b\n" ++
        "  entry sub_entry(x, y)\n" ++
        "  x = 'd'\n" ++
        "end subroutine\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    try diag_capture.expectNone();
}
