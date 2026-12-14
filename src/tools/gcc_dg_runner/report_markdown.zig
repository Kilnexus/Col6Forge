//! Markdown summary renderer for the gcc-dg failure ledger
//! (`--report-summary <path>`).
//!
//! The summary is a human-readable projection of the JSON ledger: totals,
//! category/stage counts, then the top diagnostic/family/expected-pattern
//! clusters per failure category. It never re-derives categories; it only
//! formats the aggregated `Report` produced by `report.buildReport`.
const common = @import("common.zig");
const std = common.std;
const report_schema = @import("report.zig");
const report_io = @import("report_io.zig");
const Report = report_schema.Report;
const Category = report_schema.Category;
const DiagnosticCluster = report_schema.DiagnosticCluster;
const FamilyCluster = report_schema.FamilyCluster;
const ExpectedPatternCluster = report_schema.ExpectedPatternCluster;

pub fn writeMarkdownFile(path: []const u8, value: Report) !void {
    try report_io.writeReportFile(path, value, writeMarkdown);
}

/// Renders one markdown table cell, escaping table delimiters and truncating
/// long messages on a UTF-8 boundary.
fn writeCell(writer: *std.Io.Writer, text: []const u8) !void {
    if (text.len == 0) {
        try writer.writeAll("-");
        return;
    }
    const limit = @min(text.len, report_schema.markdown_message_max);
    var end = limit;
    while (end > 0 and end < text.len and (text[end] & 0xC0) == 0x80) end -= 1;
    for (text[0..end]) |ch| {
        switch (ch) {
            '|' => try writer.writeAll("\\|"),
            '\n', '\r', '\t' => try writer.writeByte(' '),
            '`' => try writer.writeByte('\''),
            else => try writer.writeByte(ch),
        }
    }
    if (text.len > end) try writer.writeAll("...");
}

fn renderDiagnosticCells(writer: *std.Io.Writer, row: DiagnosticCluster) anyerror!void {
    try writeCell(writer, row.code);
    try writer.writeAll(" | ");
    try writeCell(writer, row.message);
    try writer.writeAll(" |\n");
}

fn renderFamilyCells(writer: *std.Io.Writer, row: FamilyCluster) anyerror!void {
    try writeCell(writer, row.family);
    try writer.writeAll(" |\n");
}

fn renderExpectedPatternCells(writer: *std.Io.Writer, row: ExpectedPatternCluster) anyerror!void {
    try writeCell(writer, row.pattern);
    try writer.writeAll(" |\n");
}

/// Shared table shape for every cluster list: `| # | Count | <cells...> |`.
/// `render_cells` owns the remaining columns including the row terminator.
fn writeClusterTable(
    comptime Row: type,
    writer: *std.Io.Writer,
    title: []const u8,
    rows: []const Row,
    limit: usize,
    comptime header_line: []const u8,
    comptime more_label: []const u8,
    comptime render_cells: fn (*std.Io.Writer, Row) anyerror!void,
) !void {
    try writer.print("\n### {s}\n\n", .{title});
    if (rows.len == 0) {
        try writer.writeAll("_none_\n");
        return;
    }
    try writer.writeAll(header_line);
    const shown = @min(rows.len, limit);
    for (rows[0..shown], 0..) |row, idx| {
        try writer.print("| {d} | {d} | ", .{ idx + 1, row.count });
        try render_cells(writer, row);
    }
    if (rows.len > shown) {
        try writer.print("\n_{d} more " ++ more_label ++ " in the JSON report._\n", .{rows.len - shown});
    }
}

fn writeDiagnosticTable(writer: *std.Io.Writer, title: []const u8, clusters: []const DiagnosticCluster, limit: usize) !void {
    return writeClusterTable(
        DiagnosticCluster,
        writer,
        title,
        clusters,
        limit,
        "| # | Count | Code | Message |\n| ---: | ---: | --- | --- |\n",
        "clusters",
        renderDiagnosticCells,
    );
}

