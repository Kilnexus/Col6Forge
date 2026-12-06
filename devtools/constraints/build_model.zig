const std = @import("std");
const access = @import("access.zig");

pub const ModuleId = enum(u32) { _ };

pub const NamedImport = struct {
    name: []const u8,
    name_span: access.ByteSpan,
    module_binding: []const u8,
    module_span: access.ByteSpan,
};

pub const RootModule = struct {
    call_span: access.ByteSpan,
    binding: ?[]const u8,
    binding_span: ?access.ByteSpan,
    root_path: ?[]const u8,
    root_path_span: ?access.ByteSpan,
    imports: []const NamedImport,
};

pub const NamedModule = struct {
    name: []const u8,
    name_span: access.ByteSpan,
    module: ModuleId,
};

pub const Unsupported = struct {
    span: access.ByteSpan,
};

pub const Model = struct {
    roots: []const RootModule = &.{},
    named_modules: []const NamedModule = &.{},
    unsupported: []const Unsupported = &.{},

    pub fn root(self: Model, id: ModuleId) *const RootModule {
        return &self.roots[@backingInt(id)];
    }

    pub fn findModuleByBinding(self: Model, binding: []const u8) ?ModuleId {
        var match: ?ModuleId = null;
        for (self.roots, 0..) |root_module, idx| {
            const candidate = root_module.binding orelse continue;
            if (!std.mem.eql(u8, candidate, binding)) continue;
            if (match != null) return null;
            match = @fromBackingInt(@intCast(@as(u32, @intCast(idx))));
        }
        return match;
    }

    pub fn knowsLocalName(self: Model, name: []const u8) bool {
        for (self.named_modules) |named| {
            if (std.mem.eql(u8, named.name, name)) return true;
        }
        for (self.roots) |root_module| {
            for (root_module.imports) |named_import| {
                if (std.mem.eql(u8, named_import.name, name)) return true;
            }
        }
        return false;
    }
};

const Binding = struct {
    name: []const u8,
    span: access.ByteSpan,
};

const Builder = struct {
    roots: std.ArrayList(RootModule) = .empty,
    named_modules: std.ArrayList(NamedModule) = .empty,
    unsupported: std.ArrayList(Unsupported) = .empty,

    fn deinit(self: *Builder, allocator: std.mem.Allocator) void {
        self.unsupported.deinit(allocator);
        self.named_modules.deinit(allocator);
        self.roots.deinit(allocator);
        self.* = undefined;
    }

    fn appendUnsupported(
        self: *Builder,
        allocator: std.mem.Allocator,
        span: access.ByteSpan,
    ) !void {
        for (self.unsupported.items) |item| {
            if (item.span.start == span.start and item.span.end == span.end) return;
        }
        try self.unsupported.append(allocator, .{ .span = span });
    }

    fn finish(self: *const Builder, storage: std.mem.Allocator) !Model {
        return .{
            .roots = try storage.dupe(RootModule, self.roots.items),
            .named_modules = try storage.dupe(NamedModule, self.named_modules.items),
            .unsupported = try storage.dupe(Unsupported, self.unsupported.items),
        };
    }
};

const CallBindings = std.AutoHashMapUnmanaged(std.zig.Ast.Node.Index, Binding);
const ProcessedFields = std.AutoHashMapUnmanaged(std.zig.Ast.Node.Index, void);
const AllowedCreateCalls = std.AutoHashMapUnmanaged(std.zig.Ast.Node.Index, void);
const RootedArtifacts = std.StringHashMapUnmanaged(void);

