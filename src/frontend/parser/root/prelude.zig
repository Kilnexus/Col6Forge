const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const decl_queries = @import("../../../ast/decl_queries.zig");
const catalog = @import("../../../common/error_catalog.zig");
const case_insensitive = @import("../../../common/case_insensitive.zig");
const iso_c_binding = @import("../../../common/iso_c_binding.zig");
const context = @import("../token_stream.zig");
const parse_diag = @import("../diagnostic.zig");
const stmt = @import("../stmt/mod.zig");
const prelude_rename = @import("prelude_rename.zig");
const accessibility = @import("accessibility.zig");
const prelude_parameter_order = @import("prelude_parameter_order.zig");
const use_nature = @import("use_nature.zig");

const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const ProgramUnit = ast.ProgramUnit;
const LineParser = context.LineParser;

pub const ModulePrelude = struct {
    decls: []const Decl,
    decl_sources: []const DeclSource,
    access: ast.ModuleAccess = .{},
    ancestor_module_names: []const []const u8 = &.{},
    unmaterialized_public_names: []const []const u8 = &.{},
    reject_unknown_exports: bool = false,
};

pub const KnownModulePrelude = struct {
    name: []const u8,
    prelude: ModulePrelude,
};

const CaseInsensitiveStringContext = case_insensitive.StringContext;
const renamePreludeDecl = prelude_rename.renamePreludeDecl;
const renamePreludeTypeName = prelude_rename.renamePreludeTypeName;

fn CaseInsensitiveStringHashMap(comptime V: type) type {
    return case_insensitive.HashMap(V);
}

pub const ModulePreludeMap = CaseInsensitiveStringHashMap(ModulePrelude);

pub const ImportedPreludeDecls = struct {
    decls: []const Decl,
    decl_sources: []const DeclSource,
};

pub fn collectUseImports(allocator: std.mem.Allocator, stmts: []const ast.Stmt) ![]ast.UseStmt {
    var imports = std.array_list.Managed(ast.UseStmt).init(allocator);
    for (stmts) |stmt_node| {
        if (stmt_node.node == .use_stmt) try imports.append(stmt_node.node.use_stmt);
    }
    return imports.toOwnedSlice();
}

pub fn lookupPreludeOrBuiltin(
    arena: std.mem.Allocator,
    module_name: []const u8,
    module_nature: ast.UseStmt.ModuleNature,
    preludes: *const ModulePreludeMap,
) !?ModulePrelude {
    return switch (module_nature) {
        .intrinsic => try builtinModulePrelude(arena, module_name),
        .non_intrinsic => preludes.get(module_name),
        .unspecified => preludes.get(module_name) orelse try builtinModulePrelude(arena, module_name),
    };
}

