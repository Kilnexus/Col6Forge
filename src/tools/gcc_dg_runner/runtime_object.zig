//! Runtime object preparation for `dg-do run`/`dg-do link` cases.
//!
//! The translated object is linked by the runner itself, so the `col6forge_*`
//! runtime exports have to be part of that link line. The object is built once
//! per (runtime source, zig toolchain) pair and cached under the gcc-dg cache,
//! mirroring what the verification runner does for its reference comparisons.

const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const file_ops = Col6Forge.file_ops;
const process_mod = @import("process.zig");
const runProcessCapture = process_mod.runProcessCapture;
const isZeroExit = process_mod.isZeroExit;
const progress_mod = @import("progress.zig");
const LogState = progress_mod.LogState;

/// Must match the verification runner's runtime object schema so a stale
/// object from an older layout is never reused.
const cache_schema_version: u32 = 3;
const cache_dir_rel = "zig-cache/gcc-dg/runtime";

pub const RuntimeObject = struct {
    path: ?[]const u8 = null,

    pub fn deinit(self: *RuntimeObject, allocator: std.mem.Allocator) void {
        if (self.path) |path| allocator.free(path);
        self.path = null;
    }
};

pub const PrepareError = error{
    RuntimeObjectBuildTimeout,
    RuntimeObjectBuildFailed,
};

/// Prepare the runtime object for a run-mode invocation and report it, so the
/// thin entry point only owns the call.
pub fn prepareForRun(
    allocator: std.mem.Allocator,
    root_path: []const u8,
    run_mode: bool,
    timeout_ms: u64,
    log_state: *LogState,
) !RuntimeObject {
    if (!run_mode) return .{};
    const prepared = prepare(allocator, root_path, timeout_ms) catch |err| {
        log_state.stderr("runtime object prepare failed: {s}\n", .{@errorName(err)});
        return err;
    };
    log_state.stdout("runtime object: {s}\n", .{prepared.path orelse "(none)"});
    return prepared;
}

/// Build (or reuse) the runtime object used to link executed cases.
pub fn prepare(allocator: std.mem.Allocator, root_path: []const u8, timeout_ms: u64) !RuntimeObject {
    try zig_api.cwd().makePath(cache_dir_rel);

    const cache_key = try computeCacheKey(allocator, root_path, timeout_ms);
    defer allocator.free(cache_key);
    const object_name = try std.fmt.allocPrint(
        allocator,
        "col6forge_rt_v{d}_{s}.o",
        .{ cache_schema_version, cache_key },
    );
    defer allocator.free(object_name);
    const object_path = try std.fs.path.join(allocator, &.{ cache_dir_rel, object_name });
    errdefer allocator.free(object_path);
    if (fileExists(object_path)) return .{ .path = object_path };

    const tmp_name = try std.fmt.allocPrint(
        allocator,
        "col6forge_rt_tmp_{d}_{s}.o",
        .{ zig_api.nowNs(), cache_key },
    );
    defer allocator.free(tmp_name);
    const tmp_path = try std.fs.path.join(allocator, &.{ cache_dir_rel, tmp_name });
    defer allocator.free(tmp_path);
    errdefer zig_api.cwd().deleteFile(tmp_path) catch {};

    try buildObject(allocator, root_path, tmp_path, timeout_ms);
    zig_api.cwd().rename(tmp_path, object_path) catch |err| {
        if (!fileExists(object_path)) return err;
        zig_api.cwd().deleteFile(tmp_path) catch {};
    };
    return .{ .path = object_path };
}

/// Build the heap guard for a run and report it, keeping the entry thin.
pub fn prepareHeapGuardForRun(
    allocator: std.mem.Allocator,
    root_path: []const u8,
    enabled: bool,
    timeout_ms: u64,
    log_state: *LogState,
) !?[]const u8 {
    if (!enabled) return null;
    const path = try prepareHeapGuard(allocator, root_path, timeout_ms);
    log_state.stdout("heap guard: {s}\n", .{path orelse "(none)"});
    return path;
}

/// Compile the redzone heap guard used by `--heap-guard`; cached beside the
/// runtime object.
pub fn prepareHeapGuard(allocator: std.mem.Allocator, root_path: []const u8, timeout_ms: u64) !?[]const u8 {
    const guard_dir = "zig-cache/gcc-dg/runtime";
    try zig_api.cwd().makePath(guard_dir);
    const object_path = try std.fs.path.join(allocator, &.{ guard_dir, "heap_guard.o" });
    if (fileExists(object_path)) return object_path;

    const source = try std.fs.path.join(allocator, &.{ root_path, "src", "tools", "gcc_dg_runner", "heap_guard.c" });
    defer allocator.free(source);
    const result = runProcessCapture(
        allocator,
        &.{ "zig", "cc", "-O0", "-c", "-o", object_path, source },
        null,
        timeout_ms,
    ) catch |err| {
        allocator.free(object_path);
        return err;
    };
    defer result.deinit(allocator);
    if (result.timed_out or !isZeroExit(result.term)) {
        std.log.err("heap guard build failed:\n{s}\n", .{result.stderr});
        allocator.free(object_path);
        return error.HeapGuardBuildFailed;
    }
    return object_path;
}

