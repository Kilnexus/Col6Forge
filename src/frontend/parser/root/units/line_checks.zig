//! Text and token-shape checks used while parsing program units.
//!
//! These helpers classify a logical line or a `LineParser` cursor without
//! touching parser state; they only decide which diagnostic path a caller
//! takes. Grouped here so the unit containers, the unit body, and the
//! submodule recovery paths share one definition of each shape.

const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const lexer = @import("../../../lexer.zig");
const context = @import("../../token_stream.zig");

const Decl = ast.Decl;
const LineParser = context.LineParser;

pub fn expectedEndStatementOnly(kind: ast.ProgramUnitKind) []const u8 {
    return switch (kind) {
        .program => "Expecting END PROGRAM statement",
        .subroutine => "Expecting END SUBROUTINE statement",
        .function => "Expecting END FUNCTION statement",
        .module => "Expecting END MODULE statement",
        .block_data => "Expecting END BLOCK DATA statement",
    };
}

pub fn expectedEndStatementMessage(arena: std.mem.Allocator, kind: ast.ProgramUnitKind) []const u8 {
    const expected = expectedEndStatementOnly(kind);
    return std.fmt.allocPrint(arena, "{s}; Unexpected end of file", .{expected}) catch "Unexpected end of file";
}

const FailImageLineKind = enum { bare, malformed };

pub fn failImageLineKind(lp: LineParser) ?FailImageLineKind {
    var probe = lp;
    if (!probe.consumeKeyword("FAIL")) return null;
    if (!probe.consumeKeyword("IMAGE")) return null;
    return if (probe.peek() == null) .bare else .malformed;
}

pub fn lineBeginsWithEndBlock(text: []const u8) bool {
    var idx: usize = 0;
    while (idx < text.len and (text[idx] == ' ' or text[idx] == '\t')) : (idx += 1) {}
    const rest = text[idx..];
    if (rest.len < 9 or !std.ascii.eqlIgnoreCase(rest[0..9], "end block")) {
        if (rest.len < 8 or !std.ascii.eqlIgnoreCase(rest[0..8], "endblock")) return false;
    }
    return true;
}

pub fn lineBeginsWithEndKeyword(text: []const u8) bool {
    var idx: usize = 0;
    while (idx < text.len and (text[idx] == ' ' or text[idx] == '\t')) : (idx += 1) {}
    const rest = text[idx..];
    if (rest.len < 3 or !std.ascii.eqlIgnoreCase(rest[0..3], "end")) return false;
    if (rest.len == 3) return true;
    if (!std.ascii.isAlphanumeric(rest[3]) and rest[3] != '_') return true;
    for ([_][]const u8{ "endsubroutine", "endfunction", "endprogram", "endmodule", "endblock", "endinterface", "endtype", "enddo", "endif" }) |joined| {
        if (rest.len >= joined.len and std.ascii.eqlIgnoreCase(rest[0..joined.len], joined)) return true;
    }
    return false;
}

pub fn containsUnclosedTypeSpec(text: []const u8) bool {
    const trimmed = std.mem.trim(u8, text, " \t");
    if (!std.ascii.startsWithIgnoreCase(trimmed, "type") and !std.ascii.startsWithIgnoreCase(trimmed, "class")) return false;
    const open = std.mem.indexOfScalar(u8, trimmed, '(') orelse return false;
    return std.mem.indexOfScalar(u8, trimmed[open..], ')') == null;
}

pub fn looksLikeTypeDeclaration(lp: anytype) bool {
    var probe = lp;
    const tok = probe.peek() orelse return false;
    if (tok.kind != .identifier) return false;
    const text = probe.tokenText(tok);
    const names = [_][]const u8{ "integer", "real", "character", "logical", "complex", "double", "type", "class", "byte" };
    for (names) |name| {
        if (std.ascii.eqlIgnoreCase(text, name)) return true;
    }
    return false;
}

pub fn looksLikeObsolescentStarLengthDeclaration(lp: anytype) bool {
    var probe = lp;
    const first = probe.peek() orelse return false;
    if (first.kind != .identifier) return false;
    const text = probe.tokenText(first);
    const names = [_][]const u8{ "integer", "real", "character", "logical", "complex", "double" };
    var known = false;
    for (names) |name| {
        if (std.ascii.eqlIgnoreCase(text, name)) {
            known = true;
            break;
        }
    }
    if (!known) return false;
    _ = probe.next();
    if (std.ascii.eqlIgnoreCase(text, "double")) {
        const second = probe.peek() orelse return false;
        if (second.kind == .identifier and std.ascii.eqlIgnoreCase(probe.tokenText(second), "precision")) _ = probe.next();
    }
    const next = probe.peek() orelse return false;
    return next.kind == .star;
}

