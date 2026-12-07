const common = @import("common.zig");
const std = common.std;
const diag = common.diag;
const catalog = common.catalog;
const pipeline = common.pipeline;
const runPipelineWithOptions = common.runPipelineWithOptions;
const runPipelineWithOptionsAndDiagnostics = common.runPipelineWithOptionsAndDiagnostics;
const runPipelineToWriterWithOptionsAndDiagnostics = common.runPipelineToWriterWithOptionsAndDiagnostics;
const PipelineDiagCapture = common.PipelineDiagCapture;
const writeTempSourceFile = common.writeTempSourceFile;
test "runPipeline reports continuation-related secondary span for missing identifier" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      PROGRAM P\n" ++
        "      INTEGER A,\n" ++
        "     1 )\n" ++
        "      END\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "continued_missing_name.f", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(allocator, file_path, .llvm, .{}, error.MissingName);
    defer diag_capture.release(diag_info);
    try testing.expectEqualStrings(catalog.parser.missing_name.code, diag_info.code);
    try testing.expectEqualStrings("identifier required here", diag_info.primary_label);
    try testing.expectEqual(@as(usize, 1), diag_info.secondary_spans.len);
    try testing.expectEqual(@as(usize, 2), diag_info.secondary_spans[0].line);
    try testing.expectEqualStrings("continuation started here", diag_info.secondary_spans[0].label);
}

test "repository semantic decl char len golden input keeps explicit notes" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(
        allocator,
        "tests/diagnostic_golden/semantic_decl_char_len.f",
        .llvm,
        .{ .target = "x86_64-linux-gnu" },
        error.InvalidCharLen,
    );
    defer diag_capture.release(diag_info);
    try testing.expectEqual(@as(usize, 1), diag_info.notes.len);
    try testing.expectEqual(@as(usize, 1), diag_info.helps.len);
}

test "repository fixed parse continuation golden input keeps explicit parse diagnostic" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try testing.expectError(
        error.MissingName,
        runPipelineWithOptionsAndDiagnostics(
            allocator,
            "tests/diagnostic_golden/fixed_parse_continuation.f",
            .llvm,
            .{ .target = "x86_64-linux-gnu" },
            &diag_bag,
        ),
    );
    const diag_info = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag_info);
    try testing.expectEqualStrings(catalog.parser.missing_name.code, diag_info.code);
    try testing.expectEqualStrings("identifier required here", diag_info.primary_label);
}

test "runPipelineWithOptionsAndDiagnostics compiles ENTRY function alternate result body without leaking into primary unit" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      FUNCTION RF513(RVD001)\n" ++
        "      RF513 = RVD001**2\n" ++
        "      RETURN\n" ++
        "      ENTRY EF852(RVD002)\n" ++
        "      EF852 = 3*RVD002\n" ++
        "      RETURN\n" ++
        "      END\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "entry_function_pipeline.f", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(!diag_bag.has());
    try testing.expect(std.mem.indexOf(u8, result.output, "@rf513_") != null);
    try testing.expect(std.mem.indexOf(u8, result.output, "@ef852_") != null);
}

test "runPipelineWithOptionsAndDiagnostics rejects bind(c) interface character array result in implicit main" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try testing.expectError(
        error.InvalidCharLen,
        runPipelineWithOptionsAndDiagnostics(
            allocator,
            "tests/gcc-tests/gfortran.dg/bind_c_18.f90",
            .llvm,
            .{},
            &diag_bag,
        ),
    );
    const diag_info = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "cannot be an array") != null);
}

test "runPipelineWithOptionsAndDiagnostics rejects procedure pointer in minimal omp clauses" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(
        allocator,
        "tests/gcc-tests/gfortran.dg/gomp/proc_ptr_2.f90",
        .llvm,
        .{},
        error.InvalidArgumentType,
    );
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "Procedure pointer") != null);
}

