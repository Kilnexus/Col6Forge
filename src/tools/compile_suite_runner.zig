//! Compile-only suite gate for external Fortran sources vendored under tests/.
//!
//! Runner (IO): discovers Fortran sources, compiles each one through the
//! compiler pipeline (LLVM IR only, no linking), and classifies the result
//! against a baseline list of known-failing cases.
//! Comparator (pure logic): a case that fails while absent from the baseline is
//! a regression and fails the gate; a case that passes while present in the
//! baseline is a stale entry and also fails the gate so the baseline shrinks.
const std = @import("std");
const Col6Forge = @import("Col6Forge");
const zig_api = Col6Forge.zig_api;
const cli_args = Col6Forge.process_args;

const LogState = @import("log_state.zig").LogState;

const allocArgs = cli_args.allocArgs;
const freeArgs = cli_args.freeArgs;

const Options = struct {
    tests_dir: []const u8,
    baseline_path: ?[]const u8,
    report_path: ?[]const u8,
    filter: ?[]const u8,
    show_help: bool,
};

const ParseArgError = union(enum) {
    missing_value: []const u8,
    unknown_flag: []const u8,
};

const ParseArgsOutcome = union(enum) {
    success: Options,
    failure: ParseArgError,
};

fn parseArgs(args: []const []const u8) ParseArgsOutcome {
    var tests_dir: []const u8 = "";
    var baseline_path: ?[]const u8 = null;
    var report_path: ?[]const u8 = null;
    var filter: ?[]const u8 = null;
    var show_help = false;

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
        if (std.mem.eql(u8, arg, "--baseline")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            baseline_path = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--report")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            report_path = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--filter")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            filter = args[i];
            continue;
        }
        return .{ .failure = .{ .unknown_flag = arg } };
    }
    if (!show_help and tests_dir.len == 0) return .{ .failure = .{ .missing_value = "--tests-dir" } };
    return .{ .success = .{
        .tests_dir = tests_dir,
        .baseline_path = baseline_path,
        .report_path = report_path,
        .filter = filter,
        .show_help = show_help,
    } };
}

fn printUsage(file: zig_api.File) !void {
    try file.writeAll(
        \\Usage: compile_suite_runner --tests-dir <dir> [options]
        \\
        \\Compiles every Fortran source under <dir> to LLVM IR and gates the result
        \\against a baseline of known failures.
        \\
        \\Options:
        \\  --tests-dir <dir>   Directory tree with Fortran sources (required)
        \\  --baseline <file>   Newline-separated relative paths allowed to fail
        \\  --report <file>     Write a per-case report
        \\  --filter <text>     Only run cases whose path contains <text>
        \\  -h, --help          Show this help
        \\
    );
}

fn printParseArgError(file: zig_api.File, err: ParseArgError) !void {
    switch (err) {
        .missing_value => |flag| {
            try file.writeAll("error: missing value for ");
            try file.writeAll(flag);
            try file.writeAll("\n");
        },
        .unknown_flag => |flag| {
            try file.writeAll("error: unknown flag: ");
            try file.writeAll(flag);
            try file.writeAll("\n");
        },
    }
}

const Case = struct {
    rel_path: []const u8,
    abs_path: []const u8,
};

const Outcome = enum {
    pass,
    expected_fail,
    regression,
    stale_baseline,
};

const CaseResult = struct {
    case: Case,
    outcome: Outcome,
    detail: []const u8,
};

fn isFortranSource(path: []const u8) bool {
    const ext = std.fs.path.extension(path);
    inline for (.{ ".f", ".for", ".f90", ".f95", ".f03", ".f08", ".F", ".FOR", ".F90", ".F95", ".F03", ".F08" }) |candidate| {
        if (std.mem.eql(u8, ext, candidate)) return true;
    }
    return false;
}

fn collectCases(
    allocator: std.mem.Allocator,
    tests_dir: []const u8,
    filter: ?[]const u8,
) ![]Case {
    var list = std.array_list.Managed(Case).init(allocator);
    errdefer list.deinit();

    var dir = try zig_api.cwd().openDir(tests_dir, .{ .iterate = true });
    defer dir.close();

    var walker = try dir.walk(allocator);
    defer walker.deinit();

    while (try walker.next(zig_api.defaultIo())) |entry| {
        if (entry.kind != .file) continue;
        if (!isFortranSource(entry.path)) continue;
        if (filter) |needle| {
            if (std.mem.indexOf(u8, entry.path, needle) == null) continue;
        }
        const rel = try allocator.dupe(u8, entry.path);
        errdefer allocator.free(rel);
        const abs = try std.fs.path.join(allocator, &.{ tests_dir, entry.path });
        try list.append(.{ .rel_path = rel, .abs_path = abs });
    }

    std.sort.heap(Case, list.items, {}, struct {
        fn lessThan(_: void, a: Case, b: Case) bool {
            return std.mem.lessThan(u8, a.rel_path, b.rel_path);
        }
    }.lessThan);
    return list.toOwnedSlice();
}

