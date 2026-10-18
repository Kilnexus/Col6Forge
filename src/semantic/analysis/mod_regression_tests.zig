const std = @import("std");
const diag = @import("../diagnostic.zig");
const fixed_form = @import("../../frontend/fixed_form.zig");
const free_form = @import("../../frontend/free_form.zig");
const parser = @import("../../frontend/parser/mod.zig");
const split_api = @import("../split/api/mod.zig");
const test_support = @import("tests/support.zig");

const DiagCapture = test_support.DiagCapture;
const analyzeProgramWithDiagnostics = test_support.analyzeProgramWithDiagnostics;

test "structure constructor rejects incompatible procedure component actual" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  type :: rectangle\n" ++
        "    real :: width, height\n" ++
        "    procedure(get_area_ai), pointer :: get_area\n" ++
        "  end type rectangle\n" ++
        "  abstract interface\n" ++
        "    real function get_area_ai(this)\n" ++
        "      import :: rectangle\n" ++
        "      class(rectangle), intent(in) :: this\n" ++
        "    end function get_area_ai\n" ++
        "  end interface\n" ++
        "  type(rectangle) :: rect\n" ++
        "  rect = rectangle(1.0, 2.0, get2)\n" ++
        "contains\n" ++
        "  real function get2(this)\n" ++
        "    type(rectangle), intent(in) :: this\n" ++
        "    get2 = 2.0 * this%width * this%height\n" ++
        "  end function get2\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &diag_bag,
    ) catch {};

    const got = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Polymorphic mismatch in argument") != null);
}

test "procedure component actual argument keeps imported explicit interface metadata" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "type :: parent\n" ++
        "end type\n" ++
        "type, extends(parent) :: extension\n" ++
        "  procedure(extension_proc), pointer :: ppc\n" ++
        "end type\n" ++
        "class(extension), allocatable :: x\n" ++
        "call some_proc(x%ppc)\n" ++
        "contains\n" ++
        "  subroutine parent_proc(arg)\n" ++
        "    class(parent), intent(in) :: arg\n" ++
        "  end subroutine\n" ++
        "  subroutine extension_proc(arg)\n" ++
        "    class(extension), intent(in) :: arg\n" ++
        "  end subroutine\n" ++
        "  subroutine some_proc(proc)\n" ++
        "    procedure(parent_proc) :: proc\n" ++
        "    type(parent) :: a\n" ++
        "    call proc(a)\n" ++
        "  end subroutine\n" ++
        "end\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Derived type mismatch in argument") != null);
}

test "explicit interface compares CHARACTER(*,kind) dummy against known procedure" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "subroutine f4(a, b)\n" ++
        "  integer :: a\n" ++
        "  real :: b\n" ++
        "end subroutine\n" ++
        "subroutine h4\n" ++
        "  interface\n" ++
        "    subroutine f4(a, b)\n" ++
        "      integer :: a\n" ++
        "      character(*,4) :: b\n" ++
        "    end subroutine\n" ++
        "  end interface\n" ++
        "end subroutine h4\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Interface mismatch in dummy procedure") != null);
    try testing.expect(std.mem.indexOf(u8, got.message, "(CHARACTER(*,4)/REAL(4))") != null);
}

test "dummy procedure interface still validates deferred-shape function result" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "pure function runge_kutta_step(t, r_, dr, h) result(res)\n" ++
        "    real, intent(in) :: t, r_(:), h\n" ++
        "    real, dimension(:), allocatable :: res\n" ++
        "    interface\n" ++
        "        pure function dr(t, r_)\n" ++
        "            real, intent(in) :: t, r_(:)\n" ++
        "            real :: dr(:)\n" ++
        "        end function\n" ++
        "    end interface\n" ++
        "    allocate(res(size(r_)))\n" ++
        "end function\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "deferred shape") != null);
}

test "polymorphic actual in function reference requires explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  class(*), allocatable :: x\n" ++
        "  print *, f(x)\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Explicit interface required") != null);
}

test "invalid class star declaration does not suppress later explicit-interface diagnostic" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  class(*) :: x\n" ++
        "  print *, f(x)\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(arena.allocator(), program, &.{}, &.{}, .{}, &diag_bag) catch {};
    try testing.expect(diag_bag.count() >= 2);

    var saw_class_star = false;
    var saw_explicit_interface = false;
    for (diag_bag.items.items) |item| {
        if (std.mem.indexOf(u8, item.message, "CLASS(*) entity must be dummy, allocatable or pointer") != null) {
            saw_class_star = true;
        }
        if (std.mem.indexOf(u8, item.message, "Explicit interface required") != null) {
            saw_explicit_interface = true;
        }
    }
    try testing.expect(saw_class_star);
    try testing.expect(saw_explicit_interface);
}