/// Extracts only the repository's deliberately supported static Zig Build
/// shape. Dynamic paths, names, option records, and import wiring are retained
/// as blocking evidence instead of being guessed.
pub fn extract(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    tree: *const std.zig.Ast,
) !Model {
    std.debug.assert(tree.errors.len == 0);

    var builder: Builder = .{};
    defer builder.deinit(scratch);
    var bindings: CallBindings = .{};
    defer bindings.deinit(scratch);
    var processed_root_fields: ProcessedFields = .{};
    defer processed_root_fields.deinit(scratch);
    var processed_root_module_fields: ProcessedFields = .{};
    defer processed_root_module_fields.deinit(scratch);
    var allowed_create_calls: AllowedCreateCalls = .{};
    defer allowed_create_calls.deinit(scratch);

    const build_body = findSupportedBuildBody(tree.*);
    if (build_body) |body| {
        try collectCallBindings(scratch, storage, tree.*, body, &bindings);
        try collectAllowedCreateCalls(
            scratch,
            &builder,
            tree.*,
            body,
            &bindings,
            &allowed_create_calls,
            &processed_root_module_fields,
        );
    } else {
        try builder.appendUnsupported(scratch, .{ .start = 0, .end = 0 });
    }

    const node_tags = tree.nodes.items(.tag);
    for (node_tags, 0..) |tag, idx| {
        if (!isCallTag(tag)) continue;
        const node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        var call_buffer: [1]std.zig.Ast.Node.Index = undefined;
        const call = tree.fullCall(&call_buffer, node) orelse continue;
        const callee = try access.normalizedAccessPath(scratch, scratch, tree.*, call.ast.fn_expr) orelse continue;
        defer scratch.free(callee.canonical);

        if (callee.complete and std.mem.eql(u8, callee.canonical, "b.addModule")) {
            if (build_body == null or !isSupportedBuildSite(tree.*, build_body.?, node)) {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree.*, node));
                continue;
            }
            try appendAddModule(
                scratch,
                storage,
                &builder,
                tree.*,
                &bindings,
                &processed_root_fields,
                node,
                call.ast.params,
            );
        } else if (callee.complete and std.mem.eql(u8, callee.canonical, "b.createModule")) {
            if (!allowed_create_calls.contains(node)) {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree.*, node));
                continue;
            }
            try appendCreateModule(
                scratch,
                storage,
                &builder,
                tree.*,
                &bindings,
                &processed_root_fields,
                node,
                call.ast.params,
            );
        } else if (std.mem.eql(u8, callee.basename(), "addModule") or
            std.mem.eql(u8, callee.basename(), "createModule") or
            std.mem.eql(u8, callee.basename(), "addImport") or
            std.mem.eql(u8, callee.basename(), "addAnonymousImport"))
        {
            try builder.appendUnsupported(scratch, access.nodeSpan(tree.*, node));
        }
    }

    try rejectModuleMutations(scratch, &builder, tree.*);
    try rejectUnmodeledRootModuleFields(
        scratch,
        &builder,
        tree.*,
        &processed_root_module_fields,
    );
    try rejectUnmodeledRootFields(
        scratch,
        &builder,
        tree.*,
        &processed_root_fields,
    );
    try validateStaticWiring(scratch, &builder);
    try rejectEscapedModuleBindings(scratch, &builder, tree.*);
    return builder.finish(storage);
}

fn collectCallBindings(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    tree: std.zig.Ast,
    build_body: std.zig.Ast.Node.Index,
    bindings: *CallBindings,
) !void {
    for (tree.nodes.items(.tag), 0..) |tag, idx| switch (tag) {
        .global_var_decl, .local_var_decl, .simple_var_decl, .aligned_var_decl => {
            const node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
            const var_decl = tree.fullVarDecl(node) orelse continue;
            if (tree.tokenTag(var_decl.ast.mut_token) != .keyword_const) continue;
            const init_node = var_decl.ast.init_node.unwrap() orelse continue;
            if (!isCallTag(tree.nodeTag(init_node))) continue;
            if (!isSupportedBuildSite(tree, build_body, init_node)) continue;
            const name_token = var_decl.ast.mut_token + 1;
            if (tree.tokenTag(name_token) != .identifier) continue;
            const result = try bindings.getOrPut(scratch, init_node);
            if (result.found_existing) continue;
            result.value_ptr.* = .{
                .name = try storage.dupe(u8, tree.tokenSlice(name_token)),
                .span = tokenSpan(tree, name_token),
            };
        },
        else => {},
    };
}

