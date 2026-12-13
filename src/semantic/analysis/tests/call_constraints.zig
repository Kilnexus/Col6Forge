const support = @import("support.zig");
const std = support.std;
const ast = support.ast;
const catalog = support.catalog;
const symbols = support.symbols;
const context = support.context;
const procedure_calls = support.procedure_calls;
const diag = support.diag;
const fixed_form = support.fixed_form;
const free_form = support.free_form;
const parser = support.parser;
const split_api = support.split_api;
const UnitAnalyzer = support.UnitAnalyzer;
const recordSemanticError = support.recordSemanticError;
const DiagCapture = support.DiagCapture;
const analyzeProgramWithDiagnostics = support.analyzeProgramWithDiagnostics;

test "type-bound function called by CALL reports should be a SUBROUTINE" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module m\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "  contains\n" ++
        "    procedure :: f\n" ++
        "  end type t\n" ++
        "contains\n" ++
        "  integer function f(this)\n" ++
        "    class(t) :: this\n" ++
        "    f = 1\n" ++
        "  end function f\n" ++
        "  subroutine s(obj)\n" ++
        "    class(t) :: obj\n" ++
        "    call obj%f\n" ++
        "  end subroutine s\n" ++
        "end module m\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 3), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expectEqualStrings("should be a SUBROUTINE", got.message);
}

test "parent component selector supports type-bound CALL" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module m\n" ++
        "  implicit none\n" ++
        "  type :: middle\n" ++
        "  contains\n" ++
        "    procedure :: p\n" ++
        "  end type middle\n" ++
        "  type, extends(middle) :: bottom\n" ++
        "  end type bottom\n" ++
        "contains\n" ++
        "  subroutine p(this)\n" ++
        "    class(middle) :: this\n" ++
        "  end subroutine p\n" ++
        "  subroutine s(obj)\n" ++
        "    class(bottom) :: obj\n" ++
        "    call obj%middle%p\n" ++
        "  end subroutine s\n" ++
        "end module m\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 3), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = try analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag);
    try diag_capture.expectNone();
}

test "polymorphic actual requires explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module m\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "  end type t\n" ++
        "contains\n" ++
        "  subroutine s(obj)\n" ++
        "    class(t) :: obj\n" ++
        "    call missing_proc(obj)\n" ++
        "  end subroutine s\n" ++
        "end module m\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 2), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expectEqualStrings(catalog.semantic.explicit_interface_required.code, got.code);
}

test "assumed-shape dummy without visible interface requires explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program main\n" ++
        "  real, dimension(2) :: a\n" ++
        "  call foo(a)\n" ++
        "end program main\n" ++
        "subroutine foo(a)\n" ++
        "  real, dimension(:) :: a\n" ++
        "end subroutine foo\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 2), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expectEqualStrings(catalog.semantic.explicit_interface_required.code, got.code);
}

test "optional dummy without visible interface requires explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program main\n" ++
        "  real :: a\n" ++
        "  call sub(a)\n" ++
        "end program main\n" ++
        "subroutine sub(a, i)\n" ++
        "  real :: a\n" ++
        "  integer, optional :: i\n" ++
        "end subroutine sub\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 2), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expectEqualStrings(catalog.semantic.explicit_interface_required.code, got.code);
}

test "intrinsic call with keyword actuals does not require explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "function c_f_string(cptr) result(fptr)\n" ++
        "  use iso_c_binding\n" ++
        "  implicit none\n" ++
        "  type(c_ptr), intent(in) :: cptr\n" ++
        "  character(kind=c_char), dimension(:), pointer :: fptr\n" ++
        "  interface\n" ++
        "     function strlen(string) result(len) bind(c,name=\"strlen\")\n" ++
        "       import\n" ++
        "       type(c_ptr), value :: string\n" ++
        "       integer(c_int) :: len\n" ++
        "     end function strlen\n" ++
        "  end interface\n" ++
        "  call c_f_pointer(fptr=fptr, cptr=cptr, shape=[strlen(cptr)])\n" ++
        "end function c_f_string\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 1), program.units.len);

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena.allocator());
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena.allocator());
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena.allocator());
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena.allocator());
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena.allocator());
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena.allocator());

    var unit = program.units[0];
    var analyzer_instance = UnitAnalyzer.init(
        arena.allocator(),
        &unit,
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        false,
    );
    _ = try analyzer_instance.analyze();
    try testing.expect(!analyzer_instance.ctx.hasDiagnostic());
}

test "move_alloc intrinsic call diagnoses duplicate stat keyword instead of explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  integer, allocatable :: i, o\n" ++
        "  integer :: st, s2\n" ++
        "  call move_alloc(i, o, stat=st, stat=s2)\n" ++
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
    try testing.expectEqualStrings(catalog.semantic.invalid_intrinsic_keyword_argument.code, got.code);
    try testing.expect(std.mem.indexOf(u8, got.message, "Keyword 'stat'") != null);
}

