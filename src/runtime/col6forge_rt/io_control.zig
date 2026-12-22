const std = @import("std");
const io_unit_manager = @import("io_unit_manager.zig");
const runtime_text = @import("runtime_text.zig");
const zig_compat = @import("zig_compat.zig");
const COL6FORGE_FILENAME_MAX = 4096;

extern fn remove(pathname: [*:0]const u8) c_int;
extern fn fseek(stream: *FILE, offset: c_long, origin: c_int) c_int;
extern fn fread(ptr: ?*anyopaque, size: usize, nitems: usize, stream: *FILE) usize;
extern fn fwrite(ptr: ?*const anyopaque, size: usize, nitems: usize, stream: *FILE) usize;
extern fn snprintf(str: [*c]u8, n: usize, format: [*:0]const u8, ...) c_int;

const FILE = opaque {};

extern fn unit_filename(unit: c_int, buf: ?[*]u8, len: usize) void;
extern fn col6forge_trim_filename(file: ?[*]const u8, file_len: c_int, out: ?[*]u8, out_len: usize) void;
extern fn col6forge_store_char(dst: ?[*]u8, len: c_int, src: [*:0]const u8) void;
extern fn col6forge_open_direct(unit: c_int, recl: c_int) void;
extern fn col6forge_inquire_direct(unit: c_int, recl: ?*c_int, nextrec: ?*c_int) void;
extern fn col6forge_unformatted_rewind(unit: c_int) c_int;
extern fn col6forge_unformatted_backspace(unit: c_int) c_int;
extern fn col6forge_unformatted_endfile(unit: c_int) c_int;
extern fn col6forge_record_store_reset(unit: c_int) void;
extern fn col6forge_record_store_close(unit: c_int, status: c_int) void;
extern fn col6forge_line_output_release_cached(unit: c_int) void;
extern fn col6forge_unit_stream_invalidate(unit: c_int) void;
extern fn col6forge_unit_stream_acquire_read(unit: c_int, out_stream: ?*?*anyopaque, out_start_pos: ?*c_long) c_int;
extern fn col6forge_unit_stream_release_read(unit: c_int, stream: ?*anyopaque, start_pos: c_long, commit_pos: c_int) void;
extern fn col6forge_unit_stream_set_pos(unit: c_int, pos: c_long) c_int;
extern fn col6forge_unit_stream_get_pos(unit: c_int, out: ?*c_long) c_int;

pub export fn col6forge_open_unit_copy_filename(unit: c_int, out: ?[*]u8, len: usize) callconv(.c) c_int {
    return io_unit_manager.openCopyFilename(unit, out, len);
}

pub export fn col6forge_open_unit_is_open(unit: c_int) callconv(.c) c_int {
    return io_unit_manager.openIsOpen(unit);
}

/// Unit 5 (and the legacy unit 0) is stdin unless it was explicitly opened.
/// Formatted and list-directed reads share this rule; it lives here because it
/// only queries the unit-manager open table.
pub fn defaultInputUnitUsesStdin(unit: c_int) bool {
    if (unit != 5 and unit != 0) return false;
    if (col6forge_open_unit_is_open(unit) == 0) return true;

    var filename_buf: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
    return col6forge_open_unit_copy_filename(unit, &filename_buf, filename_buf.len) == 0;
}

pub export fn col6forge_open_unit_access_code(unit: c_int) callconv(.c) c_int {
    return io_unit_manager.openAccessCode(unit);
}

pub export fn col6forge_open_unit_form_code(unit: c_int) callconv(.c) c_int {
    return io_unit_manager.openFormCode(unit);
}

pub export fn col6forge_open_unit_blank_code(unit: c_int) callconv(.c) c_int {
    return io_unit_manager.openBlankCode(unit);
}

pub export fn col6forge_unit_pos_get(unit: c_int, out: ?*c_long) callconv(.c) c_int {
    return io_unit_manager.posGet(unit, out);
}

