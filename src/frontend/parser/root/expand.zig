const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const parse_diag = @import("../diagnostic.zig");

const Program = ast.Program;
const ProgramUnit = ast.ProgramUnit;

pub fn expandEntries(arena: std.mem.Allocator, program: Program, diag_bag: *parse_diag.Bag) !Program {
    validateElementalEntries(program, diag_bag);
    validateEntryResultFamilies(program, diag_bag);
    try validateEntryDummyReferences(arena, program, diag_bag);
    var owner_entry_interfaces = std.StringHashMap(ast.InterfaceBlock).init(arena);
    for (program.units) |unit| {
        if (unit.kind != .subroutine and unit.kind != .function) continue;
        const iface = (try makeVisibleSiblingEntryInterface(arena, unit, "")) orelse continue;
        try owner_entry_interfaces.put(unit.name, iface);
    }

    var units = std.array_list.Managed(ProgramUnit).init(arena);
    for (program.units) |raw_unit| {
        const unit = try prependOwnerEntryInterface(arena, raw_unit, &owner_entry_interfaces);
        if (unit.kind != .subroutine and unit.kind != .function) {
            try units.append(unit);
            continue;
        }

        var first_entry_idx: ?usize = null;
        for (unit.stmts, 0..) |stmt_item, idx| {
            if (stmt_item.node == .entry) {
                first_entry_idx = idx;
                break;
            }
        }

        if (first_entry_idx != null) {
            const synthetic_entry_iface = try makeVisibleSiblingEntryInterface(arena, unit, unit.name);
            const primary_decls = if (synthetic_entry_iface) |iface|
                try prependDecl(arena, unit.decls, .{ .interface_block = iface })
            else
                unit.decls;
            const primary_decl_sources = if (synthetic_entry_iface != null)
                try prependDeclSource(arena, unit.decl_sources, .{})
            else
                unit.decl_sources;
            try units.append(.{
                .kind = unit.kind,
                .name = unit.name,
                .source = unit.source,
                .owner_name = unit.owner_name,
                .owner_kind = unit.owner_kind,
                .is_module_procedure = unit.is_module_procedure,
                .pure = unit.pure,
                .elemental = unit.elemental,
                .recursive = unit.recursive,
                .bind_c = unit.bind_c,
                .prelude_decl_count = unit.prelude_decl_count + @as(usize, if (synthetic_entry_iface != null) 1 else 0),
                .bind_name = unit.bind_name,
                .result_name = unit.result_name,
                .args = unit.args,
                .procedure_dummy_names = try collectProcedureDummyNames(arena, unit),
                .alt_return_dummy_count = unit.alt_return_dummy_count,
                .decls = primary_decls,
                .decl_sources = primary_decl_sources,
                .module_access = unit.module_access,
                .ancestor_module_names = unit.ancestor_module_names,
                .stmts = try nonEntryStatementsFrom(arena, unit.stmts, 0),
                .expr_sources = unit.expr_sources,
            });
        } else {
            try units.append(unit);
        }

        for (unit.stmts, 0..) |stmt_item, idx| {
            if (stmt_item.node != .entry) continue;
            const entry = stmt_item.node.entry;
            const synthetic_entry_iface = try makeVisibleSiblingEntryInterface(arena, unit, entry.name);
            const entry_decls = if (synthetic_entry_iface) |iface|
                try prependDecl(arena, unit.decls, .{ .interface_block = iface })
            else
                unit.decls;
            const entry_decl_sources = if (synthetic_entry_iface != null)
                try prependDeclSource(arena, unit.decl_sources, .{})
            else
                unit.decl_sources;

            try units.append(.{
                .kind = unit.kind,
                .name = entry.name,
                .source = .{
                    .line = stmt_item.source_line,
                    .column = stmt_item.source_column,
                    .text = stmt_item.source_text,
                },
                .owner_name = unit.owner_name,
                .owner_kind = unit.owner_kind,
                .is_module_procedure = unit.is_module_procedure,
                .pure = unit.pure,
                .elemental = unit.elemental,
                .recursive = unit.recursive,
                .bind_c = unit.bind_c,
                .prelude_decl_count = unit.prelude_decl_count + @as(usize, if (synthetic_entry_iface != null) 1 else 0),
                .bind_name = unit.bind_name,
                .result_name = entry.result_name,
                .args = entry.args,
                .procedure_dummy_names = try collectProcedureDummyNames(arena, unit),
                .alt_return_dummy_count = entry.alt_return_dummy_count,
                .decls = entry_decls,
                .decl_sources = entry_decl_sources,
                .module_access = unit.module_access,
                .ancestor_module_names = unit.ancestor_module_names,
                .stmts = try nonEntryStatementsFrom(arena, unit.stmts, idx + 1),
                .expr_sources = unit.expr_sources,
            });
        }
    }
    return .{ .units = try units.toOwnedSlice() };
}