test "no_arg_check dummy is preserved into intrinsic actual restrictions" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "subroutine s(a)\n" ++
        "  !GCC$ ATTRIBUTES NO_ARG_CHECK :: a\n" ++
        "  integer :: a\n" ++
        "  print *, transfer(a, 1)\n" ++
        "end subroutine s\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena.allocator());
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena.allocator());
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena.allocator());
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena.allocator());
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena.allocator());
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena.allocator());

    var unit = program.units[0];
    var analyzer_instance = UnitAnalyzer.init(
        arena.allocator(),
        &unit,
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        false,
    );
    _ = analyzer_instance.analyze() catch {};
    const got = analyzer_instance.ctx.takeDiagnostic() orelse return error.TestExpectedEqual;
    defer analyzer_instance.ctx.releaseDiagnostic(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "NO_ARG_CHECK") != null);
}

test "allocatable polymorphic dummy enforces polymorphic allocatable same declared type actuals" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "implicit none\n" ++
        "type :: base\n" ++
        "end type\n" ++
        "type, extends(base) :: ext\n" ++
        "end type\n" ++
        "type(base), allocatable :: a\n" ++
        "class(base), pointer :: b\n" ++
        "class(ext), allocatable :: c\n" ++
        "call test(a)\n" ++
        "call test(b)\n" ++
        "call test(c)\n" ++
        "contains\n" ++
        "  subroutine test(arg)\n" ++
        "    class(base), allocatable :: arg\n" ++
        "  end subroutine\n" ++
        "end\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();
    _ = split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(arena.allocator(), program, &.{}, &.{}, .{}, &diag_bag) catch {};

    try testing.expect(diag_bag.count() >= 3);
    try testing.expect(std.mem.indexOf(u8, diag_bag.items.items[0].message, "must be polymorphic") != null);
    try testing.expect(std.mem.indexOf(u8, diag_bag.items.items[1].message, "must be ALLOCATABLE") != null);
    try testing.expect(std.mem.indexOf(u8, diag_bag.items.items[2].message, "same declared type") != null);
}

test "TRANSFER rejects mold with zero storage size" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  type t\n" ++
        "  end type\n" ++
        "  type(t) :: x(2)\n" ++
        "  print *, transfer(1, x)\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena.allocator());
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena.allocator());
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena.allocator());
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena.allocator());
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena.allocator());
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena.allocator());

    var unit = program.units[0];
    var analyzer_instance = UnitAnalyzer.init(
        arena.allocator(),
        &unit,
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        false,
    );
    _ = analyzer_instance.analyze() catch {};
    const got = analyzer_instance.ctx.takeDiagnostic() orelse return error.TestExpectedEqual;
    defer analyzer_instance.ctx.releaseDiagnostic(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "shall not have storage size 0") != null);
}

test "assumed_type_5 third unit keeps NO_ARG_CHECK on analyzed symbol" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = try std.Io.Dir.cwd().readFileAlloc(std.testing.io, "tests/gcc-tests/gfortran.dg/assumed_type_5.f90", allocator, .limited(1024 * 1024));
    defer allocator.free(source);
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena.allocator());
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena.allocator());
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena.allocator());
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena.allocator());
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena.allocator());
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena.allocator());

    var unit = program.units[2];
    var analyzer_instance = UnitAnalyzer.init(
        arena.allocator(),
        &unit,
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        false,
    );
    _ = analyzer_instance.analyze() catch {};
    const a_idx = @import("../resolve_symbols.zig").findSymbolIndex(&analyzer_instance.ctx, "a") orelse return error.TestExpectedEqual;
    try testing.expect(analyzer_instance.ctx.symbols.items[a_idx].no_arg_check);
}

test "assumed_type_5 third unit emits NO_ARG_CHECK diagnostic in isolation" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = try std.Io.Dir.cwd().readFileAlloc(std.testing.io, "tests/gcc-tests/gfortran.dg/assumed_type_5.f90", allocator, .limited(1024 * 1024));
    defer allocator.free(source);
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena.allocator());
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena.allocator());
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena.allocator());
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena.allocator());
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena.allocator());
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena.allocator());
    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    var unit = program.units[2];
    var analyzer_instance = UnitAnalyzer.initWithDiagnostics(
        arena.allocator(),
        &unit,
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        false,
        &diag_bag,
    );
    _ = analyzer_instance.analyze() catch {};
    const items = diag_bag.items.items;
    try testing.expect(items.len != 0);
    var saw_no_arg_check = false;
    for (items) |item| {
        if (std.mem.indexOf(u8, item.message, "NO_ARG_CHECK") != null) saw_no_arg_check = true;
    }
    try testing.expect(saw_no_arg_check);
}