pub export fn col6forge_unit_pos_set(unit: c_int, pos: c_long) callconv(.c) void {
    io_unit_manager.posSet(unit, pos);
}

pub export fn col6forge_unit_pos_clear(unit: c_int) callconv(.c) void {
    io_unit_manager.posClear(unit);
}

const asConstCStr = runtime_text.asConstCStr;

fn cstrSlice(value: [*:0]const u8) []const u8 {
    return std.mem.span(value);
}

const BACKSPACE_SCAN_BLOCK_BYTES: usize = 4096;

fn isLineSep(ch: u8) bool {
    return ch == '\n' or ch == '\r';
}

fn scanBackspaceTarget(file: *FILE, start_pos: c_long) ?c_long {
    if (start_pos <= 0) return 0;

    const max_c_long: usize = @intCast(std.math.maxInt(c_long));
    var cursor: usize = @intCast(start_pos);
    var block: [BACKSPACE_SCAN_BLOCK_BYTES]u8 = undefined;
    var trim_line_end = true;

    while (cursor > 0) {
        const chunk_start: usize = if (cursor > block.len) cursor - block.len else 0;
        const chunk_len: usize = cursor - chunk_start;
        if (chunk_start > max_c_long) return null;
        if (fseek(file, @intCast(chunk_start), 0) != 0) return null;
        const read_n = fread(&block, 1, chunk_len, file);
        if (read_n != chunk_len) return null;

        var j = read_n;
        while (j > 0) {
            j -= 1;
            const ch = block[j];
            if (trim_line_end) {
                if (isLineSep(ch)) continue;
                trim_line_end = false;
            }
            if (isLineSep(ch)) {
                const target = chunk_start + j + 1;
                if (target > max_c_long) return null;
                return @intCast(target);
            }
        }
        cursor = chunk_start;
    }

    return 0;
}

fn col6forgeFileExists(name: [*:0]const u8) bool {
    if (name[0] == 0) return false;
    return zig_compat.fileExists(cstrSlice(name));
}

fn toUpperAscii(ch: u8) u8 {
    if (ch >= 'a' and ch <= 'z') return ch - 32;
    return ch;
}

fn isAsciiSpace(ch: u8) bool {
    return ch == ' ' or ch == '\t';
}

fn trimControlRange(text: ?[*]const u8, len: c_int) struct { start: usize, end: usize } {
    if (text == null or len <= 0) return .{ .start = 0, .end = 0 };
    const n: usize = @intCast(len);
    var start: usize = 0;
    while (start < n and isAsciiSpace(text.?[start])) : (start += 1) {}
    var end = n;
    while (end > start and isAsciiSpace(text.?[end - 1])) : (end -= 1) {}
    return .{ .start = start, .end = end };
}

fn controlEqIgnoreCase(text: ?[*]const u8, len: c_int, token_upper: []const u8) bool {
    const range = trimControlRange(text, len);
    if (range.end <= range.start) return false;
    const used = range.end - range.start;
    if (used != token_upper.len) return false;
    var i: usize = 0;
    while (i < used) : (i += 1) {
        if (toUpperAscii(text.?[range.start + i]) != token_upper[i]) return false;
    }
    return true;
}

/// 0 = sequential, 1 = direct, 2 = stream (Fortran 2003).
fn decodeAccess(text: ?[*]const u8, len: c_int, default: c_int) c_int {
    if (controlEqIgnoreCase(text, len, "DIRECT")) return 1;
    if (controlEqIgnoreCase(text, len, "SEQUENTIAL")) return 0;
    if (controlEqIgnoreCase(text, len, "STREAM")) return 2;
    return default;
}

fn decodeForm(text: ?[*]const u8, len: c_int, default: c_int) c_int {
    if (controlEqIgnoreCase(text, len, "UNFORMATTED")) return 1;
    if (controlEqIgnoreCase(text, len, "FORMATTED")) return 0;
    return default;
}