fn findSupportedBuildBody(tree: std.zig.Ast) ?std.zig.Ast.Node.Index {
    var result: ?std.zig.Ast.Node.Index = null;
    for (tree.rootDecls()) |node| {
        if (tree.nodeTag(node) != .fn_decl) continue;
        var fn_buffer: [1]std.zig.Ast.Node.Index = undefined;
        var fn_proto = tree.fullFnProto(&fn_buffer, node) orelse continue;
        const name_token = fn_proto.name_token orelse continue;
        if (!std.mem.eql(u8, tree.tokenSlice(name_token), "build")) continue;
        if (result != null or
            fn_proto.visib_token == null or
            tree.tokenTag(fn_proto.visib_token.?) != .keyword_pub or
            fn_proto.ast.return_type.unwrap() == null or
            !std.mem.eql(u8, tree.getNodeSource(fn_proto.ast.return_type.unwrap().?), "void")) return null;

        var params = fn_proto.iterate(&tree);
        const param = params.next() orelse return null;
        const param_name = param.name_token orelse return null;
        const param_type = param.type_expr orelse return null;
        if (!std.mem.eql(u8, tree.tokenSlice(param_name), "b") or
            !std.mem.eql(u8, tree.getNodeSource(param_type), "*std.Build") or
            params.next() != null) return null;

        result = tree.nodeData(node).node_and_node[1];
    }
    return result;
}

fn collectAllowedCreateCalls(
    scratch: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    build_body: std.zig.Ast.Node.Index,
    bindings: *const CallBindings,
    allowed: *AllowedCreateCalls,
    processed_root_module_fields: *ProcessedFields,
) !void {
    var rooted_artifacts: RootedArtifacts = .{};
    defer rooted_artifacts.deinit(scratch);

    // First collect inline module roots and the artifact bindings that own
    // them. Reuse is accepted only from one of these already modeled roots.
    for (tree.nodes.items(.tag), 0..) |tag, idx| {
        if (!isCallTag(tag)) continue;
        const artifact_node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        if (!isSupportedBuildSite(tree, build_body, artifact_node)) continue;
        var call_buffer: [1]std.zig.Ast.Node.Index = undefined;
        const artifact = tree.fullCall(&call_buffer, artifact_node) orelse continue;
        const callee = try access.normalizedAccessPath(scratch, scratch, tree, artifact.ast.fn_expr) orelse continue;
        defer scratch.free(callee.canonical);
        if (!callee.complete or !isArtifactConstructor(callee.canonical) or artifact.ast.params.len != 1) continue;

        var struct_buffer: [2]std.zig.Ast.Node.Index = undefined;
        const options = tree.fullStructInit(&struct_buffer, artifact.ast.params[0]) orelse continue;
        for (options.ast.fields) |field| {
            const name = fieldName(tree, field) orelse continue;
            if (!std.mem.eql(u8, name, "root_module")) continue;
            const candidate = unwrapGrouped(tree, field);
            var module_buffer: [1]std.zig.Ast.Node.Index = undefined;
            const module_call = tree.fullCall(&module_buffer, candidate) orelse continue;
            const module_callee = try access.normalizedAccessPath(
                scratch,
                scratch,
                tree,
                module_call.ast.fn_expr,
            ) orelse continue;
            defer scratch.free(module_callee.canonical);
            if (!module_callee.complete or
                !std.mem.eql(u8, module_callee.canonical, "b.createModule")) continue;
            try allowed.put(scratch, candidate, {});
            if (bindings.get(artifact_node)) |binding| {
                try rooted_artifacts.put(scratch, binding.name, {});
            }
        }
    }

    // Then validate every supported artifact declaration. Unknown helpers,
    // variables, and computed root modules are evidence, never implicit roots.
    for (tree.nodes.items(.tag), 0..) |tag, idx| {
        if (!isCallTag(tag)) continue;
        const artifact_node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        if (!isSupportedBuildSite(tree, build_body, artifact_node)) continue;
        var call_buffer: [1]std.zig.Ast.Node.Index = undefined;
        const artifact = tree.fullCall(&call_buffer, artifact_node) orelse continue;
        const callee = try access.normalizedAccessPath(scratch, scratch, tree, artifact.ast.fn_expr) orelse continue;
        defer scratch.free(callee.canonical);
        if (!callee.complete or !isArtifactConstructor(callee.canonical) or artifact.ast.params.len != 1) continue;

        var struct_buffer: [2]std.zig.Ast.Node.Index = undefined;
        const options = tree.fullStructInit(&struct_buffer, artifact.ast.params[0]) orelse {
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, artifact.ast.params[0]));
            continue;
        };
        var root_module_seen = false;
        for (options.ast.fields) |field| {
            const name = fieldName(tree, field) orelse continue;
            if (!std.mem.eql(u8, name, "root_module")) continue;
            _ = try processed_root_module_fields.getOrPut(scratch, field);
            if (root_module_seen) {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                continue;
            }
            root_module_seen = true;
            const candidate = unwrapGrouped(tree, field);
            if (allowed.contains(candidate)) continue;
            if (try isRootModuleReuse(scratch, tree, candidate, &rooted_artifacts)) continue;
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
        }
        if (!root_module_seen) {
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, artifact.ast.params[0]));
        }
    }
}

