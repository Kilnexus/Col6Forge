//! Golden file test runner for Col6Forge.
//!
//! Runner (IO): discovers test inputs, executes the compiler pipeline, and
//! reads/writes golden files.
//! Comparator (pure logic): compares expected vs. actual outputs and reports
//! a compact diff.
const std = @import("std");
const Col6Forge = @import("Col6Forge");
const zig_api = Col6Forge.zig_api;
const cli_args = Col6Forge.process_args;
const LogState = @import("log_state.zig").LogState;
const logged_pipeline_error = @import("logged_pipeline_error.zig");
const allocArgs = cli_args.allocArgs;
const freeArgs = cli_args.freeArgs;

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
    const cases = collectTestCases(arena_allocator, options.tests_dir, options.filter, options.dialect) catch |err| {
        if (err == error.NoTestCases) {
            log_state.stderr("no .f test cases selected\n", .{});
        }
        return err;
    };
    var progress = try Progress.init(cases.len);
    defer progress.deinit();

    for (cases) |case| {
        logProgress(&log_state, &progress, case.input_path);
        const result = processCase(allocator, case, options, &log_state) catch {
            _ = progress.completed.fetchAdd(1, .seq_cst);
            progress.started.store(progress.completed.load(.seq_cst), .seq_cst);
            return error.GoldenTestsFailed;
        };
        if (!result.ok) {
            _ = progress.completed.fetchAdd(1, .seq_cst);
            progress.started.store(progress.completed.load(.seq_cst), .seq_cst);
            return error.GoldenTestsFailed;
        }
        _ = progress.completed.fetchAdd(1, .seq_cst);
    }

    if (options.update) {
        log_state.stdout("updated golden files\n", .{});
        return;
    }
    log_state.stdout("golden tests passed\n", .{});
}

const Options = struct {
    tests_dir: []const u8,
    filter: ?[]const u8,
    update: bool,
    emit: Col6Forge.EmitKind,
    dialect: Col6Forge.Dialect,
    show_help: bool,
    timeout_ms: u64,
};

const ParseArgError = union(enum) {
    missing_value: []const u8,
    unknown_flag: []const u8,
    invalid_std: []const u8,
    invalid_timeout: []const u8,
};

const ParseArgsOutcome = union(enum) {
    success: Options,
    failure: ParseArgError,
};

fn parseArgs(args: []const []const u8) ParseArgsOutcome {
    var tests_dir: []const u8 = "tests/NIST_F78_test_suite";
    var filter: ?[]const u8 = null;
    var update = false;
    var emit: Col6Forge.EmitKind = .llvm;
    var dialect: Col6Forge.Dialect = .default;
    var show_help = false;
    var timeout_ms: u64 = 30_000;

    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        const arg = args[i];
        if (std.mem.eql(u8, arg, "-h") or std.mem.eql(u8, arg, "--help")) {
            show_help = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--update")) {
            update = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-emit-llvm")) {
            emit = .llvm;
            continue;
        }
        if (std.mem.eql(u8, arg, "--filter")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            filter = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--tests-dir")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            tests_dir = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "--std")) {
            if (i + 1 >= args.len) return .{ .failure = .{ .missing_value = arg } };
            i += 1;
            dialect = parseDialect(args[i]) catch {
                return .{ .failure = .{ .invalid_std = args[i] } };
            };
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
        return .{ .failure = .{ .unknown_flag = arg } };
    }

    return .{ .success = .{
        .tests_dir = tests_dir,
        .filter = filter,
        .update = update,
        .emit = emit,
        .dialect = dialect,
        .show_help = show_help,
        .timeout_ms = timeout_ms,
    } };
}

fn printParseArgError(file: zig_api.File, parse_err: ParseArgError) !void {
    var buffer: [512]u8 = undefined;
    var writer = file.writer(&buffer);
    switch (parse_err) {
        .missing_value => |flag| try writer.interface.print("error: missing value for flag {s}\n", .{flag}),
        .unknown_flag => |flag| try writer.interface.print("error: unknown flag: {s}\n", .{flag}),
        .invalid_std => |value| try writer.interface.print("error: invalid Fortran standard: {s} (expected default, f95, f77, or legacy)\n", .{value}),
        .invalid_timeout => |value| try writer.interface.print("error: invalid timeout value: {s}\n", .{value}),
    }
    try writer.interface.flush();
}

