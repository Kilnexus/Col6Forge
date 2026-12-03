const std = @import("std");
const builtin = @import("builtin");
const Col6Forge = @import("Col6Forge");
const build_options = @import("build_options");
const types = @import("types.zig");
const process = @import("process.zig");
const zig_api = Col6Forge.zig_api;
const file_ops = Col6Forge.file_ops;

const RUNTIME_CACHE_SCHEMA_VERSION: u32 = 2;
// ponytail: Runtime object builds are well under one day; add lock leases if that ceiling changes.
const TMP_STALE_AGE_MS: i64 = std.time.ms_per_day;

pub fn prepareRuntimeObjectCached(allocator: std.mem.Allocator, cfg: types.RuntimeBuildConfig) ![]const u8 {
    const cache_dir = cacheDirRel();
    const cwd = zig_api.cwd();
    try cwd.makePath(cache_dir);
    cleanupStaleCacheFiles(cache_dir);

    const cache_key = try computeRuntimeCacheKey(allocator, cfg);
    defer allocator.free(cache_key);
    const obj_name = try std.fmt.allocPrint(
        allocator,
        "col6forge_rt_v{d}_{s}.o",
        .{ RUNTIME_CACHE_SCHEMA_VERSION, cache_key },
    );
    defer allocator.free(obj_name);

    const runtime_obj_path = try std.fs.path.join(allocator, &.{ cache_dir, obj_name });
    errdefer allocator.free(runtime_obj_path);
    if (fileExists(runtime_obj_path)) return runtime_obj_path;

    const tmp_name = try std.fmt.allocPrint(
        allocator,
        "col6forge_rt_tmp_{d}_{s}.o",
        .{ zig_api.nowNs(), cache_key },
    );
    defer allocator.free(tmp_name);
    const tmp_path = try std.fs.path.join(allocator, &.{ cache_dir, tmp_name });
    defer allocator.free(tmp_path);
    errdefer cwd.deleteFile(tmp_path) catch {};

    try buildRuntimeObject(allocator, tmp_path, cfg);
    cwd.rename(tmp_path, runtime_obj_path) catch |err| {
        if (!fileExists(runtime_obj_path)) return err;
        cwd.deleteFile(tmp_path) catch {};
    };
    return runtime_obj_path;
}

fn cacheDirRel() []const u8 {
    return "zig-cache/cc-driver/cache";
}

fn fileExists(path: []const u8) bool {
    zig_api.cwd().access(path, .{}) catch return false;
    return true;
}

fn cleanupStaleCacheFiles(cache_dir: []const u8) void {
    var dir = zig_api.cwd().openDir(cache_dir, .{ .iterate = true }) catch return;
    defer dir.close();
    cleanupStaleCacheDir(dir.raw, zig_api.unixMs());
}

fn cleanupStaleCacheDir(dir: std.Io.Dir, now_ms: i64) void {
    const io = zig_api.defaultIo();
    var it = dir.iterate();
    while (it.next(io) catch null) |entry| {
        if (entry.kind != .file) continue;
        if (std.mem.startsWith(u8, entry.name, "col6forge_rt_tmp_")) {
            const stat = dir.statFile(io, entry.name, .{}) catch continue;
            const age_ms = @as(i128, now_ms) - stat.mtime.toMilliseconds();
            if (age_ms < TMP_STALE_AGE_MS) continue;
        } else if (!runtimeObjectIsStale(entry.name)) {
            continue;
        }
        dir.deleteFile(io, entry.name) catch {};
    }
}

fn runtimeObjectIsStale(name: []const u8) bool {
    const prefix = "col6forge_rt_v";
    if (!std.mem.startsWith(u8, name, prefix)) return false;
    const rest = name[prefix.len..];
    const separator = std.mem.indexOfScalar(u8, rest, '_') orelse return false;
    const version = std.fmt.parseInt(u32, rest[0..separator], 10) catch return false;
    return version != RUNTIME_CACHE_SCHEMA_VERSION;
}

