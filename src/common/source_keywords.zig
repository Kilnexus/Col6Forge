//! Call-argument keyword detection from source text.
//!
//! The AST keeps call arguments positionally and drops the keyword names, so
//! `order=`, `pad=`, `dim=` and friends can only be told apart by looking at
//! the text immediately before the argument. The semantic analyzer and the
//! code generator resolve that fact through this single helper.

const std = @import("std");
const ast = @import("../ast/nodes.zig");

/// True when the argument at `source` was written as `keyword=<expr>`.
pub fn hasOwnKeyword(source: ?ast.SourceRef, keyword: []const u8) bool {
    const ref = source orelse return false;
    const offset = ref.text_offset orelse blk: {
        if (ref.column == 0) return false;
        break :blk ref.column - 1;
    };
    if (offset > ref.text.len) return false;
    return textHasKeywordImmediatelyBefore(ref.text[0..offset], keyword);
}

pub fn sourceHasKeywordAssignment(text: []const u8, keyword: []const u8) bool {
    var start: usize = 0;
    while (std.ascii.findIgnoreCase(text[start..], keyword)) |rel| {
        var pos = start + rel + keyword.len;
        while (pos < text.len and (text[pos] == ' ' or text[pos] == '\t')) : (pos += 1) {}
        if (pos < text.len and text[pos] == '=') return true;
        start += rel + keyword.len;
    }
    return false;
}

fn textHasKeywordImmediatelyBefore(prefix: []const u8, keyword: []const u8) bool {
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