fn writeFamilyTable(writer: *std.Io.Writer, title: []const u8, clusters: []const FamilyCluster, limit: usize) !void {
    return writeClusterTable(
        FamilyCluster,
        writer,
        title,
        clusters,
        limit,
        "| # | Count | Family |\n| ---: | ---: | --- |\n",
        "families",
        renderFamilyCells,
    );
}

fn writeExpectedPatternTable(writer: *std.Io.Writer, title: []const u8, clusters: []const ExpectedPatternCluster, limit: usize) !void {
    return writeClusterTable(
        ExpectedPatternCluster,
        writer,
        title,
        clusters,
        limit,
        "| # | Count | Expected dg-error pattern |\n| ---: | ---: | --- |\n",
        "patterns",
        renderExpectedPatternCells,
    );
}

fn findCluster(report: Report, category: Category) ?report_schema.CategoryClusters {
    for (report.clusters) |cluster| {
        if (cluster.category == category) return cluster;
    }
    return null;
}

fn writePermillePercent(writer: *std.Io.Writer, value: usize) !void {
    try writer.print("{d}.{d}%", .{ value / 10, value % 10 });
}

/// Diagnostic density is a derived recovery indicator: how many error
/// diagnostics the frontend produced for each `dg-error` pattern a case
/// declares. It never feeds pass/fail or the category budget.
fn writeDerivedSection(writer: *std.Io.Writer, metrics: report_schema.DerivedMetrics) !void {
    try writer.writeAll("\n## Diagnostic density (derived)\n\n");
    try writer.writeAll("_Recovery signal only: categories, pass/fail and the budget are unchanged._\n\n");
    try writer.writeAll("| Metric | Value |\n| --- | ---: |\n");
    try writer.print("| Passing runs that ended with a bare STOP | {d} |\n", .{metrics.bare_stop_passes});
    try writer.print("| Passing runs that ended with a text STOP | {d} |\n", .{metrics.text_stop_passes});
    try writer.print("| Passing runs that ended with ERROR STOP | {d} |\n", .{metrics.error_stop_passes});
    try writer.print("| dg-shouldfail passes (total) | {d} |\n", .{metrics.shouldfail_passes});
    try writer.print("| ... ended in a crash | {d} |\n", .{metrics.shouldfail_crash_passes});
    try writer.print("| ... ended in a STOP banner | {d} |\n", .{metrics.shouldfail_stop_passes});
    try writer.print("| ... timed out | {d} |\n", .{metrics.shouldfail_timeout_passes});
    try writer.print("| Cases with dg-error expectations | {d} |\n", .{metrics.error_expectation_cases});
    try writer.print("| Expected dg-error patterns | {d} |\n", .{metrics.expected_error_patterns});
    try writer.print("| Emitted error diagnostics | {d} |\n", .{metrics.emitted_error_diagnostics});
    try writer.writeAll("| Density (emitted / expected) | ");
    try writePermillePercent(writer, metrics.density_permille);
    try writer.writeAll(" |\n");
    try writer.print("| First-error-only failed cases (emitted 1, expected >= 2) | {d} |\n", .{metrics.first_error_only_cases});
    try writer.print("| diag_mismatch cases | {d} |\n", .{metrics.diag_mismatch_cases});
    try writer.print("| diag_mismatch expected / emitted | {d} / {d} |\n", .{ metrics.diag_mismatch_expected, metrics.diag_mismatch_emitted });
    try writer.writeAll("| diag_mismatch density | ");
    try writePermillePercent(writer, metrics.diag_mismatch_density_permille);
    try writer.writeAll(" |\n");
}

fn writeCategorySection(writer: *std.Io.Writer, report: Report, category: Category, heading: []const u8) !void {
    const cluster = findCluster(report, category) orelse {
        try writer.print("\n## {s}\n\n_total: 0_\n", .{heading});
        return;
    };
    try writer.print("\n## {s}\n\n_total: {d}_\n", .{ heading, cluster.total });
    try writeDiagnosticTable(writer, "Top diagnostic clusters (code, message)", cluster.by_diagnostic, report_schema.top_diagnostic_rows);
    try writeFamilyTable(writer, "Top families", cluster.by_family, report_schema.top_family_rows);
    try writeExpectedPatternTable(writer, "Top expected error patterns", cluster.by_expected_pattern, report_schema.top_family_rows);
}

