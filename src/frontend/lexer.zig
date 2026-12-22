const std = @import("std");
const logical_line = @import("logical_line.zig");
const fixed_form = @import("fixed_form.zig");
const catalog = @import("../common/error_catalog.zig");
const source_mod = @import("../common/source.zig");

pub const TokenKind = enum {
    identifier,
    integer,
    real,
    string,
    hollerith,
    dot_op,
    dotdot,
    power,
    l_paren,
    r_paren,
    l_bracket,
    r_bracket,
    comma,
    colon,
    percent,
    equals,
    less,
    greater,
    plus,
    minus,
    star,
    slash,
};

pub const Token = struct {
    kind: TokenKind,
    start: usize,
    end: usize,
    line: usize,
    column: usize,
    range: source_mod.SourceRange,
    unsigned_kind: ?u8 = null,
};

pub const LexDiagnostic = struct {
    line: usize,
    column: usize,
    code: []const u8,
    message: []const u8,
    line_text: []const u8,
};

pub const Bag = struct {
    allocator: std.mem.Allocator,
    items: std.array_list.Managed(LexDiagnostic),

    pub fn init(allocator: std.mem.Allocator) Bag {
        return .{
            .allocator = allocator,
            .items = std.array_list.Managed(LexDiagnostic).init(allocator),
        };
    }

    pub fn deinit(self: *Bag) void {
        self.clear();
        self.items.deinit();
    }

    pub fn clear(self: *Bag) void {
        for (self.items.items) |item| self.freeOwned(item);
        self.items.clearRetainingCapacity();
    }

    pub fn add(self: *Bag, line: usize, column: usize, code: []const u8, message: []const u8, line_text: []const u8) void {
        const owned = self.makeOwned(line, column, code, message, line_text) catch return;
        self.items.append(owned) catch self.freeOwned(owned);
    }

    pub fn take(self: *Bag) ?LexDiagnostic {
        if (self.items.items.len == 0) return null;
        return self.items.orderedRemove(0);
    }

    pub fn release(self: *Bag, diag: LexDiagnostic) void {
        self.freeOwned(diag);
    }

    fn makeOwned(self: *Bag, line: usize, column: usize, code: []const u8, message: []const u8, line_text: []const u8) !LexDiagnostic {
        return .{
            .line = if (line == 0) 1 else line,
            .column = if (column == 0) 1 else column,
            .code = try self.allocator.dupe(u8, code),
            .message = try self.allocator.dupe(u8, message),
            .line_text = try self.allocator.dupe(u8, line_text),
        };
    }

    fn freeOwned(self: *Bag, diag: LexDiagnostic) void {
        self.allocator.free(diag.code);
        self.allocator.free(diag.message);
        self.allocator.free(diag.line_text);
    }
};

test "lexer diagnostic bag frees a diagnostic when append allocation fails" {
    var failing = std.testing.FailingAllocator.init(std.testing.allocator, .{ .fail_index = 3 });
    var bag = Bag.init(failing.allocator());
    defer bag.deinit();

    bag.add(1, 1, "C", "M", "L");

    try std.testing.expect(failing.has_induced_failure);
    try std.testing.expectEqual(@as(usize, 0), bag.items.items.len);
    try std.testing.expectEqual(failing.allocated_bytes, failing.freed_bytes);
}

pub fn lexLogicalLine(allocator: std.mem.Allocator, line: logical_line.LogicalLine) ![]Token {
    return lexLogicalLineImpl(allocator, line, null);
}

pub fn lexLogicalLineWithDiagnostics(
    allocator: std.mem.Allocator,
    line: logical_line.LogicalLine,
    diag_bag: *Bag,
) ![]Token {
    diag_bag.clear();
    return lexLogicalLineImpl(allocator, line, diag_bag);
}

