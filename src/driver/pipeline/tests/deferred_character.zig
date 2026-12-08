const common = @import("common.zig");
const std = common.std;
const runPipelineWithOptionsAndDiagnostics = common.runPipelineWithOptionsAndDiagnostics;
const PipelineDiagCapture = common.PipelineDiagCapture;
const writeTempSourceFile = common.writeTempSourceFile;

test "deferred-length character item keeps its runtime length in list output" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "program p\n" ++
        "  character(:), allocatable :: s\n" ++
        "  s = 'foo'\n" ++
        "  print *, s\n" ++
        "end program\n";
    const file_path = try writeTempSourceFile(&tmp, allocator, "deferred_len_print.f90", source);
    defer allocator.free(file_path);

    var diag_capture = PipelineDiagCapture.init(allocator);
    defer diag_capture.deinit();
    const result = try runPipelineWithOptionsAndDiagnostics(allocator, file_path, .llvm, .{}, &diag_capture.bag);
    defer allocator.free(result.output);
    try diag_capture.expectNone();

    const output = result.output;
    // The item length must come from the tracked length: the lens slot is filled
    // from a loaded value, not from the constant one that a deferred-length
    // declaration would produce.
    const call_start = std.mem.indexOf(u8, output, "@col6forge_write_list_v(") orelse
        return error.TestUnexpectedResult;
    const before_call = output[0..call_start];
    try testing.expect(std.mem.indexOf(u8, before_call, "store i32 %t") != null);
    try testing.expect(std.mem.indexOf(u8, before_call, "store i32 1, ptr %t") == null);
}
