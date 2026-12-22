const std = @import("std");
const io_common = @import("io_common.zig");
const runtime_args = @import("runtime_args.zig");
const runtime_memory = @import("runtime_memory.zig");
const runtime_text = @import("runtime_text.zig");

fn isSpace(ch: u8) bool {
    return ch == ' ' or ch == '\t' or ch == '\n' or ch == '\r' or ch == '\x0B' or ch == '\x0C';
}

const asCStr = runtime_text.asCStr;
const asConstCStr = runtime_text.asConstCStr;

const checkedMul = runtime_memory.checkedMul;
const checkedAdd = runtime_memory.checkedAdd;

extern fn snprintf(str: [*c]u8, n: usize, format: [*:0]const u8, ...) c_int;
extern fn col6forge_direct_record_ptr_ro(unit: c_int, rec: c_int, recl: c_int) ?[*]u8;
extern fn col6forge_direct_record_commit(unit: c_int, rec: c_int) void;
extern fn col6forge_apply_blank_mode(buf: ?[*]u8, used: ?*c_int, blank_mode: c_int) void;
extern fn col6forge_normalize_exponent(buf: ?[*]u8) void;
extern fn col6forge_parse_logical_field(buf: ?[*]const u8, len: c_int) c_int;

const cstrlenRaw = runtime_text.cstrlenRaw;

fn trimAsciiSpace(text: []const u8) []const u8 {
    var start: usize = 0;
    var end: usize = text.len;
    while (start < end and isSpace(text[start])) : (start += 1) {}
    while (end > start and isSpace(text[end - 1])) : (end -= 1) {}
    return text[start..end];
}

fn parseFloatSlice(text: []const u8, precision: c_int) ?f64 {
    return io_common.parseFortranRealField(text, precision);
}

fn parseIntegerSlice(text: []const u8) ?c_int {
    const trimmed = trimAsciiSpace(text);
    if (trimmed.len == 0) return 0;
    if (std.mem.eql(u8, trimmed, "+") or std.mem.eql(u8, trimmed, "-")) return 0;
    const parsed = std.fmt.parseInt(i64, trimmed, 10) catch return null;
    if (parsed < std.math.minInt(c_int) or parsed > std.math.maxInt(c_int)) return null;
    return @intCast(parsed);
}

fn parseInteger64Slice(text: []const u8) ?i64 {
    const trimmed = trimAsciiSpace(text);
    if (trimmed.len == 0) return 0;
    if (std.mem.eql(u8, trimmed, "+") or std.mem.eql(u8, trimmed, "-")) return 0;
    return std.fmt.parseInt(i64, trimmed, 10) catch null;
}

fn parseFloatCString(text: []const u8, precision: c_int) ?f64 {
    const n = cstrlenRaw(text);
    return parseFloatSlice(text[0..n], precision);
}

fn parseIntegerCString(text: []const u8) ?c_int {
    const n = cstrlenRaw(text);
    return parseIntegerSlice(text[0..n]);
}

fn parseInteger64CString(text: []const u8) ?i64 {
    const n = cstrlenRaw(text);
    return parseInteger64Slice(text[0..n]);
}

fn isAllAsterisksSlice(text: []const u8) bool {
    const trimmed = trimAsciiSpace(text);
    if (trimmed.len == 0) return false;
    for (trimmed) |ch| {
        if (ch != '*') return false;
    }
    return true;
}

const runtimeArgCount = runtime_args.runtimeArgCount;
const runtimeArgPtrAt = runtime_args.runtimeArgPtrAt;
const runtimeArgKindAt = runtime_args.runtimeArgKindAt;
const runtimeArgLenAt = runtime_args.runtimeArgLenAt;

const InternalListWriter = struct {
    dst: [*]u8,
    width: usize,
    record_count: usize,
    rec_index: usize = 0,
    col: usize = 0,

    fn init(dst: [*]u8, width: usize, record_count: usize) InternalListWriter {
        const total = checkedMul(width, record_count) orelse 0;
        var i: usize = 0;
        while (i < total) : (i += 1) {
            dst[i] = ' ';
        }
        return .{ .dst = dst, .width = width, .record_count = record_count };
    }

    fn writeByte(self: *InternalListWriter, ch: u8) void {
        if (ch == '\n') {
            if (self.rec_index + 1 < self.record_count) {
                self.rec_index += 1;
            }
            self.col = 0;
            return;
        }

        if (self.rec_index >= self.record_count) return;
        if (self.col < self.width) {
            const base = checkedMul(self.rec_index, self.width) orelse return;
            const off = checkedAdd(base, self.col) orelse return;
            self.dst[off] = ch;
        }
        self.col += 1;
    }

    fn writeSlice(self: *InternalListWriter, text: []const u8) void {
        for (text) |ch| self.writeByte(ch);
    }
};

