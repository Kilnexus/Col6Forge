const builtin = @import("builtin");
const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const process_timeout = @import("../process_timeout.zig");
const child_env = @import("../child_env.zig");
const cli = @import("cli.zig");
const Options = cli.Options;
const directives = @import("directives.zig");
const TestCase = directives.TestCase;
const AuxDiagKind = directives.AuxDiagKind;
const classifyCase = directives.classifyCase;
const makeWorkName = directives.makeWorkName;
const matchExpectedPattern = directives.matchExpectedPattern;
const output_pattern = @import("output_pattern.zig");
const patternHasRegexMeta = directives.patternHasRegexMeta;
const stripRegexMeta = directives.stripRegexMeta;
const progress_mod = @import("progress.zig");
const LogState = progress_mod.LogState;
const Progress = progress_mod.Progress;
const logProgress = progress_mod.logProgress;
const report = @import("report.zig");
pub const ProcessResult = struct {
    stdout: []const u8,
    stderr: []const u8,
    term: std.process.Child.Term,
    timed_out: bool,

    pub fn deinit(self: ProcessResult, allocator: std.mem.Allocator) void {
        allocator.free(self.stdout);
        allocator.free(self.stderr);
    }
};

var work_run_counter = std.atomic.Value(u64).init(0);

pub fn runProcessCapture(
    allocator: std.mem.Allocator,
    argv: []const []const u8,
    cwd: ?[]const u8,
    timeout_ms: ?u64,
) !ProcessResult {
    const io = zig_api.defaultIo();
    const resolved_argv = try zig_api.resolveZigArgv(allocator, argv);
    defer resolved_argv.deinit(allocator);
    var env_map = try child_env.build(allocator, resolved_argv.argv, cwd, ".gcc-dg-runner-tmp");
    defer env_map.deinit();

    var child = try std.process.spawn(io, .{
        .argv = resolved_argv.argv,
        .cwd = if (cwd) |path| .{ .path = path } else .inherit,
        .environ_map = &env_map,
        .stdin = .ignore,
        .stdout = .pipe,
        .stderr = .pipe,
        .create_no_window = builtin.os.tag == .windows,
    });
    // A timeout monitor may already have killed and reaped the child; only
    // kill a child that is still running, and never wait() on a reaped one.
    defer if (child.id != null) child.kill(io);

    var done = std.atomic.Value(bool).init(false);
    var timed_out = std.atomic.Value(bool).init(false);
    var monitor: ?std.Thread = null;
    var monitor_joined = false;
    if (timeout_ms) |limit| {
        if (limit > 0) {
            monitor = try std.Thread.spawn(.{}, process_timeout.timeoutMonitor, .{ &child, &done, &timed_out, limit });
        }
    }
    errdefer {
        done.store(true, .seq_cst);
        if (!monitor_joined) {
            if (monitor) |thread| thread.join();
            monitor_joined = true;
        }
    }

    var multi_reader_buffer: std.Io.File.MultiReader.Buffer(2) = undefined;
    var multi_reader: std.Io.File.MultiReader = undefined;
    multi_reader.init(allocator, io, multi_reader_buffer.toStreams(), &.{ child.stdout.?, child.stderr.? });
    defer multi_reader.deinit();

    while (multi_reader.fill(64, .none)) |_| {} else |err| switch (err) {
        error.EndOfStream => {},
        else => return err,
    }
    try multi_reader.checkAnyError();
    done.store(true, .seq_cst);
    if (monitor) |thread| thread.join();
    monitor_joined = true;

    const stdout_slice = try multi_reader.toOwnedSlice(0);
    errdefer allocator.free(stdout_slice);
    const stderr_slice = try multi_reader.toOwnedSlice(1);
    errdefer allocator.free(stderr_slice);

    return .{
        .stdout = stdout_slice,
        .stderr = stderr_slice,
        .term = if (child.id == null) std.process.Child.Term{ .unknown = 0 } else try child.wait(io),
        .timed_out = timed_out.load(.seq_cst),
    };
}

pub fn isZeroExit(term: std.process.Child.Term) bool {
    return switch (term) {
        .exited => |code| code == 0,
        else => false,
    };
}