test "assumed_type_5 full program analysis includes NO_ARG_CHECK diagnostics" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = try std.Io.Dir.cwd().readFileAlloc(std.testing.io, "tests/gcc-tests/gfortran.dg/assumed_type_5.f90", allocator, .limited(1024 * 1024));
    defer allocator.free(source);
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

    const items = diag_bag.items.items;
    var saw_no_arg_check = false;
    for (items) |item| {
        if (std.mem.indexOf(u8, item.message, "NO_ARG_CHECK") != null) saw_no_arg_check = true;
    }
    try testing.expect(saw_no_arg_check);
}

test "move_alloc intrinsic call rejects INTENT(IN) allocatable from-argument" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "subroutine s(from, to)\n" ++
        "  integer, allocatable, intent(in) :: from\n" ++
        "  integer, allocatable :: to\n" ++
        "  call move_alloc(from, to)\n" ++
        "end subroutine s\n";

    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const program = try parser.parseProgram(arena_allocator, lines);
    try testing.expectEqual(@as(usize, 1), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    try testing.expectError(
        error.InvalidArgumentCount,
        analyzeProgramWithDiagnostics(arena_allocator, program, &diag_capture.bag),
    );
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expect(std.mem.indexOf(u8, got.message, "INTENT(IN)") != null);
}

test "move_alloc intrinsic call rejects aliasing between from and to" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  type :: linked_list\n" ++
        "    type(linked_list), allocatable :: link\n" ++
        "    integer :: value\n" ++
        "  end type linked_list\n" ++
        "  type(linked_list) :: test\n" ++
        "  allocate(test%link)\n" ++
        "  allocate(test%link%link)\n" ++
        "  call move_alloc(test%link, test%link%link)\n" ++
        "end program p\n";

    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const program = try parser.parseProgram(arena_allocator, lines);
    try testing.expectEqual(@as(usize, 1), program.units.len);

    var diag_bag = diag.Bag.init(arena_allocator);
    defer diag_bag.deinit();

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena_allocator);
    defer known_function_type_specs.deinit();
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena_allocator);
    defer known_procedure_sigs.deinit();
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena_allocator);
    defer known_host_parameters.deinit();
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena_allocator);
    defer known_host_derived_types.deinit();
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena_allocator);
    defer known_host_interface_sources.deinit();
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena_allocator);
    defer known_host_abstract_interfaces.deinit();

    var analyzer = UnitAnalyzer.initWithDiagnostics(
        arena_allocator,
        @constCast(&program.units[0]),
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        true,
        &diag_bag,
    );
    try testing.expectError(error.InvalidArgumentCount, analyzer.analyze());
    try testing.expect(diag_bag.count() != 0);
    try testing.expect(std.mem.indexOf(u8, diag_bag.items.items[0].message, "aliasing restrictions") != null);
}

test "date_and_time intrinsic call diagnoses wide character actual instead of explicit interface" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  character(kind=4,len=20) :: s4\n" ++
        "  call date_and_time(date=s4)\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var known_function_type_specs = std.StringHashMap(symbols.TypeSpec).init(arena.allocator());
    var known_procedure_sigs = std.StringHashMap(context.Context.ProcedureSig).init(arena.allocator());
    var known_host_parameters = std.StringHashMap(symbols.Symbol).init(arena.allocator());
    var known_host_derived_types = std.StringHashMap(context.Context.DerivedTypeInfo).init(arena.allocator());
    var known_host_interface_sources = std.StringHashMap(ast.DeclSource).init(arena.allocator());
    var known_host_abstract_interfaces = std.StringHashMap(void).init(arena.allocator());

    var unit = program.units[0];
    var analyzer_instance = UnitAnalyzer.init(
        arena.allocator(),
        &unit,
        &.{},
        &known_function_type_specs,
        &known_procedure_sigs,
        &known_host_parameters,
        &known_host_derived_types,
        &known_host_interface_sources,
        &known_host_abstract_interfaces,
        null,
        .{},
        false,
    );
    _ = analyzer_instance.analyze() catch {};
    const got = analyzer_instance.ctx.takeDiagnostic() orelse return error.TestExpectedEqual;
    defer analyzer_instance.ctx.releaseDiagnostic(got);
    try testing.expectEqualStrings(catalog.semantic.invalid_argument_count.code, got.code);
    try testing.expect(std.mem.indexOf(u8, got.message, "must be of kind 1") != null);
}

test "c_f_pointer rejects shape actual for scalar fptr" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  use iso_c_binding\n" ++
        "  type(c_ptr) :: cp\n" ++
        "  integer, pointer :: p\n" ++
        "  call c_f_pointer(cp, p, shape=[2])\n" ++
        "end program p\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 1), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expectEqualStrings(catalog.semantic.invalid_argument_count.code, got.code);
    try testing.expect(std.mem.indexOf(u8, got.message, "Unexpected SHAPE argument") != null);
}