fn appendListI32(out: *InternalListWriter, value: c_int) void {
    var tmp: [64]u8 = @splat(0);
    _ = snprintf(&tmp[0], tmp.len, "%d", value);
    out.writeSlice(tmp[0..cstrlenRaw(tmp[0..])]);
}

fn appendListI64(out: *InternalListWriter, value: i64) void {
    var tmp: [96]u8 = @splat(0);
    _ = snprintf(&tmp[0], tmp.len, "%lld", @as(c_longlong, @intCast(value)));
    out.writeSlice(tmp[0..cstrlenRaw(tmp[0..])]);
}

fn appendListF32(out: *InternalListWriter, value: f32) void {
    if (std.math.isNan(value)) return out.writeSlice("NaN");
    if (!std.math.isFinite(value)) return out.writeSlice(if (value < 0) "-Infinity" else "Infinity");
    var tmp: [96]u8 = @splat(0);
    _ = snprintf(&tmp[0], tmp.len, "%.9g", @as(f64, @floatCast(value)));
    out.writeSlice(tmp[0..cstrlenRaw(tmp[0..])]);
}

fn appendListF64(out: *InternalListWriter, value: f64) void {
    if (std.math.isNan(value)) return out.writeSlice("NaN");
    if (!std.math.isFinite(value)) return out.writeSlice(if (value < 0) "-Infinity" else "Infinity");
    var tmp: [128]u8 = @splat(0);
    _ = snprintf(&tmp[0], tmp.len, "%.17g", value);
    out.writeSlice(tmp[0..cstrlenRaw(tmp[0..])]);
}

fn appendListC32(out: *InternalListWriter, real: f32, imag: f32) void {
    var first_buf: [64]u8 = @splat(0);
    var second_buf: [64]u8 = @splat(0);
    const first_len = io_common.formatListComplexPart(real, &first_buf);
    const second_len = io_common.formatListComplexPart(imag, &second_buf);
    if (first_len == 0 or second_len == 0) return;
    var tmp: [192]u8 = @splat(0);
    _ = snprintf(&tmp[0], tmp.len, "(%s,%s)", @as([*:0]const u8, @ptrCast(&first_buf[0])), @as([*:0]const u8, @ptrCast(&second_buf[0])));
    out.writeSlice(tmp[0..cstrlenRaw(tmp[0..])]);
}

fn appendListC64(out: *InternalListWriter, real: f64, imag: f64) void {
    var tmp: [256]u8 = @splat(0);
    _ = snprintf(&tmp[0], tmp.len, "(%.17g,%.17g)", real, imag);
    out.writeSlice(tmp[0..cstrlenRaw(tmp[0..])]);
}

fn isListDelim(ch: u8) bool {
    return isSpace(ch) or ch == ',' or ch == '(' or ch == ')';
}

fn parseListToken(record: []const u8, idx: *usize, out: []u8) c_int {
    var i = idx.*;
    while (i < record.len and isListDelim(record[i])) : (i += 1) {}
    if (i >= record.len) {
        out[0] = 0;
        idx.* = i;
        return -1;
    }

    var used: usize = 0;
    if (record[i] == '\'' or record[i] == '"') {
        const quote = record[i];
        i += 1;
        while (i < record.len) {
            const ch = record[i];
            i += 1;
            if (ch == quote) {
                if (i < record.len and record[i] == quote) {
                    if (used + 1 < out.len) {
                        out[used] = quote;
                        used += 1;
                    }
                    i += 1;
                    continue;
                }
                break;
            }
            if (used + 1 < out.len) {
                out[used] = ch;
                used += 1;
            }
        }
    } else {
        while (i < record.len and !isListDelim(record[i])) : (i += 1) {
            if (used + 1 < out.len) {
                out[used] = record[i];
                used += 1;
            }
        }
        const nan_prefix = (used == 3 and std.ascii.eqlIgnoreCase(out[0..3], "nan")) or
            (used == 4 and (out[0] == '+' or out[0] == '-') and std.ascii.eqlIgnoreCase(out[1..4], "nan"));
        if (nan_prefix and i < record.len and record[i] == '(') {
            var depth: usize = 0;
            while (i < record.len) {
                const ch = record[i];
                if (used + 1 < out.len) {
                    out[used] = ch;
                    used += 1;
                }
                i += 1;
                if (ch == '(') {
                    depth += 1;
                } else if (ch == ')') {
                    depth -= 1;
                    if (depth == 0) break;
                }
            }
        }
    }

    out[used] = 0;
    idx.* = i;
    return @intCast(used);
}