fn isRootModuleReuse(
    scratch: std.mem.Allocator,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
    rooted_artifacts: *const RootedArtifacts,
) !bool {
    const path = try access.normalizedAccessPath(scratch, scratch, tree, node) orelse return false;
    defer scratch.free(path.canonical);
    if (!path.complete or !std.mem.endsWith(u8, path.canonical, ".root_module")) return false;
    const suffix_len = ".root_module".len;
    return rooted_artifacts.contains(path.canonical[0 .. path.canonical.len - suffix_len]);
}

fn isSupportedBuildSite(
    tree: std.zig.Ast,
    build_body: std.zig.Ast.Node.Index,
    node: std.zig.Ast.Node.Index,
) bool {
    const span = access.nodeSpan(tree, node);
    if (!containsSpan(access.nodeSpan(tree, build_body), span)) return false;

    var statement_buffer: [2]std.zig.Ast.Node.Index = undefined;
    const statements = tree.blockStatements(&statement_buffer, build_body) orelse return false;
    var direct_declaration = false;
    for (statements) |statement| {
        if (!containsSpan(access.nodeSpan(tree, statement), span)) continue;
        direct_declaration = switch (tree.nodeTag(statement)) {
            .global_var_decl, .local_var_decl, .simple_var_decl, .aligned_var_decl => true,
            else => false,
        };
        break;
    }
    if (!direct_declaration) return false;

    for (tree.nodes.items(.tag), 0..) |tag, idx| {
        if (!isDynamicContainer(tag)) continue;
        const container: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        if (container == build_body) continue;
        if (containsSpan(access.nodeSpan(tree, container), span)) return false;
    }
    return true;
}

fn isDynamicContainer(tag: std.zig.Ast.Node.Tag) bool {
    return switch (tag) {
        .block_two,
        .block_two_semicolon,
        .block,
        .block_semicolon,
        .if_simple,
        .@"if",
        .while_simple,
        .while_cont,
        .@"while",
        .for_simple,
        .@"for",
        .@"switch",
        .switch_comma,
        .@"catch",
        .@"orelse",
        .@"try",
        .bool_and,
        .bool_or,
        .@"defer",
        .@"errdefer",
        .@"comptime",
        .@"nosuspend",
        .@"suspend",
        => true,
        else => false,
    };
}

