const common = @import("common.zig");
const std = common.std;
const cli = @import("cli.zig");
const Options = cli.Options;
const directives = @import("directives.zig");
const process = @import("process.zig");
const progress = @import("progress.zig");
const report = @import("report.zig");

/// Runs every selected case, `jobs` at a time, and answers how many failed.
/// One keeps the historical serial order and the exact previous code path; more
/// than one drains a shared queue from worker threads that each own an arena,
/// while the recorder serialises its own writes.
pub fn runAll(
    cases: []const directives.TestCase,
    root_path: []const u8,
    options: Options,
    runtime_path: ?[]const u8,
    heap_guard: ?[]const u8,
    log_state: *progress.LogState,
    recorder: ?*report.Recorder,
    progress_state: *progress.Progress,
    jobs: usize,
) !usize {
    var failures = std.atomic.Value(usize).init(0);
    var next_case = std.atomic.Value(usize).init(0);
    var queue = WorkerArgs{
        .cases = cases,
        .root_path = root_path,
        .options = options,
        .runtime_path = runtime_path,
        .heap_guard = heap_guard,
        .log_state = log_state,
        .recorder = recorder,
        .progress = progress_state,
        .failures = &failures,
        .next = &next_case,
    };
    const worker_count = @min(if (jobs == 0) 1 else jobs, @as(usize, 64));
    if (worker_count <= 1) {
        drain(&queue);
        return failures.load(.seq_cst);
    }
    var threads: [64]std.Thread = undefined;
    var spawned: usize = 0;
    errdefer for (threads[0..spawned]) |thread| thread.join();
    while (spawned < worker_count - 1) : (spawned += 1) {
        threads[spawned] = try std.Thread.spawn(.{}, drain, .{&queue});
    }
    drain(&queue);
    for (threads[0..spawned]) |thread| thread.join();
    return failures.load(.seq_cst);
}

const WorkerArgs = struct {
    cases: []const directives.TestCase,
    root_path: []const u8,
    options: Options,
    runtime_path: ?[]const u8,
    heap_guard: ?[]const u8,
    log_state: *progress.LogState,
    recorder: ?*report.Recorder,
    progress: *progress.Progress,
    failures: *std.atomic.Value(usize),
    next: *std.atomic.Value(usize),
};

fn drain(args: *WorkerArgs) void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    while (true) {
        const index = args.next.fetchAdd(1, .monotonic);
        if (index >= args.cases.len) return;
        const case = args.cases[index];
        defer _ = arena.reset(.retain_capacity);
        progress.logProgress(args.log_state, args.progress, case.rel_path);
        const ok = process.processCase(arena.allocator(), args.root_path, case, args.options, args.runtime_path, args.heap_guard, args.log_state, args.recorder) catch |err| {
            if (case.requirement == .none) _ = args.failures.fetchAdd(1, .seq_cst);
            // processCase records its own outcome unless it errored out before
            // reaching its deferred recording.
            if (args.recorder) |ledger| ledger.recordRunnerError(case, @errorName(err)) catch {};
            _ = args.progress.completed.fetchAdd(1, .seq_cst);
            continue;
        };
        if (!ok and case.requirement == .none) _ = args.failures.fetchAdd(1, .seq_cst);
        _ = args.progress.completed.fetchAdd(1, .seq_cst);
    }
}
