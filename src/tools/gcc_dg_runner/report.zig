//! Opt-in failure ledger schema and aggregation for the GCC gfortran.dg runner.
//!
//! The ledger is only produced when the runner is invoked with `--report`
//! and/or `--report-summary`; the default pass/fail behavior, exit codes and
//! console output are unchanged. `process.zig` fills one `Outcome` per case
//! (borrowing diagnostic text owned by its per-case arena) and hands it to
//! the `Recorder`, which owns the final record.
//!
//! Layout:
//! - this file: schema types, category/family classification, `Recorder`, and
//!   the cluster aggregation (`buildReport`);
//! - `report_json.zig`: JSON serialization of the aggregated report;
//! - `report_markdown.zig`: Markdown summary rendering;
//! - `report_io.zig`: shared create/render/flush plumbing for both artifacts.
//!
//! Category model (kept deliberately small and stable for JSON consumers):
//! - `ok`             : the case behaved as the GCC directive expected.
//! - `wrong_reject`   : gfortran accepts the source but the pipeline rejects it.
//! - `missed_reject`  : gfortran expects a compile error but we compile it.
//! - `diag_mismatch`  : we reject as expected, but the dg-error text differs.
//! - `backend_failure`: zig cc failed or timed out on our emitted IR.
//! - `infra`          : runner error / anything else.
const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const directives = @import("directives.zig");
const TestCase = directives.TestCase;

pub const report_schema_version: u32 = 2;
pub const diagnostic_excerpt_max: usize = 800;
pub const markdown_message_max: usize = 160;
pub const top_diagnostic_rows: usize = 20;
pub const top_family_rows: usize = 15;

pub const Category = enum {
    ok,
    wrong_reject,
    missed_reject,
    /// The case needs a language/runtime feature the compiler does not
    /// implement yet (OpenMP, coarray, cpp, ...). It is compiled or recorded
    /// with the missing requirement instead of being silently skipped.
    not_supported,
    diag_mismatch,
    backend_failure,
    infra,
};

pub const Stage = enum {
    /// The case passed; nothing failed.
    none,
    /// Col6Forge pipeline (frontend/semantic/codegen) rejected the source.
    pipeline,
    /// `zig cc` failed on our emitted LLVM IR.
    zigcc,
    /// Linking the translated object failed (missing library/runtime symbol).
    zigcc_link,
    /// `zig cc` exceeded the per-case timeout.
    timeout,
    /// The program compiled but its run-time behaviour was wrong (non-zero
    /// exit, crash, timeout while executing, or a dg-output mismatch).
    run_behavior,
    /// Expected failure, we failed, but a dg-error pattern did not match.
    dg_error_mismatch,
    /// Expected dg-warning pattern did not match (strict level warning/full).
    dg_warning_mismatch,
    /// Expected dg-message/dg-note/dg-bogus pattern did not match.
    dg_aux_mismatch,
    /// Expected dg-output/dg-prune-output pattern did not match.
    dg_output_mismatch,
    /// Expected compile failure, but the source compiled.
    missed_reject,
    /// The case exercises a feature that is not implemented yet.
    not_supported,
    /// The runner itself errored (allocation/spawn/infrastructure).
    runner_error,
};

pub const category_count: usize = @typeInfo(Category).@"enum".field_names.len;
pub const stage_count: usize = @typeInfo(Stage).@"enum".field_names.len;

pub const ExpectedKind = enum {
    @"error",
    warning,
    message,
    note,
    bogus,
    output,
    prune_output,
};

/// How an executed program ended. A dg-shouldfail case only counts as passing
/// when the process really failed, so the ledger records which way it did.
pub const TerminationKind = enum {
    none,
    exited,
    /// The process ended through an abnormal status (a trap, an access
    /// violation, an abort): a real failure signal, but not the diagnostic the
    /// test describes.
    crashed,
    signaled,
    timeout,
    unknown,
};

/// A `STOP` without a code prints a bare banner and exits 0; a text `STOP`
/// prints the message and also exits 0. Only `ERROR STOP` sets a failure
/// status, so the kinds have to stay apart in the ledger.
pub const StopKind = enum {
    none,
    bare,
    text,
    error_stop,
};

pub const ExpectedPatternRecord = struct {
    kind: ExpectedKind,
    pattern: []const u8,
    line_no: usize,
};

