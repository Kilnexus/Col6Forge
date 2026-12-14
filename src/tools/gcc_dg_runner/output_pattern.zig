//! Matching for `dg-output` / `dg-prune-output` expectations.
//!
//! GNU tests write these as regular expressions and DejaGnu matches them in
//! order against the program output. Full ERE would be a large dependency, so
//! this module supports the subset the suite actually uses:
//!
//! - literal text with the escapes `\\ \r \n \t` and `\x` for any other byte
//! - `.*` (any run of bytes)
//! - `(\r*\n+)` and `(\n|\r\n|\r)` (the two newline groups in the suite)
//! - `^` / `$` line anchors
//!
//! Anything else (character classes, generic groups, alternation) returns
//! `error.UnsupportedPattern`, and the caller falls back to the older
//! normalized matcher.
const std = @import("std");

const Term = union(enum) {
    literal: []const u8,
    any_run,
    newline_run,
    newline_alternatives,
    line_start,
    line_end,
};

pub const ParseError = error{UnsupportedPattern};

/// Parses `pattern` into terms. The returned slice is allocated from
/// `allocator` and owned by the caller.
pub fn parse(allocator: std.mem.Allocator, pattern: []const u8) (ParseError || std.mem.Allocator.Error)![]Term {
    var terms: std.ArrayList(Term) = .empty;
    errdefer terms.deinit(allocator);
    var literal: std.ArrayList(u8) = .empty;
    defer literal.deinit(allocator);

    const flush = struct {
        fn run(alloc: std.mem.Allocator, out: *std.ArrayList(Term), lit: *std.ArrayList(u8)) !void {
            if (lit.items.len == 0) return;
            const owned = try alloc.dupe(u8, lit.items);
            lit.clearRetainingCapacity();
            try out.append(alloc, .{ .literal = owned });
        }
    }.run;

    var idx: usize = 0;
    while (idx < pattern.len) {
        const ch = pattern[idx];
        switch (ch) {
            '^' => {
                if (idx != 0) return error.UnsupportedPattern;
                try flush(allocator, &terms, &literal);
                try terms.append(allocator, .line_start);
                idx += 1;
            },
            '$' => {
                if (idx + 1 != pattern.len) return error.UnsupportedPattern;
                try flush(allocator, &terms, &literal);
                try terms.append(allocator, .line_end);
                idx += 1;
            },
            '[' => return error.UnsupportedPattern,
            '|' => return error.UnsupportedPattern,
            '?', '{', '}' => return error.UnsupportedPattern,
            '(' => {
                try flush(allocator, &terms, &literal);
                if (std.mem.startsWith(u8, pattern[idx..], "(\\r*\\n+)")) {
                    try terms.append(allocator, .newline_run);
                    idx += "(\\r*\\n+)".len;
                } else if (std.mem.startsWith(u8, pattern[idx..], "(\\n|\\r\\n|\\r)")) {
                    try terms.append(allocator, .newline_alternatives);
                    idx += "(\\n|\\r\\n|\\r)".len;
                } else {
                    return error.UnsupportedPattern;
                }
            },
            '.' => {
                if (idx + 1 < pattern.len and pattern[idx + 1] == '*') {
                    try flush(allocator, &terms, &literal);
                    try terms.append(allocator, .any_run);
                    idx += 2;
                } else {
                    try literal.append(allocator, ch);
                    idx += 1;
                }
            },
            '\\' => {
                const escaped = try parseEscape(pattern, idx);
                try literal.append(allocator, escaped.byte);
                idx = escaped.next;
            },
            '*' => return error.UnsupportedPattern,
            else => {
                try literal.append(allocator, ch);
                idx += 1;
            },
        }
    }
    try flush(allocator, &terms, &literal);
    return try terms.toOwnedSlice(allocator);
}

const Escape = struct { byte: u8, next: usize };

fn parseEscape(pattern: []const u8, idx: usize) ParseError!Escape {
    if (idx + 1 >= pattern.len) return error.UnsupportedPattern;
    const ch = pattern[idx + 1];
    const byte: u8 = switch (ch) {
        'r' => '\r',
        'n' => '\n',
        't' => '\t',
        '\\' => '\\',
        else => ch,
    };
    return .{ .byte = byte, .next = idx + 2 };
}