fn runtimeSourceDirPath(allocator: std.mem.Allocator) ![]const u8 {
    return std.fs.path.join(allocator, &.{ build_options.project_root, "src", "runtime" });
}

fn runtimeRootSourcePath(allocator: std.mem.Allocator) ![]const u8 {
    return std.fs.path.join(allocator, &.{ build_options.project_root, "src", "runtime", "col6forge_rt.zig" });
}

fn computeRuntimeSourceKey(allocator: std.mem.Allocator) ![]const u8 {
    const runtime_source_dir = try runtimeSourceDirPath(allocator);
    defer allocator.free(runtime_source_dir);
    var dir = if (std.fs.path.isAbsolute(runtime_source_dir))
        try zig_api.openDirAbsolute(runtime_source_dir, .{ .iterate = true })
    else
        try zig_api.cwd().openDir(runtime_source_dir, .{ .iterate = true });
    defer dir.close();

    var walker = try dir.walk(allocator);
    defer walker.deinit();

    var files: std.ArrayList([]const u8) = .empty;
    defer {
        for (files.items) |p| allocator.free(p);
        files.deinit(allocator);
    }

    while (if (@hasDecl(std.fs, "cwd")) try walker.next() else try walker.next(zig_api.defaultIo())) |entry| {
        if (entry.kind != .file) continue;
        if (!std.ascii.endsWithIgnoreCase(entry.path, ".zig")) continue;
        try files.append(allocator, try allocator.dupe(u8, entry.path));
    }
    std.sort.heap([]const u8, files.items, {}, struct {
        fn lessThan(_: void, a: []const u8, b: []const u8) bool {
            return std.mem.order(u8, a, b) == .lt;
        }
    }.lessThan);

    var hasher = std.hash.XxHash64.init(0);
    for (files.items) |rel_path| {
        hasher.update(rel_path);
        const abs_rel = try std.fs.path.join(allocator, &.{ runtime_source_dir, rel_path });
        defer allocator.free(abs_rel);
        var digest = try file_ops.hashFileXx64(abs_rel);
        hasher.update(std.mem.asBytes(&digest));
    }
    const final = hasher.final();
    return std.fmt.allocPrint(allocator, "{x:0>16}", .{final});
}

fn computeRuntimeCacheKey(allocator: std.mem.Allocator, cfg: types.RuntimeBuildConfig) ![]const u8 {
    const source_key = try computeRuntimeSourceKey(allocator);
    defer allocator.free(source_key);
    const zig_key = try computeZigToolchainKey(allocator);
    defer allocator.free(zig_key);

    var hasher = std.hash.XxHash64.init(0);
    hasher.update(source_key);
    hasher.update(zig_key);
    hasher.update(std.mem.asBytes(&RUNTIME_CACHE_SCHEMA_VERSION));
    hasher.update(std.mem.asBytes(&Col6Forge.runtime_abi_version));
    hashOptionalString(&hasher, "target", cfg.target);
    hashOptionalString(&hasher, "cpu", cfg.cpu);
    hashOptionalString(&hasher, "ofmt", cfg.ofmt);
    if (cfg.target == null) {
        hasher.update(@tagName(builtin.os.tag));
        hasher.update(@tagName(builtin.cpu.arch));
        hasher.update(@tagName(builtin.abi));
    }
    const final = hasher.final();
    return std.fmt.allocPrint(allocator, "{x:0>16}", .{final});
}

fn hashOptionalString(hasher: *std.hash.XxHash64, comptime tag: []const u8, value: ?[]const u8) void {
    hasher.update(tag);
    const present: u8 = @intFromBool(value != null);
    hasher.update(std.mem.asBytes(&present));
    if (value) |bytes| {
        const len: u64 = bytes.len;
        hasher.update(std.mem.asBytes(&len));
        hasher.update(bytes);
    }
}