pub fn importPreludeDecls(
    arena: std.mem.Allocator,
    decls: []const Decl,
    decl_sources: []const DeclSource,
    module_uses: []const ast.UseStmt,
    preludes: *const ModulePreludeMap,
    diag_bag: *parse_diag.Bag,
) !ImportedPreludeDecls {
    use_nature.noteConflicts(module_uses, diag_bag);
    // Declarations imported by USE statements only. Unit-local declarations
    // keep their source order; imports are prepended in front of them.
    var imported_decls: []const Decl = &.{};
    var imported_sources: []const DeclSource = &.{};
    var seen_full_imports = CaseInsensitiveStringHashMap(void).initContext(arena, .{});
    var first_error: ?anyerror = null;
    for (module_uses) |module_use| {
        const prelude = try lookupPreludeOrBuiltin(arena, module_use.module_name, module_use.module_nature, preludes) orelse continue;
        if (!module_use.has_only and module_use.only_items.len == 0) {
            if (seen_full_imports.contains(module_use.module_name)) continue;
        }
        const effective_use = if (!module_use.has_only and module_use.only_items.len == 0)
            try fullUseWithSiblingRenames(arena, module_use, module_uses)
        else
            module_use;
        const selected_result: anyerror!ImportedPreludeDecls = if (!effective_use.has_only and effective_use.only_items.len == 0 and
            !accessibility.requiresFiltering(prelude.access, prelude.decls))
            ImportedPreludeDecls{
                .decls = prelude.decls,
                .decl_sources = prelude.decl_sources,
            }
        else if (!effective_use.has_only)
            renameFullPreludeDecls(arena, prelude, effective_use, diag_bag)
        else
            selectPreludeDecls(arena, prelude, effective_use, diag_bag);
        const selected = selected_result catch |err| switch (err) {
            error.UnexpectedToken => {
                if (first_error == null) first_error = err;
                continue;
            },
            else => return err,
        };
        var filtered_selected = std.array_list.Managed(Decl).init(arena);
        defer filtered_selected.deinit();
        var filtered_sources = std.array_list.Managed(DeclSource).init(arena);
        defer filtered_sources.deinit();
        for (selected.decls, 0..) |selected_decl, idx| {
            if (selected_decl == .implicit) continue;
            const selected_source = if (idx < selected.decl_sources.len) selected.decl_sources[idx] else DeclSource{};
            if (declSliceHasEquivalentImportedDecl(imported_decls, imported_sources, selected_decl, selected_source)) continue;
            try filtered_selected.append(selected_decl);
            try filtered_sources.append(selected_source);
        }
        if (filtered_selected.items.len == 0) {
            if (!module_use.has_only and module_use.only_items.len == 0) {
                try seen_full_imports.put(module_use.module_name, {});
            }
            continue;
        }
        const combined_decls = try arena.alloc(Decl, filtered_selected.items.len + imported_decls.len);
        @memcpy(combined_decls[0..filtered_selected.items.len], filtered_selected.items);
        @memcpy(combined_decls[filtered_selected.items.len..], imported_decls);
        imported_decls = combined_decls;
        const combined_sources = try arena.alloc(DeclSource, filtered_sources.items.len + imported_sources.len);
        @memcpy(combined_sources[0..filtered_sources.items.len], filtered_sources.items);
        @memcpy(combined_sources[filtered_sources.items.len..], imported_sources);
        imported_sources = combined_sources;
        if (!module_use.has_only and module_use.only_items.len == 0) {
            try seen_full_imports.put(module_use.module_name, {});
        }
    }
    if (first_error) |err| return err;
    if (imported_decls.len == 0) return .{ .decls = decls, .decl_sources = decl_sources };
    const hoisted = try prelude_parameter_order.hoistParameterDecls(arena, imported_decls, imported_sources);
    const final_decls = try arena.alloc(Decl, hoisted.decls.len + decls.len);
    @memcpy(final_decls[0..hoisted.decls.len], hoisted.decls);
    @memcpy(final_decls[hoisted.decls.len..], decls);
    const final_sources = try arena.alloc(DeclSource, hoisted.decl_sources.len + decl_sources.len);
    @memcpy(final_sources[0..hoisted.decl_sources.len], hoisted.decl_sources);
    @memcpy(final_sources[hoisted.decl_sources.len..], decl_sources);
    return .{ .decls = final_decls, .decl_sources = final_sources };
}

fn fullUseWithSiblingRenames(
    arena: std.mem.Allocator,
    full_use: ast.UseStmt,
    module_uses: []const ast.UseStmt,
) !ast.UseStmt {
    var items = std.array_list.Managed(ast.UseOnlyItem).init(arena);
    for (module_uses) |module_use| {
        if (!std.ascii.eqlIgnoreCase(module_use.module_name, full_use.module_name)) continue;
        try items.appendSlice(module_use.only_items);
    }
    if (items.items.len == 0) return full_use;
    var merged = full_use;
    merged.only_items = try items.toOwnedSlice();
    return merged;
}

fn builtinModulePrelude(arena: std.mem.Allocator, module_name: []const u8) !?ModulePrelude {
    if (std.ascii.eqlIgnoreCase(module_name, "iso_c_binding")) {
        return try isoCBindingPrelude(arena);
    }
    return null;
}

fn isoCBindingPrelude(arena: std.mem.Allocator) !ModulePrelude {
    var decls = std.array_list.Managed(Decl).init(arena);
    var decl_sources = std.array_list.Managed(DeclSource).init(arena);
    try appendBuiltinDerivedType(&decls, &decl_sources, "iso_c_binding", "c_ptr");
    try appendBuiltinDerivedType(&decls, &decl_sources, "iso_c_binding", "c_funptr");
    for (iso_c_binding.integer_kind_values) |entry| {
        try appendBuiltinIntegerConstant(&decls, &decl_sources, "iso_c_binding", entry.name, entry.value);
    }
    try appendBuiltinIntegerConstant(&decls, &decl_sources, "iso_c_binding", "c_char", 1);
    for (iso_c_binding.character_constants) |entry| {
        try appendBuiltinCharacterConstant(&decls, &decl_sources, "iso_c_binding", entry.name, entry.bytes);
    }
    try appendBuiltinDerivedObject(&decls, &decl_sources, "iso_c_binding", "c_ptr", "c_null_ptr");
    try appendBuiltinDerivedObject(&decls, &decl_sources, "iso_c_binding", "c_funptr", "c_null_funptr");
    return .{
        .decls = try decls.toOwnedSlice(),
        .decl_sources = try decl_sources.toOwnedSlice(),
        .unmaterialized_public_names = &iso_c_binding.procedure_names,
        .reject_unknown_exports = true,
    };
}

