//! Kind inquiry results: SELECTED_INT_KIND, SELECTED_REAL_KIND and
//! SELECTED_CHAR_KIND. The compiler folds constant arguments itself; these
//! exports answer the run-time forms, which Fortran allows.

const std = @import("std");

/// Smallest supported integer kind meeting decimal exponent range `r`.
pub export fn col6forge_selected_int_kind(r: c_int) callconv(.c) c_int {
    if (r > 18) return -1;
    if (r <= 2) return 1;
    if (r <= 4) return 2;
    if (r <= 9) return 4;
    return 8;
}

/// Supported real kind meeting decimal precision `p`, range `r` and radix. An\n/// unsupported radix answers -5, the code gfortran reports for it.
pub export fn col6forge_selected_real_kind(p: c_int, r: c_int, radix: c_int) callconv(.c) c_int {
    const pass = if (p > 0) p else 1;
    const range = if (r > 0) r else 1;
    if (radix != 0 and radix != 2) return -5;
    if (pass <= 6 and range <= 37) return 4;
    if (pass <= 15 and range <= 307) return 8;
    if (pass > 15) return -1;
    return -2;
}

/// Kind of the named character set: ASCII and DEFAULT share the default kind,
/// ISO_10646 is the four-byte kind this compiler uses for wide characters.
pub export fn col6forge_selected_char_kind(name: ?[*]const u8, len: c_int) callconv(.c) c_int {
    const raw = if (name) |ptr| ptr[0..@intCast(@max(len, 0))] else return -1;
    const text = std.mem.trimEnd(u8, raw, " ");
    if (textEqualIgnoreCase(text, "ASCII")) return 1;
    if (textEqualIgnoreCase(text, "DEFAULT")) return 1;
    if (textEqualIgnoreCase(text, "ISO_10646")) return 4;
    return -1;
}

fn textEqualIgnoreCase(text: []const u8, expected: []const u8) bool {
    if (text.len != expected.len) return false;
    for (text, expected) |actual, wanted| {
        if (std.ascii.toLower(actual) != std.ascii.toLower(wanted)) return false;
    }
    return true;
}

test "selected int kind matches the supported widths" {
    try std.testing.expectEqual(@as(c_int, 1), col6forge_selected_int_kind(2));
    try std.testing.expectEqual(@as(c_int, 2), col6forge_selected_int_kind(4));
    try std.testing.expectEqual(@as(c_int, 4), col6forge_selected_int_kind(9));
    try std.testing.expectEqual(@as(c_int, 8), col6forge_selected_int_kind(18));
    try std.testing.expectEqual(@as(c_int, -1), col6forge_selected_int_kind(19));
}

test "selected real kind picks single, double or a failure code" {
    try std.testing.expectEqual(@as(c_int, 4), col6forge_selected_real_kind(6, 37, 0));
    try std.testing.expectEqual(@as(c_int, 8), col6forge_selected_real_kind(15, 307, 0));
    try std.testing.expectEqual(@as(c_int, -1), col6forge_selected_real_kind(16, 307, 0));
    try std.testing.expectEqual(@as(c_int, -2), col6forge_selected_real_kind(6, 400, 0));
    try std.testing.expectEqual(@as(c_int, -5), col6forge_selected_real_kind(6, 37, 10));
}

test "selected char kind recognizes the standard names" {
    try std.testing.expectEqual(@as(c_int, 1), col6forge_selected_char_kind("ASCII", 5));
    try std.testing.expectEqual(@as(c_int, 1), col6forge_selected_char_kind("default", 7));
    try std.testing.expectEqual(@as(c_int, 4), col6forge_selected_char_kind("ISO_10646", 9));
    try std.testing.expectEqual(@as(c_int, -1), col6forge_selected_char_kind("EBCDIC", 6));
}
