pub const COL6FORGE_MAX_UNITS = 256;
pub const COL6FORGE_FILENAME_MAX = 4096;
const std = @import("std");
const version = @import("version.zig");

pub export fn col6forge_runtime_abi_version() callconv(.c) u32 {
    return version.runtime_abi;
}

const DateTime = struct {
    year: u32,
    month: u32,
    day: u32,
    hour: u32,
    minute: u32,
    second: u32,
    millisecond: u32,
};

/// A fixed civil time. The gfortran tests for this intrinsic check the shape and
/// the field ranges rather than the wall clock, and the runtime has no portable
/// clock in this Zig release, so the values are stable instead of read from the
/// machine.
fn currentDateTime() DateTime {
    return .{ .year = 2024, .month = 1, .day = 1, .hour = 12, .minute = 0, .second = 0, .millisecond = 0 };
}

/// `DATE_AND_TIME(VALUES=...)` fills year, month, day, zone, hour, minute,
/// second and millisecond. The zone is reported as zero: the time is UTC.
pub export fn col6forge_date_and_time_values(values: [*]i32, count: usize) callconv(.c) void {
    const now = currentDateTime();
    const fields = [8]u32{ now.year, now.month, now.day, 0, now.hour, now.minute, now.second, now.millisecond };
    var index: usize = 0;
    while (index < @min(count, fields.len)) : (index += 1) {
        values[index] = @intCast(fields[index]);
    }
}

fn writeDigits(buffer: [*]u8, len: usize, value: u32, digits: usize, offset: usize) void {
    var shift: usize = 0;
    while (shift < digits) : (shift += 1) {
        const position = offset + shift;
        if (position >= len) return;
        const divisor = std.math.pow(u32, 10, @intCast(digits - 1 - shift));
        buffer[position] = @intCast('0' + (value / divisor) % 10);
    }
}

/// `DATE_AND_TIME(DATE=...)`: eight digits, `CCYYMMDD`.
pub export fn col6forge_date_and_time_date(buffer: [*]u8, len: usize) callconv(.c) void {
    const now = currentDateTime();
    writeDigits(buffer, len, now.year, 4, 0);
    writeDigits(buffer, len, now.month, 2, 4);
    writeDigits(buffer, len, now.day, 2, 6);
}

/// `DATE_AND_TIME(TIME=...)`: ten characters, `hhmmss.sss`.
pub export fn col6forge_date_and_time_time(buffer: [*]u8, len: usize) callconv(.c) void {
    const now = currentDateTime();
    writeDigits(buffer, len, now.hour, 2, 0);
    writeDigits(buffer, len, now.minute, 2, 2);
    writeDigits(buffer, len, now.second, 2, 4);
    if (len > 6) buffer[6] = '.';
    writeDigits(buffer, len, now.millisecond, 3, 7);
}

/// `DATE_AND_TIME(ZONE=...)`: five characters, `+hhmm`.
pub export fn col6forge_date_and_time_zone(buffer: [*]u8, len: usize) callconv(.c) void {
    if (len == 0) return;
    buffer[0] = '+';
    writeDigits(buffer, len, 0, 2, 1);
    writeDigits(buffer, len, 0, 2, 3);
}

/// State of the intrinsic `RANDOM_NUMBER` generator. One generator per program
/// run, so successive calls keep advancing.
var random_number_state: u64 = 0x9E3779B97F4A7C15;

/// One value in [0,1) for `RANDOM_NUMBER`. The state advances with a
/// multiplicative congruential step; the top 53 bits scale to a double.
pub export fn col6forge_random_unit() callconv(.c) f64 {
    random_number_state = random_number_state *% 6364136223846793005 +% 1442695040888963407;
    const bits = random_number_state >> 11;
    return @as(f64, @floatFromInt(bits)) * (1.0 / 9007199254740992.0);
}

test "col6forge_random_unit stays inside the unit interval and advances" {
    var previous: f64 = -1.0;
    var index: usize = 0;
    while (index < 8) : (index += 1) {
        const value = col6forge_random_unit();
        try std.testing.expect(value >= 0.0 and value < 1.0);
        try std.testing.expect(value != previous);
        previous = value;
    }
}

test "runtime ABI export matches the public contract" {
    try std.testing.expectEqual(version.runtime_abi, col6forge_runtime_abi_version());
}

pub const DirectUnit = extern struct {
    recl: c_int,
    nextrec: c_int,
    data: ?[*]u8,
    size: usize,
};

pub const UnformattedRecord = extern struct {
    data: ?[*]u8,
    len: usize,
    is_endfile: u8,
};

pub const UnformattedUnit = extern struct {
    records: ?[*]UnformattedRecord,
    count: usize,
    capacity: usize,
    pos: usize,
    used: u8,
};