fn computeZigToolchainKey(allocator: std.mem.Allocator) ![]const u8 {
    const zig_exe = try zig_api.resolveZigExecutable(allocator);
    defer allocator.free(zig_exe);
    const result = try process.runProcessCapture(allocator, &.{ zig_exe, "version" });
    defer result.deinit(allocator);
    if (!process.isZeroExit(result.term)) return error.CommandFailed;

    var hasher = std.hash.XxHash64.init(0);
    hasher.update(zig_exe);
    hasher.update(std.mem.trim(u8, result.stdout, " \t\r\n"));
    const final = hasher.final();
    return std.fmt.allocPrint(allocator, "{x:0>16}", .{final});
}

fn buildRuntimeObject(allocator: std.mem.Allocator, runtime_obj_path: []const u8, cfg: types.RuntimeBuildConfig) !void {
    const emit_arg = try std.fmt.allocPrint(allocator, "-femit-bin={s}", .{runtime_obj_path});
    defer allocator.free(emit_arg);
    const runtime_source_path = try runtimeRootSourcePath(allocator);
    defer allocator.free(runtime_source_path);

    var argv: std.ArrayList([]const u8) = .empty;
    defer argv.deinit(allocator);
    try argv.appendSlice(allocator, &.{ "zig", "build-obj", "-ODebug", "-fPIC", emit_arg });
    if (cfg.target) |target| {
        try argv.appendSlice(allocator, &.{ "-target", target });
    }
    if (cfg.cpu) |cpu| {
        try argv.appendSlice(allocator, &.{ "-mcpu", cpu });
    }
    if (cfg.ofmt) |ofmt| {
        try argv.appendSlice(allocator, &.{ "-ofmt", ofmt });
    }
    try argv.append(allocator, runtime_source_path);
    try process.runCheckedCommand(allocator, argv.items, "zig build-obj runtime");
}

test "runtime cache key changes with target configuration" {
    const allocator = std.testing.allocator;
    const native = try computeRuntimeCacheKey(allocator, .{});
    defer allocator.free(native);
    const cross = try computeRuntimeCacheKey(allocator, .{ .target = "wasm32-wasi" });
    defer allocator.free(cross);
    try std.testing.expect(!std.mem.eql(u8, native, cross));
}

test "runtime cache key frames optional configuration fields" {
    const allocator = std.testing.allocator;
    const first = try computeRuntimeCacheKey(allocator, .{ .target = "ab", .cpu = "c" });
    defer allocator.free(first);
    const second = try computeRuntimeCacheKey(allocator, .{ .target = "a", .cpu = "bc" });
    defer allocator.free(second);
    try std.testing.expect(!std.mem.eql(u8, first, second));
}

test "runtime cache cleanup preserves recent temporary files" {
    const io = zig_api.defaultIo();
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();

    const recent_name = "col6forge_rt_tmp_recent_deadbeef.o";
    const stale_name = "col6forge_rt_tmp_stale_deadbeef.o";
    const v1_name = "col6forge_rt_v1_deadbeef.o";
    const v3_name = "col6forge_rt_v3_deadbeef.o";
    const current_name = "col6forge_rt_v2_deadbeef.o";
    const names = [_][]const u8{ recent_name, stale_name, v1_name, v3_name, current_name };
    const now_ms = zig_api.unixMs();

    for (names) |name| {
        {
            const file = try tmp.dir.createFile(io, name, .{});
            defer file.close(io);
            if (std.mem.eql(u8, name, stale_name)) {
                try file.setTimestamps(io, .{
                    .modify_timestamp = .{ .new = .fromNanoseconds(
                        @intCast((now_ms - TMP_STALE_AGE_MS - 1) * std.time.ns_per_ms),
                    ) },
                });
            }
        }
    }

    cleanupStaleCacheDir(tmp.dir, now_ms);

    try tmp.dir.access(io, recent_name, .{});
    try std.testing.expectError(error.FileNotFound, tmp.dir.access(io, stale_name, .{}));
    try std.testing.expectError(error.FileNotFound, tmp.dir.access(io, v1_name, .{}));
    try std.testing.expectError(error.FileNotFound, tmp.dir.access(io, v3_name, .{}));
    try tmp.dir.access(io, current_name, .{});
}