test "runPipelineWithOptionsAndDiagnostics rejects polymorphic arrays in minimal omp firstprivate" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(
        allocator,
        "tests/gcc-tests/gfortran.dg/gomp/class-firstprivate-1.f90",
        .llvm,
        .{},
        error.InvalidArgumentType,
    );
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "polymorphic arrays not yet supported for firstprivate") != null);
}

test "runPipelineWithOptionsAndDiagnostics rejects polymorphic print data transfer element" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(
        allocator,
        "tests/gcc-tests/gfortran.dg/class_31.f90",
        .llvm,
        .{},
        error.AssignmentTypeMismatch,
    );
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "cannot be polymorphic") != null);
}

test "runPipelineWithOptionsAndDiagnostics rejects SELECT TYPE instead of dropping its clauses" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      SUBROUTINE S(A)\n" ++
        "      CLASS(*) A\n" ++
        "      SELECT TYPE (A)\n" ++
        "      TYPE IS (REAL)\n" ++
        "        CONTINUE\n" ++
        "      END SELECT\n" ++
        "      END\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "select_type_unsupported.f90", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(allocator, file_path, .llvm, .{}, error.SelectTypeUnsupported);
    defer diag_capture.release(diag_info);
    try testing.expectEqualStrings("CF4138", diag_info.code);
}

test "runPipeline imports USE-associated module variables in a contained procedure" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "module m\n" ++
        "  character(8) :: name\n" ++
        "end module\n" ++
        "module n\n" ++
        "contains\n" ++
        "  subroutine s\n" ++
        "    use m\n" ++
        "    character(8) :: local\n" ++
        "    local = name\n" ++
        "  end subroutine\n" ++
        "end module\n" ++
        "program p\n" ++
        "  use n\n" ++
        "  call s\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "use_import_contained.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
}

test "runPipeline reads a scalar through a pointer component chain" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  type inner\n" ++
        "    integer, pointer :: i(:)\n" ++
        "  end type\n" ++
        "  type outer\n" ++
        "    type(inner), pointer :: inr(:)\n" ++
        "  end type\n" ++
        "  type(outer), pointer :: a\n" ++
        "  integer :: x\n" ++
        "  allocate(a)\n" ++
        "  allocate(a%inr(1))\n" ++
        "  allocate(a%inr(1)%i(1))\n" ++
        "  a%inr(1)%i(1) = 7\n" ++
        "  x = a%inr(1)%i(1)\n" ++
        "  print *, x\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "pointer_component_chain.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
}

test "runPipeline indexes an ASSOCIATE alias of an array section" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "module m\n" ++
        "  type :: matrix\n" ++
        "    integer, allocatable :: index(:,:)\n" ++
        "  end type\n" ++
        "contains\n" ++
        "  subroutine s(x, k)\n" ++
        "    type(matrix) :: x\n" ++
        "    integer, intent(in) :: k\n" ++
        "    integer :: first, second\n" ++
        "    associate (row => x%index(:,k))\n" ++
        "      first = row(1)\n" ++
        "      second = row(2)\n" ++
        "      x%index(1,k) = first + second\n" ++
        "    end associate\n" ++
        "  end subroutine\n" ++
        "end module\n" ++
        "program p\n" ++
        "  use m\n" ++
        "  type(matrix) :: v\n" ++
        "  allocate(v%index(2,1))\n" ++
        "  call s(v, 1)\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "associate_section_index.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
}

test "runPipeline rejects NULL on the right-hand side of assignment" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  integer, pointer :: q\n" ++
        "  integer :: i\n" ++
        "  i = NULL()\n" ++
        "  q = NULL()\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "null_assignment.f90", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(allocator, file_path, .llvm, .{}, error.AssignmentTypeMismatch);
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "NULL appears") != null);
}

test "runPipeline rejects a hexadecimal DATA constant" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      real x\n" ++
        "      double precision dx\n" ++
        "      data x/x'2ffde'/\n" ++
        "      dx = x\n" ++
        "      end\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "data_hex_constant.f", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(allocator, file_path, .llvm, .{}, error.InvalidArgumentCount);
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "Hexadecimal constant") != null);
}

