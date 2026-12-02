const std = @import("std");

/// Expression names synthesized by the parser that never appear in user source.
pub const literal_substring = "__col6forge_substring";

pub fn isLiteralSubstring(name: []const u8) bool {
    return std.mem.eql(u8, name, literal_substring);
}