test "implicit external mismatch is shared across top-level program units" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "integer function left()\n" ++
        "  call sub(left)\n" ++
        "end function left\n" ++
        "\n" ++
        "function right(arg)\n" ++
        "  call sub(arg)\n" ++
        "end function right\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(arena.allocator(), program, &.{}, &.{}, .{}, &diag_bag) catch {};
    var saw_type_mismatch = false;
    for (diag_bag.items.items) |item| {
        if (std.mem.indexOf(u8, item.message, "Type mismatch in argument") == null) continue;
        saw_type_mismatch = true;
        break;
    }
    try testing.expect(saw_type_mismatch);
}

test "explicit diagnostic bag preserves interface dummy mismatch details" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "subroutine f4(a, b)\n" ++
        "  integer :: a\n" ++
        "  real :: b\n" ++
        "end subroutine\n" ++
        "subroutine h4\n" ++
        "  interface\n" ++
        "    subroutine f4(a, b)\n" ++
        "      integer :: a\n" ++
        "      character(*,4) :: b\n" ++
        "    end subroutine\n" ++
        "  end interface\n" ++
        "end subroutine h4\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(arena.allocator(), program, &.{}, &.{}, .{}, &diag_bag) catch {};
    try testing.expect(diag_bag.count() != 0);
    var saw_interface_mismatch = false;
    for (diag_bag.items.items) |item| {
        if (std.mem.indexOf(u8, item.message, "(CHARACTER(*,4)/REAL(4))") == null) continue;
        saw_interface_mismatch = true;
        break;
    }
    try testing.expect(saw_interface_mismatch);
}

test "character kind selector rejects visible generic interface reference" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module m\n" ++
        "  interface gkind\n" ++
        "    procedure g\n" ++
        "  end interface\n" ++
        "contains\n" ++
        "  subroutine f(x)\n" ++
        "    character(kind=gkind()) :: x\n" ++
        "  end subroutine\n" ++
        "  integer function g()\n" ++
        "    g = 1\n" ++
        "  end function\n" ++
        "end module m\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "must be an intrinsic") != null);
}

test "ambiguous imported generic interfaces reject matching call" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "subroutine recopy(n, c)\n" ++
        "  real, intent(in) :: n\n" ++
        "  character(6) :: c\n" ++
        "end subroutine recopy\n" ++
        "module f77_blas_extra\n" ++
        "  public :: bl_copy\n" ++
        "  interface bl_copy\n" ++
        "    module procedure sdcopy\n" ++
        "  end interface\n" ++
        "contains\n" ++
        "  subroutine sdcopy(n, c)\n" ++
        "    real, intent(in) :: n\n" ++
        "    character(6) :: c\n" ++
        "  end subroutine sdcopy\n" ++
        "end module f77_blas_extra\n" ++
        "module f77_blas_generic\n" ++
        "  interface bl_copy\n" ++
        "    subroutine recopy(n, c)\n" ++
        "      real, intent(in) :: n\n" ++
        "      character(6) :: c\n" ++
        "    end subroutine recopy\n" ++
        "  end interface\n" ++
        "end module f77_blas_generic\n" ++
        "program main\n" ++
        "  use f77_blas_extra\n" ++
        "  use f77_blas_generic\n" ++
        "  character(6) :: chr\n" ++
        "  call bl_copy(1.0, chr)\n" ++
        "end program main\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Ambiguous interfaces") != null);
}

test "external function declaration does not preempt procedure actual mismatch diagnostics" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program memain\n" ++
        "  implicit none\n" ++
        "  integer subr\n" ++
        "  external subr\n" ++
        "  external i4\n" ++
        "  external r4\n" ++
        "  integer r4\n" ++
        "  call foo(subr)\n" ++
        "  call bar(i4)\n" ++
        "  call baz(r4)\n" ++
        "end program memain\n" ++
        "subroutine foo(ifun)\n" ++
        "  integer(kind=4) ifun\n" ++
        "  external ifun\n" ++
        "  integer y\n" ++
        "  y = ifun(32)\n" ++
        "end subroutine foo\n" ++
        "subroutine bar(sub)\n" ++
        "  call sub\n" ++
        "end subroutine bar\n" ++
        "subroutine subr(x)\n" ++
        "  integer x\n" ++
        "end subroutine subr\n" ++
        "integer(kind=4) function i4()\n" ++
        "  i4 = 42\n" ++
        "end function i4\n" ++
        "real(kind=4) function r4()\n" ++
        "  r4 = 1.0\n" ++
        "end function r4\n" ++
        "subroutine baz(ifun)\n" ++
        "  integer(kind=4) ifun\n" ++
        "  external ifun\n" ++
        "  integer y\n" ++
        "  y = ifun(32)\n" ++
        "end subroutine baz\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Return type mismatch of function") == null);
}