fn lexLogicalLineImpl(
    allocator: std.mem.Allocator,
    line: logical_line.LogicalLine,
    diag_bag: ?*Bag,
) ![]Token {
    var tokens = std.array_list.Managed(Token).init(allocator);
    errdefer tokens.deinit();
    const text = line.text;
    var i: usize = 0;
    while (i < text.len) {
        if (i == 0 and std.mem.startsWith(u8, text, "\xEF\xBB\xBF")) {
            i += 3;
            continue;
        }
        const ch = text[i];
        if (ch == ' ' or ch == '\t') {
            i += 1;
            continue;
        }
        if (ch == '\'' or ch == '"') {
            const quote = ch;
            const start = i;
            i += 1;
            while (i < text.len) {
                if (text[i] == quote) {
                    if (i + 1 < text.len and text[i + 1] == quote) {
                        i += 2;
                        continue;
                    }
                    i += 1;
                    break;
                }
                i += 1;
            }
            const end = i;
            try tokens.append(makeToken(line, .string, start, end));
            continue;
        }

        if (ch == '.' and i + 1 < text.len and std.ascii.isDigit(text[i + 1])) {
            const start = i;
            i += 1;
            while (i < text.len and std.ascii.isDigit(text[i])) : (i += 1) {}
            i = scanExponent(text, i, true);
            i = scanKindSuffix(text, i);
            const end = i;
            try tokens.append(makeToken(line, .real, start, end));
            continue;
        }

        if (std.ascii.isDigit(ch)) {
            const start = i;
            const digits = scanDigitsAllowBlanks(text, i);
            i = digits.idx;
            const digit_end = i;
            if (i < text.len and (text[i] == 'H' or text[i] == 'h')) {
                const count = parseDecimal(text[start..digit_end]) orelse {
                    setLexDiagnostic(line, start, catalog.lexer.hollerith_length_overflow.code, catalog.lexer.hollerith_length_overflow.message, diag_bag);
                    return error.HollerithLengthOverflow;
                };
                i += 1;
                if (count > text.len - i) {
                    setLexDiagnostic(line, start, catalog.lexer.invalid_hollerith.code, catalog.lexer.invalid_hollerith.message, diag_bag);
                    return error.InvalidHollerith;
                }
                const end = i + count;
                try tokens.append(makeToken(line, .hollerith, start, end));
                i = end;
                continue;
            }
            if (i < text.len and text[i] == '_') {
                // Hollerith constants may carry a kind selector, e.g. 4_8H1234.
                // Emit the whole form as a Hollerith literal so semantics can
                // reject the non-default kind.
                var kind_end = i + 1;
                while (kind_end < text.len and std.ascii.isDigit(text[kind_end])) : (kind_end += 1) {}
                if (kind_end > i + 1 and kind_end < text.len and (text[kind_end] == 'H' or text[kind_end] == 'h')) {
                    const count = parseDecimal(text[start..digit_end]) orelse {
                        setLexDiagnostic(line, start, catalog.lexer.hollerith_length_overflow.code, catalog.lexer.hollerith_length_overflow.message, diag_bag);
                        return error.HollerithLengthOverflow;
                    };
                    const payload_start = kind_end + 1;
                    if (count > text.len - payload_start) {
                        setLexDiagnostic(line, start, catalog.lexer.invalid_hollerith.code, catalog.lexer.invalid_hollerith.message, diag_bag);
                        return error.InvalidHollerith;
                    }
                    const end = payload_start + count;
                    try tokens.append(makeToken(line, .hollerith, start, end));
                    i = end;
                    continue;
                }
            }
            if (scanUnsignedSuffix(text, i)) |suffix| {
                var token = makeToken(line, .integer, start, digit_end);
                token.unsigned_kind = suffix.kind;
                try tokens.append(token);
                i = suffix.end;
                continue;
            }
            var is_real = false;
            if (i < text.len and text[i] == '.') {
                // Do not consume '.' as part of a real literal when it starts
                // a logical/relational dot operator (e.g. "1.OR.2").
                if (!isDotOperatorStart(text, i)) {
                    is_real = true;
                    i += 1;
                    const frac_digits = scanDigitsAllowBlanks(text, i);
                    i = frac_digits.idx;
                }
            }
            // Fixed-form code frequently splits exponent markers with blanks
            // (e.g. "4 E17"). Accept blanks before exponent letters for both
            // integer-like and real-like mantissas. A number immediately after
            // a type selector star is different: in `COMPLEX*16 D11`, `D11`
            // starts the declarator rather than extending the kind value.
            const follows_type_selector = tokens.items.len >= 2 and
                tokens.items[tokens.items.len - 1].kind == .star and
                tokens.items[tokens.items.len - 2].kind == .identifier;
            const exp_i = scanExponent(text, i, !follows_type_selector);
            if (exp_i != i) {
                is_real = true;
                i = exp_i;
            }
            i = scanKindSuffix(text, i);
            const end = i;
            try tokens.append(makeToken(line, if (is_real) .real else .integer, start, end));
            continue;
        }

        if (std.ascii.isAlphabetic(ch)) {
            const start = i;
            i += 1;
            while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_')) : (i += 1) {}
            const end = i;
            try tokens.append(makeToken(line, .identifier, start, end));
            continue;
        }

        if (ch == '.') {
            if (i + 1 < text.len and text[i + 1] == '.') {
                try tokens.append(makeToken(line, .dotdot, i, i + 2));
                i += 2;
                continue;
            }
            var j = i + 1;
            while (j < text.len and std.ascii.isWhitespace(text[j])) : (j += 1) {}
            var k = j;
            while (k < text.len and std.ascii.isAlphabetic(text[k])) : (k += 1) {}
            var m = k;
            while (m < text.len and std.ascii.isWhitespace(text[m])) : (m += 1) {}
            if (k > j and m < text.len and text[m] == '.') {
                const start = i;
                // Accept logical literals with kind suffix such as .TRUE._I4.
                const end = scanKindSuffix(text, m + 1);
                try tokens.append(makeToken(line, .dot_op, start, end));
                i = end;
                continue;
            }
        }

        switch (ch) {
            ';' => {
                // Free-form statement separators are tolerated at lex time.
                i += 1;
            },
            '(' => {
                try tokens.append(makeToken(line, .l_paren, i, i + 1));
                i += 1;
            },
            ')' => {
                try tokens.append(makeToken(line, .r_paren, i, i + 1));
                i += 1;
            },
            '[' => {
                try tokens.append(makeToken(line, .l_bracket, i, i + 1));
                i += 1;
            },
            ']' => {
                try tokens.append(makeToken(line, .r_bracket, i, i + 1));
                i += 1;
            },
            ',' => {
                try tokens.append(makeToken(line, .comma, i, i + 1));
                i += 1;
            },
            ':' => {
                try tokens.append(makeToken(line, .colon, i, i + 1));
                i += 1;
            },
            '%' => {
                try tokens.append(makeToken(line, .percent, i, i + 1));
                i += 1;
            },
            '=' => {
                try tokens.append(makeToken(line, .equals, i, i + 1));
                i += 1;
            },
            '<' => {
                try tokens.append(makeToken(line, .less, i, i + 1));
                i += 1;
            },
            '>' => {
                try tokens.append(makeToken(line, .greater, i, i + 1));
                i += 1;
            },
            '+' => {
                try tokens.append(makeToken(line, .plus, i, i + 1));
                i += 1;
            },
            '-' => {
                try tokens.append(makeToken(line, .minus, i, i + 1));
                i += 1;
            },
            '*' => {
                if (i + 1 < text.len and text[i + 1] == '*') {
                    try tokens.append(makeToken(line, .power, i, i + 2));
                    i += 2;
                } else {
                    try tokens.append(makeToken(line, .star, i, i + 1));
                    i += 1;
                }
            },
            '/' => {
                try tokens.append(makeToken(line, .slash, i, i + 1));
                i += 1;
            },
            else => {
                const invalid_message = if (text[i] == 0xFF or text[i] == 0xFE or text[i] == 0xEF)
                    "Invalid character; Unexpected end of file"
                else
                    catalog.lexer.unexpected_character.message;
                setLexDiagnostic(line, i, catalog.lexer.unexpected_character.code, invalid_message, diag_bag);
                return error.UnexpectedCharacter;
            },
        }
    }
    return tokens.toOwnedSlice();
}

