const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const catalog = @import("../../../../common/error_catalog.zig");
const context = @import("../../token_stream.zig");
const decl = @import("../../decl/mod.zig");
const declarators = @import("../../decl/declarators.zig");
const expr_parser = @import("../../expr.zig");
const root_diagnostics = @import("../diagnostics.zig");

const LineParser = context.LineParser;

pub fn isEnumStart(line: anytype, tokens: anytype) bool {
    const lp = LineParser.init(line, tokens);
    return lp.isKeywordSplit("ENUM") and !lp.isKeywordSplit("ENUMERATOR");
}

pub fn isEnumeratorStart(line: anytype, tokens: anytype) bool {
    const lp = LineParser.init(line, tokens);
    return lp.isKeywordSplit("ENUMERATOR");
}

pub fn isEndEnum(line: anytype, tokens: anytype) bool {
    var lp = LineParser.init(line, tokens);
    if (!lp.consumeKeyword("END") or !lp.consumeKeyword("ENUM")) return false;
    return lp.peek() == null;
}

pub fn noteOrphanEnumerator(diag_bag: anytype, line: anytype) void {
    emit(diag_bag, line, "ENUM definition statement expected");
}

pub fn noteUnexpectedEnum(diag_bag: anytype, line: anytype) void {
    emit(diag_bag, line, "Unexpected ENUM statement");
}

pub fn noteOrphanEndEnum(diag_bag: anytype, line: anytype, kind: ast.ProgramUnitKind) void {
    const message = switch (kind) {
        .program => "Expecting END PROGRAM statement",
        .module => "Expecting END MODULE statement",
        .subroutine => "Expecting END SUBROUTINE statement",
        .function => "Expecting END FUNCTION statement",
        .block_data => "Expecting END BLOCK DATA statement",
    };
    emit(diag_bag, line, message);
}

pub fn parse(
    self: anytype,
    decls: *std.array_list.Managed(ast.Decl),
    decl_sources: *std.array_list.Managed(ast.DeclSource),
    param_ints: *std.StringHashMap(i64),
) !void {
    const header_line = self.lines[self.index];
    const header_tokens = try self.tokensForIndex(self.index);
    var header = LineParser.init(header_line, header_tokens);
    if (!validHeader(&header)) {
        emit(self.diag_bag, header_line, "Syntax error in ENUM statement");
        self.index += 1;
        return;
    }
    self.index += 1;

    var seen = std.StringHashMap(void).init(self.arena);
    var next_value: i64 = 0;
    var valid_count: usize = 0;
    while (self.index < self.lines.len) {
        const line = self.lines[self.index];
        root_diagnostics.noteFallbackForLine(self.diag_bag, line);
        const tokens = try self.tokensForIndex(self.index);

        if (isEndEnum(line, tokens)) {
            if (valid_count == 0) emit(self.diag_bag, line, "ENUM has no ENUMERATORS");
            self.index += 1;
            return;
        }

        var end_scan = LineParser.init(line, tokens);
        if (end_scan.consumeKeyword("END")) {
            if (end_scan.consumeKeyword("ENUM")) {
                emit(self.diag_bag, line, "Syntax error in END ENUM statement");
            } else {
                emit(self.diag_bag, line, "Expecting END ENUM statement");
            }
            self.index += 1;
            continue;
        }

        if (isEnumStart(line, tokens)) {
            emit(self.diag_bag, line, "Unexpected ENUM statement");
            self.index += 1;
            while (self.index < self.lines.len) : (self.index += 1) {
                const nested_line = self.lines[self.index];
                const nested_tokens = try self.tokensForIndex(self.index);
                if (isEndEnum(nested_line, nested_tokens)) {
                    self.index += 1;
                    return;
                }
            }
            return;
        }

        if (!isEnumeratorStart(line, tokens)) {
            const lp = LineParser.init(line, tokens);
            if (decl.isDeclarationStart(lp)) {
                emit(self.diag_bag, line, "Unexpected data declaration statement in ENUM");
            } else if (lineHasAssignment(tokens)) {
                emit(self.diag_bag, line, "Unexpected assignment in ENUM definition");
            } else {
                emit(self.diag_bag, line, "ENUM definition statement expected");
            }
            self.index += 1;
            continue;
        }

        if (try parseEnumeratorLine(self, line, tokens, &seen, param_ints, &next_value)) |type_decl| {
            valid_count += type_decl.items.len;
            try decls.append(.{ .type_decl = type_decl });
            try decl_sources.append(root_diagnostics.sourceFromLine(line));
        }
        self.index += 1;
    }
}

fn validHeader(lp: *LineParser) bool {
    if (!lp.consumeKeyword("ENUM")) return false;
    if (!lp.consume(.comma)) return false;
    if (!lp.consumeKeyword("BIND")) return false;
    if (!lp.consume(.l_paren)) return false;
    if (!lp.consumeKeyword("C")) return false;
    if (!lp.consume(.r_paren)) return false;
    return lp.peek() == null;
}

const PendingEnumerator = struct {
    name: []const u8,
    value: i64,
};