fn decodeBlank(text: ?[*]const u8, len: c_int, default: c_int) c_int {
    if (controlEqIgnoreCase(text, len, "NULL")) return 1;
    if (controlEqIgnoreCase(text, len, "ZERO")) return 2;
    return default;
}

fn decodeOpenStatus(text: ?[*]const u8, len: c_int, default: c_int) c_int {
    if (controlEqIgnoreCase(text, len, "UNKNOWN")) return 0;
    if (controlEqIgnoreCase(text, len, "OLD")) return 1;
    if (controlEqIgnoreCase(text, len, "NEW")) return 2;
    if (controlEqIgnoreCase(text, len, "SCRATCH")) return 3;
    if (controlEqIgnoreCase(text, len, "REPLACE")) return 4;
    return default;
}

fn decodeCloseStatus(text: ?[*]const u8, len: c_int, default: c_int) c_int {
    if (controlEqIgnoreCase(text, len, "KEEP")) return 1;
    if (controlEqIgnoreCase(text, len, "DELETE")) return 2;
    return default;
}

fn openImpl(unit: c_int, file: ?[*]const u8, file_len: c_int, access: c_int, form: c_int, blank: c_int, status: c_int) c_int {
    if (io_unit_manager.openReserve(unit) == 0) return 1;

    var resolved_name: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
    if (io_unit_manager.prepareOpenFilename(unit, file, file_len, status, &resolved_name) == 0) return 1;

    // Reopening a unit must drop any cached read/write stream handles.
    col6forge_line_output_release_cached(unit);
    col6forge_unit_stream_invalidate(unit);
    _ = col6forge_unit_stream_set_pos(unit, 0);
    col6forge_record_store_reset(unit);

    const resolved_len: c_int = @intCast(cstrSlice(asConstCStr(&resolved_name)).len);
    io_unit_manager.openSet(unit, &resolved_name, resolved_len, access, form, blank, status);
    return 0;
}

pub export fn col6forge_open(unit: c_int, file: ?[*]const u8, file_len: c_int, access: c_int, form: c_int, blank: c_int, status: c_int) callconv(.c) void {
    _ = openImpl(unit, file, file_len, access, form, blank, status);
}

pub export fn col6forge_open_ex(
    unit: c_int,
    file: ?[*]const u8,
    file_len: c_int,
    access: ?[*]const u8,
    access_len: c_int,
    form: ?[*]const u8,
    form_len: c_int,
    blank: ?[*]const u8,
    blank_len: c_int,
    status: ?[*]const u8,
    status_len: c_int,
    recl: c_int,
    has_recl: c_int,
) callconv(.c) c_int {
    const access_default: c_int = if (has_recl != 0) 1 else 0;
    const access_code = decodeAccess(access, access_len, access_default);
    const form_code = decodeForm(form, form_len, if (access_code == 2) 1 else 0);
    const blank_code = decodeBlank(blank, blank_len, 0);
    const status_code = decodeOpenStatus(status, status_len, 0);

    if (openImpl(unit, file, file_len, access_code, form_code, blank_code, status_code) != 0) return 1;
    if (access_code == 1 and has_recl != 0 and recl > 0) {
        col6forge_open_direct(unit, recl);
    }
    return 0;
}