fn isArtifactConstructor(callee: []const u8) bool {
    return std.mem.eql(u8, callee, "b.addExecutable") or
        std.mem.eql(u8, callee, "b.addLibrary") or
        std.mem.eql(u8, callee, "b.addTest");
}

fn containsSpan(outer: access.ByteSpan, inner: access.ByteSpan) bool {
    return outer.start <= inner.start and outer.end >= inner.end;
}

fn appendAddModule(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    bindings: *const CallBindings,
    processed_root_fields: *ProcessedFields,
    call_node: std.zig.Ast.Node.Index,
    params: []const std.zig.Ast.Node.Index,
) !void {
    const call_span = access.nodeSpan(tree, call_node);
    const binding = bindings.get(call_node);
    if (binding == null) try builder.appendUnsupported(scratch, call_span);

    if (params.len != 2) {
        try builder.appendUnsupported(scratch, call_span);
        return;
    }

    const root_module = try parseRootModule(
        scratch,
        storage,
        builder,
        tree,
        processed_root_fields,
        call_span,
        binding,
        params[1],
    );
    const module: ModuleId = @fromBackingInt(@intCast(@as(u32, @intCast(builder.roots.items.len))));
    try builder.roots.append(scratch, root_module);

    const name = try parseStringLiteral(storage, tree, params[0]) orelse {
        try builder.appendUnsupported(scratch, access.nodeSpan(tree, params[0]));
        return;
    };
    try builder.named_modules.append(scratch, .{
        .name = name,
        .name_span = access.nodeSpan(tree, params[0]),
        .module = module,
    });
}

fn appendCreateModule(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    bindings: *const CallBindings,
    processed_root_fields: *ProcessedFields,
    call_node: std.zig.Ast.Node.Index,
    params: []const std.zig.Ast.Node.Index,
) !void {
    const call_span = access.nodeSpan(tree, call_node);
    if (params.len != 1) {
        try builder.appendUnsupported(scratch, call_span);
        return;
    }
    try builder.roots.append(scratch, try parseRootModule(
        scratch,
        storage,
        builder,
        tree,
        processed_root_fields,
        call_span,
        bindings.get(call_node),
        params[0],
    ));
}

fn parseRootModule(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    processed_root_fields: *ProcessedFields,
    call_span: access.ByteSpan,
    binding: ?Binding,
    options_node: std.zig.Ast.Node.Index,
) !RootModule {
    var struct_buffer: [2]std.zig.Ast.Node.Index = undefined;
    const options = tree.fullStructInit(&struct_buffer, options_node) orelse {
        try builder.appendUnsupported(scratch, access.nodeSpan(tree, options_node));
        return .{
            .call_span = call_span,
            .binding = if (binding) |value| value.name else null,
            .binding_span = if (binding) |value| value.span else null,
            .root_path = null,
            .root_path_span = null,
            .imports = &.{},
        };
    };

    var root_path: ?[]const u8 = null;
    var root_path_span: ?access.ByteSpan = null;
    var root_field_seen = false;
    var imports_field_seen = false;
    var imports: []const NamedImport = &.{};
    for (options.ast.fields) |field| {
        const name = fieldName(tree, field) orelse {
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
            continue;
        };
        if (std.mem.eql(u8, name, "root_source_file")) {
            _ = try processed_root_fields.getOrPut(scratch, field);
            if (root_field_seen) {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                continue;
            }
            root_field_seen = true;
            root_path_span = access.nodeSpan(tree, field);
            root_path = try parseRootPath(scratch, storage, tree, field);
            if (root_path == null) try builder.appendUnsupported(scratch, root_path_span.?);
        } else if (std.mem.eql(u8, name, "imports")) {
            if (imports_field_seen) {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                continue;
            }
            imports_field_seen = true;
            imports = try parseImports(scratch, storage, builder, tree, field);
        }
    }
    if (!root_field_seen) try builder.appendUnsupported(scratch, access.nodeSpan(tree, options_node));

    return .{
        .call_span = call_span,
        .binding = if (binding) |value| value.name else null,
        .binding_span = if (binding) |value| value.span else null,
        .root_path = root_path,
        .root_path_span = root_path_span,
        .imports = imports,
    };
}

