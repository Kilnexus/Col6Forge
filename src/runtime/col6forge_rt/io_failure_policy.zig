const std = @import("std");

const FILE = opaque {};
extern fn fwrite(ptr: ?*const anyopaque, size: usize, nmemb: usize, stream: *FILE) usize;
extern fn fflush(stream: *FILE) c_int;
extern fn col6forge_rt_stderr() ?*FILE;
extern fn exit(status: c_int) noreturn;

var io_abort_on_fatal = std.atomic.Value(u8).init(1);
threadlocal var runtime_source_context: RuntimeSourceContext = .{};

const RuntimeSourceContext = struct {
    path: ?[*:0]const u8 = null,
    line: c_int = 0,
    column: c_int = 0,
};

fn formatRuntimeIoFatalMessage(
    buffer: []u8,
    path: []const u8,
    line: usize,
    column: usize,
) ![]const u8 {
    return std.fmt.bufPrint(buffer, "runtime I/O fatal at {s}:{d}:{d}\n", .{ path, line, column });
}

fn formatRuntimeCheckFailureMessage(
    buffer: []u8,
    kind: []const u8,
    path: []const u8,
    line: usize,
    column: usize,
) ![]const u8 {
    return std.fmt.bufPrint(buffer, "runtime check failed ({s}) at {s}:{d}:{d}\n", .{ kind, path, line, column });
}

fn formatBoundsErrorMessage(
    buffer: []u8,
    index: i64,
    lower: i64,
    upper: i64,
    dim: c_int,
    path: ?[]const u8,
    line: usize,
    column: usize,
) ![]const u8 {
    if (path) |source_path| {
        return std.fmt.bufPrint(
            buffer,
            "Fortran runtime error: Index {d} of dimension {d} is out of bounds ({d}:{d}) at {s}:{d}:{d}\n",
            .{ index, dim, lower, upper, source_path, line, column },
        );
    }
    return std.fmt.bufPrint(
        buffer,
        "Fortran runtime error: Index {d} of dimension {d} is out of bounds ({d}:{d})\n",
        .{ index, dim, lower, upper },
    );
}

fn formatAssumedSizeBoundsMessage(
    buffer: []u8,
    index: i64,
    lower: i64,
    dim: c_int,
    path: ?[]const u8,
    line: usize,
    column: usize,
) ![]const u8 {
    if (path) |source_path| {
        return std.fmt.bufPrint(
            buffer,
            "Fortran runtime error: Index {d} of dimension {d} is out of bounds ({d}:*) at {s}:{d}:{d}\n",
            .{ index, dim, lower, source_path, line, column },
        );
    }
    return std.fmt.bufPrint(
        buffer,
        "Fortran runtime error: Index {d} of dimension {d} is out of bounds ({d}:*)\n",
        .{ index, dim, lower },
    );
}

/// Bounds check for an assumed-size dimension: the upper bound is unknown, but
/// an index below the declared lower bound is still a violation.
pub export fn col6forge_bounds_error_assumed_size(index: i64, lower: i64, dim: c_int) callconv(.c) noreturn {
    const stderr = col6forge_rt_stderr();
    var buffer: [1024]u8 = undefined;
    const path: ?[]const u8 = if (runtime_source_context.path) |ptr| std.mem.span(ptr) else null;
    const text = formatAssumedSizeBoundsMessage(
        &buffer,
        index,
        lower,
        dim,
        path,
        @intCast(if (runtime_source_context.line > 0) runtime_source_context.line else 1),
        @intCast(if (runtime_source_context.column > 0) runtime_source_context.column else 1),
    ) catch "Fortran runtime error: array index out of bounds\n";
    if (stderr) |out| {
        _ = fwrite(@ptrCast(text.ptr), 1, text.len, out);
        _ = fflush(out);
    }
    exit(1);
}

/// Report a runtime bounds violation with the current source context and exit
/// with status 1 instead of trapping without a diagnostic.
pub export fn col6forge_bounds_error(index: i64, lower: i64, upper: i64, dim: c_int) callconv(.c) noreturn {
    const stderr = col6forge_rt_stderr();
    var buffer: [1024]u8 = undefined;
    const path: ?[]const u8 = if (runtime_source_context.path) |ptr| std.mem.span(ptr) else null;
    const text = formatBoundsErrorMessage(
        &buffer,
        index,
        lower,
        upper,
        dim,
        path,
        @intCast(if (runtime_source_context.line > 0) runtime_source_context.line else 1),
        @intCast(if (runtime_source_context.column > 0) runtime_source_context.column else 1),
    ) catch "Fortran runtime error: array index out of bounds\n";
    if (stderr) |out| {
        _ = fwrite(@ptrCast(text.ptr), 1, text.len, out);
        _ = fflush(out);
    }
    exit(1);
}

pub export fn col6forge_set_io_fatal_mode(mode: c_int) callconv(.c) void {
    // 0 => return status code on fatal read path.
    // non-zero => preserve historical abort-on-fatal behavior.
    io_abort_on_fatal.store(if (mode == 0) 0 else 1, .release);
}