/// Borrowed, arena-backed view of a single case result. `processCase` sets the
/// terminal stage (and captures the first CFxxxx diagnostic) while its own
/// arena is still alive; `Recorder.record` copies everything it keeps.
pub const Outcome = struct {
    stage: Stage = .runner_error,
    expect_failure: bool = false,
    expect_compile_error: bool = false,
    expect_should_fail: bool = false,
    diag_code: []const u8 = "",
    diag_message: []const u8 = "",
    requirement: []const u8 = "",
    diagnostic_excerpt: []const u8 = "",
    mismatch_pattern: []const u8 = "",
    mismatch_line_no: usize = 0,
    /// Error-severity diagnostics the pipeline emitted for this case. Zero
    /// unless the frontend rejected the source.
    diagnostic_count: usize = 0,
    /// The program exited 0 but the runtime printed a STOP/ERROR STOP banner.
    /// A text STOP leaves the exit status at 0, so such a case can look like a
    /// pass without having compared anything; the ledger records it so the
    /// count stays visible instead of hiding inside `ok`.
    stop_kind: StopKind = .none,
    termination: TerminationKind = .none,
    exit_code: i32 = 0,
    run_stderr_excerpt: []const u8 = "",
};

pub const CaseRecord = struct {
    rel_path: []const u8,
    family: []const u8,
    requirement: []const u8 = "",
    category: Category,
    stage: Stage,
    expect_failure: bool,
    expect_compile_error: bool,
    expect_should_fail: bool = false,
    diag_code: []const u8,
    diag_message: []const u8,
    diagnostic_excerpt: []const u8,
    mismatch_pattern: []const u8,
    mismatch_line_no: usize,
    diagnostic_count: usize,
    stop_kind: StopKind = .none,
    termination: TerminationKind = .none,
    exit_code: i32 = 0,
    run_stderr_excerpt: []const u8 = "",
    expected_patterns: []ExpectedPatternRecord,
};

/// Maps a terminal outcome to its ledger category. `stage` is the phase where
/// execution stopped, so the classification never guesses from log text.
pub fn classify(outcome: Outcome) Category {
    return switch (outcome.stage) {
        .none => .ok,
        // A pipeline rejection is only a pass when the directives expect a
        // compile failure (dg-error / dg-shouldfail); matched expected-failure
        // cases reset their stage to `.none` before returning success.
        .pipeline => if (outcome.expect_failure) .ok else .wrong_reject,
        .zigcc, .zigcc_link, .timeout, .run_behavior => .backend_failure,
        .not_supported => .not_supported,
        .missed_reject => .missed_reject,
        .dg_error_mismatch => .diag_mismatch,
        // Strict-level dg-warning/aux/output mismatches are not the
        // dg-error-driven "diag_mismatch" category; they are reported as
        // infra ("anything else") and distinguished by the stage field.
        .dg_warning_mismatch, .dg_aux_mismatch, .dg_output_mismatch => .infra,
        .runner_error => .infra,
    };
}

fn isGompOrGoaccDir(component: []const u8) ?[]const u8 {
    if (std.ascii.eqlIgnoreCase(component, "gomp")) return "gomp";
    if (std.ascii.eqlIgnoreCase(component, "goacc")) return "goacc";
    return null;
}

/// Family derivation:
/// - paths under a `gomp/` or `goacc/` suite directory use that directory name;
/// - otherwise the lowercased basename prefix before the first `_` or digit.
pub fn deriveFamily(allocator: std.mem.Allocator, rel_path: []const u8) ![]const u8 {
    var components = std.mem.tokenizeAny(u8, rel_path, "/\\");
    while (components.next()) |component| {
        if (isGompOrGoaccDir(component)) |family| return allocator.dupe(u8, family);
    }

    const base = std.fs.path.basename(rel_path);
    const stem = if (std.mem.lastIndexOfScalar(u8, base, '.')) |idx| base[0..idx] else base;

    var prefix_end: usize = 0;
    while (prefix_end < stem.len) : (prefix_end += 1) {
        const ch = stem[prefix_end];
        if (ch == '_' or std.ascii.isDigit(ch)) break;
    }
    const prefix = if (prefix_end == 0) stem else stem[0..prefix_end];
    if (prefix.len == 0) return allocator.dupe(u8, "unclassified");

    const lowered = try allocator.alloc(u8, prefix.len);
    for (prefix, 0..) |ch, idx| lowered[idx] = std.ascii.toLower(ch);
    return lowered;
}

/// First primary error diagnostic in the per-case bag (never parsed from logs).
pub fn captureFirstDiagnostic(outcome: *Outcome, allocator: std.mem.Allocator, bag: *const Col6Forge.diag.Bag) void {
    if (!bag.has()) return;
    // The pipeline does not guarantee that diagnostics arrive in source order,
    // so pick the earliest error by position. Taking the first one in insertion
    // order made a case's reported code flip between runs and moved whole
    // categories (bessel_4 alternated between CF3107 and CF4199).
    var chosen: ?Col6Forge.diag.Diagnostic = null;
    for (bag.items.items) |item| {
        if (item.severity != .@"error") continue;
        const current = chosen orelse {
            chosen = item;
            continue;
        };
        if (item.line < current.line or (item.line == current.line and item.column < current.column)) {
            chosen = item;
        }
    }
    const first = chosen orelse bag.items.items[0];
    outcome.diag_code = allocator.dupe(u8, first.code) catch "";
    outcome.diag_message = allocator.dupe(u8, first.message) catch "";
}