fn nextInternalListToken(
    record: *[4096]u8,
    rec_len: usize,
    src: [*]const u8,
    rec_stride: usize,
    record_count: usize,
    rec_index: *usize,
    idx: *usize,
    token: []u8,
) bool {
    while (true) {
        const used = parseListToken(record[0..rec_len], idx, token);
        if (used >= 0) return true;

        rec_index.* += 1;
        if (rec_index.* >= record_count) return false;
        const rec_offset = checkedMul(rec_index.*, rec_stride) orelse return false;
        loadInternalRecord(record, src + rec_offset, rec_len);
        idx.* = 0;
    }
}

fn loadInternalRecord(record: *[4096]u8, src: [*]const u8, record_len: usize) void {
    var i: usize = 0;
    while (i < record_len) : (i += 1) {
        record[i] = ' ';
    }
    i = 0;
    while (i < record_len) : (i += 1) {
        record[i] = src[i];
    }
    record[record_len] = 0;
}

fn addRecordOffset(base: c_int, offset: usize) ?c_int {
    if (offset > @as(usize, @intCast(std.math.maxInt(c_int)))) return null;
    const off_i32: c_int = @intCast(offset);
    const out = @addWithOverflow(base, off_i32);
    if (out[1] != 0) return null;
    return out[0];
}

fn countFormatRecords(fmt: [*:0]const u8) usize {
    var records: usize = 0;
    var i: usize = 0;
    while (fmt[i] != 0) : (i += 1) {
        if (fmt[i] == '\n') records += 1;
    }
    if (i == 0 or fmt[i - 1] != '\n') records += 1;
    if (records == 0) return 1;
    return records;
}

pub export fn col6forge_write_internal_list_v(
    buf: ?[*]u8,
    len: c_int,
    count: c_int,
    arg_ptrs: ?[*]?*anyopaque,
    arg_kinds: ?[*]const u8,
    arg_lens: ?[*]const c_int,
    arg_count: c_int,
) callconv(.c) void {
    if (buf == null or len <= 0 or count <= 0) return;

    const dst = buf.?;
    const width: usize = @intCast(len);
    const record_count: usize = @intCast(count);
    var writer = InternalListWriter.init(dst, width, record_count);

    const total = runtimeArgCount(arg_count);
    var i: usize = 0;
    while (i < total) : (i += 1) {
        const kind = runtimeArgKindAt(arg_kinds, i, total);
        const arg = runtimeArgPtrAt(arg_ptrs, i, total) orelse return;
        // A list-directed record begins with a blank when its first item is a
        // logical or character value (the blank separates it from the record
        // edge the way GNU Fortran prints it).
        if (i != 0 or kind == 'l' or kind == 's') writer.writeByte(' ');

        switch (kind) {
            'i' => {
                const ptr: *const c_int = @ptrCast(@alignCast(arg));
                appendListI32(&writer, ptr.*);
            },
            'j' => {
                const ptr: *const i64 = @ptrCast(@alignCast(arg));
                appendListI64(&writer, ptr.*);
            },
            'f' => {
                const ptr: *const f32 = @ptrCast(@alignCast(arg));
                appendListF32(&writer, ptr.*);
            },
            'd' => {
                const ptr: *const f64 = @ptrCast(@alignCast(arg));
                appendListF64(&writer, ptr.*);
            },
            'l' => {
                const ptr: *const u8 = @ptrCast(@alignCast(arg));
                writer.writeByte(if (ptr.* != 0) 'T' else 'F');
            },
            's' => {
                const len_raw = runtimeArgLenAt(arg_lens, i, total);
                const n: usize = @intCast(@max(len_raw, 0));
                if (n != 0) {
                    const text: [*]const u8 = @ptrCast(arg);
                    writer.writeSlice(text[0..n]);
                }
            },
            'c' => {
                const ptr: [*]const f32 = @ptrCast(@alignCast(arg));
                appendListC32(&writer, ptr[0], ptr[1]);
            },
            'z' => {
                const ptr: [*]const f64 = @ptrCast(@alignCast(arg));
                appendListC64(&writer, ptr[0], ptr[1]);
            },
            else => return,
        }
    }
}