fn parseRootPath(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) !?[]const u8 {
    var call_buffer: [1]std.zig.Ast.Node.Index = undefined;
    const call = tree.fullCall(&call_buffer, node) orelse return null;
    const callee = try access.normalizedAccessPath(scratch, scratch, tree, call.ast.fn_expr) orelse return null;
    defer scratch.free(callee.canonical);
    if (!callee.complete or
        !std.mem.eql(u8, callee.canonical, "b.path") or
        call.ast.params.len != 1) return null;

    const decoded = try parseStringLiteral(scratch, tree, call.ast.params[0]) orelse return null;
    defer scratch.free(decoded);
    if (decoded.len == 0 or
        std.mem.indexOfScalar(u8, decoded, '\\') != null or
        std.fs.path.isAbsolutePosix(decoded) or
        std.fs.path.isAbsoluteWindows(decoded)) return null;

    const resolved = try std.fs.path.resolvePosix(scratch, &.{decoded});
    defer scratch.free(resolved);
    if (!std.mem.endsWith(u8, resolved, ".zig") or
        std.mem.eql(u8, resolved, "..") or
        std.mem.startsWith(u8, resolved, "../")) return null;
    return try storage.dupe(u8, resolved);
}

fn parseImports(
    scratch: std.mem.Allocator,
    storage: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) ![]const NamedImport {
    const value = unwrapGrouped(tree, node);
    if (tree.nodeTag(value) != .address_of) {
        try builder.appendUnsupported(scratch, access.nodeSpan(tree, node));
        return &.{};
    }
    const array_node = unwrapGrouped(tree, tree.nodeData(value).node);
    var array_buffer: [2]std.zig.Ast.Node.Index = undefined;
    const array = tree.fullArrayInit(&array_buffer, array_node) orelse {
        try builder.appendUnsupported(scratch, access.nodeSpan(tree, node));
        return &.{};
    };

    var imports: std.ArrayList(NamedImport) = .empty;
    defer imports.deinit(scratch);
    for (array.ast.elements) |element| {
        var struct_buffer: [2]std.zig.Ast.Node.Index = undefined;
        const entry = tree.fullStructInit(&struct_buffer, element) orelse {
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, element));
            continue;
        };
        var name: ?[]const u8 = null;
        var name_span: ?access.ByteSpan = null;
        var module_binding: ?[]const u8 = null;
        var module_span: ?access.ByteSpan = null;
        for (entry.ast.fields) |field| {
            const field_name = fieldName(tree, field) orelse {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                continue;
            };
            if (std.mem.eql(u8, field_name, "name")) {
                if (name != null) {
                    try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                    continue;
                }
                name_span = access.nodeSpan(tree, field);
                name = try parseStringLiteral(storage, tree, field);
                if (name == null) try builder.appendUnsupported(scratch, name_span.?);
            } else if (std.mem.eql(u8, field_name, "module")) {
                if (module_binding != null) {
                    try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                    continue;
                }
                const module_node = unwrapGrouped(tree, field);
                if (tree.nodeTag(module_node) != .identifier) {
                    try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
                    continue;
                }
                module_span = access.nodeSpan(tree, module_node);
                module_binding = try storage.dupe(u8, tree.tokenSlice(tree.nodeMainToken(module_node)));
            } else {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
            }
        }
        if (name == null or module_binding == null) {
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, element));
            continue;
        }
        try imports.append(scratch, .{
            .name = name.?,
            .name_span = name_span.?,
            .module_binding = module_binding.?,
            .module_span = module_span.?,
        });
    }
    return try storage.dupe(NamedImport, imports.items);
}