test "pure procedure rejects impure procedure component calls" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program prog\n" ++
        "  interface\n" ++
        "    integer function nf()\n" ++
        "    end function\n" ++
        "    pure integer function pf()\n" ++
        "    end function\n" ++
        "  end interface\n" ++
        "  type :: t\n" ++
        "    procedure(nf), nopass, pointer :: nf => null()\n" ++
        "    procedure(pf), nopass, pointer :: pf => null()\n" ++
        "  end type\n" ++
        "contains\n" ++
        "  pure integer function eval(a)\n" ++
        "    type(t), intent(in) :: a\n" ++
        "    eval = a%pf()\n" ++
        "    eval = a%nf()\n" ++
        "  end function eval\n" ++
        "end program prog\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "Reference to impure function") != null);
}

test "typed explicit scalar reference resolves as legacy function call in expression context" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "      SUBROUTINE S\n" ++
        "      DOUBLE PRECISION D1MACH, X\n" ++
        "      X = D1MACH(4)\n" ++
        "      END\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    try diag_capture.expectNone();
}

test "character component substring resolves as character expression" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  type :: t\n" ++
        "    character(6) :: name\n" ++
        "  end type\n" ++
        "  type(t) :: a\n" ++
        "  character(2) :: part\n" ++
        "  part = a%name(2:3)\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    try diag_capture.expectNone();
}

test "character array component element substring resolves as character expression" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  type :: t\n" ++
        "    character(2) :: name(2)\n" ++
        "  end type\n" ++
        "  type(t) :: a\n" ++
        "  character(1) :: part\n" ++
        "  part = a%name(1)(1:1)\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    try diag_capture.expectNone();
}

test "assumed-type intrinsic candidate statements stay compatible with sequence association" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const candidates = [_]struct {
        name: []const u8,
        stmt: []const u8,
    }{
        .{ .name = "lbound", .stmt = "    if (any (lbound(arg2) /= lbounds)) STOP 2\n" },
        .{ .name = "ubound", .stmt = "    if (any (ubound(arg2) /= ubounds)) STOP 3\n" },
        .{ .name = "shape", .stmt = "    if (any (shape(arg2) /= ubounds-lbounds+1)) STOP 4\n" },
        .{ .name = "size", .stmt = "    if (size(arg2) /= product (ubounds-lbounds+1)) STOP 5\n" },
        .{ .name = "rank", .stmt = "    if (rank (arg2) /= 2) STOP 6\n" },
        .{
            .name = "all-five",
            .stmt = "    if (any (lbound(arg2) /= lbounds)) STOP 2\n" ++
                "    if (any (ubound(arg2) /= ubounds)) STOP 3\n" ++
                "    if (any (shape(arg2) /= ubounds-lbounds+1)) STOP 4\n" ++
                "    if (size(arg2) /= product (ubounds-lbounds+1)) STOP 5\n" ++
                "    if (rank (arg2) /= 2) STOP 6\n",
        },
    };

    for (candidates) |candidate| {
        const source = try std.fmt.allocPrint(
            allocator,
            "module mod\n" ++
                "contains\n" ++
                "  subroutine sub_array_shape(arg2, lbounds, ubounds)\n" ++
                "    type(*), target :: arg2(:,:)\n" ++
                "    integer :: lbounds(2), ubounds(2)\n" ++
                "{s}" ++
                "    call sub_array_assumed(arg2)\n" ++
                "  end subroutine sub_array_shape\n" ++
                "  subroutine sub_array_assumed(arg3)\n" ++
                "    type(*), target :: arg3(*)\n" ++
                "  end subroutine sub_array_assumed\n" ++
                "end module mod\n",
            .{candidate.stmt},
        );
        defer allocator.free(source);

        const lines = try free_form.normalizeFreeForm(allocator, source);
        defer free_form.freeLogicalLines(allocator, lines);

        var arena = std.heap.ArenaAllocator.init(allocator);
        defer arena.deinit();
        const program = try parser.parseProgram(arena.allocator(), lines);

        var diag_capture = DiagCapture.init(allocator);
        defer diag_capture.deinit();
        _ = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    }
}