pub fn writeMarkdown(writer: *std.Io.Writer, report: Report) !void {
    try writer.writeAll("# gcc-dg failure ledger\n\n");
    try writer.writeAll("Generated by `gcc_dg_runner --report/--report-summary`. ");
    try writer.writeAll("Pass/fail semantics are identical to a normal run.\n\n");

    try writer.writeAll("## Run\n\n");
    try writer.writeAll("| Field | Value |\n| --- | --- |\n");
    try writer.print("| Tests dir | `{s}` |\n", .{report.suite.tests_dir});
    try writer.print("| Strict diagnostics | {s} |\n", .{report.suite.strict_level});
    try writer.print("| Per-case timeout | {d} ms |\n", .{report.suite.timeout_ms});
    try writer.print("| Generated (unix ms) | {d} |\n", .{report.generated_unix_ms});
    try writer.print("| Scanned fortran sources | {d} |\n", .{report.suite.scanned_sources});
    try writer.print("| Skipped | {d} |\n", .{report.suite.skipped});
    try writer.print("| Runnable | {d} |\n", .{report.suite.runnable});
    try writer.print("| Passed | {d} |\n", .{report.suite.passed});
    try writer.print("| Failed | {d} |\n", .{report.suite.failed});
    try writer.print("| Runnable with dg-error | {d} |\n", .{report.suite.expected_error_cases});
    try writer.print("| Runnable with dg-shouldfail | {d} |\n", .{report.suite.expected_should_fail_cases});
    try writer.print("| Runnable with dg-warning | {d} |\n", .{report.suite.expected_warning_cases});
    try writer.print("| Runnable with dg-message/note/bogus | {d} |\n", .{report.suite.expected_aux_cases});
    try writer.print("| Runnable with dg-output/prune-output | {d} |\n", .{report.suite.expected_output_cases});

    try writer.writeAll("\n## Category counts\n\n");
    try writer.writeAll("| Category | Count | Share of runnable |\n| --- | ---: | ---: |\n");
    const runnable = report.suite.runnable;
    for (report.categories) |entry| {
        const share = if (runnable == 0) 0 else entry.count * 100 / runnable;
        try writer.print("| {s} | {d} | {d}% |\n", .{ @tagName(entry.category), entry.count, share });
    }

    try writer.writeAll("\n## Failure stages\n\n");
    try writer.writeAll("| Stage | Count |\n| --- | ---: |\n");
    for (report.stages) |entry| {
        if (entry.count == 0) continue;
        try writer.print("| {s} | {d} |\n", .{ @tagName(entry.stage), entry.count });
    }

    try writeDerivedSection(writer, report.derived);

    try writeCategorySection(writer, report, .wrong_reject, "wrong_reject (gfortran accepts, we reject)");
    try writeCategorySection(writer, report, .diag_mismatch, "diag_mismatch (we reject, dg-error differs)");
    try writeCategorySection(writer, report, .missed_reject, "missed_reject (gfortran rejects, we accept)");
    try writeCategorySection(writer, report, .backend_failure, "backend_failure (zig cc failed/timed out)");
    try writeCategorySection(writer, report, .infra, "infra (runner error / other)");

    try writer.writeAll("\n## Notes\n\n");
    try writer.writeAll("- `category` is derived from the terminal failure stage, never from log text.\n");
    try writer.writeAll("- `diag_code`/`diag_message` are the first primary error captured from the pipeline diagnostic bag.\n");
    try writer.writeAll("- `family` is the `gomp`/`goacc` suite directory, else the basename prefix before the first `_`/digit.\n");
    try writer.writeAll("- Strict-level dg-warning/dg-message/dg-output mismatches map to `infra` and are identified by `stage`.\n");
    try writer.writeAll("- `diagnostic_count` is the number of error diagnostics the pipeline emitted for the case.\n");
    try writer.writeAll("- `derived.density_permille` is ratio-of-sums `emitted_error_diagnostics / expected_error_patterns`.\n");
    try writer.writeAll("- `derived.first_error_only_cases` counts failed cases that emitted exactly one error while declaring two or more.\n");
}

