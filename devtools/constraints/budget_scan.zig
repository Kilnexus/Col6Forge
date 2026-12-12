//! Counting for budget policies.
//!
//! A pattern is either a sequence of Zig token texts ("catch", "{", "}") or a
//! word that may only appear in a comment ("TODO"). Code patterns cannot be
//! satisfied by formatting, comments, or string contents: the count runs on the
//! same tokenizer the fact extractor uses, so `catch { }` split over three lines
//! matches and the same text inside a string literal does not. Comment patterns
//! are searched only in the source gaps the tokenizer leaves behind, so a string
//! or an identifier can never satisfy them.

const std = @import("std");
const contract = @import("contract.zig");
const project = @import("project.zig");

pub const Measure = union(enum) {
    /// Consecutive token texts that must appear in order.
    tokens: []const []const u8,
    /// Words that may only occur inside comments.
    comments: []const []const u8,
};

pub const Count = struct {
    total: usize = 0,
    /// Offset of the first token (or of the word) of each match, in source order.
    offsets: std.ArrayList(usize) = .empty,

    pub fn deinit(self: *Count, allocator: std.mem.Allocator) void {
        self.offsets.deinit(allocator);
    }
};

/// True when `file` belongs to the region a budget is about.
pub fn appliesTo(scope: contract.Scope, region: contract.Region, file: *const project.SourceFile) bool {
    if (!scope.matches(file.path, file.domain)) return false;
    if (region == .production and contract.isTestPath(file.path)) return false;
    return true;
}

/// Counts one budget in one file and drops matches inside `test` blocks when the
/// budget is about production code.
pub fn scanFile(
    allocator: std.mem.Allocator,
    file: *const project.SourceFile,
    measure: Measure,
    region: contract.Region,
) !Count {
    var counted = try count(allocator, file.source, measure);
    errdefer counted.deinit(allocator);
    if (region != .production) return counted;

    var keep: usize = 0;
    for (counted.offsets.items) |offset| {
        if (file.facts.containsTestOffset(@intCast(offset))) continue;
        counted.offsets.items[keep] = offset;
        keep += 1;
    }
    counted.offsets.shrinkRetainingCapacity(keep);
    counted.total = keep;
    return counted;
}

pub fn count(allocator: std.mem.Allocator, source: [:0]const u8, measure: Measure) !Count {
    return switch (measure) {
        .tokens => |tokens| tokenCount(allocator, source, tokens),
        .comments => |needles| commentCount(allocator, source, needles),
    };
}

fn tokenCount(allocator: std.mem.Allocator, source: [:0]const u8, needle: []const []const u8) !Count {
    var result: Count = .{};
    errdefer result.deinit(allocator);
    if (needle.len == 0) return result;

    var tokenizer = std.zig.Tokenizer.init(source);
    var matched: usize = 0;
    var match_start: usize = 0;
    while (true) {
        const token = tokenizer.next();
        if (token.tag == .eof) break;
        if (skippedTag(token.tag)) continue;
        const text = source[token.loc.start..token.loc.end];
        if (std.mem.eql(u8, text, needle[matched])) {
            if (matched == 0) match_start = token.loc.start;
            matched += 1;
            if (matched == needle.len) {
                result.total += 1;
                try result.offsets.append(allocator, match_start);
                matched = 0;
            }
            continue;
        }
        matched = if (std.mem.eql(u8, text, needle[0])) 1 else 0;
        if (matched == 1) match_start = token.loc.start;
    }
    return result;
}

fn commentCount(allocator: std.mem.Allocator, source: [:0]const u8, needles: []const []const u8) !Count {
    var result: Count = .{};
    errdefer result.deinit(allocator);
    if (needles.len == 0) return result;

    var tokenizer = std.zig.Tokenizer.init(source);
    var previous_end: usize = 0;
    while (true) {
        const token = tokenizer.next();
        // Everything between two tokens can only be whitespace or comments.
        try countLineComments(allocator, source[previous_end..token.loc.start], previous_end, needles, &result);
        if (token.tag == .eof) break;
        switch (token.tag) {
            .doc_comment, .container_doc_comment => try countInComment(
                allocator,
                source[token.loc.start..token.loc.end],
                token.loc.start,
                needles,
                &result,
            ),
            else => {},
        }
        previous_end = token.loc.end;
    }
    return result;
}