/// Counts error-severity diagnostics, the numerator of the derived diagnostic
/// density. Warnings and notes are excluded because the density is compared
/// against `dg-error` expectations.
pub fn countErrorDiagnostics(bag: *const Col6Forge.diag.Bag) usize {
    var total: usize = 0;
    for (bag.items.items) |item| {
        if (item.severity == .@"error") total += 1;
    }
    return total;
}

/// Truncates text to `max_len` bytes on a UTF-8 boundary and appends "...".
pub fn excerpt(allocator: std.mem.Allocator, text: []const u8, max_len: usize) ![]const u8 {
    const trimmed = std.mem.trimEnd(u8, text, " \t\r\n");
    if (trimmed.len <= max_len) return allocator.dupe(u8, trimmed);
    var end = max_len;
    while (end > 0 and (trimmed[end] & 0xC0) == 0x80) end -= 1;
    return std.fmt.allocPrint(allocator, "{s}...", .{trimmed[0..end]});
}

/// Diagnostic text can echo source bytes that are not valid UTF-8 (BOM files,
/// legacy encodings, invalid characters called out by the parser). `std.json`
/// would fall back to a numeric byte array for such strings, which makes the
/// ledger schema unstable, so records keep a sanitized copy.
pub fn dupeSanitizedUtf8(allocator: std.mem.Allocator, text: []const u8) ![]const u8 {
    if (std.unicode.utf8ValidateSlice(text)) return allocator.dupe(u8, text);

    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var idx: usize = 0;
    while (idx < text.len) {
        const seq_len = std.unicode.utf8ByteSequenceLength(text[idx]) catch {
            try out.append(allocator, '?');
            idx += 1;
            continue;
        };
        const next = idx + seq_len;
        if (next > text.len or !std.unicode.utf8ValidateSlice(text[idx..next])) {
            try out.append(allocator, '?');
            idx += 1;
            continue;
        }
        try out.appendSlice(allocator, text[idx..next]);
        idx = next;
    }
    return out.toOwnedSlice(allocator);
}

fn makeExpectedPatterns(allocator: std.mem.Allocator, case: TestCase) ![]ExpectedPatternRecord {
    const total = case.expected_error_patterns.len +
        case.expected_warning_patterns.len +
        case.expected_aux_patterns.len +
        case.expected_output_patterns.len +
        case.prune_output_patterns.len;
    if (total == 0) return &.{};

    const rows = try allocator.alloc(ExpectedPatternRecord, total);
    var idx: usize = 0;
    for (case.expected_error_patterns) |pattern| {
        rows[idx] = .{ .kind = .@"error", .pattern = try dupeSanitizedUtf8(allocator, pattern.pattern), .line_no = pattern.line_no };
        idx += 1;
    }
    for (case.expected_warning_patterns) |pattern| {
        rows[idx] = .{ .kind = .warning, .pattern = try dupeSanitizedUtf8(allocator, pattern.pattern), .line_no = pattern.line_no };
        idx += 1;
    }
    for (case.expected_aux_patterns) |pattern| {
        const kind: ExpectedKind = switch (pattern.kind) {
            .message => .message,
            .note => .note,
            .bogus => .bogus,
        };
        rows[idx] = .{ .kind = kind, .pattern = try dupeSanitizedUtf8(allocator, pattern.pattern), .line_no = pattern.line_no };
        idx += 1;
    }
    for (case.expected_output_patterns) |pattern| {
        rows[idx] = .{ .kind = .output, .pattern = try dupeSanitizedUtf8(allocator, pattern.pattern), .line_no = pattern.line_no };
        idx += 1;
    }
    for (case.prune_output_patterns) |pattern| {
        rows[idx] = .{ .kind = .prune_output, .pattern = try dupeSanitizedUtf8(allocator, pattern.pattern), .line_no = pattern.line_no };
        idx += 1;
    }
    return rows;
}