fn emitPipelineToFile(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    emit: Col6Forge.EmitKind,
    output_path: []const u8,
    bounds_check: bool,
    sign_zero: bool,
    f2003_std: bool,
    f2008_std: bool,
    range_check: bool,
    fbackslash: bool,
    implicit_none: bool,
    default_module_private: bool,
    allow_argument_mismatch: bool,
    allow_invalid_boz: bool,
    pedantic: bool,
    unsigned_enabled: bool,
    cray_pointer: bool,
    realloc_lhs: bool,
    max_array_constructor_elements: usize,
    fixed_form: Col6Forge.frontend.fixed_form.Options,
    diag_bag: *Col6Forge.diag.Bag,
) !void {
    const result = try Col6Forge.runPipelineWithOptionsAndDiagnostics(
        allocator,
        input_path,
        emit,
        .{
            .coarse_source_map = false,
            .capture_profile = false,
            .bounds_check = bounds_check,
            .sign_zero = sign_zero,
            .f2003_std = f2003_std,
            .f2008_std = f2008_std,
            .range_check = range_check,
            .fbackslash = fbackslash,
            .implicit_none = implicit_none,
            .default_module_private = default_module_private,
            .allow_argument_mismatch = allow_argument_mismatch,
            .allow_invalid_boz = allow_invalid_boz,
            .pedantic = pedantic,
            .unsigned_enabled = unsigned_enabled,
            .cray_pointer = cray_pointer,
            .realloc_lhs = realloc_lhs,
            .allow_common_mismatch = true,
            .max_array_constructor_elements = max_array_constructor_elements,
            .fixed_form = fixed_form,
        },
        diag_bag,
    );
    defer allocator.free(result.output);
    var out_file = try zig_api.cwd().createFile(output_path, .{ .truncate = true });
    defer out_file.close();
    try out_file.writeAll(result.output);
}

fn formatPipelineFailureText(
    allocator: std.mem.Allocator,
    log_state: *LogState,
    input_path: []const u8,
    diag_bag: *Col6Forge.diag.Bag,
    err: anyerror,
    log_output: bool,
) ![]const u8 {
    if (diag_bag.has()) {
        var out: std.Io.Writer.Allocating = .init(allocator);
        defer out.deinit();

        while (diag_bag.take()) |d| {
            errdefer diag_bag.release(d);
            try Col6Forge.writeDiagnostic(&out.writer, d);
            diag_bag.release(d);
        }
        try out.writer.flush();
        const text = try allocator.dupe(u8, out.writer.buffered());
        if (log_output) log_state.stderr("{s}", .{text});
        return text;
    }

    const fallback = try std.fmt.allocPrint(allocator, "pipeline error: {s}", .{@errorName(err)});
    if (log_output) {
        var out: std.Io.Writer.Allocating = .init(allocator);
        defer out.deinit();
        try Col6Forge.writePipelineErrorDiagnostic(&out.writer, diag_bag, input_path, err);
        try out.writer.flush();
        log_state.stderr("{s}", .{out.writer.buffered()});
    }
    return fallback;
}

fn formatPipelineFailureMatchText(
    allocator: std.mem.Allocator,
    diag_bag: *Col6Forge.diag.Bag,
) ![]const u8 {
    if (!diag_bag.has()) return try allocator.dupe(u8, "");

    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    for (diag_bag.items.items) |item| {
        try out.appendSlice(allocator, item.message);
        try out.append(allocator, '\n');
        if (item.line_text.len != 0) {
            try out.appendSlice(allocator, item.line_text);
            try out.append(allocator, '\n');
        }
        for (item.notes) |note| {
            try out.appendSlice(allocator, note.text);
            try out.append(allocator, '\n');
        }
        for (item.helps) |help| {
            try out.appendSlice(allocator, help.text);
            try out.append(allocator, '\n');
        }
    }
    return out.toOwnedSlice(allocator);
}

fn matchExpectedErrors(
    allocator: std.mem.Allocator,
    case: TestCase,
    diag_text: []const u8,
    log_state: *LogState,
    outcome: *report.Outcome,
) !bool {
    for (case.expected_error_patterns) |expected| {
        if (expected.pattern.len == 0) continue;
        const ok = try matchExpectedPattern(allocator, expected.pattern, diag_text);
        if (!ok) {
            outcome.mismatch_pattern = try allocator.dupe(u8, expected.pattern);
            outcome.mismatch_line_no = expected.line_no;
            log_state.stderr(
                "dg-error mismatch: {s} (directive line {d})\nexpected pattern: {s}\nactual diagnostic: {s}\n",
                .{ case.rel_path, expected.line_no, expected.pattern, diag_text },
            );
            return false;
        }
    }
    return true;
}