/// OPEN with NEWUNIT allocates an unused negative unit and returns it, or 0
/// when no unit could be opened. Kept separate from open_ex so existing callers
/// keep their status-only ABI.
pub export fn col6forge_open_newunit_ex(
    file: ?[*]const u8,
    file_len: c_int,
    access: ?[*]const u8,
    access_len: c_int,
    form: ?[*]const u8,
    form_len: c_int,
    blank: ?[*]const u8,
    blank_len: c_int,
    status: ?[*]const u8,
    status_len: c_int,
    recl: c_int,
    has_recl: c_int,
) callconv(.c) c_int {
    const access_default: c_int = if (has_recl != 0) 1 else 0;
    const access_code = decodeAccess(access, access_len, access_default);
    const form_code = decodeForm(form, form_len, if (access_code == 2) 1 else 0);
    const blank_code = decodeBlank(blank, blank_len, 0);
    const status_code = decodeOpenStatus(status, status_len, 0);
    var candidate: c_int = -10;
    while (candidate > std.math.minInt(c_int)) : (candidate -= 1) {
        if (col6forge_open_unit_is_open(candidate) == 0) break;
    }
    if (candidate == std.math.minInt(c_int)) return 0;
    if (openImpl(candidate, file, file_len, access_code, form_code, blank_code, status_code) != 0) return 0;
    if (access_code == 1 and has_recl != 0 and recl > 0) col6forge_open_direct(candidate, recl);
    return candidate;
}

pub export fn col6forge_close(unit: c_int, status: c_int) callconv(.c) void {
    var delete_name: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
    var delete_ready = false;
    const delete_requested = status == 2 or io_unit_manager.openIsScratch(unit) != 0;

    // Closing a unit must invalidate shared stream handles first.
    col6forge_line_output_release_cached(unit);
    col6forge_unit_stream_invalidate(unit);
    _ = col6forge_unit_stream_set_pos(unit, 0);
    col6forge_record_store_close(unit, status);

    if (delete_requested) {
        delete_ready = io_unit_manager.openCopyFilename(unit, &delete_name, delete_name.len) != 0;
        if (!delete_ready) {
            _ = snprintf(&delete_name, delete_name.len, "fort.%d", unit);
            delete_name[delete_name.len - 1] = 0;
            delete_ready = true;
        }
    }

    io_unit_manager.openClear(unit);
    if (delete_requested and !delete_ready) {
        _ = snprintf(&delete_name, delete_name.len, "fort.%d", unit);
        delete_name[delete_name.len - 1] = 0;
        delete_ready = true;
    }

    if (delete_requested and delete_ready and delete_name[0] != 0) {
        _ = remove(asConstCStr(&delete_name));
    }
}

pub export fn col6forge_close_ex(unit: c_int, status: ?[*]const u8, status_len: c_int) callconv(.c) c_int {
    const status_code = decodeCloseStatus(status, status_len, 0);
    col6forge_close(unit, status_code);
    return 0;
}