pub const Recorder = struct {
    allocator: std.mem.Allocator,
    records: std.ArrayList(CaseRecord) = .empty,
    /// Guards `records` and the allocator while several cases run at once.
    mutex: std.Io.Mutex = .init,

    pub fn init(allocator: std.mem.Allocator) Recorder {
        return .{ .allocator = allocator };
    }

    pub fn deinit(self: *Recorder) void {
        for (self.records.items) |case_record| {
            self.allocator.free(case_record.rel_path);
            self.allocator.free(case_record.family);
            self.allocator.free(case_record.requirement);
            self.allocator.free(case_record.diag_code);
            self.allocator.free(case_record.diag_message);
            self.allocator.free(case_record.diagnostic_excerpt);
            self.allocator.free(case_record.mismatch_pattern);
            for (case_record.expected_patterns) |row| self.allocator.free(row.pattern);
            if (case_record.expected_patterns.len != 0) self.allocator.free(case_record.expected_patterns);
        }
        self.records.deinit(self.allocator);
    }

    /// Appends one owned record. Called from `processCase`'s deferred cleanup,
    /// while the per-case arena still owns every borrowed slice.
    pub fn record(self: *Recorder, case: TestCase, outcome: Outcome) !void {
        self.mutex.lockUncancelable(zig_api.defaultIo());
        defer self.mutex.unlock(zig_api.defaultIo());
        const allocator = self.allocator;
        const case_record = try self.dupeRecord(case, outcome);
        errdefer freeRecord(allocator, case_record);
        try self.records.append(allocator, case_record);
    }

    /// Fallback used by the driver when `processCase` itself returns an error
    /// before it could record its own outcome.
    pub fn recordRunnerError(self: *Recorder, case: TestCase, message: []const u8) !void {
        try self.record(case, .{
            .stage = .runner_error,
            .expect_failure = case.expect_compile_error,
            .expect_compile_error = case.expect_compile_error,
            .expect_should_fail = case.expect_should_fail,
            .diagnostic_excerpt = message,
        });
    }

    fn dupeRecord(self: *Recorder, case: TestCase, outcome: Outcome) !CaseRecord {
        const allocator = self.allocator;
        const category = classify(outcome);
        const raw_family = try deriveFamily(allocator, case.rel_path);
        defer allocator.free(raw_family);
        const family = try dupeSanitizedUtf8(allocator, raw_family);
        errdefer allocator.free(family);
        const rel_path = try dupeSanitizedUtf8(allocator, case.rel_path);
        errdefer allocator.free(rel_path);
        const diag_code = try dupeSanitizedUtf8(allocator, outcome.diag_code);
        errdefer allocator.free(diag_code);
        const diag_message = try dupeSanitizedUtf8(allocator, outcome.diag_message);
        errdefer allocator.free(diag_message);
        // Only failures need the raw excerpt; keeping it for passing cases
        // would bloat the ledger without adding clustering signal.
        const diagnostic_excerpt = if (category == .ok or category == .not_supported)
            try allocator.dupe(u8, "")
        else
            try dupeSanitizedUtf8(allocator, outcome.diagnostic_excerpt);
        errdefer allocator.free(diagnostic_excerpt);
        const mismatch_pattern = try dupeSanitizedUtf8(allocator, outcome.mismatch_pattern);
        errdefer allocator.free(mismatch_pattern);
        const requirement = try dupeSanitizedUtf8(allocator, outcome.requirement);
        errdefer allocator.free(requirement);
        const run_stderr_excerpt = try dupeSanitizedUtf8(allocator, outcome.run_stderr_excerpt);
        errdefer allocator.free(run_stderr_excerpt);
        const expected_patterns = if (category == .not_supported)
            try allocator.alloc(ExpectedPatternRecord, 0)
        else
            try makeExpectedPatterns(allocator, case);
        errdefer {
            for (expected_patterns) |row| allocator.free(row.pattern);
            if (expected_patterns.len != 0) allocator.free(expected_patterns);
        }

        return .{
            .rel_path = rel_path,
            .family = family,
            .requirement = requirement,
            .category = category,
            .stage = outcome.stage,
            .expect_failure = outcome.expect_failure,
            .expect_compile_error = outcome.expect_compile_error,
            .expect_should_fail = outcome.expect_should_fail,
            .diag_code = diag_code,
            .diag_message = diag_message,
            .diagnostic_excerpt = diagnostic_excerpt,
            .mismatch_pattern = mismatch_pattern,
            .mismatch_line_no = outcome.mismatch_line_no,
            .diagnostic_count = outcome.diagnostic_count,
            .stop_kind = outcome.stop_kind,
            .termination = outcome.termination,
            .exit_code = outcome.exit_code,
            .run_stderr_excerpt = run_stderr_excerpt,
            .expected_patterns = expected_patterns,
        };
    }
};

fn freeRecord(allocator: std.mem.Allocator, record: CaseRecord) void {
    allocator.free(record.rel_path);
    allocator.free(record.family);
    allocator.free(record.requirement);
    allocator.free(record.diag_code);
    allocator.free(record.diag_message);
    allocator.free(record.diagnostic_excerpt);
    allocator.free(record.mismatch_pattern);
    allocator.free(record.run_stderr_excerpt);
    for (record.expected_patterns) |row| allocator.free(row.pattern);
    if (record.expected_patterns.len != 0) allocator.free(record.expected_patterns);
}