pub export fn col6forge_read_internal_list_v(
    buf: ?[*]const u8,
    len: c_int,
    count: c_int,
    arg_ptrs: ?[*]?*anyopaque,
    arg_kinds: ?[*]const u8,
    arg_lens: ?[*]const c_int,
    arg_count: c_int,
    status_mode: c_int,
) callconv(.c) c_int {
    if (buf == null or len <= 0 or count <= 0) return if (status_mode != 0) 1 else 0;

    const src = buf.?;
    const rec_len: usize = @min(@as(usize, @intCast(len)), 4095);
    const rec_stride: usize = @intCast(len);
    const record_count: usize = @intCast(count);

    var record: [4096]u8 = @splat(0);
    var rec_index: usize = 0;
    var idx: usize = 0;
    loadInternalRecord(&record, src, rec_len);

    const total = runtimeArgCount(arg_count);
    var token: [4096]u8 = @splat(0);
    var arg_idx: usize = 0;
    while (arg_idx < total) : (arg_idx += 1) {
        const kind = runtimeArgKindAt(arg_kinds, arg_idx, total);
        const arg = runtimeArgPtrAt(arg_ptrs, arg_idx, total) orelse return if (status_mode != 0) 1 else 0;

        switch (kind) {
            'i' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                const out: *c_int = @ptrCast(@alignCast(arg));
                out.* = parseIntegerCString(token[0..]) orelse return if (status_mode != 0) 1 else 0;
            },
            'j' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                const out: *i64 = @ptrCast(@alignCast(arg));
                out.* = parseInteger64CString(token[0..]) orelse return if (status_mode != 0) 1 else 0;
            },
            'f' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                col6forge_normalize_exponent(asCStr(&token));
                const out: *f32 = @ptrCast(@alignCast(arg));
                out.* = @floatCast(parseFloatCString(token[0..], 0) orelse 0.0);
            },
            'd' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                col6forge_normalize_exponent(asCStr(&token));
                const out: *f64 = @ptrCast(@alignCast(arg));
                out.* = parseFloatCString(token[0..], 0) orelse return if (status_mode != 0) 1 else 0;
            },
            'l' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                const token_len: c_int = @intCast(cstrlenRaw(token[0..]));
                const out: *c_int = @ptrCast(@alignCast(arg));
                out.* = @intCast(col6forge_parse_logical_field(asConstCStr(&token), token_len));
            },
            's' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                const out: [*]u8 = @ptrCast(arg);
                const len_raw = runtimeArgLenAt(arg_lens, arg_idx, total);
                const n: usize = @intCast(@max(len_raw, 0));
                var j: usize = 0;
                while (j < n) : (j += 1) {
                    out[j] = ' ';
                }
                const token_len = cstrlenRaw(token[0..]);
                const copy_len = @min(token_len, n);
                j = 0;
                while (j < copy_len) : (j += 1) {
                    out[j] = token[j];
                }
            },
            'c' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                col6forge_normalize_exponent(asCStr(&token));
                const real_val = parseFloatCString(token[0..], 0) orelse return if (status_mode != 0) 1 else 0;
                const real = @as(f32, @floatCast(real_val));
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                col6forge_normalize_exponent(asCStr(&token));
                const imag_val = parseFloatCString(token[0..], 0) orelse return if (status_mode != 0) 1 else 0;
                const imag = @as(f32, @floatCast(imag_val));
                const out: [*]f32 = @ptrCast(@alignCast(arg));
                out[0] = real;
                out[1] = imag;
            },
            'z' => {
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                col6forge_normalize_exponent(asCStr(&token));
                const real = parseFloatCString(token[0..], 0) orelse return if (status_mode != 0) 1 else 0;
                if (!nextInternalListToken(&record, rec_len, src, rec_stride, record_count, &rec_index, &idx, token[0..])) {
                    return if (status_mode != 0) -1 else 0;
                }
                col6forge_normalize_exponent(asCStr(&token));
                const imag = parseFloatCString(token[0..], 0) orelse return if (status_mode != 0) 1 else 0;
                const out: [*]f64 = @ptrCast(@alignCast(arg));
                out[0] = real;
                out[1] = imag;
            },
            else => return if (status_mode != 0) 1 else 0,
        }
    }

    return 0;
}

const InternalRecordProvider = union(enum) {
    internal: struct {
        src: [*]const u8,
        rec_stride: usize,
    },
    direct: struct {
        unit: c_int,
        first_rec: c_int,
        recl: c_int,
    },
};