fn appendBuiltinDerivedType(
    decls: *std.array_list.Managed(Decl),
    decl_sources: *std.array_list.Managed(DeclSource),
    module_name: []const u8,
    name: []const u8,
) !void {
    try decls.append(.{
        .derived_type_def = .{
            .name = name,
            .bind_c = true,
        },
    });
    try decl_sources.append(builtinDeclSource(module_name));
}

fn appendBuiltinIntegerConstant(
    decls: *std.array_list.Managed(Decl),
    decl_sources: *std.array_list.Managed(DeclSource),
    module_name: []const u8,
    name: []const u8,
    value: i64,
) !void {
    const expr = try integerLiteralExpr(decls.allocator, value);
    const items = try decls.allocator.alloc(ast.Declarator, 1);
    items[0] = .{
        .name = name,
        .dims = &.{},
        .char_len = null,
        .init = expr,
    };
    try decls.append(.{
        .type_decl = .{
            .type_kind = .integer,
            .items = items,
            .parameter = true,
        },
    });
    try decl_sources.append(builtinDeclSource(module_name));
}

fn appendBuiltinCharacterConstant(
    decls: *std.array_list.Managed(Decl),
    decl_sources: *std.array_list.Managed(DeclSource),
    module_name: []const u8,
    name: []const u8,
    value: []const u8,
) !void {
    const init_expr = try stringLiteralExpr(decls.allocator, value);
    const char_len = try integerLiteralExpr(decls.allocator, 1);
    const items = try decls.allocator.alloc(ast.Declarator, 1);
    items[0] = .{
        .name = name,
        .dims = &.{},
        .char_len = char_len,
        .init = init_expr,
    };
    try decls.append(.{
        .type_decl = .{
            .type_kind = .character,
            .items = items,
            .parameter = true,
        },
    });
    try decl_sources.append(builtinDeclSource(module_name));
}

fn appendBuiltinDerivedObject(
    decls: *std.array_list.Managed(Decl),
    decl_sources: *std.array_list.Managed(DeclSource),
    module_name: []const u8,
    derived_type_name: []const u8,
    name: []const u8,
) !void {
    const items = try decls.allocator.alloc(ast.Declarator, 1);
    items[0] = .{
        .name = name,
        .dims = &.{},
        .char_len = null,
        .init = null,
    };
    try decls.append(.{
        .type_decl = .{
            .type_kind = .derived,
            .derived_type_name = derived_type_name,
            .items = items,
            .intrinsic_named_constant = true,
        },
    });
    try decl_sources.append(builtinDeclSource(module_name));
}

fn builtinDeclSource(module_name: []const u8) DeclSource {
    return .{
        .owner_name = module_name,
    };
}

fn integerLiteralExpr(arena: std.mem.Allocator, value: i64) !*ast.Expr {
    const text = try std.fmt.allocPrint(arena, "{d}", .{value});
    const expr = try arena.create(ast.Expr);
    expr.* = .{
        .literal = .{
            .kind = .integer,
            .text = text,
        },
    };
    return expr;
}

fn stringLiteralExpr(arena: std.mem.Allocator, value: []const u8) !*ast.Expr {
    const text = try std.fmt.allocPrint(arena, "'{s}'", .{value});
    const expr = try arena.create(ast.Expr);
    expr.* = .{
        .literal = .{
            .kind = .string,
            .text = text,
        },
    };
    return expr;
}

fn renameFullPreludeDecls(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    use_stmt: ast.UseStmt,
    diag_bag: *parse_diag.Bag,
) !ImportedPreludeDecls {
    var renamed_decls = std.array_list.Managed(Decl).init(arena);
    var renamed_sources = std.array_list.Managed(DeclSource).init(arena);
    var seen = CaseInsensitiveStringHashMap(void).initContext(arena, .{});
    for (use_stmt.only_items) |item| {
        if (std.ascii.eqlIgnoreCase(item.local_name, item.remote_name)) continue;
        if (prelude.decls.len == 0) continue;
        if (preludeHasAccessibleExport(prelude, item.remote_name)) continue;
        noteMissingUseImport(diag_bag, use_stmt, item);
        continue;
    }

    for (prelude.decls) |decl_node| {
        var exported_names = decl_queries.exportedNames(decl_node);
        while (exported_names.next()) |remote_name| {
            if (!accessibility.nameIsPublic(prelude.access, prelude.decls, remote_name)) continue;
            var renamed = false;
            for (use_stmt.only_items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.remote_name, remote_name)) continue;
                renamed = true;
                try appendPreludeDeclByName(
                    arena,
                    prelude,
                    remote_name,
                    item.local_name,
                    use_stmt.only_items,
                    &renamed_decls,
                    &renamed_sources,
                    &seen,
                );
            }
            if (!renamed) {
                try appendPreludeDeclByName(
                    arena,
                    prelude,
                    remote_name,
                    remote_name,
                    use_stmt.only_items,
                    &renamed_decls,
                    &renamed_sources,
                    &seen,
                );
            }
        }
    }

    return .{
        .decls = try renamed_decls.toOwnedSlice(),
        .decl_sources = try renamed_sources.toOwnedSlice(),
    };
}