pub export fn col6forge_inquire_unit(
    unit: c_int,
    iostat: ?*c_int,
    exist: ?*u8,
    opened: ?*u8,
    number: ?*c_int,
    access: ?[*]u8,
    access_len: c_int,
    sequential: ?[*]u8,
    sequential_len: c_int,
    direct: ?[*]u8,
    direct_len: c_int,
    form: ?[*]u8,
    form_len: c_int,
    formatted: ?[*]u8,
    formatted_len: c_int,
    unformatted: ?[*]u8,
    unformatted_len: c_int,
    blank: ?[*]u8,
    blank_len: c_int,
    recl: ?*c_int,
    nextrec: ?*c_int,
    pos: ?*c_long,
) callconv(.c) void {
    if (iostat) |v| v.* = 0;
    // INQUIRE positions are 1-based; the cursor keeps a byte offset.
    if (pos) |v| {
        var cursor: c_long = 0;
        v.* = if (io_unit_manager.getPos(unit, &cursor) != 0) cursor + 1 else 0;
    }
    var meta: io_unit_manager.OpenMeta = .{
        .opened = 0,
        .access = 0,
        .form = 0,
        .blank = 0,
    };
    var filename: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);

    _ = io_unit_manager.openGetMeta(unit, &meta);
    _ = io_unit_manager.openCopyFilename(unit, &filename, filename.len);
    const is_open = meta.opened != 0;
    const access_code = meta.access;
    const form_code = meta.form;
    const blank_code = meta.blank;

    if (exist) |v| {
        if (is_open) {
            v.* = 1;
        } else if (filename[0] != 0) {
            v.* = if (col6forgeFileExists(asConstCStr(&filename))) 1 else 0;
        } else {
            var name: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
            unit_filename(unit, &name, name.len);
            v.* = if (col6forgeFileExists(asConstCStr(&name))) 1 else 0;
        }
    }
    if (opened) |v| v.* = if (is_open) 1 else 0;
    if (number) |v| v.* = unit;

    const access_str: [*:0]const u8 = if (is_open) (switch (access_code) {
        1 => "DIRECT",
        2 => "STREAM",
        else => "SEQUENTIAL",
    }) else "UNKNOWN";
    const seq_str: [*:0]const u8 = if (is_open) (if (access_code != 0) "NO" else "YES") else "UNKNOWN";
    const dir_str: [*:0]const u8 = if (is_open) (if (access_code == 1) "YES" else "NO") else "UNKNOWN";
    const form_str: [*:0]const u8 = if (is_open) (if (form_code == 1) "UNFORMATTED" else "FORMATTED") else "UNKNOWN";
    const fmt_str: [*:0]const u8 = if (is_open) (if (form_code == 1) "NO" else "YES") else "UNKNOWN";
    const unf_str: [*:0]const u8 = if (is_open) (if (form_code == 1) "YES" else "NO") else "UNKNOWN";
    const blank_str: [*:0]const u8 = if (is_open) (if (blank_code == 2) "ZERO" else "NULL") else "UNKNOWN";
    col6forge_store_char(access, access_len, access_str);
    col6forge_store_char(sequential, sequential_len, seq_str);
    col6forge_store_char(direct, direct_len, dir_str);
    col6forge_store_char(form, form_len, form_str);
    col6forge_store_char(formatted, formatted_len, fmt_str);
    col6forge_store_char(unformatted, unformatted_len, unf_str);
    col6forge_store_char(blank, blank_len, blank_str);

    if (is_open and access_code == 1) {
        var recl_local: c_int = 0;
        var nextrec_local: c_int = 1;
        col6forge_inquire_direct(unit, &recl_local, &nextrec_local);
        if (recl) |v| v.* = recl_local;
        if (nextrec) |v| v.* = nextrec_local;
    } else {
        if (recl) |v| v.* = 0;
        if (nextrec) |v| v.* = 0;
    }
}

pub export fn col6forge_inquire_file(
    file: ?[*]const u8,
    file_len: c_int,
    iostat: ?*c_int,
    exist: ?*u8,
    opened: ?*u8,
    number: ?*c_int,
    access: ?[*]u8,
    access_len: c_int,
    sequential: ?[*]u8,
    sequential_len: c_int,
    direct: ?[*]u8,
    direct_len: c_int,
    form: ?[*]u8,
    form_len: c_int,
    formatted: ?[*]u8,
    formatted_len: c_int,
    unformatted: ?[*]u8,
    unformatted_len: c_int,
    blank: ?[*]u8,
    blank_len: c_int,
    recl: ?*c_int,
    nextrec: ?*c_int,
) callconv(.c) void {
    if (iostat) |v| v.* = 0;

    var name: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
    col6forge_trim_filename(file, file_len, &name, name.len);

    var found_unit: c_int = -1;
    _ = io_unit_manager.openFindUnitByFilename(file, file_len, &found_unit);

    if (found_unit >= 0) {
        col6forge_inquire_unit(found_unit, iostat, exist, opened, number, access, access_len, sequential, sequential_len, direct, direct_len, form, form_len, formatted, formatted_len, unformatted, unformatted_len, blank, blank_len, recl, nextrec, null);
        return;
    }

    const exists = col6forgeFileExists(asConstCStr(&name));
    if (exist) |v| v.* = if (exists) 1 else 0;
    if (opened) |v| v.* = 0;
    if (number) |v| v.* = 0;
    col6forge_store_char(access, access_len, "UNKNOWN");
    col6forge_store_char(sequential, sequential_len, "UNKNOWN");
    col6forge_store_char(direct, direct_len, "UNKNOWN");
    col6forge_store_char(form, form_len, "UNKNOWN");
    col6forge_store_char(formatted, formatted_len, "UNKNOWN");
    col6forge_store_char(unformatted, unformatted_len, "UNKNOWN");
    col6forge_store_char(blank, blank_len, "UNKNOWN");
    if (recl) |v| v.* = 0;
    if (nextrec) |v| v.* = 0;
}