pub fn hasStrayColonInDeclaratorList(text: []const u8) bool {
    var depth: usize = 0;
    var idx: usize = 0;
    var quote: u8 = 0;
    while (idx < text.len) : (idx += 1) {
        const ch = text[idx];
        if (quote != 0) {
            if (ch == quote) quote = 0;
            continue;
        }
        if (ch == 34 or ch == 39) {
            quote = ch;
            continue;
        }
        if (ch == '!') break;
        if (ch == '(' or ch == '[') depth += 1;
        if (ch == ')' or ch == ']') {
            if (depth > 0) depth -= 1;
        }
        if (depth != 0 or ch != ':') continue;
        const next_is_colon = idx + 1 < text.len and text[idx + 1] == ':';
        if (next_is_colon) {
            idx += 1;
            continue;
        }
        return true;
    }
    return false;
}

pub fn isCharacterDeclarationLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 9) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..9], "character")) return false;
    if (trimmed.len == 9) return true;
    const next = trimmed[9];
    return next == 32 or next == 9 or next == 40 or next == 44;
}

pub fn parenImbalanceMessage(text: []const u8) ?[]const u8 {
    var opens: isize = 0;
    var closes: isize = 0;
    var quote: u8 = 0;
    var idx: usize = 0;
    while (idx < text.len) : (idx += 1) {
        const ch = text[idx];
        if (quote != 0) {
            if (ch == quote) quote = 0;
            continue;
        }
        switch (ch) {
            '\'', '"' => quote = ch,
            '(' => opens += 1,
            ')' => closes += 1,
            else => {},
        }
    }
    if (opens > closes) return "Missing ')' in statement";
    if (closes > opens) return "Missing '(' in statement";
    return null;
}

pub fn malformedCharacterTypeSpecRequiresInit(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 9) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..9], "character")) return false;
    var idx: usize = 9;
    while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
    if (idx >= trimmed.len or trimmed[idx] != 40) return false;
    idx += 1;
    var depth: usize = 1;
    var item_start = idx;
    while (idx < trimmed.len) : (idx += 1) {
        const ch = trimmed[idx];
        if (ch == 40) depth += 1;
        if (ch == 41) {
            depth -= 1;
            if (depth == 0) return characterTypeSpecItemIsEmpty(trimmed[item_start..idx]);
        }
        if (depth == 1 and ch == 44) {
            if (characterTypeSpecItemIsEmpty(trimmed[item_start..idx])) return true;
            item_start = idx + 1;
        }
    }
    return false;
}

fn characterTypeSpecItemIsEmpty(item: []const u8) bool {
    const trimmed = std.mem.trim(u8, item, " \t");
    if (trimmed.len == 0) return true;
    if (std.mem.indexOfScalar(u8, trimmed, 61)) |eq| {
        const value = std.mem.trim(u8, trimmed[eq + 1 ..], " \t");
        return value.len == 0;
    }
    return false;
}

pub fn endStatementNamesOtherUnitKind(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const names = [_][]const u8{ "endfunction", "endsubroutine", "endmodule", "endblockdata" };
    for (names) |name| {
        if (trimmed.len < name.len) continue;
        if (!std.ascii.eqlIgnoreCase(trimmed[0..name.len], name)) continue;
        return true;
    }
    if (trimmed.len >= 3 and std.ascii.eqlIgnoreCase(trimmed[0..3], "end")) {
        var idx: usize = 3;
        while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
        const rest = trimmed[idx..];
        const kinds = [_][]const u8{ "function", "subroutine", "module", "blockdata" };
        for (kinds) |kind| {
            if (rest.len < kind.len) continue;
            if (std.ascii.eqlIgnoreCase(rest[0..kind.len], kind)) return true;
        }
    }
    return false;
}

pub fn looksLikeExecutableDerivedTypeDefinition(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 5) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..4], "type")) return false;
    if (trimmed.len > 4 and (trimmed[4] != 32 and trimmed[4] != 9)) return false;
    if (std.mem.indexOf(u8, trimmed, "::") != null) return false;
    if (std.mem.indexOfScalar(u8, trimmed, 61) != null) return false;
    var idx: usize = 4;
    while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
    const rest = trimmed[idx..];
    if (rest.len == 0) return false;
    if (std.ascii.startsWithIgnoreCase(rest, "is")) return false;
    return true;
}

pub fn isEndTypeLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (trimmed.len < 3) return false;
    if (!std.ascii.eqlIgnoreCase(trimmed[0..3], "end")) return false;
    var idx: usize = 3;
    while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
    const rest = trimmed[idx..];
    if (!std.ascii.startsWithIgnoreCase(rest, "type")) return false;
    if (rest.len > 4 and (rest[4] != 32 and rest[4] != 9)) return false;
    return true;
}