pub fn tryParsePreludeUseImport(lp: *LineParser, arena: std.mem.Allocator) !?ast.UseStmt {
    if (!lp.isKeywordSplit("USE")) return null;
    const stmt_node = try stmt.action_stmt.parseUseStatement(arena, lp);
    return stmt_node.use_stmt;
}

pub fn selectPreludeDecls(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    use_stmt: ast.UseStmt,
    diag_bag: *parse_diag.Bag,
) !ImportedPreludeDecls {
    var selected_decls = std.array_list.Managed(Decl).init(arena);
    var selected_sources = std.array_list.Managed(DeclSource).init(arena);
    var seen = CaseInsensitiveStringHashMap(void).initContext(arena, .{});
    var missing = false;

    for (use_stmt.only_items) |item| {
        if (!accessibility.nameIsPublic(prelude.access, prelude.decls, item.remote_name)) {
            if (item.generic_spec)
                noteMissingGenericUseImport(diag_bag, use_stmt, item)
            else
                noteMissingUseImport(diag_bag, use_stmt, item);
            missing = true;
            continue;
        }
        if (!preludeHasAccessibleExport(prelude, item.remote_name)) {
            if (item.generic_spec) {
                noteMissingGenericUseImport(diag_bag, use_stmt, item);
                missing = true;
                continue;
            }
            if (prelude.reject_unknown_exports) {
                noteMissingUseImport(diag_bag, use_stmt, item);
                missing = true;
                continue;
            }
        }
        try appendPreludeDeclByName(
            arena,
            prelude,
            item.remote_name,
            item.local_name,
            use_stmt.only_items,
            &selected_decls,
            &selected_sources,
            &seen,
        );
    }

    if (missing) return error.UnexpectedToken;

    return .{
        .decls = try selected_decls.toOwnedSlice(),
        .decl_sources = try selected_sources.toOwnedSlice(),
    };
}

fn preludeHasAccessibleExport(prelude: ModulePrelude, name: []const u8) bool {
    if (accessibility.hasPublicDeclExport(prelude.access, prelude.decls, name)) return true;
    for (prelude.unmaterialized_public_names) |public_name| {
        if (std.ascii.eqlIgnoreCase(public_name, name)) return true;
    }
    return false;
}

fn noteMissingGenericUseImport(diag_bag: *parse_diag.Bag, use_stmt: ast.UseStmt, item: ast.UseOnlyItem) void {
    const message = if (std.mem.startsWith(u8, item.remote_name, "operator("))
        std.fmt.allocPrint(diag_bag.allocator, "operator {s} referenced in USE, ONLY list not found in module '{s}'", .{ item.generic_display_name, use_stmt.module_name }) catch return
    else
        std.fmt.allocPrint(diag_bag.allocator, "generic {s} referenced in USE, ONLY list not found in module '{s}'", .{ item.remote_name, use_stmt.module_name }) catch return;
    defer diag_bag.allocator.free(message);
    diag_bag.set(
        if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
        if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
        catalog.parser.generic.code,
        message,
        use_stmt.source.text,
    );
}

fn noteMissingUseImport(diag_bag: *parse_diag.Bag, use_stmt: ast.UseStmt, item: ast.UseOnlyItem) void {
    const message = std.fmt.allocPrint(diag_bag.allocator, "'{s}' not found in module '{s}'", .{ item.remote_name, use_stmt.module_name }) catch return;
    defer diag_bag.allocator.free(message);
    diag_bag.set(
        if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
        if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
        catalog.parser.generic.code,
        message,
        use_stmt.source.text,
    );
}

fn appendPreludeDeclByName(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    remote_name: []const u8,
    local_name: []const u8,
    only_items: []const ast.UseOnlyItem,
    out_decls: *std.array_list.Managed(Decl),
    out_sources: *std.array_list.Managed(DeclSource),
    seen: *CaseInsensitiveStringHashMap(void),
) anyerror!void {
    const seen_key = try preludeImportSeenKey(arena, remote_name, local_name);
    if (seen.contains(seen_key)) return;
    var found = false;
    for (prelude.decls, 0..) |decl_node, decl_idx| {
        const selected = try selectPreludeDeclByName(arena, decl_node, remote_name) orelse continue;
        const selected_decl = accessibility.importedDecl(prelude.access, prelude.decls, selected, remote_name);
        if (!found) {
            try seen.put(seen_key, {});
            found = true;
        }
        try appendPreludeDeclDependencies(arena, prelude, selected_decl, only_items, out_decls, out_sources, seen);
        try out_decls.append(try renamePreludeDecl(arena, selected_decl, local_name, only_items));
        if (decl_idx < prelude.decl_sources.len) {
            try out_sources.append(prelude.decl_sources[decl_idx]);
        }
    }
}