fn collectProcedureDummyNames(arena: std.mem.Allocator, unit: ProgramUnit) ![]const []const u8 {
    var out = std.array_list.Managed([]const u8).init(arena);
    for (unit.args) |arg| try appendUniqueName(&out, arg);
    for (unit.stmts) |stmt_item| {
        if (stmt_item.node != .entry) continue;
        for (stmt_item.node.entry.args) |arg| try appendUniqueName(&out, arg);
    }
    return out.toOwnedSlice();
}

fn validateElementalEntries(program: Program, diag_bag: *parse_diag.Bag) void {
    for (program.units) |unit| {
        if (!unit.elemental) continue;
        for (unit.stmts) |stmt| {
            if (stmt.node != .entry) continue;
            diag_bag.set(
                if (stmt.source_line == 0) 1 else stmt.source_line,
                if (stmt.source_column == 0) 1 else stmt.source_column,
                catalog.parser.unexpected_token.code,
                "ENTRY is prohibited in an elemental procedure",
                stmt.source_text,
            );
        }
    }
}

fn validateEntryDummyReferences(arena: std.mem.Allocator, program: Program, diag_bag: *parse_diag.Bag) !void {
    for (program.units) |unit| {
        for (unit.stmts, 0..) |stmt_item, entry_idx| {
            if (stmt_item.node != .entry) continue;
            var watched = std.array_list.Managed([]const u8).init(arena);
            for (stmt_item.node.entry.args) |entry_arg| {
                if (!nameInList(unit.args, entry_arg)) try appendUniqueName(&watched, entry_arg);
            }
            if (watched.items.len == 0) continue;

            var changed = true;
            while (changed) {
                changed = false;
                for (unit.decls) |decl| switch (decl) {
                    .type_decl => |type_decl| for (type_decl.items) |item| {
                        if (nameInList(watched.items, item.name)) continue;
                        if (declaratorDependsOnNames(item, watched.items)) {
                            try watched.append(item.name);
                            changed = true;
                        }
                    },
                    .dimension => |dimension_decl| for (dimension_decl.items) |item| {
                        if (nameInList(watched.items, item.name)) continue;
                        if (declaratorDependsOnNames(item, watched.items)) {
                            try watched.append(item.name);
                            changed = true;
                        }
                    },
                    else => {},
                };
            }

            for (unit.stmts[0..entry_idx]) |prior_stmt| {
                const references_inactive_dummy = switch (prior_stmt.node) {
                    .assignment => |assign| exprReferencesNames(assign.target, watched.items) or exprReferencesNames(assign.value, watched.items),
                    .pointer_assignment => |assign| exprReferencesNames(assign.target, watched.items) or exprReferencesNames(assign.value, watched.items),
                    else => false,
                };
                if (!references_inactive_dummy) continue;
                diag_bag.set(
                    if (prior_stmt.source_line == 0) 1 else prior_stmt.source_line,
                    if (prior_stmt.source_column == 0) 1 else prior_stmt.source_column,
                    catalog.semantic.invalid_argument_count.code,
                    "dummy argument is referenced before the ENTRY statement in which it is a parameter",
                    prior_stmt.source_text,
                );
            }
        }
    }
}

fn declaratorDependsOnNames(item: ast.Declarator, names: []const []const u8) bool {
    if (item.char_len) |char_len| {
        if (exprReferencesNames(char_len, names)) return true;
    }
    for (item.dims) |dim| {
        if (exprReferencesNames(dim, names)) return true;
    }
    return false;
}