pub fn lineHasTypeParameterAttribute(text: []const u8) bool {
    var lower_buf: [512]u8 = undefined;
    if (text.len > lower_buf.len) return false;
    for (text, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..text.len];
    return std.mem.indexOf(u8, lower, "kind ::") != null or std.mem.indexOf(u8, lower, "len ::") != null;
}

pub fn duplicateAttributeHeaderMessage(text: []const u8) ?[]const u8 {
    var tokens_buf: [8][]const u8 = undefined;
    var count: usize = 0;
    var it = std.mem.tokenizeAny(u8, std.mem.trimStart(u8, text, " \t"), " \t");
    while (it.next()) |token| {
        if (count >= tokens_buf.len) break;
        tokens_buf[count] = token;
        count += 1;
    }
    if (count < 3) return null;
    const first = tokens_buf[0];
    if (!std.ascii.eqlIgnoreCase(first, tokens_buf[1])) return null;
    if (!std.ascii.eqlIgnoreCase(tokens_buf[2], "subroutine") and !std.ascii.eqlIgnoreCase(tokens_buf[2], "function")) return null;
    if (std.ascii.eqlIgnoreCase(first, "pure")) return "Duplicate PURE attribute specified";
    if (std.ascii.eqlIgnoreCase(first, "elemental")) return "Duplicate ELEMENTAL attribute";
    if (std.ascii.eqlIgnoreCase(first, "recursive")) return "Duplicate RECURSIVE attribute";
    return null;
}

pub fn startsWithEndSubroutine(text: []const u8) bool {
    return std.ascii.startsWithIgnoreCase(text, "end subroutine") or std.ascii.startsWithIgnoreCase(text, "endsubroutine");
}

pub fn looksLikeDataDeclaration(text: []const u8) bool {
    if (text.len == 0) return false;
    const first = text[0];
    return std.ascii.isAlphabetic(first);
}

pub fn derivedTypeDefinitionName(text: []const u8) ?[]const u8 {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    if (!std.ascii.startsWithIgnoreCase(trimmed, "type")) return null;
    if (trimmed.len > 4 and (trimmed[4] != 32 and trimmed[4] != 9)) return null;
    const rest = std.mem.trimStart(u8, trimmed[4..], " \t");
    if (rest.len == 0) return null;
    if (std.ascii.startsWithIgnoreCase(rest, "is")) return null;
    if (std.mem.indexOf(u8, rest, "::") != null) return null;
    if (std.mem.indexOfScalar(u8, rest, 40) != null) return null;
    var end: usize = 0;
    while (end < rest.len and (std.ascii.isAlphanumeric(rest[end]) or rest[end] == '_')) : (end += 1) {}
    if (end == 0) return null;
    const tail = std.mem.trimStart(u8, rest[end..], " \t");
    if (tail.len != 0 and tail[0] != 33) return null;
    return rest[0..end];
}

pub fn invalidIoStatusComponentLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const keywords = [_][]const u8{ "backspace", "flush", "rewind", "endfile" };
    var matched = false;
    for (keywords) |keyword| {
        if (!std.ascii.startsWithIgnoreCase(trimmed, keyword)) continue;
        if (trimmed.len > keyword.len and trimmed[keyword.len] != 32 and trimmed[keyword.len] != 9 and trimmed[keyword.len] != 40) continue;
        matched = true;
        break;
    }
    if (!matched) return false;
    var lower_buf: [512]u8 = undefined;
    if (text.len > lower_buf.len) return false;
    for (text, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..text.len];
    if (std.mem.indexOf(u8, lower, "iostat=") == null) return false;
    return std.mem.indexOf(u8, lower, "%kind") != null or std.mem.indexOf(u8, lower, "%len") != null;
}

pub fn invalidIoErrLabelLine(text: []const u8) bool {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const keywords = [_][]const u8{ "backspace", "flush", "rewind", "endfile" };
    var matched = false;
    for (keywords) |keyword| {
        if (!std.ascii.startsWithIgnoreCase(trimmed, keyword)) continue;
        if (trimmed.len > keyword.len and trimmed[keyword.len] != 32 and trimmed[keyword.len] != 9 and trimmed[keyword.len] != 40) continue;
        matched = true;
        break;
    }
    if (!matched) return false;
    var lower_buf: [512]u8 = undefined;
    if (text.len > lower_buf.len) return false;
    for (text, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..text.len];
    const err_index = std.mem.indexOf(u8, lower, "err=") orelse return false;
    const rest = std.mem.trimStart(u8, lower[err_index + 4 ..], " \t");
    return rest.len == 0 or rest[0] == 33;
}