fn selectPreludeDeclByName(
    arena: std.mem.Allocator,
    decl_node: Decl,
    remote_name: []const u8,
) !?Decl {
    return switch (decl_node) {
        .interface_block => |interface_block| selectInterfaceBlockByName(arena, interface_block, remote_name),
        .type_decl => |type_decl| blk: {
            const items = try selectDeclaratorsByName(arena, type_decl.items, remote_name);
            if (items.len == 0) break :blk null;
            var selected = type_decl;
            selected.items = items;
            break :blk .{ .type_decl = selected };
        },
        .procedure => |procedure_decl| blk: {
            const items = try selectDeclaratorsByName(arena, procedure_decl.items, remote_name);
            if (items.len == 0) break :blk null;
            var selected = procedure_decl;
            selected.items = items;
            break :blk .{ .procedure = selected };
        },
        .parameter => |parameter_decl| blk: {
            const assigns = try selectParameterAssignsByName(arena, parameter_decl.assigns, remote_name);
            if (assigns.len == 0) break :blk null;
            break :blk .{ .parameter = .{ .assigns = assigns } };
        },
        else => if (decl_queries.exportsName(decl_node, remote_name)) decl_node else null,
    };
}

fn selectInterfaceBlockByName(
    arena: std.mem.Allocator,
    interface_block: ast.InterfaceBlock,
    remote_name: []const u8,
) !?Decl {
    if (interface_block.name) |name| {
        if (decl_queries.exportsName(.{ .interface_block = interface_block }, remote_name) and
            std.ascii.eqlIgnoreCase(name, remote_name)) return .{ .interface_block = interface_block };
    }

    var selected = interface_block;
    selected.name = null;

    var headers = std.array_list.Managed(ast.InterfaceProcedure).init(arena);
    for (interface_block.procedure_headers) |header| {
        if (std.ascii.eqlIgnoreCase(header.name, remote_name)) try headers.append(header);
    }
    selected.procedure_headers = try headers.toOwnedSlice();

    var module_procedures = std.array_list.Managed([]const u8).init(arena);
    var module_sources = std.array_list.Managed(DeclSource).init(arena);
    for (interface_block.module_procedures, 0..) |name, idx| {
        if (!std.ascii.eqlIgnoreCase(name, remote_name)) continue;
        try module_procedures.append(name);
        if (idx < interface_block.module_procedure_sources.len) try module_sources.append(interface_block.module_procedure_sources[idx]);
    }
    selected.module_procedures = try module_procedures.toOwnedSlice();
    selected.module_procedure_sources = try module_sources.toOwnedSlice();

    var specifics = std.array_list.Managed([]const u8).init(arena);
    var specific_sources = std.array_list.Managed(DeclSource).init(arena);
    for (interface_block.specific_procedures, 0..) |name, idx| {
        if (!std.ascii.eqlIgnoreCase(name, remote_name)) continue;
        try specifics.append(name);
        if (idx < interface_block.specific_procedure_sources.len) try specific_sources.append(interface_block.specific_procedure_sources[idx]);
    }
    selected.specific_procedures = try specifics.toOwnedSlice();
    selected.specific_procedure_sources = try specific_sources.toOwnedSlice();

    var procedures = std.array_list.Managed([]const u8).init(arena);
    var procedure_sources = std.array_list.Managed(DeclSource).init(arena);
    for (interface_block.procedures, 0..) |name, idx| {
        if (!std.ascii.eqlIgnoreCase(name, remote_name)) continue;
        try procedures.append(name);
        if (idx < interface_block.procedure_sources.len) try procedure_sources.append(interface_block.procedure_sources[idx]);
    }
    selected.procedures = try procedures.toOwnedSlice();
    selected.procedure_sources = try procedure_sources.toOwnedSlice();

    if (selected.procedure_headers.len == 0 and selected.module_procedures.len == 0 and
        selected.specific_procedures.len == 0 and selected.procedures.len == 0) return null;
    return .{ .interface_block = selected };
}

fn selectDeclaratorsByName(
    arena: std.mem.Allocator,
    items: []const ast.Declarator,
    remote_name: []const u8,
) ![]ast.Declarator {
    var selected = std.array_list.Managed(ast.Declarator).init(arena);
    for (items) |item| {
        if (std.ascii.eqlIgnoreCase(item.name, remote_name)) try selected.append(item);
    }
    return selected.toOwnedSlice();
}

fn selectParameterAssignsByName(
    arena: std.mem.Allocator,
    assigns: []const ast.ParamAssign,
    remote_name: []const u8,
) ![]ast.ParamAssign {
    var selected = std.array_list.Managed(ast.ParamAssign).init(arena);
    for (assigns) |assign| {
        if (std.ascii.eqlIgnoreCase(assign.name, remote_name)) try selected.append(assign);
    }
    return selected.toOwnedSlice();
}