test "runPipeline rejects unformatted transfer on an internal unit" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      implicit none\n" ++
        "      character :: a(3)\n" ++
        "      write(a) 0\n" ++
        "      end\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "internal_unformatted.f90", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(allocator, file_path, .llvm, .{}, error.AssignmentTypeMismatch);
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "Unformatted I/O not allowed with internal unit") != null);
}

test "runPipeline rejects NULL in an array constructor" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  integer :: k(2)\n" ++
        "  k = 42 + [1, null()]\n" ++
        "  print *, k\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "null_array_constructor.f90", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    diag_capture.bag.clear();
    if (runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_capture.bag)) |result| {
        allocator.free(result.output);
        return error.TestUnexpectedError;
    } else |_| {}
    try testing.expect(diag_capture.bag.has());
    const diag_info = diag_capture.bag.take() orelse return error.TestExpectedEqual;
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "cannot appear in an array constructor") != null);
}

test "runPipeline validates the RESHAPE ORDER argument" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  integer, parameter :: a(2) = [2, 2]\n" ++
        "  print *, reshape([1,2,3,4,5,6], [2,3], order=a)\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "reshape_order_invalid.f90", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const diag_info = try diag_capture.expectError(allocator, file_path, .llvm, .{}, error.InvalidArgumentCount);
    defer diag_capture.release(diag_info);
    try testing.expect(std.mem.indexOf(u8, diag_info.message, "not a permutation") != null);
}

test "runPipeline allows a blank SAVE statement with COMMON variables" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  integer :: block(3)\n" ++
        "  common /blk/ block\n" ++
        "  save\n" ++
        "  block(1) = 1\n" ++
        "  print *, block(1)\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "blank_save_common.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
}

test "runPipeline lets a local entity shadow an internally materialized c_ptr" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "module m\n" ++
        "  use, intrinsic :: iso_c_binding, only: c_null_ptr\n" ++
        "  integer :: c_ptr\n" ++
        "end module\n" ++
        "program p\n" ++
        "  use m\n" ++
        "  c_ptr = 1\n" ++
        "  print *, c_ptr\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "iso_c_binding_shadow.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
}

test "runPipeline compiles internal I/O to a character array component" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      PROGRAM P\n" ++
        "      TYPE ICE\n" ++
        "        CHARACTER(8) :: MESS(3)\n" ++
        "      END TYPE ICE\n" ++
        "      TYPE(ICE) :: TP\n" ++
        "      CHARACTER(8) :: M\n" ++
        "      WRITE(TP%MESS,*) 'message'\n" ++
        "      READ(TP%MESS,*) M\n" ++
        "      END\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "internal_component_unit.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
}

test "runPipeline compiles nested ASSOCIATE selectors that use enclosing aliases" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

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
        "  print *, x%i\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "nested_associate_selector.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline compiles ASSOCIATE alias array section onto the selector" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  type :: t\n" ++
        "    integer, allocatable :: z(:)\n" ++
        "  end type\n" ++
        "  type(t) :: y\n" ++
        "  integer :: x(3)\n" ++
        "  allocate(y%z(3))\n" ++
        "  y%z = [1, 2, 3]\n" ++
        "  associate (z => y%z)\n" ++
        "    x(:) = z(:)\n" ++
        "  end associate\n" ++
        "  print *, x\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "associate_alias_section.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline compiles host function result designator in a contained procedure" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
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
        "end module\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "host_function_result_designator.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline emits the specific binding IR name for a type-bound generic operator" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "module m\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "  contains\n" ++
        "    generic :: operator(.op.) => op\n" ++
        "    procedure :: op\n" ++
        "  end type\n" ++
        "contains\n" ++
        "  integer function op(self)\n" ++
        "    class(t), intent(in) :: self\n" ++
        "    op = 42\n" ++
        "  end function\n" ++
        "end module\n" ++
        "program p\n" ++
        "  use m\n" ++
        "  implicit none\n" ++
        "  type(t) :: x\n" ++
        "  print *, .op. x\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "typebound_generic_operator.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
    try testing.expect(std.mem.indexOf(u8, result.output, "@operator(") == null);
    try testing.expect(std.mem.indexOf(u8, result.output, "@mod_m__op_(") != null);
}