fn matchExpectedWarnings(
    allocator: std.mem.Allocator,
    case: TestCase,
    warning_text: []const u8,
    log_state: *LogState,
) !bool {
    for (case.expected_warning_patterns) |expected| {
        if (expected.pattern.len == 0) continue;
        const ok = try matchExpectedPattern(allocator, expected.pattern, warning_text);
        if (!ok) {
            log_state.stderr(
                "dg-warning mismatch: {s} (directive line {d})\nexpected pattern: {s}\nactual diagnostic: {s}\n",
                .{ case.rel_path, expected.line_no, expected.pattern, warning_text },
            );
            return false;
        }
    }
    return true;
}

fn auxKindLabel(kind: AuxDiagKind) []const u8 {
    return switch (kind) {
        .message => "message",
        .note => "note",
        .bogus => "bogus",
    };
}

fn matchExpectedAux(
    allocator: std.mem.Allocator,
    case: TestCase,
    diag_text: []const u8,
    log_state: *LogState,
) !bool {
    for (case.expected_aux_patterns) |expected| {
        if (expected.pattern.len == 0) continue;
        const found = try matchExpectedPattern(allocator, expected.pattern, diag_text);
        switch (expected.kind) {
            .bogus => {
                if (found) {
                    log_state.stderr(
                        "dg-bogus mismatch: {s} (directive line {d})\nforbidden pattern found: {s}\nactual diagnostic: {s}\n",
                        .{ case.rel_path, expected.line_no, expected.pattern, diag_text },
                    );
                    return false;
                }
            },
            else => {
                if (!found) {
                    log_state.stderr(
                        "dg-{s} mismatch: {s} (directive line {d})\nexpected pattern: {s}\nactual diagnostic: {s}\n",
                        .{ auxKindLabel(expected.kind), case.rel_path, expected.line_no, expected.pattern, diag_text },
                    );
                    return false;
                }
            },
        }
    }
    return true;
}

fn replaceAllLiteralAlloc(allocator: std.mem.Allocator, haystack: []const u8, needle: []const u8, replacement: []const u8) ![]const u8 {
    if (needle.len == 0) return try allocator.dupe(u8, haystack);

    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);

    var cursor: usize = 0;
    while (true) {
        const idx = std.mem.indexOfPos(u8, haystack, cursor, needle) orelse {
            try out.appendSlice(allocator, haystack[cursor..]);
            break;
        };
        try out.appendSlice(allocator, haystack[cursor..idx]);
        try out.appendSlice(allocator, replacement);
        cursor = idx + needle.len;
    }
    return out.toOwnedSlice(allocator);
}

fn pruneOutputText(allocator: std.mem.Allocator, case: TestCase, source_text: []const u8) ![]const u8 {
    var current: []const u8 = try allocator.dupe(u8, source_text);
    errdefer allocator.free(current);
    for (case.prune_output_patterns) |prune| {
        if (prune.pattern.len == 0) continue;
        var literal = prune.pattern;
        var owned_literal: ?[]const u8 = null;
        defer if (owned_literal) |value| allocator.free(value);
        if (patternHasRegexMeta(prune.pattern)) {
            owned_literal = try stripRegexMeta(allocator, prune.pattern);
            literal = owned_literal.?;
        }
        if (literal.len == 0) continue;
        const replaced = try replaceAllLiteralAlloc(allocator, current, literal, "");
        allocator.free(current);
        current = replaced;
    }
    return current;
}

fn matchExpectedOutput(
    allocator: std.mem.Allocator,
    case: TestCase,
    diag_text: []const u8,
    log_state: *LogState,
) !bool {
    const pruned = try pruneOutputText(allocator, case, diag_text);
    defer allocator.free(pruned);
    for (case.expected_output_patterns) |expected| {
        if (expected.pattern.len == 0) continue;
        const ok = try matchExpectedPattern(allocator, expected.pattern, pruned);
        if (!ok) {
            log_state.stderr(
                "dg-output mismatch: {s} (directive line {d})\nexpected pattern: {s}\nactual diagnostic(after prune): {s}\n",
                .{ case.rel_path, expected.line_no, expected.pattern, pruned },
            );
            return false;
        }
    }
    return true;
}

fn joinDiagnosticStreams(allocator: std.mem.Allocator, stderr_text: []const u8, stdout_text: []const u8) ![]const u8 {
    if (stderr_text.len == 0 and stdout_text.len == 0) return try allocator.dupe(u8, "");
    if (stderr_text.len == 0) return try allocator.dupe(u8, stdout_text);
    if (stdout_text.len == 0) return try allocator.dupe(u8, stderr_text);
    return std.fmt.allocPrint(allocator, "{s}\n{s}", .{ stderr_text, stdout_text });
}