pub fn invalidIoParenSyntaxMessage(text: []const u8) ?[]const u8 {
    const trimmed = std.mem.trimStart(u8, text, " \t");
    const keywords = [_][]const u8{ "rewind", "flush", "backspace", "endfile" };
    for (keywords) |keyword| {
        if (!std.ascii.startsWithIgnoreCase(trimmed, keyword)) continue;
        if (trimmed.len <= keyword.len) return null;
        var idx = keyword.len;
        while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
        if (idx >= trimmed.len or trimmed[idx] != 40) return null;
        idx += 1;
        while (idx < trimmed.len and (trimmed[idx] == 32 or trimmed[idx] == 9)) : (idx += 1) {}
        if (idx >= trimmed.len) return null;
        if (trimmed[idx] != 40 and trimmed[idx] != 45) return null;
        if (std.ascii.eqlIgnoreCase(keyword, "endfile")) return "Expecting END SUBROUTINE statement";
        return if (std.ascii.eqlIgnoreCase(keyword, "rewind"))
            "Syntax error in REWIND statement"
        else if (std.ascii.eqlIgnoreCase(keyword, "flush"))
            "Syntax error in FLUSH statement"
        else
            "Syntax error in BACKSPACE statement";
    }
    return null;
}

pub fn lineLooksLikeStatementFunction(lp: LineParser) bool {
    var scan = lp;
    _ = scan.expectIdentifier() orelse return false;
    _ = scan.expect(.l_paren) orelse return false;
    _ = scan.expectIdentifier() orelse return false;
    while (scan.consume(.comma)) {
        _ = scan.expectIdentifier() orelse return false;
    }
    _ = scan.expect(.r_paren) orelse return false;
    return scan.peekIs(.equals);
}

pub fn saveDeclSpecifiesCommonBlock(decl_node: Decl) bool {
    if (decl_node != .save) return false;
    for (decl_node.save.items) |item| {
        if (item == .common) return true;
    }
    return false;
}

pub fn moduleSpecPartExecutableMessage(lp: LineParser) ?[]const u8 {
    const first = lp.peek() orelse return null;
    if (first.kind != .identifier) return null;
    const text = lp.tokenText(first);
    if (std.ascii.eqlIgnoreCase(text, "STOP") or std.ascii.eqlIgnoreCase(text, "ERROR")) {
        return "Unexpected STOP statement in MODULE";
    }
    const executable = [_][]const u8{
        "SELECT", "ASSOCIATE", "DO",       "IF",       "WHERE",      "PRINT",
        "READ",   "WRITE",     "CALL",     "RETURN",   "EXIT",       "CYCLE",
        "GOTO",   "GO",        "ASSIGN",   "ALLOCATE", "DEALLOCATE", "NULLIFY",
        "OPEN",   "CLOSE",     "INQUIRE",  "REWIND",   "BACKSPACE",  "ENDFILE",
        "FLUSH",  "PAUSE",     "CONTINUE",
    };
    for (executable) |keyword| {
        if (std.ascii.eqlIgnoreCase(text, keyword)) {
            return "Executable statement cannot appear in this scope; a module specification part cannot contain executable constructs";
        }
    }
    return null;
}

pub fn misplacedUnitKeywordMessage(lp: LineParser) ?[]const u8 {
    if (firstTokenEquals(lp, "SEQUENCE")) return "Unexpected SEQUENCE statement";
    if (firstTokenEquals(lp, "ELSE") or firstTokenEquals(lp, "ELSEIF")) return "Unexpected ELSE statement";
    if (firstTokenEquals(lp, "BLOCKDATA")) return "Unexpected BLOCK DATA statement";
    if (firstTokenEquals(lp, "BLOCK") and secondTokenEquals(lp, "DATA")) return "Unexpected BLOCK DATA statement";
    if (firstTokenEquals(lp, "PROGRAM")) return "Unexpected PROGRAM statement";
    return null;
}

pub fn firstTokenEquals(lp: LineParser, keyword: []const u8) bool {
    if (lp.index >= lp.tokens.len) return false;
    const tok = lp.tokens[lp.index];
    if (tok.kind != .identifier) return false;
    return std.ascii.eqlIgnoreCase(lp.tokenText(tok), keyword);
}

pub fn secondTokenEquals(lp: LineParser, keyword: []const u8) bool {
    const next_index = lp.index + 1;
    if (next_index >= lp.tokens.len) return false;
    const tok = lp.tokens[next_index];
    if (tok.kind != .identifier) return false;
    return std.ascii.eqlIgnoreCase(lp.tokenText(tok), keyword);
}

pub fn mangledDerivedTypeHeader(lp: LineParser) bool {
    if (lp.tokens.len -| lp.index != 1) return false;
    const tok = lp.tokens[lp.index];
    if (tok.kind != .identifier) return false;
    const text = lp.tokenText(tok);
    if (text.len <= 4) return false;
    return std.ascii.startsWithIgnoreCase(text, "type");
}

pub fn secondTokenKind(lp: LineParser) ?lexer.TokenKind {
    const next_index = lp.index + 1;
    if (next_index >= lp.tokens.len) return null;
    return lp.tokens[next_index].kind;
}