fn printUsage(file: zig_api.File) !void {
    try file.writeAll(
        \\Usage: golden_runner [--tests-dir <dir>] [--filter <text>] [--std <default|f77>] [--update] [--timeout <ms>] [-emit-llvm]
        \\Options:
        \\  --tests-dir <dir>  Root directory to scan for .f files (default: tests/NIST_F78_test_suite)
        \\  --filter <text>    Only run tests whose relative path contains this text
        \\  --std <mode>       Fortran dialect gate for pipeline runs (default: default)
        \\  --update           Overwrite golden .ll files with current output
        \\  --timeout <ms>     Per-test timeout in milliseconds (default: 30000)
        \\  -emit-llvm         Emit LLVM IR (default)
        \\  -h, --help         Show this help
        \\
    );
}

const TestCase = struct {
    input_path: []const u8,
    golden_path: []const u8,
};

fn collectTestCases(
    allocator: std.mem.Allocator,
    tests_dir: []const u8,
    filter: ?[]const u8,
    dialect: Col6Forge.Dialect,
) ![]TestCase {
    var list: std.ArrayList(TestCase) = .empty;
    var dir = try zig_api.cwd().openDir(tests_dir, .{ .iterate = true });
    defer dir.close();

    var walker = try dir.walk(allocator);
    defer walker.deinit();

    while (try walker.next(zig_api.defaultIo())) |entry| {
        if (entry.kind != .file) continue;
        if (!std.mem.endsWith(u8, entry.path, ".f")) continue;
        if (filter) |needle| {
            if (!std.mem.containsAtLeast(u8, entry.path, 1, needle)) continue;
        }
        if (shouldSkipDefaultLegacyGoldenCase(entry.path, dialect)) continue;

        const input_path = try std.fs.path.join(allocator, &.{ tests_dir, entry.path });
        const golden_path = try replaceExtension(allocator, input_path, "ll");
        try list.append(allocator, .{ .input_path = input_path, .golden_path = golden_path });
    }

    if (list.items.len == 0) {
        list.deinit(allocator);
        return error.NoTestCases;
    }
    std.sort.heap(TestCase, list.items, {}, testCaseLessThan);
    return list.toOwnedSlice(allocator);
}

fn shouldSkipDefaultLegacyGoldenCase(rel_path: []const u8, dialect: Col6Forge.Dialect) bool {
    if (dialect != .default) return false;
    const base = std.fs.path.basename(rel_path);
    return std.ascii.eqlIgnoreCase(base, "FM719.f") or
        std.ascii.eqlIgnoreCase(base, "FM719.FOR") or
        std.ascii.eqlIgnoreCase(rel_path, "fcvs21_f95/FM719.f") or
        std.ascii.eqlIgnoreCase(rel_path, "fcvs21_f95\\FM719.f");
}

fn testCaseLessThan(_: void, a: TestCase, b: TestCase) bool {
    return std.mem.order(u8, a.input_path, b.input_path) == .lt;
}

fn replaceExtension(allocator: std.mem.Allocator, path: []const u8, new_ext: []const u8) ![]const u8 {
    const dir = std.fs.path.dirname(path) orelse "";
    const base = std.fs.path.basename(path);
    const dot_index = std.mem.lastIndexOfScalar(u8, base, '.') orelse base.len;
    const stem = base[0..dot_index];

    if (dir.len == 0 or std.mem.eql(u8, dir, ".")) {
        return std.fmt.allocPrint(allocator, "{s}.{s}", .{ stem, new_ext });
    }
    return std.fmt.allocPrint(allocator, "{s}{c}{s}.{s}", .{ dir, std.fs.path.sep, stem, new_ext });
}

