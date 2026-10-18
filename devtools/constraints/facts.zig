const std = @import("std");
const access_mod = @import("access.zig");

pub const ByteSpan = access_mod.ByteSpan;
pub const AccessPath = access_mod.AccessPath;
const normalizedAccessPath = access_mod.normalizedAccessPath;
const nodeSpan = access_mod.nodeSpan;
const isIdentifierStart = access_mod.isIdentifierStart;
const isIdentifierContinue = access_mod.isIdentifierContinue;

pub const DeclFlags = struct {
    is_pub: bool = false,
    is_extern: bool = false,
    is_export: bool = false,
};

pub const DefinitionKind = enum {
    function,
    binding,
    type_struct,
    type_union,
    type_enum,
};

pub const Definition = struct {
    name: ByteSpan,
    declaration: ByteSpan,
    body: ?ByteSpan,
    kind: DefinitionKind,
    flags: DeclFlags,
};

pub const Import = struct {
    expression: ByteSpan,
    literal: ByteSpan,
    decoded: []const u8,
    binding: ?ByteSpan = null,
};

pub const Call = struct {
    expression: ByteSpan,
    callee: AccessPath,
};

pub const Alias = struct {
    declaration: ByteSpan,
    name: ByteSpan,
    target: AccessPath,
};

pub const RootDeclKind = enum {
    test_decl,
    import_alias,
    other,
};

pub const RootDecl = struct {
    span: ByteSpan,
    kind: RootDeclKind,
};

pub const Export = union(enum) {
    declaration: u32,
    builtin_call: ByteSpan,
};

pub const FingerprintMode = enum {
    lexical,
    ast,
};

pub const FunctionFingerprint = struct {
    name: ByteSpan,
    declaration_start: u32,
    normalized_body: []const u8,
    body_hash: u64,
};

pub const FileFacts = struct {
    line_starts: []const u32,
    imports: []const Import,
    unsupported_imports: []const ByteSpan,
    definitions: []const Definition,
    calls: []const Call,
    aliases: []const Alias,
    member_accesses: []const AccessPath,
    test_blocks: []const ByteSpan,
    root_declarations: []const RootDecl,
    exports: []const Export,
    lexical_fingerprints: []const FunctionFingerprint,
    ast_fingerprints: []const FunctionFingerprint,

    pub fn fingerprints(self: FileFacts, mode: FingerprintMode) []const FunctionFingerprint {
        return switch (mode) {
            .lexical => self.lexical_fingerprints,
            .ast => self.ast_fingerprints,
        };
    }

    pub fn containsTestOffset(self: FileFacts, offset: u32) bool {
        for (self.test_blocks) |span| {
            if (offset >= span.start and offset < span.end) return true;
        }
        return false;
    }
};

const Builder = struct {
    line_starts: std.ArrayList(u32) = .empty,
    imports: std.ArrayList(Import) = .empty,
    unsupported_imports: std.ArrayList(ByteSpan) = .empty,
    definitions: std.ArrayList(Definition) = .empty,
    calls: std.ArrayList(Call) = .empty,
    aliases: std.ArrayList(Alias) = .empty,
    member_accesses: std.ArrayList(AccessPath) = .empty,
    test_blocks: std.ArrayList(ByteSpan) = .empty,
    root_declarations: std.ArrayList(RootDecl) = .empty,
    exports: std.ArrayList(Export) = .empty,
    lexical_fingerprints: std.ArrayList(FunctionFingerprint) = .empty,
    ast_fingerprints: std.ArrayList(FunctionFingerprint) = .empty,

    fn deinit(self: *Builder, allocator: std.mem.Allocator) void {
        self.line_starts.deinit(allocator);
        self.imports.deinit(allocator);
        self.unsupported_imports.deinit(allocator);
        self.definitions.deinit(allocator);
        self.calls.deinit(allocator);
        self.aliases.deinit(allocator);
        self.member_accesses.deinit(allocator);
        self.test_blocks.deinit(allocator);
        self.root_declarations.deinit(allocator);
        self.exports.deinit(allocator);
        self.lexical_fingerprints.deinit(allocator);
        self.ast_fingerprints.deinit(allocator);
        self.* = undefined;
    }

    fn finish(self: *const Builder, storage: std.mem.Allocator) !FileFacts {
        return .{
            .line_starts = try storage.dupe(u32, self.line_starts.items),
            .imports = try storage.dupe(Import, self.imports.items),
            .unsupported_imports = try storage.dupe(ByteSpan, self.unsupported_imports.items),
            .definitions = try storage.dupe(Definition, self.definitions.items),
            .calls = try storage.dupe(Call, self.calls.items),
            .aliases = try storage.dupe(Alias, self.aliases.items),
            .member_accesses = try storage.dupe(AccessPath, self.member_accesses.items),
            .test_blocks = try storage.dupe(ByteSpan, self.test_blocks.items),
            .root_declarations = try storage.dupe(RootDecl, self.root_declarations.items),
            .exports = try storage.dupe(Export, self.exports.items),
            .lexical_fingerprints = try storage.dupe(FunctionFingerprint, self.lexical_fingerprints.items),
            .ast_fingerprints = try storage.dupe(FunctionFingerprint, self.ast_fingerprints.items),
        };
    }
};