fn cleanupWorkDir(path: []const u8) void {
    if (builtin.os.tag == .windows) return;
    zig_api.cwd().deleteTree(path) catch {};
}

pub fn processCase(
    backing_allocator: std.mem.Allocator,
    root_path: []const u8,
    case: TestCase,
    options: Options,
    runtime_object: ?[]const u8,
    heap_guard: ?[]const u8,
    log_state: *LogState,
    recorder: ?*report.Recorder,
) !bool {
    var arena = std.heap.ArenaAllocator.init(backing_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    const check_warnings = options.strict_level == .warning or options.strict_level == .full;
    const check_aux = options.strict_level == .full;
    const check_output = options.strict_level == .full;
    // dg-error expects the source to be rejected; dg-shouldfail expects the
    // program to build and then fail at run time. Folding the two together let
    // a dg-shouldfail case count as passed whenever we rejected it, which hid
    // every such case that never compiled.
    const expect_failure = case.expect_compile_error;

    const abs_input_path = try std.fs.path.join(allocator, &.{ root_path, case.input_path });
    defer allocator.free(abs_input_path);

    const work_run_id = work_run_counter.fetchAdd(1, .seq_cst) + 1;
    const work_run_component = try std.fmt.allocPrint(allocator, "{x}", .{work_run_id});
    defer allocator.free(work_run_component);

    const work_dir_rel = try std.fs.path.join(allocator, &.{ "zig-cache", "gcc-dg", case.work_name, work_run_component });
    defer allocator.free(work_dir_rel);
    try zig_api.cwd().makePath(work_dir_rel);

    const work_dir = try std.fs.path.join(allocator, &.{ root_path, work_dir_rel });
    defer allocator.free(work_dir);

    const ll_path = try std.fs.path.join(allocator, &.{ work_dir, "translated.ll" });
    defer allocator.free(ll_path);
    const obj_path = try std.fs.path.join(allocator, &.{ work_dir, "translated.o" });
    defer allocator.free(obj_path);

    var compile_failed = false;
    var diag_text: []const u8 = "";
    var match_text: []const u8 = "";
    var warning_diag_text: []const u8 = "";
    var pipeline_diag_bag = Col6Forge.diag.Bag.init(allocator);
    defer pipeline_diag_bag.deinit();
    // Opt-in failure ledger. `outcome` borrows arena/bag memory for the
    // duration of this call; the recorder copies what it keeps before the
    // arena dies. It starts as `runner_error` so any uncaught `try` failure is
    // classified as infra unless a terminal stage was set first.
    var outcome: report.Outcome = .{
        .expect_failure = expect_failure,
        .expect_compile_error = case.expect_compile_error,
        .expect_should_fail = case.expect_should_fail,
    };
    defer if (recorder) |ledger| {
        ledger.record(case, outcome) catch |record_err| {
            log_state.stderr("report: failed to record {s}: {s}\n", .{ case.rel_path, @errorName(record_err) });
        };
    };
    errdefer outcome.stage = .runner_error;
    if (case.requirement != .none) {
        outcome.requirement = case.requirement.label();
        outcome.stage = .not_supported;
        return false;
    }
    emitPipelineToFile(allocator, abs_input_path, options.emit, ll_path, case.bounds_check, case.sign_zero, case.f2003_std, case.f2008_std, case.range_check, case.fbackslash, case.implicit_none, case.default_module_private, case.allow_argument_mismatch, case.allow_invalid_boz, case.pedantic, case.unsigned_enabled, case.cray_pointer, case.realloc_lhs, case.max_array_constructor_elements, case.fixed_form, &pipeline_diag_bag) catch |err| {
        compile_failed = true;
        outcome.stage = .pipeline;
        report.captureFirstDiagnostic(&outcome, allocator, &pipeline_diag_bag);
        outcome.diagnostic_count = report.countErrorDiagnostics(&pipeline_diag_bag);
        match_text = try formatPipelineFailureMatchText(allocator, &pipeline_diag_bag);
        diag_text = try formatPipelineFailureText(allocator, log_state, abs_input_path, &pipeline_diag_bag, err, !expect_failure);
        outcome.diagnostic_excerpt = try report.excerpt(allocator, diag_text, report.diagnostic_excerpt_max);
    };

    if (!compile_failed) {
        const compile = runProcessCapture(
            allocator,
            &.{ "zig", "cc", "-O0", "-c", "-o", obj_path, ll_path },
            null,
            options.timeout_ms,
        ) catch |err| {
            outcome.stage = .zigcc;
            outcome.diagnostic_excerpt = try report.excerpt(allocator, @errorName(err), report.diagnostic_excerpt_max);
            log_state.stderr("zig cc failed: {s} ({s})\n", .{ case.rel_path, @errorName(err) });
            return false;
        };
        defer compile.deinit(allocator);

        if (compile.timed_out) {
            outcome.stage = .timeout;
            log_state.stderr("timeout: {s}\n", .{case.rel_path});
            return false;
        }
        if (!isZeroExit(compile.term)) {
            compile_failed = true;
            outcome.stage = .zigcc;
            const err_text = if (compile.stderr.len > 0) compile.stderr else compile.stdout;
            const short = if (err_text.len > 16 * 1024) err_text[0 .. 16 * 1024] else err_text;
            diag_text = try allocator.dupe(u8, short);
            outcome.diagnostic_excerpt = try report.excerpt(allocator, short, report.diagnostic_excerpt_max);
            if (!expect_failure) {
                log_state.stderr("compile failed: {s}\n{s}\n", .{ case.rel_path, short });
            }
        } else if (!expect_failure and
            ((check_warnings and case.expected_warning_patterns.len > 0) or
                (check_aux and case.expected_aux_patterns.len > 0) or
                (check_output and (case.expected_output_patterns.len > 0 or case.prune_output_patterns.len > 0))))
        {
            warning_diag_text = try joinDiagnosticStreams(allocator, compile.stderr, compile.stdout);
        }
    }

    if (expect_failure) {
        defer if (diag_text.len > 0) allocator.free(diag_text);
        defer if (match_text.len > 0) allocator.free(match_text);
        if (!compile_failed) {
            outcome.stage = .missed_reject;
            log_state.stderr("expected compile failure but succeeded: {s}\n", .{case.rel_path});
            return false;
        }
        if (case.expect_compile_error) {
            const candidate = if (match_text.len != 0) match_text else diag_text;
            const matched = try matchExpectedErrors(allocator, case, candidate, log_state, &outcome);
            if (!matched) {
                outcome.stage = .dg_error_mismatch;
                return false;
            }
        }
        if (check_warnings and case.expected_warning_patterns.len > 0) {
            const candidate = if (match_text.len != 0) match_text else diag_text;
            const warnings_ok = try matchExpectedWarnings(allocator, case, candidate, log_state);
            if (!warnings_ok) {
                outcome.stage = .dg_warning_mismatch;
                return false;
            }
        } else if (case.expected_warning_patterns.len > 0 and options.verbose) {
            log_state.stdout("strict-level off: skipping dg-warning check for {s}\n", .{case.rel_path});
        }
        if (check_aux and case.expected_aux_patterns.len > 0) {
            const candidate = if (match_text.len != 0) match_text else diag_text;
            const aux_ok = try matchExpectedAux(allocator, case, candidate, log_state);
            if (!aux_ok) {
                outcome.stage = .dg_aux_mismatch;
                return false;
            }
        } else if (case.expected_aux_patterns.len > 0 and options.verbose) {
            log_state.stdout("strict-level not full: skipping dg-message/note/bogus checks for {s}\n", .{case.rel_path});
        }
        if (check_output and case.expected_output_patterns.len > 0) {
            const candidate = if (match_text.len != 0) match_text else diag_text;
            const out_ok = try matchExpectedOutput(allocator, case, candidate, log_state);
            if (!out_ok) {
                outcome.stage = .dg_output_mismatch;
                return false;
            }
        } else if ((case.expected_output_patterns.len > 0 or case.prune_output_patterns.len > 0) and options.verbose) {
            log_state.stdout("strict-level not full: skipping dg-output/prune-output checks for {s}\n", .{case.rel_path});
        }
    } else {
        if (diag_text.len > 0) allocator.free(diag_text);
        if (match_text.len > 0) allocator.free(match_text);
        if (compile_failed) return false;
        defer if (warning_diag_text.len > 0) allocator.free(warning_diag_text);
        if (case.expected_warning_patterns.len > 0) {
            if (check_warnings) {
                const warnings_ok = try matchExpectedWarnings(allocator, case, warning_diag_text, log_state);
                if (!warnings_ok) {
                    outcome.stage = .dg_warning_mismatch;
                    return false;
                }
            } else if (options.verbose) {
                log_state.stdout("strict-level off: skipping dg-warning check for {s}\n", .{case.rel_path});
            }
        }
        if (case.expected_aux_patterns.len > 0) {
            if (check_aux) {
                const aux_ok = try matchExpectedAux(allocator, case, warning_diag_text, log_state);
                if (!aux_ok) {
                    outcome.stage = .dg_aux_mismatch;
                    return false;
                }
            } else if (options.verbose) {
                log_state.stdout("strict-level not full: skipping dg-message/note/bogus checks for {s}\n", .{case.rel_path});
            }
        }
        if (case.expected_output_patterns.len > 0) {
            if (check_output) {
                const out_ok = try matchExpectedOutput(allocator, case, warning_diag_text, log_state);
                if (!out_ok) {
                    outcome.stage = .dg_output_mismatch;
                    return false;
                }
            } else if (options.verbose) {
                log_state.stdout("strict-level not full: skipping dg-output/prune-output checks for {s}\n", .{case.rel_path});
            }
        } else if (case.prune_output_patterns.len > 0 and options.verbose and !check_output) {
            log_state.stdout("strict-level not full: skipping dg-output/prune-output checks for {s}\n", .{case.rel_path});
        }
    }

    // `dg-do link` requires the link step only; `dg-do run` additionally
    // executes the program. Running a link-only case turns a link check into
    // an execution check that gcc never asked for.
    if (case.wants_link and !expect_failure and !compile_failed) {
        // The runner executes with the work directory as cwd, so both the
        // program path and the cwd must be absolute: repo-relative paths would
        // be re-resolved against the work directory and fail with FileNotFound.
        const abs_work_dir = try zig_api.cwd().realPathFileAlloc(work_dir, allocator);
        defer allocator.free(abs_work_dir);
        const exe_path = try std.fs.path.join(allocator, &.{ abs_work_dir, "translated.exe" });
        // A program that touches runtime services (I/O, character comparison,
        // runtime diagnostics) only links when the runtime object joins the
        // link line; without it every such case fails with `undefined symbol`.
        var link_args: std.ArrayList([]const u8) = .empty;
        defer link_args.deinit(allocator);
        try appendLinkArgs(allocator, &link_args, exe_path, obj_path, runtime_object, heap_guard);
        const link = runProcessCapture(
            allocator,
            link_args.items,
            null,
            options.timeout_ms,
        ) catch |err| {
            outcome.stage = .runner_error;
            outcome.diagnostic_excerpt = try report.excerpt(allocator, @errorName(err), report.diagnostic_excerpt_max);
            return false;
        };
        defer link.deinit(allocator);
        if (link.timed_out or !isZeroExit(link.term)) {
            outcome.stage = .zigcc_link;
            const link_err = if (link.stderr.len > 0) link.stderr else link.stdout;
            const short = if (link_err.len > 16 * 1024) link_err[0 .. 16 * 1024] else link_err;
            outcome.diagnostic_excerpt = try report.excerpt(allocator, short, report.diagnostic_excerpt_max);
            log_state.stderr("link failed: {s}\n{s}\n", .{ case.rel_path, short });
            return false;
        }

        if (case.is_run) {
            const execution = runProcessCapture(allocator, &.{exe_path}, abs_work_dir, options.timeout_ms) catch |err| {
                log_state.stderr("run spawn failed: {s}: {s}\n", .{ case.rel_path, @errorName(err) });
                outcome.stage = .runner_error;
                outcome.diagnostic_excerpt = try report.excerpt(allocator, @errorName(err), report.diagnostic_excerpt_max);
                return false;
            };
            defer execution.deinit(allocator);
            if (execution.timed_out) {
                outcome.stage = .run_behavior;
                outcome.termination = .timeout;
                outcome.diagnostic_excerpt = try report.excerpt(allocator, "run timed out", report.diagnostic_excerpt_max);
                log_state.stderr("run timed out: {s}\n", .{case.rel_path});
                return false;
            }
            outcome.termination = switch (execution.term) {
                // A Windows abnormal end arrives as an exit status in the
                // negative/NTSTATUS range; only 0..255 is a normal exit code.
                .exited => |code| if (code >= 0 and code <= 255) report.TerminationKind.exited else report.TerminationKind.crashed,
                .signal => .signaled,
                else => .unknown,
            };
            outcome.exit_code = switch (execution.term) {
                .exited => |code| code,
                else => -1,
            };
            // A dg-shouldfail case is *supposed* to fail while running; that is
            // the only outcome that can satisfy the directive.
            const run_failed = !isZeroExit(execution.term);
            if (run_failed and case.expect_should_fail) {
                // Keep the ending on record: a signal is a crash, not the
                // runtime diagnostic the test describes.
                outcome.run_stderr_excerpt = try report.excerpt(allocator, execution.stderr, 400);
            } else if (run_failed) {
                outcome.stage = .run_behavior;
                const run_err = if (execution.stderr.len > 0) execution.stderr else execution.stdout;
                const short = if (run_err.len > 16 * 1024) run_err[0 .. 16 * 1024] else run_err;
                const message = try formatRunFailure(allocator, outcome.exit_code, short);
                defer allocator.free(message);
                outcome.diagnostic_excerpt = try report.excerpt(allocator, message, report.diagnostic_excerpt_max);
                log_state.stderr("run failed: {s} (exit code {d})\n{s}\n", .{ case.rel_path, outcome.exit_code, short });
                return false;
            } else {
                // A bare STOP and a text STOP both leave the exit status at
                // zero; keep them apart so a normal STOP does not read as an
                // error path that bailed out.
                outcome.stop_kind = classifyStopBanner(execution.stderr);
                if (case.expect_should_fail) {
                    outcome.stage = .missed_reject;
                    log_state.stderr("expected run-time failure but succeeded: {s}\n", .{case.rel_path});
                    return false;
                }
            }
            // dg-output describes what the program prints, wherever it prints
            // it: runtime diagnostics land on stderr and assertion text on
            // stdout, and prune-output removes the lines it names first.
            const raw_run_output = try std.mem.concat(allocator, u8, &.{ execution.stdout, execution.stderr });
            defer allocator.free(raw_run_output);
            const run_output = try pruneOutputText(allocator, case, raw_run_output);
            defer allocator.free(run_output);
            if (try firstUnmatchedRunPattern(allocator, case, run_output)) |failing| {
                outcome.stage = .run_behavior;
                const message = try std.fmt.allocPrint(allocator, "missing dg-output pattern: {s}", .{failing});
                outcome.diagnostic_excerpt = try report.excerpt(allocator, message, report.diagnostic_excerpt_max);
                outcome.mismatch_pattern = failing;
                log_state.stderr("run output mismatch: {s}\n", .{case.rel_path});
                return false;
            }
        }
    }
    if (case.expect_should_fail and !case.expect_compile_error and !case.is_run) {
        // dg-shouldfail is only meaningful for an executed program; without
        // dg-do run the expectation cannot be observed and must not count.
        // A case that also declares dg-error was already decided above.
        outcome.stage = .missed_reject;
        log_state.stderr("dg-shouldfail without dg-do run cannot be verified: {s}\n", .{case.rel_path});
        return false;
    }
    if (!options.keep_work) {
        cleanupWorkDir(work_dir_rel);
    } else if (options.verbose) {
        log_state.stdout("kept work dir: {s}\n", .{work_dir_rel});
    }

    outcome.stage = .none;
    return true;
}

/// A failing executed case exits without printing in most suites; record the
/// status code so a ledger diff can tell which check or crash fired.
fn formatRunFailure(allocator: std.mem.Allocator, exit_code: i32, output: []const u8) ![]const u8 {
    if (output.len == 0) return std.fmt.allocPrint(allocator, "exit code {d}", .{exit_code});
    return std.fmt.allocPrint(allocator, "exit code {d}: {s}", .{ exit_code, output });
}

/// The runtime prints `STOP <message>` / `ERROR STOP <message>` on stderr. A
/// bare `STOP` and a text `STOP` both leave the exit status at 0, so the
/// banner is the only way to tell them apart; `ERROR STOP` is a failure.
fn classifyStopBanner(output: []const u8) report.StopKind {
    var lines = std.mem.splitScalar(u8, output, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimEnd(u8, raw, "\r");
        if (std.mem.startsWith(u8, line, "ERROR STOP ")) return .error_stop;
        if (std.mem.startsWith(u8, line, "STOP ")) {
            return if (line.len == "STOP ".len) .bare else .text;
        }
    }
    return .none;
}

/// Matches the dg-output patterns in order against the run output and returns
/// the first one that does not match, or null when every expectation holds.
fn firstUnmatchedRunPattern(
    allocator: std.mem.Allocator,
    case: TestCase,
    output: []const u8,
) anyerror!?[]const u8 {
    for (case.expected_output_patterns) |expected| {
        if (expected.pattern.len == 0) continue;
        const matched = output_pattern.matchFrom(allocator, expected.pattern, output, 0) catch |err| switch (err) {
            // A pattern outside the supported subset keeps the old normalized
            // matching rather than silently passing or failing.
            error.UnsupportedPattern => {
                if (try matchExpectedPattern(allocator, expected.pattern, output)) continue;
                return expected.pattern;
            },
            else => return err,
        };
        if (matched == null) return expected.pattern;
    }
    return null;
}

/// Build the `zig cc` link line for an executed case. The runtime object is
/// part of the link contract: every `col6forge_*` export the translated code
/// calls has to resolve, or the case is reported as a backend failure.
fn appendLinkArgs(
    allocator: std.mem.Allocator,
    args: *std.ArrayList([]const u8),
    exe_path: []const u8,
    obj_path: []const u8,
    runtime_object: ?[]const u8,
    heap_guard: ?[]const u8,
) !void {
    try args.appendSlice(allocator, &.{ "zig", "cc", "-O0", "-o", exe_path, obj_path });
    if (runtime_object) |runtime_path| try args.append(allocator, runtime_path);
    if (heap_guard) |guard_path| try args.append(allocator, guard_path);
}

test "link arguments include the runtime object" {
    var args: std.ArrayList([]const u8) = .empty;
    defer args.deinit(std.testing.allocator);
    try appendLinkArgs(std.testing.allocator, &args, "translated.exe", "translated.o", "runtime.o", null);
    try std.testing.expectEqual(@as(usize, 7), args.items.len);
    try std.testing.expectEqualStrings("runtime.o", args.items[6]);
}

test "link arguments omit an unavailable runtime object" {
    var args: std.ArrayList([]const u8) = .empty;
    defer args.deinit(std.testing.allocator);
    try appendLinkArgs(std.testing.allocator, &args, "translated.exe", "translated.o", null, null);
    try std.testing.expectEqual(@as(usize, 6), args.items.len);
}

test "processCase accepts repository c_ptr_tests_16 case" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const root_path = try allocator.dupe(u8, ".");
    defer allocator.free(root_path);

    const tests_dir = "tests/gcc-tests/gfortran.dg";
    const rel_path = "c_ptr_tests_16.f90";
    const classification = try classifyCase(allocator, allocator, tests_dir, rel_path, false);
    defer classification.deinit(allocator);
    const expectations = classification;

    const input_path = try std.fs.path.join(allocator, &.{ tests_dir, rel_path });
    defer allocator.free(input_path);
    const work_name = try makeWorkName(allocator, rel_path);
    defer allocator.free(work_name);

    const case: TestCase = .{
        .input_path = input_path,
        .rel_path = rel_path,
        .work_name = work_name,
        .bounds_check = expectations.bounds_check,
        .sign_zero = expectations.sign_zero,
        .f2003_std = expectations.f2003_std,
        .f2008_std = expectations.f2008_std,
        .range_check = expectations.range_check,
        .fbackslash = expectations.fbackslash,
        .implicit_none = expectations.implicit_none,
        .allow_argument_mismatch = expectations.allow_argument_mismatch,
        .allow_invalid_boz = expectations.allow_invalid_boz,
        .cray_pointer = expectations.cray_pointer,
        .realloc_lhs = expectations.realloc_lhs,
        .max_array_constructor_elements = expectations.max_array_constructor_elements,
        .expect_compile_error = expectations.expect_compile_error,
        .expect_should_fail = expectations.expect_should_fail,
        .expected_error_patterns = expectations.expected_error_patterns,
        .expected_warning_patterns = expectations.expected_warning_patterns,
        .expected_aux_patterns = expectations.expected_aux_patterns,
        .expected_output_patterns = expectations.expected_output_patterns,
        .prune_output_patterns = expectations.prune_output_patterns,
    };

    var log_state: LogState = .{};
    const ok = try processCase(
        allocator,
        root_path,
        case,
        .{
            .tests_dir = tests_dir,
            .filter = rel_path,
            .emit = .llvm,
            .timeout_ms = 120_000,
            .show_help = false,
            .verbose = false,
            .keep_work = false,
            .strict_level = .off,
        },
        null,
        null,
        &log_state,
        null,
    );
    try testing.expect(ok);
}

test "run failure excerpt records the exit code" {
    const allocator = std.testing.allocator;
    const empty = try formatRunFailure(allocator, 11, "");
    defer allocator.free(empty);
    try std.testing.expectEqualStrings("exit code 11", empty);

    const with_output = try formatRunFailure(allocator, 2, "boom");
    defer allocator.free(with_output);
    try std.testing.expectEqualStrings("exit code 2: boom", with_output);
}