pub export fn col6forge_get_io_fatal_mode() callconv(.c) c_int {
    return if (io_abort_on_fatal.load(.acquire) == 0) 0 else 1;
}

pub export fn col6forge_io_should_abort() callconv(.c) c_int {
    return col6forge_get_io_fatal_mode();
}

pub export fn col6forge_set_runtime_source_context(path: ?[*:0]const u8, line: c_int, column: c_int) callconv(.c) void {
    runtime_source_context = .{
        .path = path,
        .line = if (line > 0) line else 1,
        .column = if (column > 0) column else 1,
    };
}

pub export fn col6forge_clear_runtime_source_context() callconv(.c) void {
    runtime_source_context = .{};
}

pub export fn col6forge_report_runtime_io_fatal() callconv(.c) void {
    const path = runtime_source_context.path orelse return;
    const stderr = col6forge_rt_stderr() orelse return;

    var buffer: [1024]u8 = undefined;
    const text = formatRuntimeIoFatalMessage(
        &buffer,
        std.mem.span(path),
        @intCast(if (runtime_source_context.line > 0) runtime_source_context.line else 1),
        @intCast(if (runtime_source_context.column > 0) runtime_source_context.column else 1),
    ) catch return;
    _ = fwrite(@ptrCast(text.ptr), 1, text.len, stderr);
    _ = fflush(stderr);
}

pub export fn col6forge_report_runtime_check_failure(kind: ?[*:0]const u8) callconv(.c) void {
    const path = runtime_source_context.path orelse return;
    const stderr = col6forge_rt_stderr() orelse return;
    const kind_text = if (kind) |ptr| std.mem.span(ptr) else "runtime check";

    var buffer: [1024]u8 = undefined;
    const text = formatRuntimeCheckFailureMessage(
        &buffer,
        kind_text,
        std.mem.span(path),
        @intCast(if (runtime_source_context.line > 0) runtime_source_context.line else 1),
        @intCast(if (runtime_source_context.column > 0) runtime_source_context.column else 1),
    ) catch return;
    _ = fwrite(@ptrCast(text.ptr), 1, text.len, stderr);
    _ = fflush(stderr);
}

test "io fatal mode defaults to abort and can be toggled" {
    const prev = col6forge_get_io_fatal_mode();
    defer col6forge_set_io_fatal_mode(prev);

    try std.testing.expectEqual(@as(c_int, 1), col6forge_get_io_fatal_mode());
    col6forge_set_io_fatal_mode(0);
    try std.testing.expectEqual(@as(c_int, 0), col6forge_get_io_fatal_mode());
    col6forge_set_io_fatal_mode(2);
    try std.testing.expectEqual(@as(c_int, 1), col6forge_get_io_fatal_mode());
}

test "runtime io fatal message formats source location" {
    var buffer: [1024]u8 = undefined;
    const text = try formatRuntimeIoFatalMessage(&buffer, "tests/runtime_read.f", 7, 13);
    try std.testing.expectEqualStrings("runtime I/O fatal at tests/runtime_read.f:7:13\n", text);
}

test "runtime check failure message formats source location" {
    var buffer: [1024]u8 = undefined;
    const text = try formatRuntimeCheckFailureMessage(&buffer, "WHERE shape mismatch", "tests/where.f", 11, 5);
    try std.testing.expectEqualStrings("runtime check failed (WHERE shape mismatch) at tests/where.f:11:5\n", text);
}

test "bounds error message formats index, bounds and source location" {
    var buffer: [1024]u8 = undefined;
    const text = try formatBoundsErrorMessage(&buffer, 4, 1, 3, 2, "tests/bounds.f90", 7, 9);
    try std.testing.expectEqualStrings(
        "Fortran runtime error: Index 4 of dimension 2 is out of bounds (1:3) at tests/bounds.f90:7:9\n",
        text,
    );
}

test "bounds error message without source context omits the location suffix" {
    var buffer: [1024]u8 = undefined;
    const text = try formatBoundsErrorMessage(&buffer, -1, 1, 10, 1, null, 1, 1);
    try std.testing.expectEqualStrings(
        "Fortran runtime error: Index -1 of dimension 1 is out of bounds (1:10)\n",
        text,
    );
}

test "runtime source context can be set and cleared" {
    col6forge_set_runtime_source_context("diag_source.f", 9, 4);
    try std.testing.expect(runtime_source_context.path != null);
    try std.testing.expectEqual(@as(c_int, 9), runtime_source_context.line);
    try std.testing.expectEqual(@as(c_int, 4), runtime_source_context.column);

    col6forge_clear_runtime_source_context();
    try std.testing.expect(runtime_source_context.path == null);
    try std.testing.expectEqual(@as(c_int, 0), runtime_source_context.line);
    try std.testing.expectEqual(@as(c_int, 0), runtime_source_context.column);
}