fn buildObject(
    allocator: std.mem.Allocator,
    root_path: []const u8,
    object_path: []const u8,
    timeout_ms: u64,
) !void {
    const runtime_source = try std.fs.path.join(allocator, &.{ root_path, "src", "runtime", "col6forge_rt.zig" });
    defer allocator.free(runtime_source);
    const emit_arg = try std.fmt.allocPrint(allocator, "-femit-bin={s}", .{object_path});
    defer allocator.free(emit_arg);

    const result = try runProcessCapture(
        allocator,
        &.{ "zig", "build-obj", "-ODebug", "-fPIC", emit_arg, runtime_source },
        null,
        timeout_ms,
    );
    defer result.deinit(allocator);
    if (result.timed_out) return error.RuntimeObjectBuildTimeout;
    if (!isZeroExit(result.term)) {
        std.log.err("runtime object build failed:\n{s}\n", .{result.stderr});
        return error.RuntimeObjectBuildFailed;
    }
}

fn fileExists(path: []const u8) bool {
    zig_api.cwd().access(path, .{}) catch return false;
    return true;
}

fn computeCacheKey(
    allocator: std.mem.Allocator,
    root_path: []const u8,
    timeout_ms: u64,
) ![]const u8 {
    const runtime_dir = try std.fs.path.join(allocator, &.{ root_path, "src", "runtime" });
    defer allocator.free(runtime_dir);

    var dir = try openDir(runtime_dir);
    defer dir.close();

    var walker = try dir.walk(allocator);
    defer walker.deinit();

    var files: std.ArrayList([]const u8) = .empty;
    defer {
        for (files.items) |path| allocator.free(path);
        files.deinit(allocator);
    }

    while (try walker.next(zig_api.defaultIo())) |entry| {
        if (entry.kind != .file) continue;
        if (!std.ascii.endsWithIgnoreCase(entry.path, ".zig")) continue;
        if (!isRuntimeSource(entry.path)) continue;
        try files.append(allocator, try allocator.dupe(u8, entry.path));
    }
    std.sort.heap([]const u8, files.items, {}, struct {
        fn lessThan(_: void, a: []const u8, b: []const u8) bool {
            return std.mem.order(u8, a, b) == .lt;
        }
    }.lessThan);

    var hasher = std.hash.XxHash64.init(0);
    hasher.update(std.mem.asBytes(&cache_schema_version));
    const toolchain = try computeToolchainKey(allocator, timeout_ms);
    defer allocator.free(toolchain);
    hasher.update(toolchain);
    for (files.items) |rel_path| {
        hasher.update(rel_path);
        const abs_path = try std.fs.path.join(allocator, &.{ runtime_dir, rel_path });
        defer allocator.free(abs_path);
        const digest = try file_ops.hashFileXx64(abs_path);
        hasher.update(std.mem.asBytes(&digest));
    }
    return std.fmt.allocPrint(allocator, "{x:0>16}", .{hasher.final()});
}

fn isRuntimeSource(rel_path: []const u8) bool {
    return std.mem.eql(u8, rel_path, "col6forge_rt.zig") or
        std.mem.startsWith(u8, rel_path, "col6forge_rt/") or
        std.mem.startsWith(u8, rel_path, "col6forge_rt\\");
}

fn openDir(path: []const u8) !zig_api.Dir {
    if (std.fs.path.isAbsolute(path)) return zig_api.openDirAbsolute(path, .{ .iterate = true });
    return zig_api.cwd().openDir(path, .{ .iterate = true });
}

/// A different zig release lowers the runtime object differently, so its
/// version is part of the cache key.
fn computeToolchainKey(allocator: std.mem.Allocator, timeout_ms: u64) ![]const u8 {
    const zig_exe = try zig_api.resolveZigExecutable(allocator);
    defer allocator.free(zig_exe);
    const result = runProcessCapture(allocator, &.{ zig_exe, "version" }, null, timeout_ms) catch {
        return allocator.dupe(u8, "unknown");
    };
    defer result.deinit(allocator);
    if (!isZeroExit(result.term)) return allocator.dupe(u8, "unknown");
    return allocator.dupe(u8, std.mem.trim(u8, result.stdout, " \t\r\n"));
}
