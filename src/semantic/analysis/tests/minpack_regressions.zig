const std = @import("std");
const free_form = @import("../../../frontend/free_form.zig");
const parser = @import("../../../frontend/parser/mod.zig");
const test_support = @import("support.zig");

const DiagCapture = test_support.DiagCapture;
const analyzeProgramWithDiagnostics = test_support.analyzeProgramWithDiagnostics;

test "MINPACK: host-associated iso_fortran_env kind constant is visible in a module procedure expression" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module minpack_like\n" ++
        "  use iso_fortran_env, only: wp => real64\n" ++
        "  implicit none\n" ++
        "contains\n" ++
        "  pure real(wp) function enorm(n, x)\n" ++
        "    integer, intent(in) :: n\n" ++
        "    real(wp), intent(in) :: x(n)\n" ++
        "    real(wp), parameter :: rgiant = 1.304e19_wp\n" ++
        "    enorm = rgiant/real(n, wp)\n" ++
        "  end function enorm\n" ++
        "end module minpack_like\n";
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

test "MINPACK: rank-one actual sequences into an explicit-shape dummy of higher rank" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module minpack_seq\n" ++
        "  implicit none\n" ++
        "contains\n" ++
        "  subroutine r1mpyq(mm, n, a, lda, v, w)\n" ++
        "    integer, intent(in) :: mm, n, lda\n" ++
        "    real, intent(inout) :: a(lda, n)\n" ++
        "    real, intent(in) :: v(n), w(n)\n" ++
        "    a(1, 1) = v(1) + w(1)\n" ++
        "  end subroutine r1mpyq\n" ++
        "  subroutine apply(n, qtf, wa2, wa3, wa, index)\n" ++
        "    integer, intent(in) :: n, index\n" ++
        "    real, intent(inout) :: qtf(n), wa(n)\n" ++
        "    real, intent(in) :: wa2(n), wa3(n)\n" ++
        "    call r1mpyq(1, n, qtf, 1, wa2, wa3)\n" ++
        "    call tail(n, wa(index + 1), n)\n" ++
        "  end subroutine apply\n" ++
        "  subroutine tail(n, r, lr)\n" ++
        "    integer, intent(in) :: n, lr\n" ++
        "    real, intent(inout) :: r(lr)\n" ++
        "    r(1) = 0.0\n" ++
        "  end subroutine tail\n" ++
        "end module minpack_seq\n";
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

test "MINPACK: module re-exports use-associated iso_fortran_env kind parameter" {
    const testing = std.testing;
    const allocator = testing.allocator;
    const source =
        "module dbg3_mod\n" ++
        "  use iso_fortran_env, only: wp => real64\n" ++
        "  implicit none\n" ++
        "  real(wp) :: z\n" ++
        "end module dbg3_mod\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    const analysis = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    var found = false;
    for (analysis.units[0].symbols) |sym| {
        if (std.ascii.eqlIgnoreCase(sym.name, "wp")) found = true;
    }
    try testing.expect(found);
}