fn writeFile(path: []const u8, contents: []const u8) !void {
    var file = try zig_api.cwd().createFile(path, .{ .truncate = true });
    defer file.close();
    try file.writeAll(contents);
}

fn reportPipelineError(log_state: *LogState, diag_bag: *const Col6Forge.diag.Bag, input_path: []const u8, err: anyerror) !void {
    return logged_pipeline_error.report(log_state, diag_bag, input_path, err);
}

const Comparator = struct {
    pub const CompareResult = struct {
        ok: bool,
        diff: ?[]const u8,
    };

    const GeneratedName = struct {
        prefix: []const u8,
        text: []const u8,
        end: usize,
    };

    const AlphaNames = struct {
        expected_to_actual: std.StringHashMap([]const u8),
        actual_to_expected: std.StringHashMap([]const u8),

        fn init(allocator: std.mem.Allocator) AlphaNames {
            return .{
                .expected_to_actual = std.StringHashMap([]const u8).init(allocator),
                .actual_to_expected = std.StringHashMap([]const u8).init(allocator),
            };
        }

        fn deinit(self: *AlphaNames) void {
            self.expected_to_actual.deinit();
            self.actual_to_expected.deinit();
        }

        fn clear(self: *AlphaNames) void {
            self.expected_to_actual.clearRetainingCapacity();
            self.actual_to_expected.clearRetainingCapacity();
        }

        fn containsEither(self: *const AlphaNames, expected: []const u8, actual: []const u8) bool {
            return self.expected_to_actual.contains(expected) or self.actual_to_expected.contains(actual);
        }

        fn match(self: *AlphaNames, expected: []const u8, actual: []const u8) !bool {
            if (self.expected_to_actual.get(expected)) |mapped| {
                return std.mem.eql(u8, mapped, actual);
            }
            if (self.actual_to_expected.contains(actual)) return false;
            try self.expected_to_actual.put(expected, actual);
            errdefer _ = self.expected_to_actual.remove(expected);
            try self.actual_to_expected.put(actual, expected);
            return true;
        }
    };

    pub fn compareText(allocator: std.mem.Allocator, expected: []const u8, actual: []const u8) !CompareResult {
        if (std.mem.eql(u8, expected, actual)) {
            return .{ .ok = true, .diff = null };
        }

        var local_names = AlphaNames.init(allocator);
        defer local_names.deinit();
        var module_type_names = AlphaNames.init(allocator);
        defer module_type_names.deinit();
        var string_names = AlphaNames.init(allocator);
        defer string_names.deinit();
        try collectModuleNames(expected, actual, &module_type_names, &string_names);
        var exp_it = std.mem.splitScalar(u8, expected, '\n');
        var act_it = std.mem.splitScalar(u8, actual, '\n');
        var line_no: usize = 1;
        var in_function = false;

        while (true) : (line_no += 1) {
            const exp_opt = exp_it.next();
            const act_opt = act_it.next();

            if (exp_opt == null and act_opt == null) {
                break;
            }
            if (exp_opt == null and act_opt != null) {
                const diff = try std.fmt.allocPrint(
                    allocator,
                    "actual has extra content at line {d}\nactual: {s}\n",
                    .{ line_no, trimCr(act_opt.?) },
                );
                return .{ .ok = false, .diff = diff };
            }
            if (act_opt == null and exp_opt != null) {
                const diff = try std.fmt.allocPrint(
                    allocator,
                    "expected has extra content at line {d}\nexpected: {s}\n",
                    .{ line_no, trimCr(exp_opt.?) },
                );
                return .{ .ok = false, .diff = diff };
            }

            const exp_line = trimCr(exp_opt.?);
            const act_line = trimCr(act_opt.?);
            if (std.mem.startsWith(u8, exp_line, "define ") and std.mem.startsWith(u8, act_line, "define ")) {
                local_names.clear();
                in_function = true;
            }
            if (!try linesAlphaEquivalent(
                &local_names,
                &module_type_names,
                &string_names,
                in_function,
                exp_line,
                act_line,
            )) {
                const diff = try std.fmt.allocPrint(
                    allocator,
                    "line {d} mismatch\nexpected: {s}\nactual:   {s}\n",
                    .{ line_no, exp_line, act_line },
                );
                return .{ .ok = false, .diff = diff };
            }
            if (in_function and std.mem.eql(u8, exp_line, "}") and std.mem.eql(u8, act_line, "}")) {
                in_function = false;
            }
        }

        return .{ .ok = true, .diff = null };
    }

    fn linesAlphaEquivalent(
        local_names: *AlphaNames,
        module_type_names: *AlphaNames,
        string_names: *AlphaNames,
        in_function: bool,
        expected: []const u8,
        actual: []const u8,
    ) !bool {
        var expected_index: usize = 0;
        var actual_index: usize = 0;
        var in_string = false;

        while (expected_index < expected.len and actual_index < actual.len) {
            if (!in_string) {
                const expected_name = generatedNameAt(expected, expected_index);
                const actual_name = generatedNameAt(actual, actual_index);
                if (expected_name != null or actual_name != null) {
                    if (expected_name == null or actual_name == null) return false;
                    if (!std.mem.eql(u8, expected_name.?.prefix, actual_name.?.prefix)) return false;
                    const expected_text = expected_name.?.text;
                    const actual_text = actual_name.?.text;
                    if (expected_name.?.prefix[0] == '@') {
                        if (string_names.containsEither(expected_text, actual_text)) {
                            if (!try string_names.match(expected_text, actual_text)) return false;
                        } else if (!std.mem.eql(u8, expected_text, actual_text)) return false;
                    } else if (module_type_names.containsEither(expected_text, actual_text)) {
                        if (!try module_type_names.match(expected_text, actual_text)) return false;
                    } else if (in_function) {
                        if (!try local_names.match(expected_text, actual_text)) return false;
                    } else if (!std.mem.eql(u8, expected_text, actual_text)) return false;
                    expected_index = expected_name.?.end;
                    actual_index = actual_name.?.end;
                    continue;
                }
            }

            if (expected[expected_index] != actual[actual_index]) return false;
            if (expected[expected_index] == '"') in_string = !in_string;
            expected_index += 1;
            actual_index += 1;
        }

        return expected_index == expected.len and actual_index == actual.len;
    }

    fn collectModuleNames(
        expected: []const u8,
        actual: []const u8,
        module_type_names: *AlphaNames,
        string_names: *AlphaNames,
    ) !void {
        var exp_it = std.mem.splitScalar(u8, expected, '\n');
        var act_it = std.mem.splitScalar(u8, actual, '\n');
        while (true) {
            const exp_opt = exp_it.next();
            const act_opt = act_it.next();
            if (exp_opt == null or act_opt == null) return;
            const exp_line = trimCr(exp_opt.?);
            const act_line = trimCr(act_opt.?);

            if (moduleTypeDefinitionName(exp_line)) |expected_name| {
                const actual_name = moduleTypeDefinitionName(act_line) orelse continue;
                if (std.mem.eql(u8, expected_name.prefix, actual_name.prefix)) {
                    _ = try module_type_names.match(expected_name.text, actual_name.text);
                }
            }
            if (privateStringDefinitionName(exp_line)) |expected_name| {
                const actual_name = privateStringDefinitionName(act_line) orelse continue;
                _ = try string_names.match(expected_name.text, actual_name.text);
            }
        }
    }

    fn moduleTypeDefinitionName(line: []const u8) ?GeneratedName {
        if (line.len == 0 or line[0] != '%') return null;
        const name = generatedNameAt(line, 0) orelse return null;
        if (!std.mem.startsWith(u8, line[name.end..], " = type ")) return null;
        return name;
    }

    fn privateStringDefinitionName(line: []const u8) ?GeneratedName {
        if (line.len == 0 or line[0] != '@') return null;
        const name = generatedNameAt(line, 0) orelse return null;
        if (!std.mem.eql(u8, name.prefix, "@str")) return null;
        const suffix = line[name.end..];
        if (!std.mem.startsWith(u8, suffix, " = private ")) return null;
        if (std.mem.indexOf(u8, suffix, " constant ") == null) return null;
        if (std.mem.indexOf(u8, suffix, " c\"") == null) return null;
        return name;
    }

    fn generatedNameAt(line: []const u8, start: usize) ?GeneratedName {
        if (std.mem.startsWith(u8, line[start..], "@str")) {
            var end = start + "@str".len;
            while (end < line.len and std.ascii.isDigit(line[end])) : (end += 1) {}
            if (end == start + "@str".len) return null;
            if (end < line.len and isLlvmNameChar(line[end])) return null;
            return .{ .prefix = "@str", .text = line[start..end], .end = end };
        }

        if (line[start] != '%') return bareGeneratedLabelAt(line, start);
        var end = start + 1;
        while (end < line.len and isLlvmNameChar(line[end])) : (end += 1) {}
        var digits_start = end;
        while (digits_start > start + 1 and std.ascii.isDigit(line[digits_start - 1])) : (digits_start -= 1) {}
        if (digits_start == end or digits_start == start + 1) return null;
        const prefix = line[start + 1 .. digits_start];
        if (std.mem.eql(u8, prefix, "L")) return null;
        return .{ .prefix = prefix, .text = line[start + 1 .. end], .end = end };
    }

    fn bareGeneratedLabelAt(line: []const u8, start: usize) ?GeneratedName {
        if (start > 0 and !std.ascii.isWhitespace(line[start - 1])) return null;
        if (!std.ascii.isAlphabetic(line[start]) and line[start] != '_') return null;
        var end = start + 1;
        while (end < line.len and isLlvmNameChar(line[end])) : (end += 1) {}
        if (end >= line.len or line[end] != ':') return null;
        var digits_start = end;
        while (digits_start > start and std.ascii.isDigit(line[digits_start - 1])) : (digits_start -= 1) {}
        if (digits_start == end or digits_start == start) return null;
        const prefix = line[start..digits_start];
        if (std.mem.eql(u8, prefix, "L")) return null;
        return .{ .prefix = prefix, .text = line[start..end], .end = end };
    }

    fn isLlvmNameChar(ch: u8) bool {
        return std.ascii.isAlphanumeric(ch) or ch == '_' or ch == '.' or ch == '$' or ch == '-';
    }
};