test "c_f_pointer rejects non-pointer fptr actual" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "module m\n" ++
        "  use iso_c_binding\n" ++
        "contains\n" ++
        "  subroutine s(cp)\n" ++
        "    type(c_ptr), value :: cp\n" ++
        "    integer :: x\n" ++
        "    call c_f_pointer(cp, x)\n" ++
        "  end subroutine s\n" ++
        "end module m\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    try testing.expectEqual(@as(usize, 2), program.units.len);

    var diag_capture = DiagCapture.init(allocator);
    defer diag_capture.deinit();
    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_capture.bag) catch {};
    const got = try diag_capture.take();
    defer diag_capture.release(got);
    try testing.expectEqualStrings(catalog.semantic.invalid_argument_count.code, got.code);
    try testing.expect(std.mem.indexOf(u8, got.message, "must be a pointer") != null);
}

test "GOTO variable that was never ASSIGNed reports a missing target label" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  integer :: j\n" ++
        "  goto j\n" ++
        "end\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_bag) catch {};
    var found = false;
    while (diag_bag.take()) |diag_item| {
        defer diag_bag.release(diag_item);
        if (std.mem.indexOf(u8, diag_item.message, "not been assigned a target label") != null) found = true;
    }
    try testing.expect(found);
}

test "integer format variable that was never ASSIGNed reports a missing format label" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "program p\n" ++
        "  integer :: fmtvar\n" ++
        "  write (*, fmtvar) 1\n" ++
        "end\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_bag) catch {};
    var found = false;
    while (diag_bag.take()) |diag_item| {
        defer diag_bag.release(diag_item);
        if (std.mem.indexOf(u8, diag_item.message, "not been assigned a format label") != null) found = true;
    }
    try testing.expect(found);
}

fn semanticDiagnostics(allocator: std.mem.Allocator, source: []const u8, fragment: []const u8) !bool {
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);
    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();

    _ = analyzeProgramWithDiagnostics(arena.allocator(), program, &diag_bag) catch {};
    var found = false;
    while (diag_bag.take()) |diag_item| {
        defer diag_bag.release(diag_item);
        if (std.mem.indexOf(u8, diag_item.message, fragment) != null) found = true;
    }
    return found;
}

test "EOSHIFT accepts DIM without a BOUNDARY argument" {
    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  integer :: a(2,3), b(2,3), s\n" ++
        "  s = 1\n" ++
        "  b = eoshift(a, s, dim=1)\n" ++
        "end\n";
    try std.testing.expect(!try semanticDiagnostics(std.testing.allocator, source, "BOUNDARY argument of EOSHIFT"));
}

test "EOSHIFT accepts a BOUNDARY shaped for the shifted DIM" {
    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  integer :: a(2,3,4), d(2,3,4), bnd(2,4)\n" ++
        "  bnd = 0\n" ++
        "  d = eoshift(a, 1, bnd, dim=2)\n" ++
        "end\n";
    try std.testing.expect(!try semanticDiagnostics(std.testing.allocator, source, "BOUNDARY argument of EOSHIFT"));
}

test "EOSHIFT still rejects a BOUNDARY of the wrong shape" {
    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  integer :: a(2,3), b(2,3), bnd(2)\n" ++
        "  bnd = 0\n" ++
        "  b = eoshift(a, 1, bnd)\n" ++
        "end\n";
    try std.testing.expect(try semanticDiagnostics(std.testing.allocator, source, "BOUNDARY argument of EOSHIFT"));
}

test "EOSHIFT rejects a SHIFT array of the wrong shape" {
    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  real :: a(1,0), b(1,0), c(1,0)\n" ++
        "  b = eoshift(a, (/1/), boundary=c(1,:))\n" ++
        "end\n";
    try std.testing.expect(try semanticDiagnostics(std.testing.allocator, source, "SHIFT argument of EOSHIFT"));
}

test "keyword actuals report a repeated dummy and a positional tail" {
    const repeated =
        "program p\n" ++
        "  implicit none\n" ++
        "  call s(1, a=2)\n" ++
        "contains\n" ++
        "  subroutine s(a, b)\n" ++
        "    integer :: a, b\n" ++
        "  end subroutine\n" ++
        "end\n";
    try std.testing.expect(try semanticDiagnostics(std.testing.allocator, repeated, "has already appeared in the current argument list"));

    const positional_tail =
        "program p\n" ++
        "  implicit none\n" ++
        "  call s(a=1, 2)\n" ++
        "contains\n" ++
        "  subroutine s(a, b)\n" ++
        "    integer :: a, b\n" ++
        "  end subroutine\n" ++
        "end\n";
    try std.testing.expect(try semanticDiagnostics(std.testing.allocator, positional_tail, "Missing keyword name in actual argument list"));
}