fn exprReferencesNames(expr: *ast.Expr, names: []const []const u8) bool {
    return switch (expr.*) {
        .identifier => |name| nameInList(names, name),
        .literal => false,
        .array_constructor => |ctor| blk: {
            if (ctor.type_spec) |type_spec| {
                if (type_spec.kind_selector) |selector| {
                    if (exprReferencesNames(selector, names)) break :blk true;
                }
            }
            for (ctor.items) |item| if (exprReferencesNames(item, names)) break :blk true;
            break :blk false;
        },
        .call_or_subscript => |call| blk: {
            if (nameInList(names, call.name)) break :blk true;
            for (call.args) |arg| if (exprReferencesNames(arg, names)) break :blk true;
            break :blk false;
        },
        .substring => |substring| blk: {
            if (nameInList(names, substring.name)) break :blk true;
            for (substring.args) |arg| if (exprReferencesNames(arg, names)) break :blk true;
            if (substring.start) |start| if (exprReferencesNames(start, names)) break :blk true;
            if (substring.end) |end| if (exprReferencesNames(end, names)) break :blk true;
            break :blk false;
        },
        .component => |component| blk: {
            if (exprReferencesNames(component.base, names)) break :blk true;
            for (component.args) |arg| if (exprReferencesNames(arg, names)) break :blk true;
            break :blk false;
        },
        .dim_range => |range| (range.lower != null and exprReferencesNames(range.lower.?, names)) or
            exprReferencesNames(range.upper, names) or
            (range.stride != null and exprReferencesNames(range.stride.?, names)),
        .unary => |unary| exprReferencesNames(unary.expr, names),
        .binary => |binary| exprReferencesNames(binary.left, names) or exprReferencesNames(binary.right, names),
        .complex_literal => |literal| exprReferencesNames(literal.real, names) or exprReferencesNames(literal.imag, names),
        .implied_do => |implied| blk: {
            for (implied.items) |item| if (exprReferencesNames(item, names)) break :blk true;
            if (exprReferencesNames(implied.start, names) or exprReferencesNames(implied.end, names)) break :blk true;
            if (implied.step) |step| if (exprReferencesNames(step, names)) break :blk true;
            break :blk false;
        },
    };
}

fn appendUniqueName(names: *std.array_list.Managed([]const u8), name: []const u8) !void {
    if (!nameInList(names.items, name)) try names.append(name);
}

fn nameInList(names: []const []const u8, name: []const u8) bool {
    for (names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) return true;
    }
    return false;
}

const EntryResultInfo = struct {
    allocatable: bool = false,
    dims: []*ast.Expr = &.{},
};

fn validateEntryResultFamilies(program: Program, diag_bag: *parse_diag.Bag) void {
    for (program.units) |unit| {
        if (unit.kind != .function) continue;
        const primary = entryResultInfo(unit, unit.result_name orelse unit.name);
        for (unit.stmts) |stmt_item| {
            if (stmt_item.node != .entry) continue;
            const entry = stmt_item.node.entry;
            const candidate = entryResultInfo(unit, entry.result_name orelse entry.name);
            const message = if (primary.allocatable != candidate.allocatable)
                "mismatched characteristics between function and ENTRY results"
            else if (!entryResultShapesCompatible(primary.dims, candidate.dims))
                "mismatched array specifications between function and ENTRY results"
            else
                continue;
            diag_bag.set(
                if (unit.source.line == 0) 1 else unit.source.line,
                if (unit.source.column == 0) 1 else unit.source.column,
                catalog.semantic.duplicate_declaration.code,
                message,
                unit.source.text,
            );
            break;
        }
    }
}

fn entryResultInfo(unit: ProgramUnit, result_name: []const u8) EntryResultInfo {
    var info: EntryResultInfo = .{};
    for (unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| for (type_decl.items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                info.allocatable = info.allocatable or type_decl.allocatable;
                if (item.dims.len != 0) info.dims = item.dims;
            },
            .dimension => |dimension_decl| for (dimension_decl.items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                info.allocatable = info.allocatable or dimension_decl.allocatable;
                if (item.dims.len != 0) info.dims = item.dims;
            },
            else => {},
        }
    }
    return info;
}