fn rejectModuleMutations(
    scratch: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
) !void {
    for (tree.nodes.items(.tag), 0..) |tag, idx| {
        const can_name_member = switch (tag) {
            .field_access,
            .builtin_call,
            .builtin_call_comma,
            .builtin_call_two,
            .builtin_call_two_comma,
            => true,
            else => false,
        };
        if (!can_name_member) continue;
        const node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        const path = try access.normalizedAccessPath(scratch, scratch, tree, node) orelse {
            if (isBuiltinNamed(tree, node, "@field")) {
                try builder.appendUnsupported(scratch, access.nodeSpan(tree, node));
            }
            continue;
        };
        defer scratch.free(path.canonical);
        const member = path.basename();
        if (!std.mem.eql(u8, member, "root_source_file") and
            !std.mem.eql(u8, member, "import_table")) continue;
        try builder.appendUnsupported(scratch, access.nodeSpan(tree, node));
    }
}

fn rejectUnmodeledRootModuleFields(
    scratch: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    processed: *const ProcessedFields,
) !void {
    for (tree.nodes.items(.tag), 0..) |_, idx| {
        const node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        var struct_buffer: [2]std.zig.Ast.Node.Index = undefined;
        const init = tree.fullStructInit(&struct_buffer, node) orelse continue;
        for (init.ast.fields) |field| {
            const name = fieldName(tree, field) orelse continue;
            if (!std.mem.eql(u8, name, "root_module") or processed.contains(field)) continue;
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
        }
    }
}

fn rejectUnmodeledRootFields(
    scratch: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
    processed_root_fields: *const ProcessedFields,
) !void {
    for (tree.nodes.items(.tag), 0..) |_, idx| {
        const node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        var struct_buffer: [2]std.zig.Ast.Node.Index = undefined;
        const init = tree.fullStructInit(&struct_buffer, node) orelse continue;
        for (init.ast.fields) |field| {
            const name = fieldName(tree, field) orelse continue;
            if (!std.mem.eql(u8, name, "root_source_file")) continue;
            if (processed_root_fields.contains(field)) continue;
            try builder.appendUnsupported(scratch, access.nodeSpan(tree, field));
        }
    }
}

fn validateStaticWiring(
    scratch: std.mem.Allocator,
    builder: *Builder,
) !void {
    for (builder.roots.items) |root_module| {
        if (root_module.binding) |binding| {
            var matches: usize = 0;
            for (builder.roots.items) |candidate| {
                if (candidate.binding) |other| {
                    if (std.mem.eql(u8, binding, other)) matches += 1;
                }
            }
            if (matches != 1) try builder.appendUnsupported(scratch, root_module.binding_span.?);
        }

        for (root_module.imports, 0..) |named_import, import_idx| {
            for (root_module.imports[import_idx + 1 ..]) |other| {
                if (std.mem.eql(u8, named_import.name, other.name)) {
                    try builder.appendUnsupported(scratch, other.name_span);
                }
            }
            var targets: usize = 0;
            var target_span: ?access.ByteSpan = null;
            for (builder.roots.items) |candidate| {
                if (candidate.binding) |binding| {
                    if (!std.mem.eql(u8, named_import.module_binding, binding)) continue;
                    targets += 1;
                    target_span = candidate.binding_span;
                }
            }
            if (targets != 1 or target_span.?.start >= named_import.module_span.start) {
                try builder.appendUnsupported(scratch, named_import.module_span);
            }
        }
    }
    for (builder.named_modules.items, 0..) |named, idx| {
        for (builder.named_modules.items[idx + 1 ..]) |other| {
            if (std.mem.eql(u8, named.name, other.name)) {
                try builder.appendUnsupported(scratch, other.name_span);
            }
        }
        if (builder.roots.items[@backingInt(named.module)].binding == null) {
            try builder.appendUnsupported(scratch, named.name_span);
        }
    }
}