fn loadBaseline(
    allocator: std.mem.Allocator,
    baseline_path: ?[]const u8,
) !std.StringHashMap(void) {
    var set = std.StringHashMap(void).init(allocator);
    const path = baseline_path orelse return set;
    const contents = zig_api.cwd().readFileAlloc(allocator, path, 4 * 1024 * 1024) catch return set;
    defer allocator.free(contents);

    var it = std.mem.splitScalar(u8, contents, '\n');
    while (it.next()) |raw_line| {
        var line = std.mem.trim(u8, raw_line, " \t\r");
        if (line.len == 0) continue;
        if (line[0] == '#') continue;
        // Normalise Windows separators so a baseline stays portable.
        const normalised = try allocator.dupe(u8, line);
        for (normalised) |*ch| {
            if (ch.* == '\\') ch.* = '/';
        }
        try set.put(normalised, {});
        line = normalised;
    }
    return set;
}

fn classify(pass: bool, baselined: bool) Outcome {
    if (pass) return if (baselined) .stale_baseline else .pass;
    return if (baselined) .expected_fail else .regression;
}

fn compileCase(
    allocator: std.mem.Allocator,
    case: Case,
) !bool {
    var diag_bag = Col6Forge.diag.Bag.init(allocator);
    defer diag_bag.deinit();

    const result = Col6Forge.runPipelineWithOptionsAndDiagnostics(
        allocator,
        case.abs_path,
        .llvm,
        .{
            .coarse_source_map = false,
            .capture_profile = false,
            .allow_common_mismatch = true,
        },
        &diag_bag,
    ) catch return false;
    defer allocator.free(result.output);
    return true;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();

    const args = try allocArgs(allocator, init.minimal.args);
    defer freeArgs(allocator, args);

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

    var log_state: LogState = .{};
    const cases = try collectCases(arena_allocator, options.tests_dir, options.filter);
    if (cases.len == 0) {
        log_state.stderr("no Fortran sources under {s}\n", .{options.tests_dir});
        return error.NoTestCases;
    }
    var baseline = try loadBaseline(arena_allocator, options.baseline_path);
    defer baseline.deinit();

    var results = std.array_list.Managed(CaseResult).init(arena_allocator);
    var pass_count: usize = 0;
    var expected_fail_count: usize = 0;

    for (cases) |case| {
        const passed = try compileCase(allocator, case);
        const baselined = baseline.contains(case.rel_path);
        const outcome = classify(passed, baselined);
        switch (outcome) {
            .pass => pass_count += 1,
            .expected_fail => expected_fail_count += 1,
            .regression => log_state.stderr("compile regression: {s}\n", .{case.rel_path}),
            .stale_baseline => log_state.stderr("baseline entry now passes: {s}\n", .{case.rel_path}),
        }
        try results.append(.{
            .case = case,
            .outcome = outcome,
            .detail = if (passed) "pass" else "fail",
        });
    }

    if (options.report_path) |report_path| {
        var out = std.array_list.Managed(u8).init(arena_allocator);
        try out.print(
            "{{\"suite\":\"{s}\",\"cases\":{d},\"pass\":{d},\"expected_fail\":{d}}}\n",
            .{ options.tests_dir, cases.len, pass_count, expected_fail_count },
        );
        for (results.items) |result| {
            try out.print("{s}\t{s}\n", .{
                switch (result.outcome) {
                    .pass => "ok",
                    .expected_fail => "expected-fail",
                    .regression => "REGRESSION",
                    .stale_baseline => "STALE",
                },
                result.case.rel_path,
            });
        }
        var file = try zig_api.cwd().createFile(report_path, .{ .truncate = true });
        defer file.close();
        try file.writeAll(out.items);
    }

    var failures: usize = 0;
    for (results.items) |result| {
        switch (result.outcome) {
            .pass, .expected_fail => {},
            else => failures += 1,
        }
    }

    log_state.stdout(
        "compile suite {s}: {d} cases, {d} pass, {d} expected-fail, {d} failures\n",
        .{ options.tests_dir, cases.len, pass_count, expected_fail_count, failures },
    );
    if (failures != 0) return error.CompileSuiteFailed;
}
