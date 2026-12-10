const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const tool_args = @import("../tool_args.zig");
pub const Options = struct {
    tests_dir: []const u8,
    filter: ?[]const u8,
    emit: Col6Forge.EmitKind,
    timeout_ms: u64,
    show_help: bool,
    /// Also run `dg-do run/link` cases: link the translated program and check
    /// its exit status (and dg-output patterns) instead of compiling only.
    run_mode: bool = false,
    /// Link the redzone heap guard into executed programs.
    heap_guard: bool = false,
    verbose: bool,
    keep_work: bool,
    strict_level: StrictLevel,
    /// Cases executed concurrently. 1 keeps the historical serial order.
    jobs: usize = 1,
    report_path: ?[]const u8 = null,
    report_summary_path: ?[]const u8 = null,
    report_budget_path: ?[]const u8 = null,
};

pub const StrictLevel = enum {
    off,
    err_only,
    warning,
    full,
};

pub const ParseArgError = union(enum) {
    missing_value: []const u8,
    unknown_flag: []const u8,
    invalid_timeout: []const u8,
};

pub const ParseArgsOutcome = union(enum) {
    success: Options,
    failure: ParseArgError,
};

pub fn parseArgs(args: []const []const u8) ParseArgsOutcome {
    var tests_dir: []const u8 = "tests/gcc-tests/gfortran.dg";
    var filter: ?[]const u8 = null;
    var emit: Col6Forge.EmitKind = .llvm;
    var timeout_ms: u64 = 120_000;
    var show_help = false;
    var verbose = false;
    var jobs: usize = 1;
    var run_mode = false;
    var heap_guard = false;
    var keep_work = false;
    var strict_level: StrictLevel = .off;
    var report_path: ?[]const u8 = null;
    var report_summary_path: ?[]const u8 = null;
    var report_budget_path: ?[]const u8 = null;

    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        const arg = args[i];
        if (std.mem.eql(u8, arg, "-h") or std.mem.eql(u8, arg, "--help")) {
            show_help = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--tests-dir")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            tests_dir = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--filter")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            filter = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--timeout")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            timeout_ms = std.fmt.parseInt(u64, args[i], 10) catch {
                return .{ .failure = .{ .invalid_timeout = args[i] } };
            };
            continue;
        }
        if (std.mem.eql(u8, arg, "-emit-llvm")) {
            emit = .llvm;
            continue;
        }
        if (std.mem.eql(u8, arg, "--jobs")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            jobs = std.fmt.parseInt(usize, args[i], 10) catch return .{ .failure = .{ .invalid_timeout = args[i] } };
            if (jobs == 0) jobs = 1;
            continue;
        }
        if (std.mem.eql(u8, arg, "--verbose")) {
            verbose = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--dg-do-run")) {
            run_mode = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--heap-guard")) {
            heap_guard = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--keep-work")) {
            keep_work = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--strict-diagnostics")) {
            strict_level = .warning;
            continue;
        }
        if (std.mem.eql(u8, arg, "--no-strict-diagnostics")) {
            strict_level = .off;
            continue;
        }
        if (std.mem.eql(u8, arg, "--strict-level")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            const value = args[i];
            if (std.mem.eql(u8, value, "off")) {
                strict_level = .off;
            } else if (std.mem.eql(u8, value, "error")) {
                strict_level = .err_only;
            } else if (std.mem.eql(u8, value, "warning")) {
                strict_level = .warning;
            } else if (std.mem.eql(u8, value, "full")) {
                strict_level = .full;
            } else {
                return .{ .failure = .{ .unknown_flag = value } };
            }
            continue;
        }
        if (std.mem.eql(u8, arg, "--report")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            report_path = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--report-summary")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            report_summary_path = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--report-budget")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            report_budget_path = args[i];
            continue;
        }
        return .{ .failure = .{ .unknown_flag = arg } };
    }

    return .{ .success = .{
        .tests_dir = tests_dir,
        .filter = filter,
        .run_mode = run_mode,
        .heap_guard = heap_guard,
        .emit = emit,
        .timeout_ms = timeout_ms,
        .show_help = show_help,
        .verbose = verbose,
        .keep_work = keep_work,
        .jobs = jobs,
        .strict_level = strict_level,
        .report_path = report_path,
        .report_summary_path = report_summary_path,
        .report_budget_path = report_budget_path,
    } };
}

pub const printParseArgError = tool_args.printMinimalParseArgError;