const ImportBindings = std.AutoHashMapUnmanaged(std.zig.Ast.Node.Index, ByteSpan);

/// `storage` owns every returned slice and string and must outlive the result.
/// The project snapshot supplies an arena for this purpose.
pub fn extract(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    tree: *const std.zig.Ast,
) !FileFacts {
    std.debug.assert(tree.errors.len == 0);

    var builder: Builder = .{};
    defer builder.deinit(scratch);

    try appendLineStarts(scratch, &builder, tree.source);
    try appendRootDeclarations(scratch, &builder, tree.*);

    var fn_proto_buffer: [1]std.zig.Ast.Node.Index = undefined;
    var builtin_param_buffer: [2]std.zig.Ast.Node.Index = undefined;
    const node_tags = tree.nodes.items(.tag);
    var import_bindings: ImportBindings = .{};
    defer import_bindings.deinit(scratch);
    try collectImportBindings(scratch, &import_bindings, tree.*, node_tags);

    for (node_tags, 0..) |tag, idx| {
        const node: std.zig.Ast.Node.Index = @enumFromInt(idx);
        switch (tag) {
            .test_decl => try builder.test_blocks.append(scratch, nodeSpan(tree.*, node)),
            .fn_decl => try appendFunctionDefinition(
                scratch,
                storage,
                &builder,
                tree.*,
                &fn_proto_buffer,
                node,
            ),
            .fn_proto, .fn_proto_multi, .fn_proto_one, .fn_proto_simple => {
                if (isRootDeclaration(tree.*, node)) {
                    try appendFunctionPrototypeDefinition(
                        scratch,
                        &builder,
                        tree.*,
                        &fn_proto_buffer,
                        node,
                    );
                }
            },
            .global_var_decl, .local_var_decl, .simple_var_decl, .aligned_var_decl => {
                try appendVariableDefinition(scratch, &builder, tree.*, node);
                try appendAlias(scratch, storage, &builder, tree.*, node);
            },
            .call, .call_comma, .call_one, .call_one_comma => try appendFunctionCall(
                scratch,
                storage,
                &builder,
                tree.*,
                &fn_proto_buffer,
                node,
            ),
            .field_access => try appendMemberAccess(scratch, storage, &builder, tree.*, node),
            .builtin_call, .builtin_call_comma, .builtin_call_two, .builtin_call_two_comma => {
                try appendBuiltinFact(
                    scratch,
                    storage,
                    &builder,
                    tree.*,
                    &builtin_param_buffer,
                    &import_bindings,
                    node,
                );
            },
            else => {},
        }
    }

    try appendLexicalFingerprints(scratch, storage, tree.source, &builder);
    return builder.finish(storage);
}

const ImportBinding = struct {
    import_node: std.zig.Ast.Node.Index,
    name: ByteSpan,
};

fn collectImportBindings(
    allocator: std.mem.Allocator,
    bindings: *ImportBindings,
    tree: std.zig.Ast,
    node_tags: []const std.zig.Ast.Node.Tag,
) !void {
    for (node_tags, 0..) |tag, idx| switch (tag) {
        .global_var_decl, .local_var_decl, .simple_var_decl, .aligned_var_decl => {
            const node: std.zig.Ast.Node.Index = @enumFromInt(idx);
            const binding = importBinding(tree, node) orelse continue;
            const result = try bindings.getOrPut(allocator, binding.import_node);
            std.debug.assert(!result.found_existing);
            result.value_ptr.* = binding.name;
        },
        else => {},
    };
}