fn loadRecordForProvider(
    provider: *const InternalRecordProvider,
    rec_index: usize,
    rec_count: usize,
    rec_len: usize,
    record: *[4096]u8,
) bool {
    if (rec_index >= rec_count) return false;
    switch (provider.*) {
        .internal => |state| {
            const rec_offset = checkedMul(rec_index, state.rec_stride) orelse return false;
            loadInternalRecord(record, state.src + rec_offset, rec_len);
            return true;
        },
        .direct => |state| {
            const rec_num = addRecordOffset(state.first_rec, rec_index) orelse return false;
            const src = col6forge_direct_record_ptr_ro(state.unit, rec_num, state.recl) orelse return false;
            loadInternalRecord(record, src, rec_len);
            return true;
        },
    }
}

fn readInternalCoreWithProvider(
    provider: *const InternalRecordProvider,
    rec_len: usize,
    rec_count: usize,
    fmt_c: [*:0]const u8,
    arg_ptrs: ?[*]?*anyopaque,
    arg_kinds: ?[*]const u8,
    arg_count: c_int,
) ?c_int {
    var record: [4096]u8 = @splat(0);
    if (!loadRecordForProvider(provider, 0, rec_count, rec_len, &record)) return null;

    const total_args: usize = @intCast(@max(arg_count, 0));
    var fmt_i: usize = 0;
    var idx: usize = 0;
    var assigned: c_int = 0;
    var blank_mode: c_int = 0;
    var scale_factor: i32 = 0;
    var arg_index: usize = 0;
    var rec_index: usize = 0;

    while (fmt_c[fmt_i] != 0) {
        if (fmt_c[fmt_i] != '%') {
            if (fmt_c[fmt_i] == '\n') {
                if (fmt_c[fmt_i + 1] == 0) {
                    fmt_i += 1;
                    continue;
                }
                rec_index += 1;
                if (rec_index >= rec_count) break;
                if (!loadRecordForProvider(provider, rec_index, rec_count, rec_len, &record)) return null;
                idx = 0;
                fmt_i += 1;
                continue;
            }
            if (idx < rec_len) idx += 1;
            fmt_i += 1;
            continue;
        }

        fmt_i += 1;
        var width: c_int = 0;
        var sign: c_int = 1;
        if (fmt_c[fmt_i] == '-' or fmt_c[fmt_i] == '+') {
            sign = if (fmt_c[fmt_i] == '-') -1 else 1;
            fmt_i += 1;
        }
        while (fmt_c[fmt_i] >= '0' and fmt_c[fmt_i] <= '9') : (fmt_i += 1) {
            width = (width * 10) + @as(c_int, @intCast(fmt_c[fmt_i] - '0'));
        }
        width *= sign;
        var precision: c_int = 0;
        if (fmt_c[fmt_i] == '.') {
            fmt_i += 1;
            while (fmt_c[fmt_i] >= '0' and fmt_c[fmt_i] <= '9') : (fmt_i += 1) {
                precision = (precision * 10) + @as(c_int, @intCast(fmt_c[fmt_i] - '0'));
            }
        }
        var is_long = false;
        if (fmt_c[fmt_i] == 'l') {
            is_long = true;
            fmt_i += 1;
        }
        const conv = fmt_c[fmt_i];
        if (conv == 0) break;
        fmt_i += 1;

        if (conv == 'N') {
            blank_mode = 0;
            continue;
        }
        if (conv == 'Z') {
            blank_mode = 1;
            continue;
        }
        if (conv == 'T') {
            if (width > 0) idx = @intCast(width - 1);
            continue;
        }
        if (conv == 'R') {
            if (width > 0) idx += @intCast(width);
            continue;
        }
        if (conv == 'U') {
            if (width > 0) {
                const w: usize = @intCast(width);
                if (idx >= w) {
                    idx -= w;
                } else {
                    idx = 0;
                }
            }
            continue;
        }
        if (conv == 'P') {
            scale_factor = width;
            continue;
        }

        var field: [4096]u8 = @splat(0);
        var used: c_int = 0;
        if (width <= 0) {
            while (idx < rec_len and isSpace(record[idx])) : (idx += 1) {}
            while (idx < rec_len and !isSpace(record[idx]) and used < @as(c_int, @intCast(field.len - 1))) {
                field[@intCast(used)] = record[idx];
                used += 1;
                idx += 1;
            }
        } else {
            if (width >= @as(c_int, @intCast(field.len))) width = @as(c_int, @intCast(field.len - 1));
            var i: c_int = 0;
            while (i < width) : (i += 1) {
                if (idx < rec_len) {
                    field[@intCast(used)] = record[idx];
                    idx += 1;
                } else {
                    field[@intCast(used)] = ' ';
                }
                used += 1;
            }
        }
        field[@intCast(used)] = 0;

        const consumes_arg = conv == 'd' or conv == 'f' or conv == 'c' or conv == 'L';
        if (!consumes_arg) continue;
        if (arg_index >= total_args or arg_ptrs == null) break;

        const arg_any = arg_ptrs.?[arg_index] orelse {
            arg_index += 1;
            continue;
        };
        const kind: u8 = if (arg_kinds != null) arg_kinds.?[arg_index] else 0;
        arg_index += 1;

        if (conv == 'd' and kind == 'd') {
            col6forge_apply_blank_mode(asCStr(&field), &used, blank_mode);
            const out: *c_int = @ptrCast(@alignCast(arg_any));
            const view = field[0..@intCast(@max(used, 0))];
            if (parseIntegerSlice(view)) |parsed| {
                out.* = parsed;
            } else if (isAllAsterisksSlice(view)) {
                out.* = 0;
            } else {
                return null;
            }
            assigned += 1;
        } else if (conv == 'd' and kind == 'j') {
            col6forge_apply_blank_mode(asCStr(&field), &used, blank_mode);
            const out: *i64 = @ptrCast(@alignCast(arg_any));
            const view = field[0..@intCast(@max(used, 0))];
            if (parseInteger64Slice(view)) |parsed| {
                out.* = parsed;
            } else if (isAllAsterisksSlice(view)) {
                out.* = 0;
            } else {
                return null;
            }
            assigned += 1;
        } else if (conv == 'f' and is_long and kind == 'D') {
            col6forge_apply_blank_mode(asCStr(&field), &used, blank_mode);
            col6forge_normalize_exponent(asCStr(&field));
            const out: *f64 = @ptrCast(@alignCast(arg_any));
            const view = field[0..@intCast(@max(used, 0))];
            if (io_common.parseFortranRealFieldDetailed(view, precision)) |parsed| {
                out.* = if (parsed.explicit_exponent or scale_factor == 0)
                    parsed.value
                else
                    parsed.value * std.math.pow(f64, 10.0, @as(f64, @floatFromInt(-scale_factor)));
            } else if (isAllAsterisksSlice(view)) {
                out.* = 0.0;
            } else {
                return null;
            }
            assigned += 1;
        } else if (conv == 'f' and !is_long and kind == 'f') {
            col6forge_apply_blank_mode(asCStr(&field), &used, blank_mode);
            col6forge_normalize_exponent(asCStr(&field));
            const out: *f32 = @ptrCast(@alignCast(arg_any));
            const view = field[0..@intCast(@max(used, 0))];
            if (io_common.parseFortranRealFieldDetailed(view, precision)) |parsed| {
                const value = if (parsed.explicit_exponent or scale_factor == 0)
                    parsed.value
                else
                    parsed.value * std.math.pow(f64, 10.0, @as(f64, @floatFromInt(-scale_factor)));
                out.* = @floatCast(value);
            } else if (isAllAsterisksSlice(view)) {
                out.* = 0.0;
            } else {
                return null;
            }
            assigned += 1;
        } else if (conv == 'c' and kind == 'c') {
            const out: [*]u8 = @ptrCast(arg_any);
            if (width > 0) {
                const w: usize = @intCast(width);
                var i: usize = 0;
                while (i < w) : (i += 1) {
                    out[i] = ' ';
                }
                if (used > width) used = width;
            }
            if (used > 0) {
                const n: usize = @intCast(used);
                var i: usize = 0;
                while (i < n) : (i += 1) {
                    out[i] = field[i];
                }
            }
            assigned += 1;
        } else if (conv == 'L' and kind == 'L') {
            const out: *c_int = @ptrCast(@alignCast(arg_any));
            out.* = @intCast(col6forge_parse_logical_field(asConstCStr(&field), used));
            assigned += 1;
        }
    }

    return assigned;
}