test "markdown summary renders an empty ledger" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var categories: [report_schema.category_count]report_schema.CategoryCount = undefined;
    for (&categories, 0..) |*entry, idx| entry.* = .{ .category = @fromBackingInt(@intCast(idx)), .count = 0 };
    var stages: [report_schema.stage_count]report_schema.StageCount = undefined;
    for (&stages, 0..) |*entry, idx| entry.* = .{ .stage = @fromBackingInt(@intCast(idx)), .count = 0 };
    const ledger = Report{
        .schema_version = report_schema.report_schema_version,
        .generated_unix_ms = 0,
        .suite = .{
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
        },
        .categories = &categories,
        .stages = &stages,
        .clusters = &.{},
        .cases = &.{},
    };

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    try writeMarkdown(&out.writer, ledger);
    try out.writer.flush();
    const text = out.writer.buffered();
    try testing.expect(std.mem.indexOf(u8, text, "# gcc-dg failure ledger") != null);
    try testing.expect(std.mem.indexOf(u8, text, "| Failed | 0 |") != null);
    try testing.expect(std.mem.indexOf(u8, text, "## Diagnostic density (derived)") != null);
    try testing.expect(std.mem.indexOf(u8, text, "| First-error-only failed cases (emitted 1, expected >= 2) | 0 |") != null);
    try testing.expect(std.unicode.utf8ValidateSlice(text));
}

test "markdown summary renders short and long cluster cells" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();

    const long_message = try arena_allocator.alloc(u8, 200);
    @memset(long_message, 'm');
    // A two-byte UTF-8 sequence straddling the truncation cut must not be split.
    long_message[159] = 0xC3;
    long_message[160] = 0xA9;

    const by_diagnostic = [_]DiagnosticCluster{
        .{ .code = "CF3110", .message = "negative", .count = 3 },
        .{ .code = "(none)", .message = long_message, .count = 1 },
    };
    const by_family = [_]FamilyCluster{.{ .family = "achar", .count = 4 }};
    const by_expected = [_]ExpectedPatternCluster{.{ .pattern = "negative", .count = 4 }};
    const clusters = [_]report_schema.CategoryClusters{.{
        .category = .wrong_reject,
        .total = 4,
        .by_diagnostic = &by_diagnostic,
        .by_family = &by_family,
        .by_expected_pattern = &by_expected,
    }};

    var categories: [report_schema.category_count]report_schema.CategoryCount = undefined;
    for (&categories, 0..) |*entry, idx| entry.* = .{ .category = @fromBackingInt(@intCast(idx)), .count = 0 };
    categories[@backingInt(Category.wrong_reject)].count = 4;
    var stages: [report_schema.stage_count]report_schema.StageCount = undefined;
    for (&stages, 0..) |*entry, idx| entry.* = .{ .stage = @fromBackingInt(@intCast(idx)), .count = 0 };

    const ledger = Report{
        .schema_version = report_schema.report_schema_version,
        .generated_unix_ms = 0,
        .suite = .{
            .tests_dir = "tests/gcc-tests/gfortran.dg",
            .strict_level = "off",
            .timeout_ms = 120_000,
            .scanned_sources = 10,
            .runnable = 4,
            .passed = 0,
            .failed = 4,
            .skipped = 6,
            .expected_error_cases = 0,
            .expected_should_fail_cases = 0,
            .expected_warning_cases = 0,
            .expected_aux_cases = 0,
            .expected_output_cases = 0,
        },
        .categories = &categories,
        .stages = &stages,
        .clusters = &clusters,
        .cases = &.{},
    };

    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    try writeMarkdown(&out.writer, ledger);
    try out.writer.flush();
    const text = out.writer.buffered();
    try testing.expect(std.mem.indexOf(u8, text, "| 1 | 3 | CF3110 | negative |") != null);
    try testing.expect(std.mem.indexOf(u8, text, "### Top families") != null);
    try testing.expect(std.mem.indexOf(u8, text, "...") != null);
    try testing.expect(std.unicode.utf8ValidateSlice(text));
}