test "runPipeline keeps the primary function result visible in ENTRY bodies" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      FUNCTION X()\n" ++
        "      ENTRY X1\n" ++
        "      IF (X .GT. 0) CONTINUE\n" ++
        "      END\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "entry_primary_result.f", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline does not infer interface dummy procedures from host statements" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program test\n" ++
        "  use iso_c_binding, only: c_short\n" ++
        "  interface\n" ++
        "    subroutine foo(a) bind(c)\n" ++
        "      import c_short\n" ++
        "      integer(kind=c_short), intent(in), value :: a\n" ++
        "    end subroutine foo\n" ++
        "  end interface\n" ++
        "  integer(kind=c_short) a(5)\n" ++
        "  call foo(a(3))\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "interface_dummy_not_procedure.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline does not treat a module-name collision as an ENTRY sibling" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "module m\n" ++
        "contains\n" ++
        "  subroutine init\n" ++
        "  end subroutine\n" ++
        "end module\n" ++
        "module init\n" ++
        "  use m, only : test_init => init\n" ++
        "contains\n" ++
        "  subroutine sub\n" ++
        "    call init\n" ++
        "  contains\n" ++
        "    subroutine init\n" ++
        "    end subroutine\n" ++
        "  end subroutine\n" ++
        "end module\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "module_procedure_name_collision.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline lowers ADJUSTL on a character substring" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "subroutine s(b, d, c, j)\n" ++
        "  character(len=250) :: b, d, c\n" ++
        "  integer :: j\n" ++
        "  c = trim(b) // adjustl(d(j))\n" ++
        "end subroutine\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "adjustl_substring.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(std.mem.indexOf(u8, result.output, "@col6forge_adjustl(") != null);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline accepts mixed-kind MAX arguments" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "subroutine s(a, b, z)\n" ++
        "  real(8) :: a, b\n" ++
        "  real(4) :: z\n" ++
        "  z = max(a * b, 0.0)\n" ++
        "end subroutine\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "mixed_kind_max.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline passes an intrinsic procedure as an actual argument" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "subroutine foo(proc, z)\n" ++
        "  external proc\n" ++
        "  real proc, z\n" ++
        "  if (proc(z) .ne. abs(z)) stop 1\n" ++
        "end subroutine\n" ++
        "subroutine caller(x)\n" ++
        "  real x\n" ++
        "  call foo(abs, x)\n" ++
        "end subroutine\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "intrinsic_actual.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);
    try testing.expect(result.output.len != 0);
    try testing.expect(std.mem.indexOf(u8, result.output, "@__cf_intrinsic_abs") != null);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline passes a scalar derived-type actual as an object pointer, not its slot" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "module m\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "    integer :: n\n" ++
        "  end type t\n" ++
        "contains\n" ++
        "  subroutine bump(self)\n" ++
        "    type(t), intent(inout) :: self\n" ++
        "    self%n = self%n + 1\n" ++
        "  end subroutine bump\n" ++
        "end module m\n" ++
        "program p\n" ++
        "  use m\n" ++
        "  implicit none\n" ++
        "  type(t) :: c\n" ++
        "  c%n = 0\n" ++
        "  call bump(c)\n" ++
        "  print *, c%n\n" ++
        "end program p\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "derived_actual_pointer.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);

    // Scalar derived-type locals keep the object address in a pointer slot.
    // The call must receive the loaded object pointer, not the slot address.
    const marker = "call void @mod_m__bump_(ptr ";
    const marker_at = std.mem.indexOf(u8, result.output, marker) orelse return error.TestUnexpectedResult;
    const arg_start = marker_at + marker.len;
    const arg_end = std.mem.indexOfScalarPos(u8, result.output, arg_start, ')') orelse return error.TestUnexpectedResult;
    const arg = result.output[arg_start..arg_end];
    try testing.expect(std.mem.startsWith(u8, arg, "%"));

    const load_pattern = try std.fmt.allocPrint(allocator, "{s} = load ptr, ptr ", .{arg});
    defer allocator.free(load_pattern);
    try testing.expect(std.mem.indexOf(u8, result.output, load_pattern) != null);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline applies derived-type component defaults to local variables" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "    integer :: n = 7\n" ++
        "  end type t\n" ++
        "  type(t) :: c\n" ++
        "  print *, c%n\n" ++
        "end program p\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "derived_default_init.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);

    // The scalar derived local must receive the component default (7), not
    // uninitialized stack storage.
    try testing.expect(std.mem.indexOf(u8, result.output, "store i32 7, ptr") != null);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline lowers bounds checks to the runtime bounds reporter" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  integer :: a(3)\n" ++
        "  a(1) = 1\n" ++
        "  a(2) = 2\n" ++
        "  a(3) = 3\n" ++
        "  print *, a(4)\n" ++
        "end program p\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "bounds_check_report.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{ .bounds_check = true }, &diag_bag);
    defer allocator.free(result.output);

    try testing.expect(std.mem.indexOf(u8, result.output, "@col6forge_bounds_error") != null);
    try testing.expect(std.mem.indexOf(u8, result.output, "@col6forge_set_runtime_source_context") != null);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline stores through a scalar allocatable derived object address" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "    integer :: n\n" ++
        "  end type t\n" ++
        "  type(t), allocatable :: a\n" ++
        "  allocate(a)\n" ++
        "  a%n = 1\n" ++
        "  if (a%n /= 1) stop 1\n" ++
        "end program p\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "allocatable_component_store.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);

    // A scalar ALLOCATABLE keeps its data pointer directly, so the allocation
    // result is the object address. Component access must use it as that
    // address instead of loading a pointer out of the object first.
    const malloc_marker = " = call ptr @malloc(";
    const malloc_at = std.mem.indexOf(u8, result.output, malloc_marker) orelse return error.TestUnexpectedResult;
    const line_start = (std.mem.lastIndexOfScalar(u8, result.output[0..malloc_at], '\n') orelse 0) + 1;
    const object_ptr = std.mem.trim(u8, result.output[line_start..malloc_at], " ");
    try testing.expect(std.mem.startsWith(u8, object_ptr, "%"));

    const store_pattern = try std.fmt.allocPrint(allocator, "store i32 1, ptr {s}\n", .{object_ptr});
    defer allocator.free(store_pattern);
    try testing.expect(std.mem.indexOf(u8, result.output, store_pattern) != null);

    const load_pattern = try std.fmt.allocPrint(allocator, "{s} = load ptr, ptr ", .{object_ptr});
    defer allocator.free(load_pattern);
    try testing.expect(std.mem.indexOf(u8, result.output, load_pattern) == null);
    try testing.expect(diag_bag.take() == null);
}

test "runPipeline default-initializes an INTENT(OUT) derived dummy" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  implicit none\n" ++
        "  type :: t\n" ++
        "    integer :: n = 7\n" ++
        "  end type t\n" ++
        "  type(t) :: x\n" ++
        "  call s(x)\n" ++
        "contains\n" ++
        "  subroutine s(self)\n" ++
        "    type(t), intent(out) :: self\n" ++
        "  end subroutine s\n" ++
        "end program p\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "intent_out_default_init.f90", source);
    defer allocator.free(file_path);

    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_bag);
    defer allocator.free(result.output);

    // F2018 8.5.10: the INTENT(OUT) dummy starts with its default components.
    try testing.expect(std.mem.indexOf(u8, result.output, "store i32 7, ptr") != null);
    try testing.expect(diag_bag.take() == null);
}