fn appendPreludeDeclDependencies(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    decl_node: Decl,
    only_items: []const ast.UseOnlyItem,
    out_decls: *std.array_list.Managed(Decl),
    out_sources: *std.array_list.Managed(DeclSource),
    seen: *CaseInsensitiveStringHashMap(void),
) anyerror!void {
    switch (decl_node) {
        .derived_type_def => |derived| {
            if (derived.parent_name) |parent_name| {
                try appendPreludeDerivedTypeDependency(arena, prelude, parent_name, only_items, out_decls, out_sources, seen);
            }
            for (derived.components) |component| {
                if (component.derived_type_name) |type_name| {
                    try appendPreludeDerivedTypeDependency(arena, prelude, type_name, only_items, out_decls, out_sources, seen);
                }
            }
            for (derived.procedure_components) |procedure_decl| {
                try appendPreludeProcedureDeclDependencies(arena, prelude, procedure_decl, only_items, out_decls, out_sources, seen);
            }
        },
        .type_decl => |type_decl| {
            if (type_decl.derived_type_name) |type_name| {
                try appendPreludeDerivedTypeDependency(arena, prelude, type_name, only_items, out_decls, out_sources, seen);
            }
        },
        .procedure => |procedure_decl| {
            try appendPreludeProcedureDeclDependencies(arena, prelude, procedure_decl, only_items, out_decls, out_sources, seen);
        },
        .interface_block => |interface_block| {
            for (interface_block.procedure_headers) |proc_header| {
                if (proc_header.type_spec) |type_spec| {
                    try appendPreludeProcedureTypeSpecDependencies(arena, prelude, type_spec, only_items, out_decls, out_sources, seen);
                }
                for (proc_header.decls) |proc_decl_node| {
                    try appendPreludeDeclDependencies(arena, prelude, proc_decl_node, only_items, out_decls, out_sources, seen);
                }
            }
        },
        else => {},
    }
}

fn appendPreludeProcedureDeclDependencies(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    procedure_decl: ast.ProcedureDecl,
    only_items: []const ast.UseOnlyItem,
    out_decls: *std.array_list.Managed(Decl),
    out_sources: *std.array_list.Managed(DeclSource),
    seen: *CaseInsensitiveStringHashMap(void),
) anyerror!void {
    switch (procedure_decl.interface) {
        .name => |interface_name| {
            try appendPreludeDeclByName(
                arena,
                prelude,
                interface_name,
                interface_name,
                only_items,
                out_decls,
                out_sources,
                seen,
            );
        },
        .type_spec => |type_spec| {
            try appendPreludeProcedureTypeSpecDependencies(arena, prelude, type_spec, only_items, out_decls, out_sources, seen);
        },
        else => {},
    }
}

fn appendPreludeProcedureTypeSpecDependencies(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    type_spec: ast.ProcedureTypeSpec,
    only_items: []const ast.UseOnlyItem,
    out_decls: *std.array_list.Managed(Decl),
    out_sources: *std.array_list.Managed(DeclSource),
    seen: *CaseInsensitiveStringHashMap(void),
) anyerror!void {
    if (type_spec.derived_type_name) |type_name| {
        try appendPreludeDerivedTypeDependency(arena, prelude, type_name, only_items, out_decls, out_sources, seen);
    }
}

fn appendPreludeDerivedTypeDependency(
    arena: std.mem.Allocator,
    prelude: ModulePrelude,
    type_name: []const u8,
    only_items: []const ast.UseOnlyItem,
    out_decls: *std.array_list.Managed(Decl),
    out_sources: *std.array_list.Managed(DeclSource),
    seen: *CaseInsensitiveStringHashMap(void),
) anyerror!void {
    const renamed_type = renamePreludeTypeName(type_name, only_items);
    try appendPreludeDeclByName(arena, prelude, type_name, renamed_type, only_items, out_decls, out_sources, seen);
}

fn preludeImportSeenKey(
    arena: std.mem.Allocator,
    remote_name: []const u8,
    local_name: []const u8,
) ![]const u8 {
    return std.fmt.allocPrint(arena, "{s}\x1f{s}", .{ remote_name, local_name });
}