test "derived diagnostic density compares emitted errors with dg-error patterns" {
    const testing = std.testing;
    var four_errors = [_]ExpectedPatternRecord{
        .{ .kind = .@"error", .pattern = "one", .line_no = 1 },
        .{ .kind = .@"error", .pattern = "two", .line_no = 2 },
        .{ .kind = .@"error", .pattern = "three", .line_no = 3 },
        .{ .kind = .@"error", .pattern = "four", .line_no = 4 },
    };
    var two_errors = [_]ExpectedPatternRecord{
        .{ .kind = .@"error", .pattern = "five", .line_no = 5 },
        .{ .kind = .warning, .pattern = "not counted", .line_no = 6 },
    };
    const records = [_]CaseRecord{
        .{
            .rel_path = "stopped_at_first.f90",
            .family = "stopped",
            .category = .diag_mismatch,
            .stage = .dg_error_mismatch,
            .expect_failure = true,
            .expect_compile_error = true,
            .diag_code = "CF2021",
            .diag_message = "first",
            .diagnostic_excerpt = "",
            .mismatch_pattern = "two",
            .mismatch_line_no = 2,
            .diagnostic_count = 1,
            .expected_patterns = &four_errors,
        },
        .{
            .rel_path = "denser.f90",
            .family = "denser",
            .category = .diag_mismatch,
            .stage = .dg_error_mismatch,
            .expect_failure = true,
            .expect_compile_error = true,
            .diag_code = "CF2021",
            .diag_message = "first",
            .diagnostic_excerpt = "",
            .mismatch_pattern = "five",
            .mismatch_line_no = 5,
            .diagnostic_count = 3,
            .expected_patterns = &two_errors,
        },
    };

    const metrics = computeDerivedMetrics(&records);
    try testing.expectEqual(@as(usize, 2), metrics.error_expectation_cases);
    // The dg-warning row is not part of the density numerator or denominator.
    try testing.expectEqual(@as(usize, 5), metrics.expected_error_patterns);
    try testing.expectEqual(@as(usize, 4), metrics.emitted_error_diagnostics);
    try testing.expectEqual(@as(usize, 800), metrics.density_permille);
    try testing.expectEqual(@as(usize, 1), metrics.first_error_only_cases);
    try testing.expectEqual(@as(usize, 2), metrics.diag_mismatch_cases);
    try testing.expectEqual(@as(usize, 5), metrics.diag_mismatch_expected);
    try testing.expectEqual(@as(usize, 4), metrics.diag_mismatch_emitted);
    try testing.expectEqual(@as(usize, 800), metrics.diag_mismatch_density_permille);
}

pub const SuiteStats = struct {
    tests_dir: []const u8,
    strict_level: []const u8,
    timeout_ms: u64,
    scanned_sources: usize,
    runnable: usize,
    not_supported: usize = 0,
    passed: usize,
    failed: usize,
    skipped: usize,
    expected_error_cases: usize,
    expected_should_fail_cases: usize,
    expected_warning_cases: usize,
    expected_aux_cases: usize,
    expected_output_cases: usize,
};

pub const CategoryCount = struct {
    category: Category,
    count: usize,
};

pub const StageCount = struct {
    stage: Stage,
    count: usize,
};

pub const DiagnosticCluster = struct {
    code: []const u8,
    message: []const u8,
    count: usize,
};

pub const FamilyCluster = struct {
    family: []const u8,
    count: usize,
};

pub const ExpectedPatternCluster = struct {
    pattern: []const u8,
    count: usize,
};

pub const CategoryClusters = struct {
    category: Category,
    total: usize,
    by_diagnostic: []const DiagnosticCluster,
    by_family: []const FamilyCluster,
    by_expected_pattern: []const ExpectedPatternCluster,
};