pub export fn col6forge_read_internal_core(
    buf: ?[*]const u8,
    len: c_int,
    count: c_int,
    fmt: ?[*:0]const u8,
    arg_ptrs: ?[*]?*anyopaque,
    arg_kinds: ?[*]const u8,
    arg_count: c_int,
) callconv(.c) c_int {
    if (buf == null or len <= 0 or count <= 0 or fmt == null) return 0;

    const rec_len: usize = @min(@as(usize, @intCast(len)), 4095);
    const rec_count: usize = @intCast(count);
    const provider = InternalRecordProvider{
        .internal = .{
            .src = buf.?,
            .rec_stride = @intCast(len),
        },
    };
    return readInternalCoreWithProvider(&provider, rec_len, rec_count, fmt.?, arg_ptrs, arg_kinds, arg_count) orelse 0;
}

pub export fn col6forge_read_direct_internal_core(
    unit: c_int,
    rec: c_int,
    recl: c_int,
    fmt: ?[*:0]const u8,
    arg_ptrs: ?[*]?*anyopaque,
    arg_kinds: ?[*]const u8,
    arg_count: c_int,
    status_mode: c_int,
) callconv(.c) c_int {
    if (rec <= 0 or recl <= 0 or fmt == null) return if (status_mode != 0) 1 else 0;

    const fmt_c = fmt.?;
    const record_count = countFormatRecords(fmt_c);
    const provider = InternalRecordProvider{
        .direct = .{
            .unit = unit,
            .first_rec = rec,
            .recl = recl,
        },
    };
    const rec_len: usize = @min(@as(usize, @intCast(recl)), 4095);

    const assigned = readInternalCoreWithProvider(
        &provider,
        rec_len,
        record_count,
        fmt_c,
        arg_ptrs,
        arg_kinds,
        arg_count,
    ) orelse return if (status_mode != 0) -1 else 0;

    const last_rec = addRecordOffset(rec, record_count - 1) orelse return if (status_mode != 0) 1 else 0;
    col6forge_direct_record_commit(unit, last_rec);
    if (status_mode != 0) return 0;
    return assigned;
}