test "golden comparator accepts generated LLVM name renumbering" {
    const expected =
        \\define void @run() {
        \\entry:
        \\  %t0 = load i32, ptr %t1
        \\  br label %bb0
        \\bb0:
        \\  call void @use(i32 %t0, ptr @str0)
        \\}
        \\@str0 = private unnamed_addr constant [2 x i8] c"x\\00"
    ;
    const actual =
        \\define void @run() {
        \\entry:
        \\  %t41 = load i32, ptr %t7
        \\  br label %bb12
        \\bb12:
        \\  call void @use(i32 %t41, ptr @str9)
        \\}
        \\@str9 = private unnamed_addr constant [2 x i8] c"x\\00"
    ;

    const result = try Comparator.compareText(std.testing.allocator, expected, actual);
    defer if (result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(result.ok);
}

test "golden comparator rejects inconsistent generated LLVM references" {
    const expected =
        \\  %t0 = load i32, ptr %t1
        \\  call void @use(i32 %t0)
    ;
    const actual =
        \\  %t4 = load i32, ptr %t7
        \\  call void @use(i32 %t7)
    ;

    const result = try Comparator.compareText(std.testing.allocator, expected, actual);
    defer if (result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(!result.ok);
}

test "golden comparator scopes generated LLVM names per function" {
    const expected =
        \\define void @first() {
        \\  %t0 = load i32, ptr %t1
        \\}
        \\define void @second() {
        \\  %t0 = load i32, ptr %t1
        \\}
    ;
    const actual =
        \\define void @first() {
        \\  %t10 = load i32, ptr %t11
        \\}
        \\define void @second() {
        \\  %t20 = load i32, ptr %t21
        \\}
    ;

    const result = try Comparator.compareText(std.testing.allocator, expected, actual);
    defer if (result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(result.ok);
}

test "golden comparator keeps numbered module types module scoped" {
    const expected =
        \\%ty0 = type { i32 }
        \\define void @run(ptr %t0) {
        \\  %t1 = load %ty0, ptr %t0
        \\}
    ;
    const equivalent =
        \\%ty8 = type { i32 }
        \\define void @run(ptr %t4) {
        \\  %t5 = load %ty8, ptr %t4
        \\}
    ;
    const wrong_reference =
        \\%ty8 = type { i32 }
        \\define void @run(ptr %t4) {
        \\  %t5 = load %ty9, ptr %t4
        \\}
    ;

    const equivalent_result = try Comparator.compareText(std.testing.allocator, expected, equivalent);
    defer if (equivalent_result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(equivalent_result.ok);

    const wrong_result = try Comparator.compareText(std.testing.allocator, expected, wrong_reference);
    defer if (wrong_result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(!wrong_result.ok);
}

test "golden comparator does not rename unregistered str symbols" {
    const expected = "declare void @str0()";
    const actual = "declare void @str9()";

    const result = try Comparator.compareText(std.testing.allocator, expected, actual);
    defer if (result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(!result.ok);
}

test "golden comparator does not rename identifiers inside strings" {
    const expected = "@s = private constant [4 x i8] c\"%t0\\00\"";
    const actual = "@s = private constant [4 x i8] c\"%t9\\00\"";

    const result = try Comparator.compareText(std.testing.allocator, expected, actual);
    defer if (result.diff) |diff| std.testing.allocator.free(diff);
    try std.testing.expect(!result.ok);
}

fn trimCr(line: []const u8) []const u8 {
    return std.mem.trimEnd(u8, line, "\r");
}

const Stopwatch = struct {
    start_ns: i128,

    fn start() Stopwatch {
        return .{ .start_ns = zig_api.nowNs() };
    }

    fn read(self: *const Stopwatch) u64 {
        const elapsed = zig_api.nowNs() - self.start_ns;
        return @intCast(if (elapsed > 0) elapsed else 0);
    }
};

fn isTimedOut(timeout_ms: u64, timer: *const Stopwatch) bool {
    if (timeout_ms == 0) return false;
    const elapsed_ms = timer.read() / std.time.ns_per_ms;
    return elapsed_ms >= timeout_ms;
}

const CaseResult = struct {
    ok: bool,
    updated: bool,
};

fn processCase(
    allocator: std.mem.Allocator,
    case: TestCase,
    options: Options,
    log_state: *LogState,
) !CaseResult {
    var timer = Stopwatch.start();
    var diag_bag = Col6Forge.diag.Bag.init(allocator);
    defer diag_bag.deinit();
    const result = Col6Forge.runPipelineWithOptionsAndDiagnostics(allocator, case.input_path, options.emit, .{
        .dialect = options.dialect,
        .target = "x86_64-linux-gnu",
    }, &diag_bag) catch |err| {
        try reportPipelineError(log_state, &diag_bag, case.input_path, err);
        return .{ .ok = false, .updated = false };
    };
    defer allocator.free(result.output);

    if (isTimedOut(options.timeout_ms, &timer)) {
        log_state.stderr("timeout: {s}\n", .{case.input_path});
        return .{ .ok = false, .updated = false };
    }

    if (options.update) {
        if (zig_api.cwd().readFileAlloc(allocator, case.golden_path, 64 * 1024 * 1024)) |expected| {
            defer allocator.free(expected);
            const comparison = try Comparator.compareText(allocator, expected, result.output);
            defer if (comparison.diff) |diff| allocator.free(diff);
            if (comparison.ok) return .{ .ok = true, .updated = false };
        } else |_| {}
        try writeFile(case.golden_path, result.output);
        return .{ .ok = true, .updated = true };
    }

    const expected = zig_api.cwd().readFileAlloc(allocator, case.golden_path, 64 * 1024 * 1024) catch |err| {
        if (err == error.FileNotFound) {
            log_state.stderr("missing golden file: {s}\n", .{case.golden_path});
        } else {
            log_state.stderr("failed to read golden file {s}: {s}\n", .{ case.golden_path, @errorName(err) });
        }
        return .{ .ok = false, .updated = false };
    };
    defer allocator.free(expected);

    if (isTimedOut(options.timeout_ms, &timer)) {
        log_state.stderr("timeout: {s}\n", .{case.input_path});
        return .{ .ok = false, .updated = false };
    }

    const comparison = try Comparator.compareText(allocator, expected, result.output);
    if (!comparison.ok) {
        log_state.stderr("mismatch: {s}\n{s}\n", .{ case.input_path, comparison.diff.? });
        allocator.free(comparison.diff.?);
        return .{ .ok = false, .updated = false };
    }
    if (comparison.diff) |diff| {
        allocator.free(diff);
    }

    return .{ .ok = true, .updated = false };
}

const Progress = struct {
    total: usize,
    started: std.atomic.Value(usize),
    completed: std.atomic.Value(usize),
    timer: Stopwatch,

    fn init(total: usize) !Progress {
        return .{
            .total = total,
            .started = std.atomic.Value(usize).init(0),
            .completed = std.atomic.Value(usize).init(0),
            .timer = Stopwatch.start(),
        };
    }

    fn deinit(_: *Progress) void {}
};

fn logProgress(log_state: *LogState, progress: *Progress, path: []const u8) void {
    const started = progress.started.fetchAdd(1, .seq_cst) + 1;
    const completed = progress.completed.load(.seq_cst);
    const elapsed_ms = progress.timer.read() / std.time.ns_per_ms;
    const eta_ms = estimateEtaMs(elapsed_ms, completed, progress.total);

    var elapsed_buf: [32]u8 = undefined;
    var eta_buf: [32]u8 = undefined;
    const elapsed_str = formatDuration(&elapsed_buf, elapsed_ms);
    const eta_str = formatDuration(&eta_buf, eta_ms);
    const name = std.fs.path.basename(path);

    log_state.stdout("[{d}/{d}] Running {s} | elapsed {s} | eta {s}\n", .{
        started,
        progress.total,
        name,
        elapsed_str,
        eta_str,
    });
}

fn estimateEtaMs(elapsed_ms: u64, completed: usize, total: usize) u64 {
    if (completed == 0 or total <= completed) return 0;
    const avg_ms = elapsed_ms / completed;
    return avg_ms * (total - completed);
}

fn formatDuration(buf: []u8, total_ms: u64) []const u8 {
    const total_seconds = total_ms / 1000;
    const seconds = total_seconds % 60;
    const minutes = (total_seconds / 60) % 60;
    const hours = total_seconds / 3600;
    return std.fmt.bufPrint(buf, "{d:0>2}:{d:0>2}:{d:0>2}", .{ hours, minutes, seconds }) catch "00:00:00";
}

fn parseDialect(text: []const u8) !Col6Forge.Dialect {
    if (std.ascii.eqlIgnoreCase(text, "default")) return .default;
    if (std.ascii.eqlIgnoreCase(text, "f95")) return .default;
    if (std.ascii.eqlIgnoreCase(text, "f77")) return .f77_legacy;
    if (std.ascii.eqlIgnoreCase(text, "legacy")) return .f77_legacy;
    return error.InvalidDialect;
}

test "golden runner fails when the filter selects no cases" {
    try std.testing.expectError(
        error.NoTestCases,
        collectTestCases(
            std.testing.allocator,
            "tests/NIST_F78_test_suite",
            "no-such-golden-case-zzz",
            .default,
        ),
    );
}

test "golden runner no longer accepts the unimplemented --jobs flag" {
    const args = [_][]const u8{ "golden_runner", "--jobs", "4" };
    switch (parseArgs(&args)) {
        .success => return error.UnexpectedParseSuccess,
        .failure => |parse_err| switch (parse_err) {
            .unknown_flag => |flag| try std.testing.expectEqualStrings("--jobs", flag),
            else => return error.UnexpectedParseFailure,
        },
    }
}