/// Derived recovery signal, deliberately not part of the category budget:
/// per-case diagnostic density is the number of error diagnostics the
/// frontend emitted divided by the `dg-error` patterns the case declares.
/// A case that stops at its first error scores low here even though its first
/// message may already match gfortran's.
pub const DerivedMetrics = struct {
    /// Passing runs that printed a bare `STOP` banner (no message, exit 0).
    bare_stop_passes: usize = 0,
    /// Passing runs that stopped with a text message (exit 0).
    text_stop_passes: usize = 0,
    /// Passing runs that ended in `ERROR STOP`.
    error_stop_passes: usize = 0,
    /// dg-shouldfail cases that the ledger counts as passing.
    shouldfail_passes: usize = 0,
    /// ... of which ended through a crash (abnormal status, signal or trap):
    /// the audit signal for "failed for an unrelated reason" rather than "the
    /// check reported the expected error".
    shouldfail_crash_passes: usize = 0,
    /// ... of which timed out (a hang is not the failure the test describes).
    shouldfail_timeout_passes: usize = 0,
    /// ... of which ended in a STOP banner (the test's own assertion fired)
    /// instead of a runtime diagnostic.
    shouldfail_stop_passes: usize = 0,
    /// Cases that declare at least one non-empty dg-error pattern.
    error_expectation_cases: usize = 0,
    /// Total declared dg-error patterns across those cases.
    expected_error_patterns: usize = 0,
    /// Error-severity diagnostics emitted across those cases.
    emitted_error_diagnostics: usize = 0,
    /// Ratio-of-sums `emitted / expected`, in permille (1000 = 1.0).
    density_permille: usize = 0,
    /// Failed cases that emitted exactly one error while expecting two or
    /// more: the direct symptom of first-error termination. Passing cases are
    /// excluded because one message may legitimately satisfy several short
    /// patterns.
    first_error_only_cases: usize = 0,
    /// Same three aggregates restricted to the `diag_mismatch` category.
    diag_mismatch_cases: usize = 0,
    diag_mismatch_expected: usize = 0,
    diag_mismatch_emitted: usize = 0,
    diag_mismatch_density_permille: usize = 0,
};

fn expectedErrorPatternCount(record: CaseRecord) usize {
    var total: usize = 0;
    for (record.expected_patterns) |row| {
        if (row.kind == .@"error" and row.pattern.len != 0) total += 1;
    }
    return total;
}

fn permille(numerator: usize, denominator: usize) usize {
    if (denominator == 0) return 0;
    return numerator * 1000 / denominator;
}

pub fn computeDerivedMetrics(records: []const CaseRecord) DerivedMetrics {
    var metrics = DerivedMetrics{};
    for (records) |record| {
        if (record.category == .ok) {
            switch (record.stop_kind) {
                .bare => metrics.bare_stop_passes += 1,
                .text => metrics.text_stop_passes += 1,
                .error_stop => metrics.error_stop_passes += 1,
                .none => {},
            }
            if (record.expect_should_fail) {
                metrics.shouldfail_passes += 1;
                if (record.termination == .crashed or record.termination == .signaled) {
                    metrics.shouldfail_crash_passes += 1;
                }
                if (record.termination == .timeout) metrics.shouldfail_timeout_passes += 1;
                if (runStoppedByBanner(record.run_stderr_excerpt)) metrics.shouldfail_stop_passes += 1;
            }
        }
        const expected = expectedErrorPatternCount(record);
        if (expected == 0) continue;
        metrics.error_expectation_cases += 1;
        metrics.expected_error_patterns += expected;
        metrics.emitted_error_diagnostics += record.diagnostic_count;
        if (record.diagnostic_count == 1 and expected >= 2 and record.category != .ok) {
            metrics.first_error_only_cases += 1;
        }
        if (record.category == .diag_mismatch) {
            metrics.diag_mismatch_cases += 1;
            metrics.diag_mismatch_expected += expected;
            metrics.diag_mismatch_emitted += record.diagnostic_count;
        }
    }
    metrics.density_permille = permille(metrics.emitted_error_diagnostics, metrics.expected_error_patterns);
    metrics.diag_mismatch_density_permille = permille(metrics.diag_mismatch_emitted, metrics.diag_mismatch_expected);
    return metrics;
}

fn runStoppedByBanner(stderr_text: []const u8) bool {
    var lines = std.mem.splitScalar(u8, stderr_text, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimEnd(u8, raw, "\r");
        if (std.mem.startsWith(u8, line, "STOP ")) return true;
        if (std.mem.startsWith(u8, line, "ERROR STOP ")) return true;
    }
    return false;
}

pub const Report = struct {
    schema_version: u32,
    generated_unix_ms: i64,
    suite: SuiteStats,
    categories: []const CategoryCount,
    stages: []const StageCount,
    derived: DerivedMetrics = .{},
    clusters: []const CategoryClusters,
    cases: []const CaseRecord,
};