pub fn printUsage(file: zig_api.File) !void {
    try file.writeAll(
        \\Usage: gcc_dg_runner [--tests-dir <dir>] [--filter <text>] [--timeout <ms>] [--keep-work] [--strict-diagnostics] [--strict-level <off|error|warning|full>] [--report <path>] [--report-summary <path>] [--report-budget <path>] [-emit-llvm]
        \\Options:
        \\  --tests-dir <dir>  Root directory to scan for GCC gfortran.dg tests (default: tests/gcc-tests/gfortran.dg)
        \\  --filter <text>    Only run tests whose relative path contains this text
        \\  --timeout <ms>     Per-test timeout in milliseconds (default: 120000)
        \\  --keep-work        Keep zig-cache/gcc-dg/<case> work directories after each case
        \\  --strict-diagnostics    Fail on dg-warning mismatch (default: off)
        \\  --no-strict-diagnostics Disable strict warning matching
        \\  --strict-level <off|error|warning|full> Strictness level (default: off)
        \\  --report <path>    Write a per-case JSON failure ledger (categories, clusters)
        \\  --report-summary <path> Write a Markdown summary of the JSON ledger
        \\  --report-budget <path> Fail when a failure category grows beyond its budget
        \\  --dg-do-run        Execute dg-do run/link cases instead of only compiling them
        \\  --heap-guard       Link a redzone allocator to diagnose heap corruption
        \\  --verbose          Print additional skip/selection context
        \\  -emit-llvm         Emit LLVM IR (default)
        \\  -h, --help         Show this help
        \\
        \\Notes:
        \\  - Phase-1 executes `dg-do compile` tests.
        \\  - `dg-error` expectations are checked against failure diagnostics.
        \\  - `dg-warning` expectations are enforced in strict-level warning/full.
        \\  - `dg-message`/`dg-note`/`dg-bogus` expectations are enforced in strict-level full.
        \\  - `dg-output`/`dg-prune-output` expectations are enforced in strict-level full.
        \\  - `--report`/`--report-summary` only write artifacts; pass/fail semantics are unchanged.
        \\  - Tests with unsupported `dg-options` language/runtime switches are skipped.
        \\  - Tests that require unsupported dejagnu diagnostics/target predicates/multi-source
        \\    orchestration are skipped and reported in summary.
        \\
    );
}

pub fn strictLevelLabel(level: StrictLevel) []const u8 {
    return switch (level) {
        .off => "off",
        .err_only => "error",
        .warning => "warning",
        .full => "full",
    };
}

test "gcc-dg runner parses the --jobs concurrency level" {
    const args = [_][]const u8{ "gcc_dg_runner", "--jobs", "4" };
    switch (parseArgs(&args)) {
        .success => |options| try std.testing.expectEqual(@as(usize, 4), options.jobs),
        .failure => return error.UnexpectedParseFailure,
    }
}

test "gcc-dg runner defaults to serial execution" {
    const args = [_][]const u8{"gcc_dg_runner"};
    switch (parseArgs(&args)) {
        .success => |options| try std.testing.expectEqual(@as(usize, 1), options.jobs),
        .failure => return error.UnexpectedParseFailure,
    }
}

test "gcc-dg runner still maps --strict-diagnostics to the warning level" {
    const args = [_][]const u8{ "gcc_dg_runner", "--strict-diagnostics" };
    const options = switch (parseArgs(&args)) {
        .success => |value| value,
        .failure => return error.UnexpectedParseFailure,
    };
    try std.testing.expectEqual(StrictLevel.warning, options.strict_level);
}

test "gcc-dg runner parses report artifact flags" {
    const args = [_][]const u8{
        "gcc_dg_runner",
        "--report",
        "artifacts/gcc-dg-report.json",
        "--report-summary",
        "artifacts/gcc-dg-report.md",
    };
    const options = switch (parseArgs(&args)) {
        .success => |value| value,
        .failure => return error.UnexpectedParseFailure,
    };
    try std.testing.expectEqualStrings("artifacts/gcc-dg-report.json", options.report_path.?);
    try std.testing.expectEqualStrings("artifacts/gcc-dg-report.md", options.report_summary_path.?);

    const missing = [_][]const u8{ "gcc_dg_runner", "--report" };
    switch (parseArgs(&missing)) {
        .success => return error.UnexpectedParseSuccess,
        .failure => |parse_err| switch (parse_err) {
            .missing_value => |flag| try std.testing.expectEqualStrings("--report", flag),
            else => return error.UnexpectedParseFailure,
        },
    }
}

test "gcc-dg runner parses the report budget flag" {
    const args = [_][]const u8{ "gcc_dg_runner", "--report-budget", "devtools/gcc-dg-budget.json" };
    const options = switch (parseArgs(&args)) {
        .success => |value| value,
        .failure => return error.UnexpectedParseFailure,
    };
    try std.testing.expectEqualStrings("devtools/gcc-dg-budget.json", options.report_budget_path.?);

    const missing = [_][]const u8{ "gcc_dg_runner", "--report-budget" };
    switch (parseArgs(&missing)) {
        .success => return error.UnexpectedParseSuccess,
        .failure => |parse_err| switch (parse_err) {
            .missing_value => |flag| try std.testing.expectEqualStrings("--report-budget", flag),
            else => return error.UnexpectedParseFailure,
        },
    }
}