fn entryResultShapesCompatible(a: []*ast.Expr, b: []*ast.Expr) bool {
    if (a.len != b.len) return false;
    for (a, b) |a_dim, b_dim| {
        if (a_dim == b_dim) continue;
        if (a_dim.* != .literal or b_dim.* != .literal) continue;
        if (!std.ascii.eqlIgnoreCase(a_dim.literal.text, b_dim.literal.text)) return false;
    }
    return true;
}

fn prependOwnerEntryInterface(
    arena: std.mem.Allocator,
    unit: ProgramUnit,
    owner_entry_interfaces: *const std.StringHashMap(ast.InterfaceBlock),
) !ProgramUnit {
    const owner_name = unit.owner_name orelse return unit;
    const iface = owner_entry_interfaces.get(owner_name) orelse return unit;
    var out = unit;
    out.decls = try prependDecl(arena, unit.decls, .{ .interface_block = iface });
    out.decl_sources = try prependDeclSource(arena, unit.decl_sources, .{});
    out.prelude_decl_count += 1;
    return out;
}

fn makeVisibleSiblingEntryInterface(
    arena: std.mem.Allocator,
    unit: ProgramUnit,
    current_name: []const u8,
) !?ast.InterfaceBlock {
    var headers = std.array_list.Managed(ast.InterfaceProcedure).init(arena);

    if (!std.ascii.eqlIgnoreCase(unit.name, current_name)) {
        try headers.append(.{
            .kind = unit.kind,
            .name = unit.name,
            .pure = unit.pure,
            .elemental = unit.elemental,
            .recursive = unit.recursive,
            .bind_c = unit.bind_c,
            .bind_name = unit.bind_name,
            .result_name = unit.result_name,
            .args = unit.args,
            .alt_return_dummy_count = unit.alt_return_dummy_count,
        });
    }
    for (unit.stmts) |stmt_item| {
        if (stmt_item.node != .entry) continue;
        const entry = stmt_item.node.entry;
        if (std.ascii.eqlIgnoreCase(entry.name, current_name)) continue;
        try headers.append(.{
            .kind = unit.kind,
            .name = entry.name,
            .pure = unit.pure,
            .elemental = unit.elemental,
            .recursive = unit.recursive,
            .bind_c = unit.bind_c,
            .bind_name = unit.bind_name,
            .result_name = entry.result_name,
            .args = entry.args,
            .alt_return_dummy_count = entry.alt_return_dummy_count,
        });
    }
    if (headers.items.len == 0) return null;
    return .{
        .procedure_headers = try headers.toOwnedSlice(),
    };
}

fn prependDecl(arena: std.mem.Allocator, decls: []const ast.Decl, first: ast.Decl) ![]ast.Decl {
    const out = try arena.alloc(ast.Decl, decls.len + 1);
    out[0] = first;
    @memcpy(out[1..], decls);
    return out;
}

fn prependDeclSource(arena: std.mem.Allocator, decl_sources: []const ast.DeclSource, first: ast.DeclSource) ![]ast.DeclSource {
    const out = try arena.alloc(ast.DeclSource, decl_sources.len + 1);
    out[0] = first;
    @memcpy(out[1..], decl_sources);
    return out;
}

fn nonEntryStatementsFrom(
    arena: std.mem.Allocator,
    stmts: []const ast.Stmt,
    start_idx: usize,
) ![]ast.Stmt {
    var out = std.array_list.Managed(ast.Stmt).init(arena);
    var skipping_entry_private_prefix = false;
    var idx = start_idx;
    while (idx < stmts.len) : (idx += 1) {
        const stmt = stmts[idx];
        if (stmt.node == .entry) {
            skipping_entry_private_prefix = true;
            continue;
        }
        if (skipping_entry_private_prefix) {
            if (stmt.label == null) continue;
            skipping_entry_private_prefix = false;
        }
        try out.append(stmt);
    }
    return out.toOwnedSlice();
}
