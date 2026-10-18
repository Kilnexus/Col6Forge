const std = @import("std");
const Error = std.zig.string_literal.ParseError;

pub const ByteSpan = struct {
    start: u32,
    end: u32,

    pub fn slice(self: ByteSpan, source: []const u8) []const u8 {
        std.debug.assert(self.start <= self.end);
        std.debug.assert(self.end <= source.len);
        return source[self.start..self.end];
    }
};

pub const AccessPath = struct {
    source: ByteSpan,
    canonical: []const u8,
    /// False when only a statically known suffix survived an indirect access
    /// such as a dereference, `@field`, or dynamic receiver.
    complete: bool = true,

    pub fn basename(self: AccessPath) []const u8 {
        const dot = std.mem.lastIndexOfScalar(u8, self.canonical, '.') orelse return self.canonical;
        return self.canonical[dot + 1 ..];
    }
};

pub fn normalizedAccessPath(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) Error!?AccessPath {
    var builder = std.ArrayList(u8).empty;
    defer builder.deinit(scratch);
    const status = try appendAccessPath(scratch, &builder, tree, node);
    if (status == .none) return null;

    return .{
        .source = nodeSpan(tree, node),
        .canonical = try storage.dupe(u8, builder.items),
        .complete = status == .complete,
    };
}

const Status = enum {
    none,
    partial,
    complete,
};

fn appendAccessPath(
    allocator: std.mem.Allocator,
    builder: *std.ArrayList(u8),
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) Error!Status {
    return switch (tree.nodeTag(node)) {
        .identifier => if (try appendIdentifierToken(allocator, builder, tree, tree.nodeMainToken(node)))
            .complete
        else
            .partial,
        .grouped_expression => appendAccessPath(
            allocator,
            builder,
            tree,
            tree.nodeData(node).node_and_token[0],
        ),
        .field_access => fieldAccessPath(allocator, builder, tree, node),
        .deref => indirectAccessPath(allocator, builder, tree, tree.nodeData(node).node),
        .unwrap_optional => indirectAccessPath(
            allocator,
            builder,
            tree,
            tree.nodeData(node).node_and_token[0],
        ),
        .builtin_call, .builtin_call_comma, .builtin_call_two, .builtin_call_two_comma => builtinAccessPath(
            allocator,
            builder,
            tree,
            node,
        ),
        else => .none,
    };
}

fn fieldAccessPath(
    allocator: std.mem.Allocator,
    builder: *std.ArrayList(u8),
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) Error!Status {
    const lhs, const field_token = tree.nodeData(node).node_and_token;
    const lhs_status = try appendAccessPath(allocator, builder, tree, lhs);
    if (lhs_status == .none) builder.clearRetainingCapacity();
    if (builder.items.len != 0) try builder.append(allocator, '.');
    const plain_field = try appendIdentifierToken(allocator, builder, tree, field_token);
    return if (lhs_status == .complete and plain_field) .complete else .partial;
}

fn indirectAccessPath(
    allocator: std.mem.Allocator,
    builder: *std.ArrayList(u8),
    tree: std.zig.Ast,
    child: std.zig.Ast.Node.Index,
) Error!Status {
    const status = try appendAccessPath(allocator, builder, tree, child);
    return if (status == .none) .none else .partial;
}

fn builtinAccessPath(
    allocator: std.mem.Allocator,
    builder: *std.ArrayList(u8),
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) Error!Status {
    const builtin_name = tree.tokenSlice(tree.nodeMainToken(node));
    var buffer: [2]std.zig.Ast.Node.Index = undefined;
    const params = tree.builtinCallParams(&buffer, node) orelse return .none;
    if (!std.mem.eql(u8, builtin_name, "@field")) {
        const value_index: usize = if (std.mem.eql(u8, builtin_name, "@as"))
            1
        else if (isIndirectAccessBuiltin(builtin_name))
            0
        else
            return .none;
        if (value_index >= params.len) return .none;
        const status = try appendAccessPath(allocator, builder, tree, params[value_index]);
        return if (status == .none) .none else .partial;
    }
    if (params.len != 2 or tree.nodeTag(params[1]) != .string_literal) return .none;

    const field_source = tree.getNodeSource(params[1]);
    const field = try std.zig.string_literal.parseAlloc(allocator, field_source);
    defer allocator.free(field);
    if (!isPlainIdentifier(field)) return .none;

    const lhs_status = try appendAccessPath(allocator, builder, tree, params[0]);
    if (lhs_status == .none) builder.clearRetainingCapacity();
    if (builder.items.len != 0) try builder.append(allocator, '.');
    try builder.appendSlice(allocator, field);
    return .partial;
}

fn isIndirectAccessBuiltin(name: []const u8) bool {
    return std.mem.eql(u8, name, "@ptrCast") or
        std.mem.eql(u8, name, "@alignCast") or
        std.mem.eql(u8, name, "@addrSpaceCast") or
        std.mem.eql(u8, name, "@constCast") or
        std.mem.eql(u8, name, "@volatileCast") or
        std.mem.eql(u8, name, "@bitCast");
}

fn appendIdentifierToken(
    allocator: std.mem.Allocator,
    builder: *std.ArrayList(u8),
    tree: std.zig.Ast,
    token: std.zig.Ast.TokenIndex,
) Error!bool {
    const raw = tree.tokenSlice(token);
    if (!std.mem.startsWith(u8, raw, "@\"")) {
        try builder.appendSlice(allocator, raw);
        return true;
    }

    const decoded = try std.zig.string_literal.parseAlloc(allocator, raw[1..]);
    defer allocator.free(decoded);
    if (!isPlainIdentifier(decoded)) {
        try builder.appendSlice(allocator, raw);
        return false;
    }
    try builder.appendSlice(allocator, decoded);
    return true;
}

fn isPlainIdentifier(value: []const u8) bool {
    if (value.len == 0 or !isIdentifierStart(value[0])) return false;
    for (value[1..]) |ch| if (!isIdentifierContinue(ch)) return false;
    return true;
}

pub fn isIdentifierStart(ch: u8) bool {
    return ch == '_' or std.ascii.isAlphabetic(ch);
}

pub fn isIdentifierContinue(ch: u8) bool {
    return ch == '_' or std.ascii.isAlphanumeric(ch);
}

pub fn nodeSpan(tree: std.zig.Ast, node: std.zig.Ast.Node.Index) ByteSpan {
    const first = tree.firstToken(node);
    const last = tree.lastToken(node);
    const start = tree.tokenStart(first);
    return .{
        .start = start,
        .end = tree.tokenStart(last) + @as(u32, @intCast(tree.tokenSlice(last).len)),
    };
}
