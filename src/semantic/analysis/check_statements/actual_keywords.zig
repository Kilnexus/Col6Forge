const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");

pub fn exprHasOwnKeyword(self: *context.Context, arg: *ast.Expr, keyword: []const u8) bool {
    const source = self.sourceForExpr(arg) orelse return false;
    const offset = source.text_offset orelse blk: {
        if (source.column == 0) return false;
        break :blk source.column - 1;
    };
    if (offset > source.text.len) return false;
    return sourceTextHasKeywordImmediatelyBefore(source.text[0..offset], keyword);
}

pub fn sourceHasKeywordAssignment(text: []const u8, keyword: []const u8) bool {
    var start: usize = 0;
    while (std.ascii.indexOfIgnoreCase(text[start..], keyword)) |rel| {
        var pos = start + rel + keyword.len;
        while (pos < text.len and (text[pos] == ' ' or text[pos] == '\t')) : (pos += 1) {}
        if (pos < text.len and text[pos] == '=') return true;
        start += rel + keyword.len;
    }
    return false;
}

fn sourceTextHasKeywordImmediatelyBefore(prefix: []const u8, keyword: []const u8) bool {
    var end = prefix.len;
    while (end > 0 and (prefix[end - 1] == ' ' or prefix[end - 1] == '\t')) : (end -= 1) {}
    if (end == 0 or prefix[end - 1] != '=') return false;
    end -= 1;
    while (end > 0 and (prefix[end - 1] == ' ' or prefix[end - 1] == '\t')) : (end -= 1) {}

    const keyword_end = end;
    while (end > 0 and isIdentifierChar(prefix[end - 1])) : (end -= 1) {}
    if (keyword_end == end) return false;
    return std.ascii.eqlIgnoreCase(prefix[end..keyword_end], keyword);
}

fn isIdentifierChar(ch: u8) bool {
    return std.ascii.isAlphanumeric(ch) or ch == '_';
}
