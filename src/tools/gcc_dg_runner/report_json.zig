//! JSON serialization for the gcc-dg failure ledger (`--report <path>`).
//!
//! The JSON document is the machine-readable source of truth for the ledger:
//! `--report-summary` (Markdown) is rendered from the same in-memory `Report`,
//! and downstream scripts read this file to recompute clusters.
const common = @import("common.zig");
const std = common.std;
const report_schema = @import("report.zig");
const report_io = @import("report_io.zig");
const Report = report_schema.Report;
const Recorder = report_schema.Recorder;

pub fn writeJsonFile(path: []const u8, value: Report) !void {
    try report_io.writeReportFile(path, value, writeJson);
}

pub fn writeJson(writer: *std.Io.Writer, value: Report) !void {
    try std.json.Stringify.value(value, .{ .whitespace = .indent_2 }, writer);
    try writer.writeAll("\n");
}

test "empty report JSON is stable and parses back" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();

    var recorder = Recorder.init(allocator);
    defer recorder.deinit();

    const ledger = try report_schema.buildReport(arena_allocator, &recorder, .{
        .tests_dir = "tests/gcc-tests/gfortran.dg",
        .strict_level = "off",
        .timeout_ms = 120_000,
        .scanned_sources = 0,
        .runnable = 0,
        .passed = 0,
        .failed = 0,
        .skipped = 0,
        .expected_error_cases = 0,
        .expected_should_fail_cases = 0,
        .expected_warning_cases = 0,
        .expected_aux_cases = 0,
        .expected_output_cases = 0,
    });
    try testing.expectEqual(report_schema.report_schema_version, ledger.schema_version);
    try testing.expectEqual(@as(usize, 0), ledger.cases.len);
    try testing.expectEqual(report_schema.category_count, ledger.categories.len);
    try testing.expectEqual(report_schema.stage_count, ledger.stages.len);
    try testing.expectEqual(@as(usize, 0), ledger.clusters.len);

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    try writeJson(&out.writer, ledger);
    try out.writer.flush();
    const text = out.writer.buffered();
    try testing.expect(text.len > 0);

    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, text, .{});
    defer parsed.deinit();
    try testing.expect(parsed.value == .object);
    try testing.expect(parsed.value.object.get("cases") != null);
    try testing.expect(parsed.value.object.get("categories") != null);
    try testing.expect(parsed.value.object.get("suite") != null);
    try testing.expect(parsed.value.object.get("generated_unix_ms") != null);
    try testing.expectEqual(@as(usize, 0), parsed.value.object.get("cases").?.array.items.len);
    try testing.expectEqual(report_schema.category_count, parsed.value.object.get("categories").?.array.items.len);
    try testing.expectEqualStrings("ok", parsed.value.object.get("categories").?.array.items[0].object.get("category").?.string);

    // Serialize the same data twice and require byte-identical output.
    var out_again: std.Io.Writer.Allocating = .init(allocator);
    defer out_again.deinit();
    try writeJson(&out_again.writer, ledger);
    try out_again.writer.flush();
    try testing.expectEqualStrings(text, out_again.writer.buffered());
}

test "ledger sanitizes invalid UTF-8 so JSON fields stay strings" {
    const testing = std.testing;
    const allocator = testing.allocator;
    const directives = @import("directives.zig");

    var recorder = Recorder.init(allocator);
    defer recorder.deinit();

    const invalid = "bad \xff byte"; // invalid UTF-8 echoed from a source line
    const case: directives.TestCase = .{
        .input_path = "tests/gcc-tests/gfortran.dg/bom_error.f90",
        .rel_path = "bom_error.f90",
        .work_name = "deadbeefdeadbeef",
        .bounds_check = false,
        .range_check = false,
        .fbackslash = false,
        .implicit_none = false,
        .allow_argument_mismatch = false,
        .allow_invalid_boz = false,
        .max_array_constructor_elements = 0,
        .expect_compile_error = false,
        .expect_should_fail = false,
        .expected_error_patterns = &.{},
        .expected_warning_patterns = &.{},
        .expected_aux_patterns = &.{},
        .expected_output_patterns = &.{},
        .prune_output_patterns = &.{},
    };
    try recorder.record(case, .{
        .stage = .pipeline,
        .expect_failure = false,
        .diag_code = "CF2021",
        .diag_message = invalid,
        .diagnostic_excerpt = invalid,
    });
    try recorder.record(case, .{
        .stage = .dg_error_mismatch,
        .expect_failure = true,
        .expect_compile_error = true,
        .mismatch_pattern = invalid,
    });

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const ledger = try report_schema.buildReport(arena.allocator(), &recorder, .{
        .tests_dir = "tests/gcc-tests/gfortran.dg",
        .strict_level = "off",
        .timeout_ms = 120_000,
        .scanned_sources = 1,
        .runnable = 2,
        .passed = 0,
        .failed = 1,
        .skipped = 0,
        .expected_error_cases = 1,
        .expected_should_fail_cases = 0,
        .expected_warning_cases = 0,
        .expected_aux_cases = 0,
        .expected_output_cases = 0,
    });
    try testing.expectEqualStrings("bad ? byte", ledger.cases[0].diag_message);
    try testing.expectEqualStrings("bad ? byte", ledger.cases[0].diagnostic_excerpt);
    try testing.expectEqualStrings("bad ? byte", ledger.cases[1].mismatch_pattern);

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    try writeJson(&out.writer, ledger);
    try out.writer.flush();
    const text = out.writer.buffered();
    try testing.expect(std.unicode.utf8ValidateSlice(text));

    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, text, .{});
    defer parsed.deinit();
    const first_case = parsed.value.object.get("cases").?.array.items[0];
    try testing.expect(first_case.object.get("diagnostic_excerpt").? == .string);
    try testing.expect(first_case.object.get("diag_message").? == .string);
    try testing.expectEqualStrings("bad ? byte", first_case.object.get("diagnostic_excerpt").?.string);
}