fn makeToken(line: logical_line.LogicalLine, kind: TokenKind, start: usize, end: usize) Token {
    const start_pos = logical_line.mapIndexToPos(line, start);
    const end_pos = logical_line.mapIndexToPosExclusive(line, end);
    return .{
        .kind = kind,
        .start = start,
        .end = end,
        .line = start_pos.line,
        .column = start_pos.column,
        .range = .{ .start = start_pos, .end = end_pos },
    };
}

fn scanExponent(text: []const u8, index: usize, allow_leading_space: bool) usize {
    if (index >= text.len) return index;
    var i = index;
    if (allow_leading_space) {
        while (i < text.len and (text[i] == ' ' or text[i] == '\t')) : (i += 1) {}
    }
    if (i >= text.len) return index;
    const ch = text[i];
    if (ch != 'E' and ch != 'e' and ch != 'D' and ch != 'd') return index;
    i += 1;
    if (i < text.len and (text[i] == '+' or text[i] == '-')) i += 1;
    const exp_digits = scanDigitsAllowBlanks(text, i);
    if (!exp_digits.had_digit) return index;
    i = exp_digits.idx;
    if (i < text.len and (std.ascii.isAlphabetic(text[i]) or std.ascii.isDigit(text[i]))) {
        return index;
    }
    return i;
}