fn appendLineStarts(allocator: std.mem.Allocator, builder: *Builder, source: []const u8) !void {
    try builder.line_starts.append(allocator, 0);
    for (source, 0..) |ch, idx| {
        if (ch == '\n' and idx + 1 < source.len) {
            try builder.line_starts.append(allocator, @intCast(idx + 1));
        }
    }
}

fn appendRootDeclarations(allocator: std.mem.Allocator, builder: *Builder, tree: std.zig.Ast) !void {
    for (tree.rootDecls()) |node| {
        const kind: RootDeclKind = switch (tree.nodeTag(node)) {
            .test_decl => .test_decl,
            .global_var_decl, .local_var_decl, .simple_var_decl, .aligned_var_decl => if (isImportAliasDecl(tree, node)) .import_alias else .other,
            else => .other,
        };
        try builder.root_declarations.append(allocator, .{
            .span = nodeSpan(tree, node),
            .kind = kind,
        });
    }
}

fn isImportAliasDecl(tree: std.zig.Ast, node: std.zig.Ast.Node.Index) bool {
    return importBinding(tree, node) != null;
}

fn importBinding(tree: std.zig.Ast, node: std.zig.Ast.Node.Index) ?ImportBinding {
    const var_decl = tree.fullVarDecl(node) orelse return null;
    const init_node = var_decl.ast.init_node.unwrap() orelse return null;
    switch (tree.nodeTag(init_node)) {
        .builtin_call, .builtin_call_comma, .builtin_call_two, .builtin_call_two_comma => {},
        else => return null,
    }
    if (!std.mem.eql(u8, tree.tokenSlice(tree.nodeMainToken(init_node)), "@import")) return null;

    var buffer: [2]std.zig.Ast.Node.Index = undefined;
    const params = tree.builtinCallParams(&buffer, init_node) orelse return null;
    if (params.len != 1) return null;
    if (tree.nodeTag(params[0]) != .string_literal) return null;
    const source = tree.getNodeSource(params[0]);
    if (source.len < 2 or source[0] != '"' or source[source.len - 1] != '"') return null;

    const name_token = var_decl.ast.mut_token + 1;
    if (tree.tokenTag(name_token) != .identifier) return null;
    return .{
        .import_node = init_node,
        .name = tokenSpan(tree, name_token),
    };
}

fn isRootDeclaration(tree: std.zig.Ast, node: std.zig.Ast.Node.Index) bool {
    for (tree.rootDecls()) |root_node| {
        if (root_node == node) return true;
    }
    return false;
}

fn appendFunctionDefinition(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    fn_proto_buffer: *[1]std.zig.Ast.Node.Index,
    node: std.zig.Ast.Node.Index,
) !void {
    const fn_proto = tree.fullFnProto(fn_proto_buffer, node) orelse return;
    const name_token = fn_proto.name_token orelse return;
    const node_data = tree.nodeData(node).node_and_node;
    const body_node = node_data[1];
    const flags = functionFlags(tree, fn_proto);
    const definition_index: u32 = @intCast(builder.definitions.items.len);
    try builder.definitions.append(scratch, .{
        .name = tokenSpan(tree, name_token),
        .declaration = nodeSpan(tree, node),
        .body = nodeSpan(tree, body_node),
        .kind = .function,
        .flags = flags,
    });
    if (flags.is_pub or flags.is_export) {
        try builder.exports.append(scratch, .{ .declaration = definition_index });
    }

    const body_source = tree.getNodeSource(body_node);
    const normalized_body = try normalizeBodyAst(
        scratch,
        storage,
        body_source,
    );
    try builder.ast_fingerprints.append(scratch, .{
        .name = tokenSpan(tree, name_token),
        .declaration_start = tree.tokenStart(fn_proto.firstToken()),
        .normalized_body = normalized_body,
        .body_hash = bodyHash(normalized_body),
    });
}

fn appendFunctionPrototypeDefinition(
    allocator: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    fn_proto_buffer: *[1]std.zig.Ast.Node.Index,
    node: std.zig.Ast.Node.Index,
) !void {
    const fn_proto = tree.fullFnProto(fn_proto_buffer, node) orelse return;
    const name_token = fn_proto.name_token orelse return;
    const flags = functionFlags(tree, fn_proto);
    const definition_index: u32 = @intCast(builder.definitions.items.len);
    try builder.definitions.append(allocator, .{
        .name = tokenSpan(tree, name_token),
        .declaration = nodeSpan(tree, node),
        .body = null,
        .kind = .function,
        .flags = flags,
    });
    if (flags.is_pub or flags.is_export) {
        try builder.exports.append(allocator, .{ .declaration = definition_index });
    }
}