const InternalTabMarker = struct {
    next: usize,
    kind: u8,
    value: usize,
};

fn parseInternalTabMarker(src: []const u8, start: usize) ?InternalTabMarker {
    if (start >= src.len or src[start] != 0x01) return null;
    if (start + 3 > src.len) return null;

    const kind = src[start + 1];
    if (kind != 'T' and kind != 'R' and kind != 'L' and kind != 'S') return null;

    var i: usize = start + 2;
    var value: usize = 0;
    var saw_digit = false;
    while (i < src.len and src[i] != 0x02) : (i += 1) {
        const ch = src[i];
        if (ch < '0' or ch > '9') return null;
        saw_digit = true;
        const mul_value = @mulWithOverflow(value, 10);
        if (mul_value[1] != 0) {
            value = ~@as(usize, 0);
            continue;
        }
        const digit = @as(usize, ch - '0');
        const next_value = @addWithOverflow(mul_value[0], digit);
        if (next_value[1] != 0) {
            value = ~@as(usize, 0);
            continue;
        }
        value = next_value[0];
    }

    if (!saw_digit) return null;
    if (i >= src.len or src[i] != 0x02) return null;
    return .{ .next = i + 1, .kind = kind, .value = value };
}

fn writeInternalMarkedSlice(dst: [*]u8, len: usize, src: []const u8) void {
    var i: usize = 0;
    while (i < len) : (i += 1) {
        dst[i] = ' ';
    }

    var col: usize = 0;
    i = 0;
    while (i < src.len) {
        const ch = src[i];
        if (ch == 0x01) {
            if (parseInternalTabMarker(src, i)) |marker| {
                switch (marker.kind) {
                    'S' => {
                        var spaces = marker.value;
                        while (spaces > 0) : (spaces -= 1) {
                            if (col < len) dst[col] = ' ';
                            col = checkedAdd(col, 1) orelse len;
                        }
                    },
                    'T' => col = if (marker.value > 0) marker.value - 1 else 0,
                    'R' => col = checkedAdd(col, marker.value) orelse len,
                    'L' => {
                        if (col > marker.value) {
                            col -= marker.value;
                        } else {
                            col = 0;
                        }
                    },
                    else => {},
                }
                i = marker.next;
                continue;
            }
        }
        if (col < len) {
            // A plain space is padding: it never overwrites earlier output. A
            // space that the format itself carries (a quoted literal) arrives as
            // the S marker and does overwrite, which is the difference gfortran
            // makes between 1x and " ".
            if (ch == ' ' and dst[col] != ' ') {
                // keep what is there
            } else {
                dst[col] = ch;
            }
        }
        col = checkedAdd(col, 1) orelse len;
        i += 1;
    }
}

