const std = @import("std");
const symbols = @import("symbol/mod.zig");

const ConstValue = symbols.ConstValue;

pub fn encodeScalar(spec: symbols.TypeSpec, value: ConstValue, out: []u8) bool {
    return switch (spec.lowered_kind) {
        .integer => switch (value) {
            .integer => |v| writeSignedLittle(out, v),
            else => false,
        },
        .logical => switch (value) {
            .logical => |v| writeSignedLittle(out, @intFromBool(v)),
            else => false,
        },
        .real => switch (value) {
            .integer => |v| writeFloatLittle(out, @floatFromInt(v)),
            .real => |v| writeFloatLittle(out, v.value),
            else => false,
        },
        .double_precision => switch (value) {
            .integer => |v| writeFloatLittle(out, @floatFromInt(v)),
            .real => |v| writeFloatLittle(out, v.value),
            else => false,
        },
        .complex, .complex_double => switch (value) {
            .integer => |v| writeComplexLittle(out, @floatFromInt(v), 0.0),
            .real => |v| writeComplexLittle(out, v.value, 0.0),
            .complex => |v| writeComplexLittle(out, v.real, v.imag),
            else => false,
        },
        .character => switch (value) {
            .string => |text| blk: {
                @memset(out, ' ');
                const count = @min(out.len, text.len);
                @memcpy(out[0..count], text[0..count]);
                break :blk true;
            },
            else => false,
        },
        .derived => switch (value) {
            .string => |bytes| if (bytes.len == out.len) blk: {
                @memcpy(out, bytes);
                break :blk true;
            } else false,
            else => false,
        },
    };
}

pub fn decodeScalar(spec: symbols.TypeSpec, raw: []const u8) ?ConstValue {
    return switch (spec.lowered_kind) {
        .integer => .{ .integer = readSignedLittle(raw) orelse return null },
        .logical => .{ .logical = (readSignedLittle(raw) orelse return null) != 0 },
        .real => .{ .real = .{ .value = readFloatLittle(raw) orelse return null, .is_double = false } },
        .double_precision => .{ .real = .{ .value = readFloatLittle(raw) orelse return null, .is_double = true } },
        .complex, .complex_double => blk: {
            if (raw.len != 8 and raw.len != 16) break :blk null;
            const part_len = raw.len / 2;
            break :blk .{ .complex = .{
                .real = readFloatLittle(raw[0..part_len]) orelse break :blk null,
                .imag = readFloatLittle(raw[part_len..]) orelse break :blk null,
                .is_double = raw.len == 16,
            } };
        },
        .character, .derived => .{ .string = raw },
    };
}

fn writeSignedLittle(out: []u8, value: i64) bool {
    switch (out.len) {
        1 => {
            const narrowed = std.math.cast(i8, value) orelse return false;
            out[0] = @bitCast(narrowed);
        },
        2 => {
            const narrowed = std.math.cast(i16, value) orelse return false;
            std.mem.writeInt(i16, out[0..2], narrowed, .little);
        },
        4 => {
            const narrowed = std.math.cast(i32, value) orelse return false;
            std.mem.writeInt(i32, out[0..4], narrowed, .little);
        },
        8 => std.mem.writeInt(i64, out[0..8], value, .little),
        else => return false,
    }
    return true;
}

fn writeFloatLittle(out: []u8, value: f64) bool {
    switch (out.len) {
        4 => std.mem.writeInt(u32, out[0..4], @bitCast(@as(f32, @floatCast(value))), .little),
        8 => std.mem.writeInt(u64, out[0..8], @bitCast(value), .little),
        else => return false,
    }
    return true;
}

fn writeComplexLittle(out: []u8, real: f64, imag: f64) bool {
    if (out.len == 8) {
        return writeFloatLittle(out[0..4], real) and writeFloatLittle(out[4..8], imag);
    }
    if (out.len == 16) {
        return writeFloatLittle(out[0..8], real) and writeFloatLittle(out[8..16], imag);
    }
    return false;
}

fn readSignedLittle(raw: []const u8) ?i64 {
    return switch (raw.len) {
        1 => @as(i8, @bitCast(raw[0])),
        2 => std.mem.readInt(i16, raw[0..2], .little),
        4 => std.mem.readInt(i32, raw[0..4], .little),
        8 => std.mem.readInt(i64, raw[0..8], .little),
        else => null,
    };
}

fn readFloatLittle(raw: []const u8) ?f64 {
    return switch (raw.len) {
        4 => @floatCast(@as(f32, @bitCast(std.mem.readInt(u32, raw[0..4], .little)))),
        8 => @bitCast(std.mem.readInt(u64, raw[0..8], .little)),
        else => null,
    };
}