fn functionFlags(tree: std.zig.Ast, fn_proto: std.zig.Ast.full.FnProto) DeclFlags {
    var flags: DeclFlags = .{ .is_pub = fn_proto.visib_token != null };
    if (fn_proto.extern_export_inline_token) |token| {
        switch (tree.tokenTag(token)) {
            .keyword_extern => flags.is_extern = true,
            .keyword_export => flags.is_export = true,
            else => {},
        }
    }
    return flags;
}

fn appendVariableDefinition(
    allocator: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) !void {
    const var_decl = tree.fullVarDecl(node) orelse return;
    const name_token = var_decl.ast.mut_token + 1;
    if (tree.tokenTag(name_token) != .identifier) return;

    var flags: DeclFlags = .{ .is_pub = var_decl.visib_token != null };
    if (var_decl.extern_export_token) |token| {
        switch (tree.tokenTag(token)) {
            .keyword_extern => flags.is_extern = true,
            .keyword_export => flags.is_export = true,
            else => {},
        }
    }

    const kind = if (var_decl.ast.init_node.unwrap()) |init_node|
        classifyTypeDefinition(tree.getNodeSource(init_node)) orelse .binding
    else
        .binding;
    const definition_index: u32 = @intCast(builder.definitions.items.len);
    try builder.definitions.append(allocator, .{
        .name = tokenSpan(tree, name_token),
        .declaration = nodeSpan(tree, node),
        .body = null,
        .kind = kind,
        .flags = flags,
    });
    if (flags.is_pub or flags.is_export) {
        try builder.exports.append(allocator, .{ .declaration = definition_index });
    }
}

fn classifyTypeDefinition(source: []const u8) ?DefinitionKind {
    const trimmed = std.mem.trim(u8, source, &std.ascii.whitespace);
    if (std.mem.startsWith(u8, trimmed, "struct") or
        std.mem.startsWith(u8, trimmed, "packed struct") or
        std.mem.startsWith(u8, trimmed, "extern struct")) return .type_struct;
    if (std.mem.startsWith(u8, trimmed, "union") or
        std.mem.startsWith(u8, trimmed, "packed union") or
        std.mem.startsWith(u8, trimmed, "extern union")) return .type_union;
    if (std.mem.startsWith(u8, trimmed, "enum")) return .type_enum;
    return null;
}

fn appendAlias(
    allocator: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) !void {
    const var_decl = tree.fullVarDecl(node) orelse return;
    const init_node = var_decl.ast.init_node.unwrap() orelse return;
    const target = try normalizedAccessPath(allocator, storage, tree, init_node) orelse return;
    const name_token = var_decl.ast.mut_token + 1;
    if (tree.tokenTag(name_token) != .identifier) return;

    try builder.aliases.append(allocator, .{
        .declaration = nodeSpan(tree, node),
        .name = tokenSpan(tree, name_token),
        .target = target,
    });
}

fn appendFunctionCall(
    allocator: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    fn_proto_buffer: *[1]std.zig.Ast.Node.Index,
    node: std.zig.Ast.Node.Index,
) !void {
    const call = tree.fullCall(fn_proto_buffer, node) orelse return;
    const callee = try normalizedAccessPath(allocator, storage, tree, call.ast.fn_expr) orelse return;
    try builder.calls.append(allocator, .{
        .expression = nodeSpan(tree, node),
        .callee = callee,
    });
}

fn appendMemberAccess(
    allocator: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) !void {
    const access = try normalizedAccessPath(allocator, storage, tree, node) orelse return;
    try builder.member_accesses.append(allocator, access);
}