fn rejectEscapedModuleBindings(
    scratch: std.mem.Allocator,
    builder: *Builder,
    tree: std.zig.Ast,
) !void {
    for (tree.nodes.items(.tag), 0..) |tag, idx| {
        if (tag != .identifier) continue;
        const node: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        const name = tree.tokenSlice(tree.nodeMainToken(node));
        if (!isModuleBinding(builder.roots.items, name)) continue;
        const span = access.nodeSpan(tree, node);
        if (isNamedImportReference(builder.roots.items, span) or isDiscardedIdentifier(tree, node)) continue;
        try builder.appendUnsupported(scratch, span);
    }
}

fn isModuleBinding(roots: []const RootModule, name: []const u8) bool {
    for (roots) |root_module| {
        const binding = root_module.binding orelse continue;
        if (std.mem.eql(u8, binding, name)) return true;
    }
    return false;
}

fn isNamedImportReference(roots: []const RootModule, span: access.ByteSpan) bool {
    for (roots) |root_module| {
        for (root_module.imports) |named_import| {
            if (named_import.module_span.start == span.start and named_import.module_span.end == span.end) return true;
        }
    }
    return false;
}

fn isDiscardedIdentifier(tree: std.zig.Ast, identifier: std.zig.Ast.Node.Index) bool {
    for (tree.nodes.items(.tag), 0..) |tag, idx| {
        if (tag != .assign) continue;
        const assignment: std.zig.Ast.Node.Index = @fromBackingInt(@intCast(idx));
        const lhs, const rhs = tree.nodeData(assignment).node_and_node;
        if (rhs != identifier or tree.nodeTag(lhs) != .identifier) continue;
        if (std.mem.eql(u8, tree.tokenSlice(tree.nodeMainToken(lhs)), "_")) return true;
    }
    return false;
}

fn parseStringLiteral(
    allocator: std.mem.Allocator,
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
) !?[]const u8 {
    const value = unwrapGrouped(tree, node);
    if (tree.nodeTag(value) != .string_literal) return null;
    return try std.zig.string_literal.parseAlloc(allocator, tree.getNodeSource(value));
}

fn isBuiltinNamed(
    tree: std.zig.Ast,
    node: std.zig.Ast.Node.Index,
    name: []const u8,
) bool {
    return switch (tree.nodeTag(node)) {
        .builtin_call,
        .builtin_call_comma,
        .builtin_call_two,
        .builtin_call_two_comma,
        => std.mem.eql(u8, tree.tokenSlice(tree.nodeMainToken(node)), name),
        else => false,
    };
}

fn unwrapGrouped(tree: std.zig.Ast, original: std.zig.Ast.Node.Index) std.zig.Ast.Node.Index {
    var node = original;
    while (tree.nodeTag(node) == .grouped_expression) {
        node = tree.nodeData(node).node_and_token[0];
    }
    return node;
}

fn fieldName(tree: std.zig.Ast, value_node: std.zig.Ast.Node.Index) ?[]const u8 {
    const first = tree.firstToken(value_node);
    if (first < 3 or
        tree.tokenTag(first - 3) != .period or
        tree.tokenTag(first - 1) != .equal) return null;
    const name_token = first - 2;
    if (tree.tokenTag(name_token) != .identifier) return null;
    return tree.tokenSlice(name_token);
}

fn tokenSpan(tree: std.zig.Ast, token: std.zig.Ast.TokenIndex) access.ByteSpan {
    const start = tree.tokenStart(token);
    return .{
        .start = start,
        .end = start + @as(u32, @intCast(tree.tokenSlice(token).len)),
    };
}

fn isCallTag(tag: std.zig.Ast.Node.Tag) bool {
    return switch (tag) {
        .call, .call_comma, .call_one, .call_one_comma => true,
        else => false,
    };
}