pub fn prependDecls(
    allocator: std.mem.Allocator,
    unit: ProgramUnit,
    prelude_decls: []const Decl,
    prelude_sources: []const DeclSource,
) !ProgramUnit {
    if (prelude_decls.len == 0) return unit;

    var filtered_decls = std.array_list.Managed(Decl).init(allocator);
    defer filtered_decls.deinit();
    var filtered_sources = std.array_list.Managed(DeclSource).init(allocator);
    defer filtered_sources.deinit();

    for (prelude_decls, 0..) |prelude_decl, idx| {
        const prelude_source = if (idx < prelude_sources.len) prelude_sources[idx] else DeclSource{};
        if (hasEquivalentImportedDecl(unit, prelude_decl, prelude_source)) continue;
        var imported_decl = prelude_decl;
        switch (imported_decl) {
            .type_decl => |*type_decl| type_decl.imported = true,
            .derived_type_def => |*derived| derived.imported = true,
            else => {},
        }
        try filtered_decls.append(imported_decl);
        try filtered_sources.append(prelude_source);
    }
    if (filtered_decls.items.len == 0) return unit;

    const total_decls = filtered_decls.items.len + unit.decls.len;
    const decls = try allocator.alloc(Decl, total_decls);
    std.mem.copyForwards(Decl, decls[0..filtered_decls.items.len], filtered_decls.items);
    std.mem.copyForwards(Decl, decls[filtered_decls.items.len..], unit.decls);

    const total_sources = filtered_sources.items.len + unit.decl_sources.len;
    const decl_sources = try allocator.alloc(DeclSource, total_sources);
    std.mem.copyForwards(DeclSource, decl_sources[0..filtered_sources.items.len], filtered_sources.items);
    std.mem.copyForwards(DeclSource, decl_sources[filtered_sources.items.len..], unit.decl_sources);

    return .{
        .kind = unit.kind,
        .name = unit.name,
        .source = unit.source,
        .is_module_procedure = unit.is_module_procedure,
        .pure = unit.pure,
        .elemental = unit.elemental,
        .recursive = unit.recursive,
        .prelude_decl_count = unit.prelude_decl_count + filtered_decls.items.len,
        .owner_name = unit.owner_name,
        .owner_kind = unit.owner_kind,
        .bind_c = unit.bind_c,
        .bind_name = unit.bind_name,
        .result_name = unit.result_name,
        .alt_return_dummy_count = unit.alt_return_dummy_count,
        .args = unit.args,
        .decls = decls,
        .decl_sources = decl_sources,
        .module_access = unit.module_access,
        .ancestor_module_names = unit.ancestor_module_names,
        .use_imports = unit.use_imports,
        .stmts = unit.stmts,
        .expr_sources = unit.expr_sources,
    };
}

fn hasEquivalentImportedDecl(unit: ProgramUnit, candidate: Decl, candidate_source: DeclSource) bool {
    return declSliceHasEquivalentImportedDecl(unit.decls, unit.decl_sources, candidate, candidate_source);
}

fn declSliceHasEquivalentImportedDecl(
    decls: []const Decl,
    decl_sources: []const DeclSource,
    candidate: Decl,
    candidate_source: DeclSource,
) bool {
    const owner_name = candidate_source.owner_name orelse return false;
    for (decls, 0..) |existing_decl, idx| {
        const existing_source = if (idx < decl_sources.len) decl_sources[idx] else DeclSource{};
        const existing_owner = existing_source.owner_name orelse continue;
        if (!std.ascii.eqlIgnoreCase(owner_name, existing_owner)) continue;
        if (declsEquivalentForImport(candidate, existing_decl) and
            !isMoreAccessibleImport(candidate, existing_decl)) return true;
    }
    return false;
}

fn isMoreAccessibleImport(candidate: Decl, existing: Decl) bool {
    return switch (candidate) {
        .type_decl => |decl| !decl.private and existing.type_decl.private,
        .procedure => |decl| !decl.private and existing.procedure.private,
        .derived_type_def => |decl| !decl.private and existing.derived_type_def.private,
        else => false,
    };
}

fn declsEquivalentForImport(a: Decl, b: Decl) bool {
    if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
    return switch (a) {
        .type_decl => |type_decl| namesEqualDeclarators(type_decl.items, b.type_decl.items),
        .bind_entity => |bind_entity_decl| namesEqualStrings(bind_entity_decl.names, b.bind_entity.names) and
            namesEqualStrings(bind_entity_decl.common_blocks, b.bind_entity.common_blocks),
        .procedure => |procedure| namesEqualDeclarators(procedure.items, b.procedure.items),
        .derived_type_def => |derived| std.ascii.eqlIgnoreCase(derived.name, b.derived_type_def.name),
        .interface_block => |interface_block| blk: {
            if (interface_block.name == null or b.interface_block.name == null) break :blk false;
            break :blk std.ascii.eqlIgnoreCase(interface_block.name.?, b.interface_block.name.?);
        },
        .parameter => |parameter| namesEqualParamAssigns(parameter.assigns, b.parameter.assigns),
        .import, .external, .intrinsic, .optional, .value => |list| namesEqualStrings(list.names, switch (b) {
            .import => |other| other.names,
            .external => |other| other.names,
            .intrinsic => |other| other.names,
            .optional => |other| other.names,
            .value => |other| other.names,
            else => unreachable,
        }),
        .intent => |intent_decl| namesEqualStrings(intent_decl.names, b.intent.names),
        .dimension => |dimension_decl| namesEqualDeclarators(dimension_decl.items, b.dimension.items),
        .save => |save_decl| saveItemsEqual(save_decl.items, b.save.items) and save_decl.save_all == b.save.save_all,
        .implicit, .common, .equivalence => false,
    };
}