pub export fn col6forge_rewind(unit: c_int) callconv(.c) c_int {
    // Unformatted backend returns non-zero when it handled rewind locally.
    if (col6forge_unformatted_rewind(unit) != 0) return 0;
    if (col6forge_unit_stream_set_pos(unit, 0) == 0) {
        col6forge_unit_pos_clear(unit);
        return 0;
    }
    return 1;
}

/// A REC= specifier is meaningless on a stream unit; report the GNU Fortran
/// status and message instead of letting the direct record path fail obscurely.
pub export fn col6forge_stream_rec_guard(unit: c_int) callconv(.c) c_int {
    if (io_unit_manager.openAccessCode(unit) != 2) return 0;
    io_unit_manager.setErrorMessage(unit, "Record number not allowed for stream access data transfer");
    return 5001;
}

pub export fn col6forge_unit_error_message(unit: c_int, out: ?[*]u8, len: c_int) callconv(.c) c_int {
    if (out == null or len <= 0) return 0;
    return @intCast(io_unit_manager.copyErrorMessage(unit, out.?, @intCast(len)));
}

pub export fn col6forge_backspace(unit: c_int) callconv(.c) c_int {
    // An unformatted stream file has no records to step back over.
    if (io_unit_manager.openAccessCode(unit) == 2 and io_unit_manager.openFormCode(unit) == 1) {
        io_unit_manager.setErrorMessage(unit, "Cannot BACKSPACE an unformatted stream file");
        return 1;
    }
    // Unformatted backend returns non-zero when it handled backspace locally.
    if (col6forge_unformatted_backspace(unit) != 0) return 0;
    var raw: ?*anyopaque = null;
    var start_pos: c_long = 0;
    if (col6forge_unit_stream_acquire_read(unit, &raw, &start_pos) == 0) {
        var pos: c_long = 0;
        _ = col6forge_unit_stream_get_pos(unit, &pos);
        if (pos <= 0) col6forge_unit_pos_clear(unit);
        return 0;
    }

    const stream: *FILE = @ptrCast(@alignCast(raw.?));
    const target = scanBackspaceTarget(stream, start_pos) orelse {
        col6forge_unit_stream_release_read(unit, @ptrCast(stream), start_pos, 0);
        return 1;
    };
    col6forge_unit_stream_release_read(unit, @ptrCast(stream), target, 0);
    return 0;
}

pub export fn col6forge_endfile(unit: c_int) callconv(.c) c_int {
    // Unformatted backend returns non-zero when it handled endfile locally.
    if (col6forge_unformatted_endfile(unit) != 0) return 0;
    if (col6forge_open_unit_is_open(unit) == 0) return 0;
    var name_buf: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
    if (col6forge_open_unit_copy_filename(unit, &name_buf, name_buf.len) == 0) return 0;
    const name_len = zLen(&name_buf);
    if (name_len == 0) return 0;
    col6forge_line_output_release_cached(unit);
    col6forge_unit_stream_invalidate(unit);
    var pos: c_long = 0;
    if (col6forge_unit_stream_get_pos(unit, &pos) == 0) return 0;
    const io = zig_compat.io();
    const file = std.Io.Dir.cwd().openFile(io, name_buf[0..name_len], .{ .mode = .read_write }) catch return 1;
    defer file.close(io);
    file.setLength(io, @intCast(pos)) catch return 1;
    return 0;
}

fn zLen(buf: []const u8) usize {
    var i: usize = 0;
    while (i < buf.len and buf[i] != 0) : (i += 1) {}
    return i;
}