test "writeInternalMarkedSlice treats invalid marker as literal data" {
    var out: [6]u8 = undefined;
    const src = "\x01A12\x02X";
    writeInternalMarkedSlice(&out, out.len, src);
    try std.testing.expectEqual(@as(u8, 0x01), out[0]);
    try std.testing.expectEqual(@as(u8, 'A'), out[1]);
    try std.testing.expectEqual(@as(u8, '1'), out[2]);
    try std.testing.expectEqual(@as(u8, '2'), out[3]);
    try std.testing.expectEqual(@as(u8, 0x02), out[4]);
    try std.testing.expectEqual(@as(u8, 'X'), out[5]);
}

test "writeInternalMarkedSlice ignores oversized relative tab" {
    var out: [4]u8 = undefined;
    const src = "\x01R184467440737095516161844674407370955161\x02X";
    writeInternalMarkedSlice(&out, out.len, src);
    try std.testing.expectEqualSlices(u8, "    ", out[0..]);
}

test "read internal core treats blank fixed-width integer fields as zero" {
    var record = [_]u8{
        '4', '4', ' ', ' ', ' ', ' ', ' ',
        '2', '9', ' ', ' ', ' ', ' ', ' ',
        '4', '5', ' ', ' ', ' ', ' ', ' ',
    };
    const fmt = "%7d%7d%7d%7d%7d%7d%7d%7d%7d%7d%7d%7d";

    var values: [12]c_int = @splat(0);
    var ptrs: [12]?*anyopaque = undefined;
    var kinds: [12]u8 = @splat('d');
    for (&values, 0..) |*value, idx| {
        ptrs[idx] = @ptrCast(value);
    }

    const status = col6forge_read_internal_core(&record, record.len, 1, fmt, &ptrs, &kinds, values.len);
    try std.testing.expectEqual(@as(c_int, 12), status);
    try std.testing.expectEqual(@as(c_int, 44), values[0]);
    try std.testing.expectEqual(@as(c_int, 29), values[1]);
    try std.testing.expectEqual(@as(c_int, 45), values[2]);
    for (values[3..]) |value| {
        try std.testing.expectEqual(@as(c_int, 0), value);
    }
}

pub export fn col6forge_write_internal_core(buf: ?[*]u8, len: c_int, src: ?[*:0]const u8) callconv(.c) void {
    if (buf == null or src == null or len <= 0) return;

    const dst = buf.?;
    const in = src.?;
    const width: usize = @intCast(len);

    var line_len: usize = 0;
    while (in[line_len] != 0 and in[line_len] != '\n') : (line_len += 1) {}
    writeInternalMarkedSlice(dst, width, in[0..line_len]);
}

pub export fn col6forge_write_internal_n_core(buf: ?[*]u8, len: c_int, count: c_int, src: ?[*:0]const u8) callconv(.c) void {
    if (buf == null or src == null or len <= 0 or count <= 0) return;

    const dst = buf.?;
    const in = src.?;
    const width: usize = @intCast(len);
    const record_count: usize = @intCast(count);

    var cursor: usize = 0;
    var rec: usize = 0;
    while (rec < record_count) {
        var line_len: usize = 0;
        while (true) : (line_len += 1) {
            const scan_idx = checkedAdd(cursor, line_len) orelse return;
            const ch = in[scan_idx];
            if (ch == 0 or ch == '\n') break;
        }

        const out_offset = checkedMul(rec, width) orelse return;
        const out = dst + out_offset;
        const line_end = checkedAdd(cursor, line_len) orelse return;
        writeInternalMarkedSlice(out, width, in[cursor..line_end]);

        if (in[line_end] == 0) {
            break;
        }

        cursor = checkedAdd(line_end, 1) orelse return;
        rec += 1;
        if (in[cursor] == 0) {
            if (rec < record_count) {
                const blank_offset = checkedMul(rec, width) orelse return;
                const blank = dst + blank_offset;
                var i: usize = 0;
                while (i < width) : (i += 1) {
                    blank[i] = ' ';
                }
            }
            break;
        }
    }
}

test "internal io helpers detect overflow" {
    try std.testing.expectEqual(@as(usize, 42), checkedMul(6, 7).?);
    try std.testing.expectEqual(@as(usize, 43), checkedAdd(40, 3).?);
    try std.testing.expect(checkedMul(std.math.maxInt(usize), 2) == null);
    try std.testing.expect(checkedAdd(std.math.maxInt(usize), 1) == null);
}