/// Aggregate a ledger. Intended to be called with an arena allocator: the
/// returned report additionally borrows the recorder's `cases` slice, so the
/// recorder must outlive it.
pub fn buildReport(
    allocator: std.mem.Allocator,
    recorder: *const Recorder,
    suite: SuiteStats,
) !Report {
    const records = recorder.records.items;

    const categories = try allocator.alloc(CategoryCount, category_count);
    var category_counts: [category_count]usize = @splat(0);
    for (records) |record| category_counts[@backingInt(record.category)] += 1;
    for (categories, 0..) |*entry, idx| {
        entry.* = .{ .category = @fromBackingInt(@intCast(idx)), .count = category_counts[idx] };
    }

    const stages = try allocator.alloc(StageCount, stage_count);
    var stage_counts: [stage_count]usize = @splat(0);
    for (records) |record| stage_counts[@backingInt(record.stage)] += 1;
    for (stages, 0..) |*entry, idx| {
        entry.* = .{ .stage = @fromBackingInt(@intCast(idx)), .count = stage_counts[idx] };
    }

    var clusters: std.ArrayList(CategoryClusters) = .empty;
    for (categories) |entry| {
        if (entry.category == .ok or entry.count == 0) continue;
        try clusters.append(allocator, .{
            .category = entry.category,
            .total = entry.count,
            .by_diagnostic = try countDiagnostics(allocator, records, entry.category),
            .by_family = try countFamilies(allocator, records, entry.category),
            .by_expected_pattern = try countExpectedPatterns(allocator, records, entry.category),
        });
    }

    return .{
        .schema_version = report_schema_version,
        .generated_unix_ms = zig_api.unixMs(),
        .suite = suite,
        .categories = categories,
        .stages = stages,
        .derived = computeDerivedMetrics(records),
        .clusters = try clusters.toOwnedSlice(allocator),
        .cases = records,
    };
}

fn countDiagnostics(
    allocator: std.mem.Allocator,
    records: []const CaseRecord,
    category: Category,
) ![]const DiagnosticCluster {
    var clusters: std.ArrayList(DiagnosticCluster) = .empty;
    for (records) |record| {
        if (record.category != category) continue;
        const code = if (record.diag_code.len == 0) "(none)" else record.diag_code;
        const message = record.diag_message;
        var found = false;
        for (clusters.items) |*cluster| {
            if (std.mem.eql(u8, cluster.code, code) and std.mem.eql(u8, cluster.message, message)) {
                cluster.count += 1;
                found = true;
                break;
            }
        }
        if (found) continue;
        try clusters.append(allocator, .{
            .code = try allocator.dupe(u8, code),
            .message = try allocator.dupe(u8, message),
            .count = 1,
        });
    }
    std.sort.heap(DiagnosticCluster, clusters.items, {}, struct {
        fn lessThan(_: void, a: DiagnosticCluster, b: DiagnosticCluster) bool {
            if (a.count != b.count) return a.count > b.count;
            const order = std.mem.order(u8, a.code, b.code);
            if (order != .eq) return order == .lt;
            return std.mem.order(u8, a.message, b.message) == .lt;
        }
    }.lessThan);
    return clusters.toOwnedSlice(allocator);
}

fn countFamilies(
    allocator: std.mem.Allocator,
    records: []const CaseRecord,
    category: Category,
) ![]const FamilyCluster {
    var clusters: std.ArrayList(FamilyCluster) = .empty;
    for (records) |record| {
        if (record.category != category) continue;
        var found = false;
        for (clusters.items) |*cluster| {
            if (std.mem.eql(u8, cluster.family, record.family)) {
                cluster.count += 1;
                found = true;
                break;
            }
        }
        if (found) continue;
        try clusters.append(allocator, .{
            .family = try allocator.dupe(u8, record.family),
            .count = 1,
        });
    }
    std.sort.heap(FamilyCluster, clusters.items, {}, struct {
        fn lessThan(_: void, a: FamilyCluster, b: FamilyCluster) bool {
            if (a.count != b.count) return a.count > b.count;
            return std.mem.order(u8, a.family, b.family) == .lt;
        }
    }.lessThan);
    return clusters.toOwnedSlice(allocator);
}

fn countExpectedPatterns(
    allocator: std.mem.Allocator,
    records: []const CaseRecord,
    category: Category,
) ![]const ExpectedPatternCluster {
    var clusters: std.ArrayList(ExpectedPatternCluster) = .empty;
    for (records) |record| {
        if (record.category != category) continue;
        for (record.expected_patterns) |row| {
            if (row.kind != .@"error" or row.pattern.len == 0) continue;
            var found = false;
            for (clusters.items) |*cluster| {
                if (std.mem.eql(u8, cluster.pattern, row.pattern)) {
                    cluster.count += 1;
                    found = true;
                    break;
                }
            }
            if (found) continue;
            try clusters.append(allocator, .{
                .pattern = try allocator.dupe(u8, row.pattern),
                .count = 1,
            });
        }
    }
    std.sort.heap(ExpectedPatternCluster, clusters.items, {}, struct {
        fn lessThan(_: void, a: ExpectedPatternCluster, b: ExpectedPatternCluster) bool {
            if (a.count != b.count) return a.count > b.count;
            return std.mem.order(u8, a.pattern, b.pattern) == .lt;
        }
    }.lessThan);
    return clusters.toOwnedSlice(allocator);
}