test "open state supports negative and large unit numbers" {
    const neg_unit: c_int = -17;
    const big_unit: c_int = 1000;
    const neg_name = "neg_unit_runtime.tmp";
    const big_name = "big_unit_runtime.tmp";
    defer std.Io.Dir.cwd().deleteFile(std.testing.io, neg_name) catch {};
    defer std.Io.Dir.cwd().deleteFile(std.testing.io, big_name) catch {};

    col6forge_open(neg_unit, neg_name.ptr, @intCast(neg_name.len), 0, 0, 0, 0);
    col6forge_open(big_unit, big_name.ptr, @intCast(big_name.len), 0, 0, 2, 0);

    try std.testing.expectEqual(@as(c_int, 1), col6forge_open_unit_is_open(neg_unit));
    try std.testing.expectEqual(@as(c_int, 1), col6forge_open_unit_is_open(big_unit));
    try std.testing.expectEqual(@as(c_int, 2), col6forge_open_unit_blank_code(big_unit));

    var copy_neg: [64]u8 = @splat(0);
    var copy_big: [64]u8 = @splat(0);
    try std.testing.expectEqual(@as(c_int, 1), col6forge_open_unit_copy_filename(neg_unit, &copy_neg, copy_neg.len));
    try std.testing.expectEqual(@as(c_int, 1), col6forge_open_unit_copy_filename(big_unit, &copy_big, copy_big.len));
    try std.testing.expectEqualStrings(neg_name, copy_neg[0..zLen(&copy_neg)]);
    try std.testing.expectEqualStrings(big_name, copy_big[0..zLen(&copy_big)]);

    var resolved_neg: [64]u8 = @splat(0);
    var resolved_big: [64]u8 = @splat(0);
    unit_filename(neg_unit, &resolved_neg, resolved_neg.len);
    unit_filename(big_unit, &resolved_big, resolved_big.len);
    try std.testing.expectEqualStrings(neg_name, resolved_neg[0..zLen(&resolved_neg)]);
    try std.testing.expectEqualStrings(big_name, resolved_big[0..zLen(&resolved_big)]);

    col6forge_close(neg_unit, 0);
    col6forge_close(big_unit, 0);
    try std.testing.expectEqual(@as(c_int, 0), col6forge_open_unit_is_open(neg_unit));
    try std.testing.expectEqual(@as(c_int, 0), col6forge_open_unit_is_open(big_unit));
}