fn countLineComments(
    allocator: std.mem.Allocator,
    gap: []const u8,
    base: usize,
    needles: []const []const u8,
    result: *Count,
) !void {
    var cursor: usize = 0;
    while (std.mem.indexOf(u8, gap[cursor..], "//")) |relative| {
        const start = cursor + relative;
        const rest = gap[start..];
        const line_end = std.mem.indexOfScalar(u8, rest, '\n') orelse rest.len;
        try countInComment(allocator, rest[0..line_end], base + start, needles, result);
        cursor = start + line_end;
        if (cursor < gap.len and gap[cursor] == '\n') cursor += 1;
    }
}

fn countInComment(
    allocator: std.mem.Allocator,
    comment: []const u8,
    base: usize,
    needles: []const []const u8,
    result: *Count,
) !void {
    for (needles) |needle| {
        if (needle.len == 0) continue;
        var cursor: usize = 0;
        while (std.mem.indexOf(u8, comment[cursor..], needle)) |relative| {
            const at = cursor + relative;
            result.total += 1;
            try result.offsets.append(allocator, base + at);
            cursor = at + needle.len;
        }
    }
}

fn skippedTag(tag: std.zig.Token.Tag) bool {
    return switch (tag) {
        .doc_comment, .container_doc_comment => true,
        else => false,
    };
}

test "counts formatted token sequences" {
    const allocator = std.testing.allocator;
    var result = try tokenCount(allocator,
        \\fn f() void {
        \\    _ = g() catch {
        \\    };
        \\    _ = h() catch { };
        \\}
    , &.{ "catch", "{", "}" });
    defer result.deinit(allocator);
    try std.testing.expectEqual(@as(usize, 2), result.total);
}

test "ignores strings, comments and partial matches" {
    const allocator = std.testing.allocator;
    var result = try tokenCount(allocator,
        \\// catch {} in a comment
        \\const text = "catch {} in a string";
        \\fn f() void {
        \\    _ = g() catch
        \\}
    , &.{ "catch", "{", "}" });
    defer result.deinit(allocator);
    try std.testing.expectEqual(@as(usize, 0), result.total);
}

test "counts identifier chains without matching prefixes" {
    const allocator = std.testing.allocator;
    var result = try tokenCount(allocator,
        \\pub fn f() void {
        \\    std.debug.print("x", .{});
        \\    std.debug.printable();
        \\}
    , &.{ "std", ".", "debug", ".", "print" });
    defer result.deinit(allocator);
    try std.testing.expectEqual(@as(usize, 1), result.total);
    try std.testing.expectEqual(@as(usize, 1), result.offsets.items.len);
}

test "counts comment words only inside comments" {
    const allocator = std.testing.allocator;
    var result = try commentCount(allocator,
        \\// TODO: first
        \\/// TODO: doc
        \\const text = "TODO is not a comment";
        \\const TODO_ITEMS = 3;
        \\const marker =
        \\    \\TODO is a string line
        \\;
    , &.{"TODO"});
    defer result.deinit(allocator);
    try std.testing.expectEqual(@as(usize, 2), result.total);
}

test "comment words after code on the same line still count" {
    const allocator = std.testing.allocator;
    var result = try commentCount(allocator,
        \\const value: u32 = 1; // FIXME later
        \\const other = 2; /* not a Zig comment */
    , &.{ "FIXME", "HACK" });
    defer result.deinit(allocator);
    try std.testing.expectEqual(@as(usize, 1), result.total);
    const text = "const value: u32 = 1; // FIXME later";
    try std.testing.expectEqualStrings("FIXME", text[result.offsets.items[0]..][0..5]);
}