fn parseEnumeratorLine(
    self: anytype,
    line: anytype,
    tokens: anytype,
    seen: *std.StringHashMap(void),
    param_ints: *std.StringHashMap(i64),
    next_value: *i64,
) !?ast.TypeDecl {
    var lp = LineParser.init(line, tokens);
    _ = lp.consumeKeyword("ENUMERATOR");
    const has_double_colon = declarators.consumeDoubleColon(&lp);

    var pending = std.array_list.Managed(PendingEnumerator).init(self.arena);
    var value = next_value.*;
    var valid = true;
    while (lp.peek() != null) {
        const name = lp.readName(self.arena) orelse {
            emit(self.diag_bag, line, "Syntax error in ENUMERATOR definition");
            return null;
        };
        if (lp.peekIs(.l_paren)) {
            emit(self.diag_bag, line, "Syntax error in ENUMERATOR definition");
            return null;
        }
        if (seen.contains(name) or pendingContains(pending.items, name)) {
            emit(self.diag_bag, line, "Enumerator already has basic type of INTEGER");
            valid = false;
        }

        if (lp.consume(.equals)) {
            if (!has_double_colon) {
                emit(self.diag_bag, line, "Syntax error in ENUMERATOR definition");
                return null;
            }
            const value_expr = expr_parser.parseExpr(&lp, self.arena, 0) catch {
                emit(self.diag_bag, line, "Syntax error in ENUMERATOR definition");
                return null;
            };
            if (value_expr.* == .identifier and param_ints.get(value_expr.identifier) == null) {
                emit(self.diag_bag, line, "Enumerator initializer is a variable");
                valid = false;
            } else if (evalEnumInt(value_expr, param_ints)) |explicit| {
                value = explicit;
                if (value > std.math.maxInt(i32) or value < std.math.minInt(i32)) {
                    if (literalHasWideOverflow(value_expr, value)) {
                        emit(self.diag_bag, line, "Arithmetic overflow in ENUMERATOR value");
                    } else {
                        emit(self.diag_bag, line, "Enumerator value is too big for its kind");
                    }
                    valid = false;
                }
            } else {
                emit(self.diag_bag, line, "ENUMERATOR must be initialized with integer expression");
                valid = false;
            }
        }

        try pending.append(.{ .name = name, .value = value });
        value = std.math.add(i64, value, 1) catch blk: {
            emit(self.diag_bag, line, "Arithmetic overflow in ENUMERATOR value");
            valid = false;
            break :blk value;
        };
        if (!lp.consume(.comma)) break;
    }
    if (lp.peek() != null or pending.items.len == 0) {
        emit(self.diag_bag, line, "Syntax error in ENUMERATOR definition");
        return null;
    }
    if (!valid) return null;

    const items = try self.arena.alloc(ast.Declarator, pending.items.len);
    for (pending.items, 0..) |item, idx| {
        const value_text = try std.fmt.allocPrint(self.arena, "{d}", .{item.value});
        const value_expr = try self.arena.create(ast.Expr);
        value_expr.* = .{ .literal = .{ .kind = .integer, .text = value_text } };
        items[idx] = .{
            .name = item.name,
            .dims = &.{},
            .char_len = null,
            .init = value_expr,
        };
        try seen.put(item.name, {});
        try param_ints.put(item.name, item.value);
    }
    next_value.* = value;
    return .{
        .type_kind = .integer,
        .items = items,
        .parameter = true,
    };
}

fn pendingContains(items: []const PendingEnumerator, name: []const u8) bool {
    for (items) |item| if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
    return false;
}

fn evalEnumInt(expr: *ast.Expr, param_ints: *const std.StringHashMap(i64)) ?i64 {
    return switch (expr.*) {
        .literal => |literal| if (literal.kind == .integer) parseIntegerLiteral(literal.text) else null,
        .identifier => |name| param_ints.get(name),
        .unary => |unary| blk: {
            const inner = evalEnumInt(unary.expr, param_ints) orelse break :blk null;
            break :blk switch (unary.op) {
                .plus => inner,
                .minus => std.math.sub(i64, 0, inner) catch null,
                else => null,
            };
        },
        .binary => |binary| blk: {
            const left = evalEnumInt(binary.left, param_ints) orelse break :blk null;
            const right = evalEnumInt(binary.right, param_ints) orelse break :blk null;
            break :blk switch (binary.op) {
                .add => std.math.add(i64, left, right) catch null,
                .sub => std.math.sub(i64, left, right) catch null,
                .mul => std.math.mul(i64, left, right) catch null,
                .div => if (right == 0) null else @divTrunc(left, right),
                else => null,
            };
        },
        else => null,
    };
}

fn parseIntegerLiteral(text: []const u8) ?i64 {
    const end = std.mem.indexOfScalar(u8, text, '_') orelse text.len;
    return std.fmt.parseInt(i64, text[0..end], 10) catch null;
}

fn literalHasWideOverflow(expr: *const ast.Expr, value: i64) bool {
    if (expr.* != .literal or expr.literal.kind != .integer) return false;
    return std.mem.indexOfScalar(u8, expr.literal.text, '_') != null and value > std.math.maxInt(u32);
}

fn lineHasAssignment(tokens: anytype) bool {
    for (tokens) |token| if (token.kind == .equals) return true;
    return false;
}

fn emit(diag_bag: anytype, line: anytype, message: []const u8) void {
    diag_bag.set(
        line.span.start_line,
        if (line.segments.len > 0) line.segments[0].column else 1,
        catalog.parser.invalid_enum_stmt_syntax.code,
        message,
        line.text,
    );
}