fn appendBuiltinFact(
    allocator: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    builtin_param_buffer: *[2]std.zig.Ast.Node.Index,
    import_bindings: *const ImportBindings,
    node: std.zig.Ast.Node.Index,
) !void {
    const builtin_name = tree.tokenSlice(tree.nodeMainToken(node));
    if (std.mem.eql(u8, builtin_name, "@export")) {
        try builder.exports.append(allocator, .{ .builtin_call = nodeSpan(tree, node) });
        return;
    }
    if (std.mem.eql(u8, builtin_name, "@call")) {
        const params = tree.builtinCallParams(builtin_param_buffer, node) orelse return;
        if (params.len != 3) return;
        var callee = try normalizedAccessPath(allocator, storage, tree, params[1]) orelse return;
        callee.complete = false;
        try builder.calls.append(allocator, .{
            .expression = nodeSpan(tree, node),
            .callee = callee,
        });
        return;
    }
    if (std.mem.eql(u8, builtin_name, "@field")) {
        const access = try normalizedAccessPath(allocator, storage, tree, node) orelse return;
        try builder.member_accesses.append(allocator, access);
        return;
    }
    if (!std.mem.eql(u8, builtin_name, "@import")) return;

    const params = tree.builtinCallParams(builtin_param_buffer, node) orelse {
        try builder.unsupported_imports.append(allocator, nodeSpan(tree, node));
        return;
    };
    if (params.len != 1) {
        try builder.unsupported_imports.append(allocator, nodeSpan(tree, node));
        return;
    }
    if (tree.nodeTag(params[0]) != .string_literal) {
        try builder.unsupported_imports.append(allocator, nodeSpan(tree, node));
        return;
    }
    const param_source = tree.getNodeSource(params[0]);
    if (param_source.len < 2 or param_source[0] != '"' or param_source[param_source.len - 1] != '"') {
        try builder.unsupported_imports.append(allocator, nodeSpan(tree, node));
        return;
    }
    const decoded = try std.zig.string_literal.parseAlloc(storage, param_source);
    try builder.imports.append(allocator, .{
        .expression = nodeSpan(tree, node),
        .literal = nodeSpan(tree, params[0]),
        .decoded = decoded,
        .binding = import_bindings.get(node),
    });
}

fn tokenSpan(tree: std.zig.Ast, token: std.zig.Ast.TokenIndex) ByteSpan {
    const start = tree.tokenStart(token);
    return .{
        .start = start,
        .end = start + @as(u32, @intCast(tree.tokenSlice(token).len)),
    };
}

/// The blocking lexical budget covers outer functions. Functions declared
/// inside another function body remain in the AST advisory fingerprint set.
fn appendLexicalFingerprints(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    source: []const u8,
    builder: *Builder,
) !void {
    for (builder.definitions.items, 0..) |definition, definition_idx| {
        const body = definition.body orelse continue;
        if (definition.kind != .function or isNestedFunction(builder.definitions.items, definition_idx)) continue;

        const normalized_body = try normalizeBody(scratch, storage, body.slice(source));
        try builder.lexical_fingerprints.append(scratch, .{
            .name = definition.name,
            .declaration_start = definition.declaration.start,
            .normalized_body = normalized_body,
            .body_hash = bodyHash(normalized_body),
        });
    }
}

fn isNestedFunction(definitions: []const Definition, candidate_idx: usize) bool {
    const candidate = definitions[candidate_idx];
    for (definitions, 0..) |other, other_idx| {
        if (other_idx == candidate_idx or other.kind != .function) continue;
        const outer_body = other.body orelse continue;
        if (candidate.declaration.start >= outer_body.start and candidate.declaration.end <= outer_body.end) return true;
    }
    return false;
}

fn normalizeBody(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    body: []const u8,
) ![]const u8 {
    var out = std.ArrayList(u8).empty;
    defer out.deinit(scratch);
    try appendLexicalText(scratch, &out, body);
    return storage.dupe(u8, out.items);
}

/// Function boundaries come from the Zig AST. This tokenizer only produces the
/// stable, whitespace-insensitive lexical fingerprint within that exact body.
fn appendLexicalText(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    text: []const u8,
) !void {
    var idx: usize = 0;
    while (idx < text.len) {
        if (startsWithLineComment(text, idx)) {
            idx = skipLineComment(text, idx);
            continue;
        }
        if (startsWithBlockComment(text, idx)) {
            idx = skipBlockComment(text, idx);
            continue;
        }
        if (std.ascii.isWhitespace(text[idx])) {
            idx += 1;
            continue;
        }
        if (text[idx] == '"' or text[idx] == '\'') {
            try out.appendSlice(allocator, "STR;");
            idx = skipQuotedLiteral(text, idx);
            continue;
        }
        if (text[idx] == '@') {
            const end = consumeIdentifier(text, idx + 1);
            try out.appendSlice(allocator, text[idx..end]);
            try out.append(allocator, ';');
            idx = end;
            continue;
        }
        if (std.ascii.isDigit(text[idx])) {
            idx = consumeNumber(text, idx);
            try out.appendSlice(allocator, "NUM;");
            continue;
        }
        if (isIdentifierStart(text[idx])) {
            const end = consumeIdentifier(text, idx);
            const ident = text[idx..end];
            try out.appendSlice(allocator, if (isKeyword(ident)) ident else "ID");
            try out.append(allocator, ';');
            idx = end;
            continue;
        }
        try out.append(allocator, text[idx]);
        idx += 1;
    }
}