test "family derivation follows suite dirs and basename prefixes" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const cases = [_]struct { rel_path: []const u8, expected: []const u8 }{
        .{ .rel_path = "achar_3.f90", .expected = "achar" },
        .{ .rel_path = "abstract_type_1.f90", .expected = "abstract" },
        .{ .rel_path = "recursive_alloc_comp_1.f90", .expected = "recursive" },
        .{ .rel_path = "forall.f90", .expected = "forall" },
        .{ .rel_path = "gomp/omp_hello.f90", .expected = "gomp" },
        .{ .rel_path = "goacc/nested/parallel.f90", .expected = "goacc" },
        .{ .rel_path = "class_42_tests.f03", .expected = "class" },
        .{ .rel_path = "2plus2.f90", .expected = "2plus2" },
    };
    for (cases) |item| {
        const family = try deriveFamily(allocator, item.rel_path);
        defer allocator.free(family);
        try testing.expectEqualStrings(item.expected, family);
    }
}

test "category classification maps terminal stages to ledger categories" {
    const testing = std.testing;
    try testing.expectEqual(Category.ok, classify(.{ .stage = .none, .expect_failure = false }));
    try testing.expectEqual(Category.ok, classify(.{ .stage = .none, .expect_failure = true }));
    try testing.expectEqual(Category.ok, classify(.{ .stage = .pipeline, .expect_failure = true }));

    try testing.expectEqual(Category.wrong_reject, classify(.{ .stage = .pipeline, .expect_failure = false }));
    try testing.expectEqual(Category.backend_failure, classify(.{ .stage = .zigcc, .expect_failure = false }));
    try testing.expectEqual(Category.backend_failure, classify(.{ .stage = .timeout, .expect_failure = false }));
    try testing.expectEqual(Category.missed_reject, classify(.{ .stage = .missed_reject, .expect_failure = true }));
    try testing.expectEqual(Category.diag_mismatch, classify(.{ .stage = .dg_error_mismatch, .expect_failure = true }));
    try testing.expectEqual(Category.infra, classify(.{ .stage = .dg_warning_mismatch, .expect_failure = false }));
    try testing.expectEqual(Category.infra, classify(.{ .stage = .dg_aux_mismatch, .expect_failure = true }));
    try testing.expectEqual(Category.infra, classify(.{ .stage = .dg_output_mismatch, .expect_failure = false }));
    try testing.expectEqual(Category.infra, classify(.{ .stage = .runner_error, .expect_failure = false }));
}

test "recorder keeps expected patterns and classification" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var recorder = Recorder.init(allocator);
    defer recorder.deinit();

    var error_patterns = [_]directives.ExpectedErrorPattern{
        .{ .pattern = "Symbol 'x' has no implicit type", .line_no = 4 },
    };
    const case: TestCase = .{
        .input_path = "tests/gcc-tests/gfortran.dg/achar_3.f90",
        .rel_path = "achar_3.f90",
        .work_name = "deadbeefdeadbeef",
        .bounds_check = false,
        .range_check = false,
        .fbackslash = false,
        .implicit_none = false,
        .allow_argument_mismatch = false,
        .allow_invalid_boz = false,
        .max_array_constructor_elements = 0,
        .expect_compile_error = true,
        .expect_should_fail = false,
        .expected_error_patterns = &error_patterns,
        .expected_warning_patterns = &.{},
        .expected_aux_patterns = &.{},
        .expected_output_patterns = &.{},
        .prune_output_patterns = &.{},
    };

    try recorder.record(case, .{
        .stage = .dg_error_mismatch,
        .expect_failure = true,
        .expect_compile_error = true,
        .diag_code = "CF3051",
        .diag_message = "unexpected token",
        .requirement = "dg-error",
        .diagnostic_excerpt = "error[CF3051]: unexpected token",
        .mismatch_pattern = "Symbol 'x' has no implicit type",
        .mismatch_line_no = 4,
    });
    try testing.expectEqual(@as(usize, 1), recorder.records.items.len);
    const record = recorder.records.items[0];
    try testing.expectEqualStrings("achar", record.family);
    // The recorder owns its own copy of the requirement text; `deinit` must
    // release it, otherwise the runner leaks one allocation per recorded case.
    try testing.expectEqualStrings("dg-error", record.requirement);
    try testing.expectEqual(Category.diag_mismatch, record.category);
    try testing.expectEqual(Stage.dg_error_mismatch, record.stage);
    try testing.expectEqual(@as(usize, 1), record.expected_patterns.len);
    try testing.expectEqualStrings("Symbol 'x' has no implicit type", record.expected_patterns[0].pattern);
    try testing.expectEqual(@as(usize, 4), record.expected_patterns[0].line_no);

    // Releasing the source case patterns must not affect the owned record.
    try recorder.record(case, .{ .stage = .none, .expect_failure = false });
    try testing.expectEqual(Category.ok, recorder.records.items[1].category);
    try testing.expectEqual(@as(usize, 2), recorder.records.items.len);
}