fn scanKindSuffix(text: []const u8, index: usize) usize {
    if (index >= text.len or text[index] != '_') return index;
    var i = index + 1;
    if (i < text.len and (text[i] == '"' or text[i] == '\'')) return i;
    if (i >= text.len or !std.ascii.isAlphanumeric(text[i])) return index;
    while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_')) : (i += 1) {}
    return i;
}

const UnsignedSuffix = struct { end: usize, kind: u8 };

fn scanUnsignedSuffix(text: []const u8, index: usize) ?UnsignedSuffix {
    var i = index;
    while (i < text.len and (text[i] == ' ' or text[i] == '\t')) : (i += 1) {}
    const had_space_before = i > index;
    if (i >= text.len or (text[i] != 'u' and text[i] != 'U')) return null;
    i += 1;
    while (i < text.len and (text[i] == ' ' or text[i] == '\t')) : (i += 1) {}
    if (i >= text.len or text[i] != '_') {
        if (had_space_before) return null;
        return .{ .end = i, .kind = 4 };
    }
    i += 1;
    var kind_value: u16 = 0;
    var found_digit = false;
    while (i < text.len) : (i += 1) {
        const ch = text[i];
        if (std.ascii.isDigit(ch)) {
            found_digit = true;
            kind_value = kind_value * 10 + @as(u16, ch - '0');
        } else if (ch == ' ' or ch == '\t') {
            continue;
        } else break;
    }
    if (found_digit and kind_value <= 8) {
        while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_')) : (i += 1) {}
        return .{ .end = i, .kind = @intCast(kind_value) };
    }
    if (i >= text.len or !std.ascii.isAlphanumeric(text[i])) return null;
    while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_')) : (i += 1) {}
    return .{ .end = i, .kind = 4 };
}

fn parseDecimal(text: []const u8) ?usize {
    var value: usize = 0;
    const max = std.math.maxInt(usize);
    for (text) |ch| {
        if (ch == ' ' or ch == '\t') continue;
        const digit = @as(usize, ch - '0');
        if (value > (max - digit) / 10) return null;
        value = value * 10 + digit;
    }
    return value;
}

fn scanDigitsAllowBlanks(text: []const u8, index: usize) struct { idx: usize, had_digit: bool } {
    var i = index;
    var had_digit = false;
    while (i < text.len) {
        const ch = text[i];
        if (std.ascii.isDigit(ch)) {
            had_digit = true;
            i += 1;
            continue;
        }
        if (ch == ' ' or ch == '\t') {
            var j = i;
            while (j < text.len and (text[j] == ' ' or text[j] == '\t')) : (j += 1) {}
            if (j < text.len and std.ascii.isDigit(text[j])) {
                i = j;
                continue;
            }
        }
        break;
    }
    return .{ .idx = i, .had_digit = had_digit };
}