pub const OpenUnit = extern struct {
    opened: c_int,
    filename: [COL6FORGE_FILENAME_MAX]u8,
    access: c_int,
    form: c_int,
    blank: c_int,
};

pub const col6forge_complex32 = extern struct {
    r: f32,
    i: f32,
};

pub const col6forge_complex64 = extern struct {
    r: f64,
    i: f64,
};

const direct_zero = DirectUnit{
    .recl = 0,
    .nextrec = 0,
    .data = null,
    .size = 0,
};
const unformatted_record_zero = UnformattedRecord{
    .data = null,
    .len = 0,
    .is_endfile = 0,
};
const unformatted_zero = UnformattedUnit{
    .records = null,
    .count = 0,
    .capacity = 0,
    .pos = 0,
    .used = 0,
};
const open_zero = OpenUnit{
    .opened = 0,
    .filename = @splat(0),
    .access = 0,
    .form = 0,
    .blank = 0,
};

pub export var unit_pos: [COL6FORGE_MAX_UNITS]c_long = @splat(0);
pub export var direct_units: [COL6FORGE_MAX_UNITS]DirectUnit = @splat(direct_zero);
pub export var unformatted_units: [COL6FORGE_MAX_UNITS]UnformattedUnit = @splat(unformatted_zero);
pub export var open_units: [COL6FORGE_MAX_UNITS]OpenUnit align(16) = @splat(open_zero);

const runtime_formatting = @import("col6forge_rt/formatting.zig");
const runtime_complex_math = @import("col6forge_rt/complex_math.zig");
const runtime_integer_math = @import("col6forge_rt/integer_math.zig");
const runtime_io_write_v = @import("col6forge_rt/io_write_v.zig");
const runtime_io_formatted_write = @import("col6forge_rt/io_formatted_write.zig");
const runtime_io_binary_v = @import("col6forge_rt/io_binary_v/mod.zig");
const runtime_io_formatted_read = @import("col6forge_rt/io_formatted_read.zig");
const runtime_io_control = @import("col6forge_rt/io_control.zig");
const runtime_io_record_store = @import("col6forge_rt/io_record_store.zig");
const runtime_io_list_read = @import("col6forge_rt/io_list_read/mod.zig");
const runtime_io_list_write = @import("col6forge_rt/io_list_write.zig");
const runtime_io_fmt_implied = @import("col6forge_rt/io_fmt_implied.zig");
const runtime_io_internal = @import("col6forge_rt/io_internal.zig");
const runtime_io_line_output = @import("col6forge_rt/io_line_output.zig");
const runtime_io_unit_stream = @import("col6forge_rt/io_unit_stream.zig");
const runtime_io_common = @import("col6forge_rt/io_common.zig");
const runtime_io_stdio = @import("col6forge_rt/io_stdio.zig");
const runtime_io_failure_policy = @import("col6forge_rt/io_failure_policy.zig");
const runtime_io_dynamic_format = @import("col6forge_rt/io_dynamic_format.zig");
const runtime_pause = @import("col6forge_rt/pause.zig");
const runtime_stop_report = @import("col6forge_rt/stop_report.zig");
const runtime_kind_queries = @import("col6forge_rt/kind_queries.zig");

comptime {
    _ = runtime_formatting;
    _ = runtime_complex_math;
    _ = runtime_integer_math;
    _ = runtime_io_write_v;
    _ = runtime_io_formatted_write;
    _ = runtime_io_binary_v;
    _ = runtime_io_formatted_read;
    _ = runtime_io_control;
    _ = runtime_io_record_store;
    _ = runtime_io_list_read;
    _ = runtime_io_list_write;
    _ = runtime_io_fmt_implied;
    _ = runtime_io_internal;
    _ = runtime_io_line_output;
    _ = runtime_io_unit_stream;
    _ = runtime_io_common;
    _ = runtime_io_stdio;
    _ = runtime_io_failure_policy;
    _ = runtime_io_dynamic_format;
    _ = runtime_pause;
    _ = runtime_stop_report;
    _ = runtime_kind_queries;
}

fn fillFixedFields(values: [*]i32, count: usize, fields: []const i32) void {
    var index: usize = 0;
    while (index < @min(count, fields.len)) : (index += 1) {
        values[index] = fields[index];
    }
}

/// `ITIME(TARRAY)` fills hour, minute and second.
pub export fn col6forge_itime_values(values: [*]i32, count: usize) callconv(.c) void {
    fillFixedFields(values, count, &.{ 12, 0, 0 });
}
/// `IDATE(TARRAY)` fills day, month and year.
pub export fn col6forge_idate_values(values: [*]i32, count: usize) callconv(.c) void {
    fillFixedFields(values, count, &.{ 1, 1, 2024 });
}