fn namesEqualDeclarators(a: []const ast.Declarator, b: []const ast.Declarator) bool {
    if (a.len != b.len) return false;
    for (a, 0..) |item, idx| {
        if (!std.ascii.eqlIgnoreCase(item.name, b[idx].name)) return false;
    }
    return true;
}

fn namesEqualParamAssigns(a: []const ast.ParamAssign, b: []const ast.ParamAssign) bool {
    if (a.len != b.len) return false;
    for (a, 0..) |item, idx| {
        if (!std.ascii.eqlIgnoreCase(item.name, b[idx].name)) return false;
    }
    return true;
}

fn namesEqualStrings(a: []const []const u8, b: []const []const u8) bool {
    if (a.len != b.len) return false;
    for (a, 0..) |name, idx| {
        if (!std.ascii.eqlIgnoreCase(name, b[idx])) return false;
    }
    return true;
}

fn saveItemsEqual(a: []const ast.SaveItem, b: []const ast.SaveItem) bool {
    if (a.len != b.len) return false;
    for (a, 0..) |item, idx| {
        switch (item) {
            .name => |name| switch (b[idx]) {
                .name => |other| if (!std.ascii.eqlIgnoreCase(name, other)) return false,
                else => return false,
            },
            .common => |name| switch (b[idx]) {
                .common => |other| {
                    if (name == null or other == null) {
                        if ((name == null) != (other == null)) return false;
                    } else if (!std.ascii.eqlIgnoreCase(name.?, other.?)) return false;
                },
                else => return false,
            },
        }
    }
    return true;
}

pub fn annotateDeclSourcesOwner(
    allocator: std.mem.Allocator,
    decl_sources: []const DeclSource,
    owner_name: []const u8,
) ![]const DeclSource {
    if (decl_sources.len == 0) return decl_sources;

    var needs_copy = false;
    for (decl_sources) |source| {
        if (source.owner_name == null) {
            needs_copy = true;
            break;
        }
    }
    if (!needs_copy) return decl_sources;

    const annotated = try allocator.alloc(DeclSource, decl_sources.len);
    for (decl_sources, 0..) |source, idx| {
        annotated[idx] = source;
        if (annotated[idx].owner_name == null) annotated[idx].owner_name = owner_name;
    }
    return annotated;
}

test "USE ONLY narrows multi-entity declaration fragments" {
    const testing = std.testing;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    const n_value = try integerLiteralExpr(allocator, 3);
    const m_value = try integerLiteralExpr(allocator, 4);
    var type_items = [_]ast.Declarator{
        .{ .name = "n", .dims = &.{}, .char_len = null },
        .{ .name = "m", .dims = &.{}, .char_len = null },
    };
    var parameter_assigns = [_]ast.ParamAssign{
        .{ .name = "n", .value = n_value },
        .{ .name = "m", .value = m_value },
    };
    const decls = [_]Decl{
        .{ .type_decl = .{ .type_kind = .integer, .items = &type_items } },
        .{ .parameter = .{ .assigns = &parameter_assigns } },
    };
    const decl_sources = [_]DeclSource{
        .{ .owner_name = "defs" },
        .{ .owner_name = "defs" },
    };
    const only_items = [_]ast.UseOnlyItem{
        .{ .local_name = "local_n", .remote_name = "n" },
    };
    const use_stmt = ast.UseStmt{
        .module_name = "defs",
        .has_only = true,
        .only_items = &only_items,
    };
    var diag_bag = parse_diag.Bag.init(allocator);
    defer diag_bag.deinit();

    const selected = try selectPreludeDecls(
        allocator,
        .{ .decls = &decls, .decl_sources = &decl_sources },
        use_stmt,
        &diag_bag,
    );

    try testing.expectEqual(@as(usize, 2), selected.decls.len);
    try testing.expect(selected.decls[0] == .type_decl);
    try testing.expectEqual(@as(usize, 1), selected.decls[0].type_decl.items.len);
    try testing.expectEqualStrings("local_n", selected.decls[0].type_decl.items[0].name);
    try testing.expect(selected.decls[1] == .parameter);
    try testing.expectEqual(@as(usize, 1), selected.decls[1].parameter.assigns.len);
    try testing.expectEqualStrings("local_n", selected.decls[1].parameter.assigns[0].name);
}
