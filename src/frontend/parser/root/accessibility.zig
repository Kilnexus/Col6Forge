const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const decl_queries = @import("../../../ast/decl_queries.zig");
const context = @import("../token_stream.zig");

const LineParser = context.LineParser;

pub const Builder = struct {
    private_names: std.array_list.Managed([]const u8),
    public_names: std.array_list.Managed([]const u8),
    default_private: bool,

    pub fn init(arena: std.mem.Allocator, default_private: bool) Builder {
        return .{
            .private_names = std.array_list.Managed([]const u8).init(arena),
            .public_names = std.array_list.Managed([]const u8).init(arena),
            .default_private = default_private,
        };
    }

    pub fn consume(self: *Builder, lp: *LineParser, arena: std.mem.Allocator) !bool {
        const make_private = if (lp.consumeKeyword("PRIVATE"))
            true
        else if (lp.consumeKeyword("PUBLIC"))
            false
        else
            return false;

        _ = lp.consume(.comma);
        _ = consumeDoubleColon(lp);
        if (lp.peek() == null) {
            self.default_private = make_private;
            return true;
        }

        const names = if (make_private) &self.private_names else &self.public_names;
        while (lp.peek() != null) {
            const name = if (lp.isKeywordSplit("ASSIGNMENT"))
                try parseAssignmentName(arena, lp)
            else if (lp.isKeywordSplit("OPERATOR"))
                try parseOperatorName(arena, lp)
            else if ((lp.isKeywordSplit("WRITE") or lp.isKeywordSplit("READ")) and dataTransferNameFollowedByParen(lp.*))
                try parseDataTransferName(arena, lp)
            else
                lp.readName(arena) orelse return error.MissingName;
            try names.append(name);
            if (!lp.consume(.comma)) break;
        }
        if (lp.peek() != null) return error.UnexpectedToken;
        return true;
    }

    pub fn finish(self: *Builder) !ast.ModuleAccess {
        return .{
            .default_private = self.default_private,
            .private_names = try self.private_names.toOwnedSlice(),
            .public_names = try self.public_names.toOwnedSlice(),
        };
    }
};

pub fn appendAncestor(
    arena: std.mem.Allocator,
    inherited: []const []const u8,
    name: []const u8,
) ![]const []const u8 {
    for (inherited) |ancestor| {
        if (std.ascii.eqlIgnoreCase(ancestor, name)) return inherited;
    }
    const names = try arena.alloc([]const u8, inherited.len + 1);
    @memcpy(names[0..inherited.len], inherited);
    names[inherited.len] = name;
    return names;
}

fn parseAssignmentName(arena: std.mem.Allocator, lp: *LineParser) ![]const u8 {
    _ = lp.consumeKeyword("ASSIGNMENT");
    _ = lp.expect(.l_paren) orelse return error.UnexpectedToken;
    _ = lp.expect(.equals) orelse return error.UnexpectedToken;
    _ = lp.expect(.r_paren) orelse return error.UnexpectedToken;
    return arena.dupe(u8, "assignment(=)");
}

fn parseOperatorName(arena: std.mem.Allocator, lp: *LineParser) ![]const u8 {
    _ = lp.consumeKeyword("OPERATOR");
    _ = lp.expect(.l_paren) orelse return error.UnexpectedToken;
    var spelling = std.array_list.Managed(u8).init(arena);
    while (!lp.peekIs(.r_paren)) {
        const token = lp.next();
        try spelling.appendSlice(lp.tokenText(token));
    }
    _ = lp.expect(.r_paren) orelse return error.UnexpectedToken;
    return std.fmt.allocPrint(arena, "operator({s})", .{spelling.items});
}

pub fn nameIsPublic(access: ast.ModuleAccess, decls: []const ast.Decl, name: []const u8) bool {
    var declared_private = false;
    var declared_public = false;
    for (decls) |decl_node| {
        if (!decl_queries.exportsName(decl_node, name)) continue;
        switch (decl_node) {
            .type_decl => |decl| {
                declared_private = declared_private or decl.private;
                declared_public = declared_public or decl.public;
            },
            .procedure => |decl| {
                declared_private = declared_private or decl.private;
                declared_public = declared_public or decl.public;
            },
            .derived_type_def => |decl| {
                declared_private = declared_private or decl.private;
                declared_public = declared_public or decl.public;
            },
            else => {},
        }
    }
    return access.isPublic(name, declared_private, declared_public);
}

pub fn hasPublicDeclExport(access: ast.ModuleAccess, decls: []const ast.Decl, name: []const u8) bool {
    if (!nameIsPublic(access, decls, name)) return false;
    for (decls) |decl_node| {
        if (decl_queries.exportsName(decl_node, name)) return true;
    }
    return false;
}

pub fn requiresFiltering(access: ast.ModuleAccess, decls: []const ast.Decl) bool {
    if (access.default_private or access.private_names.len != 0 or access.public_names.len != 0) return true;
    for (decls) |decl_node| switch (decl_node) {
        .type_decl => |decl| if (decl.private) return true,
        .procedure => |decl| if (decl.private) return true,
        .derived_type_def => |decl| if (decl.private) return true,
        else => {},
    };
    return false;
}

pub fn importedDecl(access: ast.ModuleAccess, decls: []const ast.Decl, decl_node: ast.Decl, name: []const u8) ast.Decl {
    const imported_private = !nameIsPublic(access, decls, name);
    return switch (decl_node) {
        .type_decl => |decl| blk: {
            var imported = decl;
            imported.private = imported_private;
            imported.public = false;
            break :blk .{ .type_decl = imported };
        },
        .procedure => |decl| blk: {
            var imported = decl;
            imported.private = imported_private;
            imported.public = false;
            break :blk .{ .procedure = imported };
        },
        .derived_type_def => |decl| blk: {
            var imported = decl;
            imported.private = imported_private;
            imported.public = false;
            break :blk .{ .derived_type_def = imported };
        },
        else => decl_node,
    };
}

fn consumeDoubleColon(lp: *LineParser) bool {
    if (lp.index + 1 >= lp.tokens.len) return false;
    if (lp.tokens[lp.index].kind != .colon or lp.tokens[lp.index + 1].kind != .colon) return false;
    _ = lp.next();
    _ = lp.next();
    return true;
}

fn parseDataTransferName(arena: std.mem.Allocator, lp: *LineParser) ![]const u8 {
    const keyword = if (lp.consumeKeyword("WRITE")) "write" else if (lp.consumeKeyword("READ")) "read" else return error.MissingName;
    _ = lp.expect(.l_paren) orelse return error.UnexpectedToken;
    const mode = lp.readName(arena) orelse return error.MissingName;
    _ = lp.expect(.r_paren) orelse return error.UnexpectedToken;
    if (!std.ascii.eqlIgnoreCase(mode, "formatted") and !std.ascii.eqlIgnoreCase(mode, "unformatted")) {
        return error.UnexpectedToken;
    }
    return std.fmt.allocPrint(arena, "{s}({s})", .{ keyword, mode });
}
fn dataTransferNameFollowedByParen(lp: LineParser) bool {
    var probe = lp;
    if (!probe.consumeKeyword("WRITE") and !probe.consumeKeyword("READ")) return false;
    return probe.peekIs(.l_paren);
}
