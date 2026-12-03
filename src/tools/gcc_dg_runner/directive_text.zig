const std = @import("common.zig").std;

pub fn trimCr(line: []const u8) []const u8 {
    return std.mem.trimEnd(u8, line, "\r");
}

pub fn indexOfNoCase(haystack: []const u8, needle: []const u8) ?usize {
    if (needle.len == 0) return 0;
    if (needle.len > haystack.len) return null;
    var i: usize = 0;
    while (i + needle.len <= haystack.len) : (i += 1) {
        var j: usize = 0;
        while (j < needle.len and std.ascii.toLower(haystack[i + j]) == std.ascii.toLower(needle[j])) : (j += 1) {}
        if (j == needle.len) return i;
    }
    return null;
}

pub fn containsNoCase(haystack: []const u8, needle: []const u8) bool {
    return indexOfNoCase(haystack, needle) != null;
}

pub fn eqlNoCase(a: []const u8, b: []const u8) bool {
    if (a.len != b.len) return false;
    var i: usize = 0;
    while (i < a.len) : (i += 1) {
        if (std.ascii.toLower(a[i]) != std.ascii.toLower(b[i])) return false;
    }
    return true;
}

pub fn extractDirectivePattern(line: []const u8, directive: []const u8) ?[]const u8 {
    const idx = indexOfNoCase(line, directive) orelse return null;
    var i = idx + directive.len;
    while (i < line.len and line[i] != '"') : (i += 1) {}
    if (i >= line.len) return null;
    i += 1;
    const start = i;
    while (i < line.len) : (i += 1) {
        if (line[i] == '\\') {
            if (i + 1 < line.len) i += 1;
            continue;
        }
        if (line[i] == '"') return line[start..i];
    }
    return null;
}
