//! GCC gfortran.dg compile-suite runner for Col6Forge.
//!
//! Phase-1 scope:
//! - run only dg-do compile tests
//! - support dg-error compile-failure expectations
//! - skip target-guarded / unsupported dejagnu / multi-source tests
//! - compile translated LLVM IR with zig cc -c
const common = @import("gcc_dg_runner/common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const cli_args = Col6Forge.process_args;
const cli = @import("gcc_dg_runner/cli.zig");
const Options = cli.Options;
const parseArgs = cli.parseArgs;
const printParseArgError = cli.printParseArgError;
const printUsage = cli.printUsage;
const directives = @import("gcc_dg_runner/directives.zig");
const SkipCounts = directives.SkipCounts;
const RequirementCounts = directives.RequirementCounts;
const collectRunnableCases = directives.collectRunnableCases;
const freeRunnableCases = directives.freeRunnableCases;
const countExpectedErrorCases = directives.countExpectedErrorCases;
const countExpectedShouldFailCases = directives.countExpectedShouldFailCases;
const countExpectedWarningCases = directives.countExpectedWarningCases;
const countExpectedAuxCases = directives.countExpectedAuxCases;
const countExpectedOutputCases = directives.countExpectedOutputCases;
const process_mod = @import("gcc_dg_runner/process.zig");
const processCase = process_mod.processCase;
const runtime_object_mod = @import("gcc_dg_runner/runtime_object.zig");
const prepareRuntimeObject = runtime_object_mod.prepareForRun;
const prepareHeapGuardForRun = runtime_object_mod.prepareHeapGuardForRun;
const progress_mod = @import("gcc_dg_runner/progress.zig");
const LogState = progress_mod.LogState;
const Progress = progress_mod.Progress;
const logProgress = progress_mod.logProgress;
const printSummary = progress_mod.printSummary;
const report_mod = @import("gcc_dg_runner/report.zig");
const report_emit = @import("gcc_dg_runner/report_emit.zig");
pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;

    const args = try cli_args.allocArgs(allocator, init.minimal.args);
    defer cli_args.freeArgs(allocator, args);

    const options = switch (parseArgs(args)) {
        .success => |value| value,
        .failure => |parse_err| {
            try printUsage(zig_api.File.stderr());
            try printParseArgError(zig_api.File.stderr(), parse_err);
            return error.InvalidArguments;
        },
    };
    if (options.show_help) {
        try printUsage(zig_api.File.stdout());
        return;
    }

    const root_path = try allocator.dupe(u8, ".");
    defer allocator.free(root_path);

    var log_state: LogState = .{};
    var runtime_object = try prepareRuntimeObject(allocator, root_path, options.run_mode, options.timeout_ms, &log_state);
    defer runtime_object.deinit(allocator);
    const heap_guard = try prepareHeapGuardForRun(allocator, root_path, options.run_mode and options.heap_guard, options.timeout_ms, &log_state);

    defer if (heap_guard) |path| allocator.free(path);

    var skips = RequirementCounts{};
    const cases = collectRunnableCases(
        allocator,
        allocator,
        options.tests_dir,
        options.filter,
        &skips,
        options.run_mode,
    ) catch |err| {
        if (err == error.NoTestCases) {
            log_state.stderr(
                "no gcc-dg cases selected: sources={d}\n",
                .{skips.total_sources},
            );
        }
        return err;
    };
    defer freeRunnableCases(allocator, cases);

    if (options.verbose) {
        log_state.stdout("selected {d} cases from {d} source files\n", .{ cases.len, skips.total_sources });
    }
    const expected_error_cases = countExpectedErrorCases(cases);
    const expected_should_fail_cases = countExpectedShouldFailCases(cases);
    const expected_warning_cases = countExpectedWarningCases(cases);
    const expected_aux_cases = countExpectedAuxCases(cases);
    const expected_output_cases = countExpectedOutputCases(cases);

    var progress = try Progress.init(cases.len);
    defer progress.deinit();

    // The failure ledger is strictly opt-in: without --report/--report-summary
    // no records are collected and the pass/fail path is untouched.
    const wants_report = options.report_path != null or
        options.report_summary_path != null or
        options.report_budget_path != null;
    var recorder_storage = report_mod.Recorder.init(allocator);
    defer if (wants_report) recorder_storage.deinit();
    const recorder: ?*report_mod.Recorder = if (wants_report) &recorder_storage else null;

    var failures: usize = 0;
    for (cases) |case| {
        logProgress(&log_state, &progress, case.rel_path);
        const records_before = if (recorder) |ledger| ledger.records.items.len else 0;
        const ok = processCase(allocator, root_path, case, options, runtime_object.path, heap_guard, &log_state, recorder) catch |err| {
            if (case.requirement == .none) failures += 1;
            if (recorder) |ledger| {
                // processCase records its own outcome unless it errored out
                // before reaching its deferred recording.
                if (ledger.records.items.len == records_before) {
                    ledger.recordRunnerError(case, @errorName(err)) catch {};
                }
            }
            _ = progress.completed.fetchAdd(1, .seq_cst);
            continue;
        };
        if (!ok and case.requirement == .none) failures += 1;
        _ = progress.completed.fetchAdd(1, .seq_cst);
    }
    const not_supported = skips.notSupported();
    const runnable = cases.len - not_supported;
    const passed = runnable - failures;
    printSummary(&log_state, runnable, passed, failures, expected_error_cases, expected_should_fail_cases, expected_warning_cases, expected_aux_cases, expected_output_cases, options, skips);
    var budget_satisfied = false;
    if (wants_report) {
        var report_arena = std.heap.ArenaAllocator.init(allocator);
        defer report_arena.deinit();
        const report = try report_mod.buildReport(report_arena.allocator(), &recorder_storage, .{
            .tests_dir = options.tests_dir,
            .strict_level = cli.strictLevelLabel(options.strict_level),
            .timeout_ms = options.timeout_ms,
            .scanned_sources = skips.total_sources,
            .runnable = runnable,
            .not_supported = not_supported,
            .passed = passed,
            .failed = failures,
            .skipped = 0,
            .expected_error_cases = expected_error_cases,
            .expected_should_fail_cases = expected_should_fail_cases,
            .expected_warning_cases = expected_warning_cases,
            .expected_aux_cases = expected_aux_cases,
            .expected_output_cases = expected_output_cases,
        });
        budget_satisfied = try report_emit.emitArtifacts(allocator, report, options, &log_state);
    }
    // A budget explicitly accepts the recorded failure counts; only growth is
    // an error. Without a budget, any failure keeps the historical behavior.
    if (failures > 0 and !budget_satisfied) return error.GccDgVerificationFailed;
}