test "open status enforces creation preservation replacement and scratch cleanup" {
    const testing = std.testing;
    const allocator = testing.allocator;
    const io = testing.io;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const dir_path = try tmp.dir.realPathFileAlloc(io, ".", allocator);
    defer allocator.free(dir_path);
    const path = try std.fs.path.join(allocator, &.{ dir_path, "status.dat" });
    defer allocator.free(path);
    const old = "OLD";
    const new = "NEW";
    const replace = "REPLACE";
    const scratch = "SCRATCH";

    try testing.expectEqual(@as(c_int, 1), col6forge_open_ex(210, path.ptr, @intCast(path.len), null, 0, null, 0, null, 0, old.ptr, @intCast(old.len), 0, 0));
    try testing.expectError(error.FileNotFound, std.Io.Dir.cwd().access(io, path, .{}));

    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = "abcdef" });
    try testing.expectEqual(@as(c_int, 1), col6forge_open_ex(210, path.ptr, @intCast(path.len), null, 0, null, 0, null, 0, new.ptr, @intCast(new.len), 0, 0));
    const preserved = try std.Io.Dir.cwd().readFileAlloc(io, path, allocator, .limited(32));
    defer allocator.free(preserved);
    try testing.expectEqualStrings("abcdef", preserved);

    try testing.expectEqual(@as(c_int, 0), col6forge_open_ex(210, path.ptr, @intCast(path.len), null, 0, null, 0, null, 0, old.ptr, @intCast(old.len), 0, 0));
    var raw: ?*anyopaque = null;
    var start_pos: c_long = 0;
    try testing.expectEqual(@as(c_int, 1), io_unit_manager.acquire(210, &raw, &start_pos, true));
    const replacement = "Z";
    const stream: *FILE = @ptrCast(@alignCast(raw.?));
    try testing.expectEqual(@as(usize, 1), fwrite(replacement.ptr, 1, replacement.len, stream));
    io_unit_manager.release(210, raw, start_pos, 1);
    col6forge_close(210, 0);
    const overwritten = try std.Io.Dir.cwd().readFileAlloc(io, path, allocator, .limited(32));
    defer allocator.free(overwritten);
    try testing.expectEqualStrings("Zbcdef", overwritten);

    try testing.expectEqual(@as(c_int, 0), col6forge_open_ex(211, path.ptr, @intCast(path.len), null, 0, null, 0, null, 0, replace.ptr, @intCast(replace.len), 0, 0));
    col6forge_close(211, 0);
    const replaced = try std.Io.Dir.cwd().readFileAlloc(io, path, allocator, .limited(32));
    defer allocator.free(replaced);
    try testing.expectEqual(@as(usize, 0), replaced.len);

    try std.Io.Dir.cwd().deleteFile(io, path);
    try testing.expectEqual(@as(c_int, 0), col6forge_open_ex(212, path.ptr, @intCast(path.len), null, 0, null, 0, null, 0, new.ptr, @intCast(new.len), 0, 0));
    col6forge_close(212, 0);
    try std.Io.Dir.cwd().access(io, path, .{});

    try testing.expectEqual(@as(c_int, 1), col6forge_open_ex(213, path.ptr, @intCast(path.len), null, 0, null, 0, null, 0, scratch.ptr, @intCast(scratch.len), 0, 0));
    try testing.expectEqual(@as(c_int, 0), col6forge_open_ex(214, null, 0, null, 0, null, 0, null, 0, scratch.ptr, @intCast(scratch.len), 0, 0));
    var scratch_name: [COL6FORGE_FILENAME_MAX]u8 = @splat(0);
    try testing.expectEqual(@as(c_int, 1), col6forge_open_unit_copy_filename(214, &scratch_name, scratch_name.len));
    const scratch_path = scratch_name[0..zLen(&scratch_name)];
    defer std.Io.Dir.cwd().deleteFile(io, scratch_path) catch {};
    try std.Io.Dir.cwd().access(io, scratch_path, .{});
    col6forge_close(214, 0);
    try testing.expectError(error.FileNotFound, std.Io.Dir.cwd().access(io, scratch_path, .{}));
}

test "unit position supports negative and large unit numbers" {
    const neg_unit: c_int = -23;
    const big_unit: c_int = 1007;

    col6forge_unit_pos_set(neg_unit, 11);
    col6forge_unit_pos_set(big_unit, 29);

    var pos_neg: c_long = 0;
    var pos_big: c_long = 0;
    try std.testing.expectEqual(@as(c_int, 1), col6forge_unit_pos_get(neg_unit, &pos_neg));
    try std.testing.expectEqual(@as(c_int, 1), col6forge_unit_pos_get(big_unit, &pos_big));
    try std.testing.expectEqual(@as(c_long, 11), pos_neg);
    try std.testing.expectEqual(@as(c_long, 29), pos_big);

    col6forge_unit_pos_clear(neg_unit);
    col6forge_unit_pos_clear(big_unit);
    try std.testing.expectEqual(@as(c_int, 1), col6forge_unit_pos_get(neg_unit, &pos_neg));
    try std.testing.expectEqual(@as(c_int, 1), col6forge_unit_pos_get(big_unit, &pos_big));
    try std.testing.expectEqual(@as(c_long, 0), pos_neg);
    try std.testing.expectEqual(@as(c_long, 0), pos_big);
}