fn normalizeBodyAst(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    body: []const u8,
) ![]const u8 {
    const source = try scratch.dupeZ(u8, body);
    defer scratch.free(source);

    var tokenizer = std.zig.Tokenizer.init(source);
    var out = std.ArrayList(u8).empty;
    defer out.deinit(scratch);

    while (true) {
        const token = tokenizer.next();
        switch (token.tag) {
            .eof => break,
            .identifier => try out.appendSlice(scratch, "ID;"),
            .builtin => try out.appendSlice(scratch, "BUILTIN;"),
            .number_literal => try out.appendSlice(scratch, "NUM;"),
            .char_literal,
            .multiline_string_literal_line,
            .string_literal,
            .invalid_periodasterisks,
            .invalid,
            => try out.appendSlice(scratch, "STR;"),
            .doc_comment,
            .container_doc_comment,
            => {},
            else => {
                try out.appendSlice(scratch, @tagName(token.tag));
                try out.append(scratch, ';');
            },
        }
    }
    return storage.dupe(u8, out.items);
}

fn consumeIdentifier(text: []const u8, start: usize) usize {
    var idx = start;
    while (idx < text.len and isIdentifierContinue(text[idx])) : (idx += 1) {}
    return idx;
}

fn consumeNumber(text: []const u8, start: usize) usize {
    var idx = start + 1;
    while (idx < text.len) {
        const ch = text[idx];
        if (std.ascii.isAlphanumeric(ch) or ch == '_' or ch == '.' or ch == '\'') {
            idx += 1;
            continue;
        }
        if ((ch == '+' or ch == '-') and idx > start and
            (text[idx - 1] == 'e' or text[idx - 1] == 'E' or text[idx - 1] == 'p' or text[idx - 1] == 'P'))
        {
            idx += 1;
            continue;
        }
        break;
    }
    return idx;
}

fn startsWithLineComment(text: []const u8, idx: usize) bool {
    return idx + 1 < text.len and text[idx] == '/' and text[idx + 1] == '/';
}

fn startsWithBlockComment(text: []const u8, idx: usize) bool {
    return idx + 1 < text.len and text[idx] == '/' and text[idx + 1] == '*';
}

fn skipLineComment(text: []const u8, start: usize) usize {
    var idx = start + 2;
    while (idx < text.len and text[idx] != '\n') : (idx += 1) {}
    return idx;
}

fn skipBlockComment(text: []const u8, start: usize) usize {
    var idx = start + 2;
    while (idx + 1 < text.len) : (idx += 1) {
        if (text[idx] == '*' and text[idx + 1] == '/') return idx + 2;
    }
    return text.len;
}

fn skipQuotedLiteral(text: []const u8, start: usize) usize {
    const quote = text[start];
    var idx = start + 1;
    while (idx < text.len) : (idx += 1) {
        if (text[idx] == '\\') {
            idx += 1;
            continue;
        }
        if (text[idx] == quote) return idx + 1;
    }
    return text.len;
}

fn isKeyword(ident: []const u8) bool {
    return std.mem.eql(u8, ident, "const") or
        std.mem.eql(u8, ident, "var") or
        std.mem.eql(u8, ident, "if") or
        std.mem.eql(u8, ident, "else") or
        std.mem.eql(u8, ident, "switch") or
        std.mem.eql(u8, ident, "while") or
        std.mem.eql(u8, ident, "for") or
        std.mem.eql(u8, ident, "return") or
        std.mem.eql(u8, ident, "break") or
        std.mem.eql(u8, ident, "continue") or
        std.mem.eql(u8, ident, "defer") or
        std.mem.eql(u8, ident, "errdefer") or
        std.mem.eql(u8, ident, "orelse") or
        std.mem.eql(u8, ident, "catch") or
        std.mem.eql(u8, ident, "and") or
        std.mem.eql(u8, ident, "or") or
        std.mem.eql(u8, ident, "try") or
        std.mem.eql(u8, ident, "pub") or
        std.mem.eql(u8, ident, "inline") or
        std.mem.eql(u8, ident, "comptime");
}

pub fn bodyHash(normalized_body: []const u8) u64 {
    return std.hash.Wyhash.hash(0, normalized_body);
}