fn isDotOperatorStart(text: []const u8, dot_index: usize) bool {
    if (dot_index >= text.len or text[dot_index] != '.') return false;
    var j = dot_index + 1;
    while (j < text.len and std.ascii.isWhitespace(text[j])) : (j += 1) {}
    var k = j;
    while (k < text.len and std.ascii.isAlphabetic(text[k])) : (k += 1) {}
    var m = k;
    while (m < text.len and std.ascii.isWhitespace(text[m])) : (m += 1) {}
    return k > j and m < text.len and text[m] == '.';
}

fn setLexDiagnostic(
    line: logical_line.LogicalLine,
    index: usize,
    code: []const u8,
    message: []const u8,
    diag_bag: ?*Bag,
) void {
    const pos = logical_line.mapIndexToPos(line, index);
    if (diag_bag) |bag| {
        bag.add(pos.line, pos.column, code, message, line.text);
    }
}

test "lexLogicalLine tokenizes basic expression" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      A=1.0E2+2\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{ .identifier, .equals, .real, .plus, .integer };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
    try testing.expectEqual(@as(usize, 1), tokens[0].line);
    try testing.expectEqual(@as(usize, 7), tokens[0].column);
}

test "lexLogicalLine merges blank-separated exponents" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      A=1.0001 E17\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{ .identifier, .equals, .real };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
}

test "lexLogicalLine merges blank-separated integer exponents" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      A=4 E17+1\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{ .identifier, .equals, .real, .plus, .integer };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
}

test "lexLogicalLine keeps COMPLEX*16 declarator name as identifier" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      COMPLEX*16         D11, D12\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{
        .identifier, // COMPLEX
        .star,
        .integer, // 16
        .identifier, // D11
        .comma,
        .identifier, // D12
    };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
}

test "lexLogicalLine rejects overflowing Hollerith length" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      A=9999999999999999999999999999999999999999HAB\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);

    var diag_bag = Bag.init(allocator);
    defer diag_bag.deinit();
    try testing.expectError(error.HollerithLengthOverflow, lexLogicalLineWithDiagnostics(allocator, lines[0], &diag_bag));

    const diag = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag);
    try testing.expectEqualStrings(catalog.lexer.hollerith_length_overflow.code, diag.code);
}

test "lexLogicalLine keeps kind suffix as part of numeric literal" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      A=1.0E-1_wp+2_wp\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{ .identifier, .equals, .real, .plus, .integer };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
    try testing.expectEqualStrings("1.0E-1_wp", lines[0].text[tokens[2].start..tokens[2].end]);
    try testing.expectEqualStrings("2_wp", lines[0].text[tokens[4].start..tokens[4].end]);
}

test "lexLogicalLine consumes unsigned integer suffix" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      U = 12u _8\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{ .identifier, .equals, .integer };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
    try testing.expectEqualStrings("12", lines[0].text[tokens[2].start..tokens[2].end]);
}

test "lexLogicalLine keeps kind suffix as part of logical literal dot-op" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      L = .TRUE._TF\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{ .identifier, .equals, .dot_op };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
    try testing.expectEqualStrings(".TRUE._TF", lines[0].text[tokens[2].start..tokens[2].end]);
}

test "lexLogicalLine tolerates semicolon and bracket delimiters" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      CASE(1); X = [1,2]\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    try testing.expectEqual(@as(usize, 2), lines.len);

    const first_tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(first_tokens);
    const first_expected = [_]TokenKind{ .identifier, .l_paren, .integer, .r_paren };
    try testing.expectEqual(first_expected.len, first_tokens.len);
    for (first_tokens, 0..) |tok, idx| {
        try testing.expectEqual(first_expected[idx], tok.kind);
    }

    const second_tokens = try lexLogicalLine(allocator, lines[1]);
    defer allocator.free(second_tokens);
    const second_expected = [_]TokenKind{
        .identifier, .equals, .l_bracket, .integer, .comma, .integer, .r_bracket,
    };
    try testing.expectEqual(second_expected.len, second_tokens.len);
    for (second_tokens, 0..) |tok, idx| {
        try testing.expectEqual(second_expected[idx], tok.kind);
    }
}

