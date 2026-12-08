const std = @import("std");

const FILE = opaque {};

extern fn col6forge_rt_stderr() ?*FILE;
extern fn fwrite(ptr: ?*const anyopaque, size: usize, nmemb: usize, stream: *FILE) usize;
extern fn fflush(stream: *FILE) c_int;

/// `STOP` and `ERROR STOP` report on standard error the way GNU Fortran does
/// before the program terminates; the exit status itself is set by the caller.
pub export fn col6forge_stop_report(kind: c_int, code: c_int, message: ?[*]const u8, message_len: c_int) callconv(.c) void {
    const stream = col6forge_rt_stderr() orelse return;
    const label: []const u8 = if (kind != 0) "ERROR STOP " else "STOP ";
    var buffer: [128]u8 = undefined;

    if (message) |text| {
        if (message_len > 0) {
            const len: usize = @intCast(message_len);
            _ = fwrite(label.ptr, 1, label.len, stream);
            _ = fwrite(text, 1, len, stream);
            const newline = "\n";
            _ = fwrite(newline.ptr, 1, newline.len, stream);
            _ = fflush(stream);
            return;
        }
    }

    if (hasNumericCode(kind, code)) {
        const text = std.fmt.bufPrint(&buffer, "{s}{d}\n", .{ label, code }) catch {
            _ = fflush(stream);
            return;
        };
        _ = fwrite(text.ptr, 1, text.len, stream);
    } else {
        _ = fwrite(label.ptr, 1, label.len, stream);
        const newline = "\n";
        _ = fwrite(newline.ptr, 1, newline.len, stream);
    }
    _ = fflush(stream);
}

/// The runtime reports an explicit code only when one was written, which the
/// translation marks by passing a code that is not the implicit sentinel.
fn hasNumericCode(kind: c_int, code: c_int) bool {
    _ = kind;
    return code != noCodeSentinel();
}

fn noCodeSentinel() c_int {
    return -2147483648;
}

test "stop report distinguishes message and code forms" {
    try std.testing.expect(hasNumericCode(0, 3));
    try std.testing.expect(!hasNumericCode(0, noCodeSentinel()));
    try std.testing.expect(hasNumericCode(1, 0));
}