/// Finds `pattern` in `output` starting at `from`, returning the byte offset
/// just past the match.
pub fn matchFrom(
    allocator: std.mem.Allocator,
    pattern: []const u8,
    output: []const u8,
    from: usize,
) (ParseError || std.mem.Allocator.Error)!?usize {
    const terms = try parse(allocator, pattern);
    defer freeTerms(allocator, terms);
    // A leading literal is the common case; jump from one occurrence to the
    // next instead of running the matcher at every byte offset.
    if (terms.len > 0 and terms[0] == .literal and terms[0].literal.len > 0) {
        const literal = terms[0].literal;
        var search_from = from;
        while (std.mem.indexOfPos(u8, output, search_from, literal)) |at| {
            if (matchTerms(terms, 1, output, at + literal.len)) |end| return end;
            search_from = at + 1;
        }
        return null;
    }
    var start = from;
    while (start <= output.len) : (start += 1) {
        if (matchTerms(terms, 0, output, start)) |end| return end;
    }
    return null;
}

pub fn freeTerms(allocator: std.mem.Allocator, terms: []const Term) void {
    for (terms) |term| switch (term) {
        .literal => |literal| allocator.free(literal),
        else => {},
    };
    allocator.free(terms);
}

fn matchTerms(terms: []const Term, idx: usize, input: []const u8, pos: usize) ?usize {
    if (idx == terms.len) return pos;
    switch (terms[idx]) {
        .literal => |literal| {
            if (pos + literal.len > input.len) return null;
            if (!std.mem.eql(u8, input[pos .. pos + literal.len], literal)) return null;
            return matchTerms(terms, idx + 1, input, pos + literal.len);
        },
        .any_run => {
            // Shortest first: the caller only asks whether the pattern matches
            // somewhere, and trying the nearest end keeps a leading `.*` linear
            // instead of quadratic over large program output.
            var end = pos;
            while (end <= input.len) : (end += 1) {
                if (matchTerms(terms, idx + 1, input, end)) |matched| return matched;
            }
            return null;
        },
        .newline_run => {
            var cursor = pos;
            while (cursor < input.len and input[cursor] == '\r') cursor += 1;
            const newline_start = cursor;
            while (cursor < input.len and input[cursor] == '\n') cursor += 1;
            if (cursor == newline_start) return null;
            return matchTerms(terms, idx + 1, input, cursor);
        },
        .newline_alternatives => {
            if (pos + 1 < input.len and input[pos] == '\r' and input[pos + 1] == '\n') {
                return matchTerms(terms, idx + 1, input, pos + 2);
            }
            if (pos < input.len and (input[pos] == '\n' or input[pos] == '\r')) {
                return matchTerms(terms, idx + 1, input, pos + 1);
            }
            return null;
        },
        .line_start => {
            if (pos != 0 and input[pos - 1] != '\n') return null;
            return matchTerms(terms, idx + 1, input, pos);
        },
        .line_end => {
            const at_end = pos == input.len or
                input[pos] == '\n' or
                (input[pos] == '\r' and pos + 1 < input.len and input[pos + 1] == '\n');
            if (!at_end) return null;
            return matchTerms(terms, idx + 1, input, pos);
        },
    }
}

test "literal and wildcard patterns match anywhere" {
    const testing = std.testing;
    const allocator = testing.allocator;
    try testing.expect((try matchFrom(allocator, "At line 18 .*bound mismatch", "x\nAt line 18 of file foo.f90: bound mismatch\n", 0)) != null);
    try testing.expect((try matchFrom(allocator, "At line 18 .*bound mismatch", "At line 19 of file foo.f90: bound mismatch\n", 0)) == null);
}

test "newline groups consume the end of a line" {
    const testing = std.testing;
    const allocator = testing.allocator;
    try testing.expect((try matchFrom(allocator, "abcde(\\r*\\n+)next line", "abcde\r\nnext line\n", 0)) != null);
    try testing.expect((try matchFrom(allocator, "a(\\n|\\r\\n|\\r)b", "a\rb", 0)) != null);
}

test "line anchors respect line boundaries" {
    const testing = std.testing;
    const allocator = testing.allocator;
    try testing.expect((try matchFrom(allocator, "^123(\\r*\\n+)45(\\r*\\n+)\\$", "123\n45\n$\n", 0)) != null);
    try testing.expect((try matchFrom(allocator, "^4", "123 45\n", 0)) == null);
    try testing.expect((try matchFrom(allocator, "45$", "123\n45\n", 0)) != null);
}

test "unsupported constructs are reported instead of guessed" {
    const testing = std.testing;
    const allocator = testing.allocator;
    try testing.expectError(error.UnsupportedPattern, parse(allocator, "a[bc]d"));
    try testing.expectError(error.UnsupportedPattern, parse(allocator, "(x|y)"));
}