test "lexLogicalLine tokenizes USE rename arrow as equals + greater" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source = "      USE ISO_FORTRAN_ENV, ONLY: NWRITE => OUTPUT_UNIT\n";
    const lines = try fixed_form.normalizeFixedForm(allocator, source);
    defer fixed_form.freeLogicalLines(allocator, lines);
    const tokens = try lexLogicalLine(allocator, lines[0]);
    defer allocator.free(tokens);

    const expected = [_]TokenKind{
        .identifier, .identifier, .comma,   .identifier, .colon,
        .identifier, .equals,     .greater, .identifier,
    };
    try testing.expectEqual(expected.len, tokens.len);
    for (tokens, 0..) |tok, idx| {
        try testing.expectEqual(expected[idx], tok.kind);
    }
}

fn appendRandomLegacyLine(random: *std.Random, allocator: std.mem.Allocator, out: *std.ArrayList(u8)) !void {
    // Preserve fixed-form card columns (label/comment/continuation region) while
    // randomizing payload bytes aggressively to exercise legacy malformed inputs.
    var col: usize = 0;
    while (col < 6) : (col += 1) {
        const mode = random.uintLessThan(u8, 6);
        const ch: u8 = switch (mode) {
            0 => ' ',
            1 => '\t',
            2 => @as(u8, '0') + random.uintLessThan(u8, 10),
            3 => '*',
            4 => 'C',
            else => 'D',
        };
        try out.append(allocator, ch);
    }

    const payload_len: usize = @as(usize, random.uintLessThan(u8, 128));
    var i: usize = 0;
    while (i < payload_len) : (i += 1) {
        const mode = random.uintLessThan(u8, 12);
        var ch: u8 = switch (mode) {
            0 => '\'',
            1 => '"',
            2 => '.',
            3 => '_',
            4 => '=',
            5 => '>',
            6 => '*',
            7 => @as(u8, '0') + random.uintLessThan(u8, 10),
            8 => @as(u8, 'A') + random.uintLessThan(u8, 26),
            9 => @as(u8, 'a') + random.uintLessThan(u8, 26),
            10 => 1 + random.uintLessThan(u8, 31),
            else => 32 + random.uintLessThan(u8, 95),
        };
        if (ch == '\n' or ch == '\r') ch = ' ';
        try out.append(allocator, ch);
    }
    try out.append(allocator, '\n');
}

pub fn fuzzMalformedFixedForm(allocator: std.mem.Allocator, iterations: usize) !void {
    var prng = std.Random.DefaultPrng.init(0xCF6F_0A11_DA7A_2026);
    var random = prng.random();
    var diag_bag = Bag.init(allocator);
    defer diag_bag.deinit();

    var iter: usize = 0;
    while (iter < iterations) : (iter += 1) {
        var source_buf: std.ArrayList(u8) = .empty;
        defer source_buf.deinit(allocator);

        const line_count: usize = @as(usize, random.uintLessThan(u8, 8)) + 1;
        var line_idx: usize = 0;
        while (line_idx < line_count) : (line_idx += 1) {
            try appendRandomLegacyLine(&random, allocator, &source_buf);
        }

        const source = try source_buf.toOwnedSlice(allocator);
        defer allocator.free(source);

        const logical_lines = try fixed_form.normalizeFixedForm(allocator, source);
        defer fixed_form.freeLogicalLines(allocator, logical_lines);

        for (logical_lines) |line| {
            const tokens = lexLogicalLineWithDiagnostics(allocator, line, &diag_bag) catch |err| switch (err) {
                error.OutOfMemory => return error.OutOfMemory,
                error.UnexpectedCharacter, error.InvalidHollerith, error.HollerithLengthOverflow => continue,
            };
            defer allocator.free(tokens);
        }
    }
}
