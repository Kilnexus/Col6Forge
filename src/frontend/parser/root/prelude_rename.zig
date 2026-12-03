const std = @import("std");
const ast = @import("../../../ast/nodes.zig");

const Decl = ast.Decl;

pub fn renamePreludeDecl(
    arena: std.mem.Allocator,
    decl_node: Decl,
    local_name: ?[]const u8,
    only_items: []const ast.UseOnlyItem,
) !Decl {
    return switch (decl_node) {
        .derived_type_def => |derived| .{ .derived_type_def = try renameDerivedTypeDef(arena, derived, local_name, only_items) },
        .interface_block => |interface_block| .{ .interface_block = try renameInterfaceBlock(arena, interface_block, local_name, only_items) },
        .type_decl => |type_decl| .{ .type_decl = try renameTypeDecl(arena, type_decl, local_name, only_items) },
        .procedure => |procedure_decl| .{ .procedure = try renameProcedureDecl(arena, procedure_decl, local_name, only_items) },
        .parameter => |parameter_decl| .{ .parameter = try renameParameterDecl(arena, parameter_decl, local_name, only_items) },
        .dimension => |dimension_decl| .{ .dimension = try renameDimensionDecl(arena, dimension_decl, only_items) },
        else => decl_node,
    };
}

fn renameParameterDecl(
    arena: std.mem.Allocator,
    parameter_decl: ast.ParameterDecl,
    local_name: ?[]const u8,
    only_items: []const ast.UseOnlyItem,
) !ast.ParameterDecl {
    var renamed = parameter_decl;
    const assigns = try arena.alloc(ast.ParamAssign, parameter_decl.assigns.len);
    for (parameter_decl.assigns, 0..) |assign, idx| {
        assigns[idx] = assign;
        assigns[idx].name = if (idx == 0 and local_name != null and parameter_decl.assigns.len == 1)
            local_name.?
        else
            renamePreludeTypeName(assign.name, only_items);
        assigns[idx].value = try renameExpr(arena, assign.value, only_items);
    }
    renamed.assigns = assigns;
    return renamed;
}

fn renameDerivedTypeDef(
    arena: std.mem.Allocator,
    derived: ast.DerivedTypeDef,
    local_name: ?[]const u8,
    only_items: []const ast.UseOnlyItem,
) !ast.DerivedTypeDef {
    const components = try arena.alloc(ast.TypeDecl, derived.components.len);
    for (derived.components, 0..) |component, idx| {
        components[idx] = try renameTypeDecl(arena, component, null, only_items);
    }
    const procedure_components = try arena.alloc(ast.ProcedureDecl, derived.procedure_components.len);
    for (derived.procedure_components, 0..) |procedure_component, idx| {
        procedure_components[idx] = try renameProcedureDecl(arena, procedure_component, null, only_items);
    }
    return .{
        .name = local_name orelse derived.name,
        .parameters = derived.parameters,
        .parameter_list_present = derived.parameter_list_present,
        .parent_name = if (derived.parent_name) |parent| renamePreludeTypeName(parent, only_items) else null,
        .private = derived.private,
        .public = derived.public,
        .abstract = derived.abstract,
        .sequence = derived.sequence,
        .bind_c = derived.bind_c,
        .components = components,
        .component_sources = derived.component_sources,
        .procedure_components = procedure_components,
        .procedure_component_sources = derived.procedure_component_sources,
        .bindings = try arena.dupe(ast.TypeBoundProcedureBinding, derived.bindings),
        .final_subroutines = derived.final_subroutines,
    };
}

fn renameInterfaceBlock(
    arena: std.mem.Allocator,
    interface_block: ast.InterfaceBlock,
    local_name: ?[]const u8,
    only_items: []const ast.UseOnlyItem,
) !ast.InterfaceBlock {
    var renamed = interface_block;
    renamed.name = if (interface_block.name == null) null else local_name orelse interface_block.name;
    renamed.module_procedures = try renameNameList(arena, interface_block.module_procedures, only_items);
    renamed.specific_procedures = try renameNameList(arena, interface_block.specific_procedures, only_items);
    renamed.procedures = try renameNameList(arena, interface_block.procedures, only_items);
    const procedure_headers = try arena.alloc(ast.InterfaceProcedure, interface_block.procedure_headers.len);
    for (interface_block.procedure_headers, 0..) |proc_header, idx| {
        procedure_headers[idx] = renameInterfaceProcedure(proc_header, only_items);
    }
    renamed.procedure_headers = procedure_headers;
    return renamed;
}

fn renameInterfaceProcedure(
    proc_header: ast.InterfaceProcedure,
    only_items: []const ast.UseOnlyItem,
) ast.InterfaceProcedure {
    var renamed = proc_header;
    renamed.name = renamePreludeTypeName(proc_header.name, only_items);
    if (proc_header.type_spec) |type_spec| {
        renamed.type_spec = renameProcedureTypeSpec(type_spec, only_items);
    }
    return renamed;
}

fn renameNameList(
    arena: std.mem.Allocator,
    names: []const []const u8,
    only_items: []const ast.UseOnlyItem,
) ![]const []const u8 {
    const renamed = try arena.alloc([]const u8, names.len);
    for (names, 0..) |name, idx| {
        renamed[idx] = renamePreludeTypeName(name, only_items);
    }
    return renamed;
}

fn renameTypeDecl(
    arena: std.mem.Allocator,
    type_decl: ast.TypeDecl,
    local_name: ?[]const u8,
    only_items: []const ast.UseOnlyItem,
) !ast.TypeDecl {
    var renamed = type_decl;
    renamed.kind_selector = try renameOptionalExpr(arena, type_decl.kind_selector, only_items);
    renamed.bind_name_expr = try renameOptionalExpr(arena, type_decl.bind_name_expr, only_items);
    if (type_decl.derived_type_name) |type_name| {
        renamed.derived_type_name = renamePreludeTypeName(type_name, only_items);
    }
    if (type_decl.items.len == 0) return renamed;
    const items = try arena.alloc(ast.Declarator, type_decl.items.len);
    for (type_decl.items, 0..) |item, idx| {
        items[idx] = try renameDeclarator(arena, item, only_items);
        items[idx].name = if (idx == 0 and local_name != null and type_decl.items.len == 1)
            local_name.?
        else
            renamePreludeTypeName(item.name, only_items);
    }
    renamed.items = items;
    return renamed;
}

fn renameProcedureDecl(
    arena: std.mem.Allocator,
    procedure_decl: ast.ProcedureDecl,
    local_name: ?[]const u8,
    only_items: []const ast.UseOnlyItem,
) !ast.ProcedureDecl {
    var renamed = procedure_decl;
    renamed.interface = switch (procedure_decl.interface) {
        .type_spec => |type_spec| .{ .type_spec = renameProcedureTypeSpec(type_spec, only_items) },
        else => procedure_decl.interface,
    };
    if (procedure_decl.items.len == 0) return renamed;
    const items = try arena.alloc(ast.Declarator, procedure_decl.items.len);
    for (procedure_decl.items, 0..) |item, idx| {
        items[idx] = try renameDeclarator(arena, item, only_items);
        items[idx].name = if (idx == 0 and local_name != null and procedure_decl.items.len == 1)
            local_name.?
        else
            renamePreludeTypeName(item.name, only_items);
    }
    renamed.items = items;
    return renamed;
}

fn renameProcedureTypeSpec(type_spec: ast.ProcedureTypeSpec, only_items: []const ast.UseOnlyItem) ast.ProcedureTypeSpec {
    var renamed = type_spec;
    if (type_spec.derived_type_name) |type_name| {
        renamed.derived_type_name = renamePreludeTypeName(type_name, only_items);
    }
    return renamed;
}

fn renameDimensionDecl(
    arena: std.mem.Allocator,
    dimension_decl: ast.DimensionDecl,
    only_items: []const ast.UseOnlyItem,
) !ast.DimensionDecl {
    var renamed = dimension_decl;
    const items = try arena.alloc(ast.Declarator, dimension_decl.items.len);
    for (dimension_decl.items, 0..) |item, idx| {
        items[idx] = try renameDeclarator(arena, item, only_items);
    }
    renamed.items = items;
    return renamed;
}

fn renameDeclarator(
    arena: std.mem.Allocator,
    item: ast.Declarator,
    only_items: []const ast.UseOnlyItem,
) !ast.Declarator {
    var renamed = item;
    renamed.dims = try renameExprSlice(arena, item.dims, only_items);
    renamed.char_len = try renameOptionalExpr(arena, item.char_len, only_items);
    renamed.init = try renameOptionalExpr(arena, item.init, only_items);
    return renamed;
}

fn renameOptionalExpr(
    arena: std.mem.Allocator,
    expr: ?*ast.Expr,
    only_items: []const ast.UseOnlyItem,
) std.mem.Allocator.Error!?*ast.Expr {
    return if (expr) |value| try renameExpr(arena, value, only_items) else null;
}

fn renameExprSlice(
    arena: std.mem.Allocator,
    exprs: []*ast.Expr,
    only_items: []const ast.UseOnlyItem,
) std.mem.Allocator.Error![]*ast.Expr {
    const renamed = try arena.alloc(*ast.Expr, exprs.len);
    for (exprs, 0..) |expr, idx| renamed[idx] = try renameExpr(arena, expr, only_items);
    return renamed;
}

fn renameExpr(
    arena: std.mem.Allocator,
    expr: *ast.Expr,
    only_items: []const ast.UseOnlyItem,
) std.mem.Allocator.Error!*ast.Expr {
    const renamed = try arena.create(ast.Expr);
    renamed.* = switch (expr.*) {
        .identifier => |name| .{ .identifier = renamePreludeTypeName(name, only_items) },
        .literal => |literal| .{ .literal = literal },
        .array_constructor => |constructor| .{ .array_constructor = try renameArrayConstructor(arena, constructor, only_items) },
        .call_or_subscript => |call| .{ .call_or_subscript = .{
            .name = renamePreludeTypeName(call.name, only_items),
            .args = try renameExprSlice(arena, call.args, only_items),
        } },
        .substring => |substring| .{ .substring = .{
            .name = renamePreludeTypeName(substring.name, only_items),
            .args = try renameExprSlice(arena, substring.args, only_items),
            .start = try renameOptionalExpr(arena, substring.start, only_items),
            .end = try renameOptionalExpr(arena, substring.end, only_items),
        } },
        .component => |component| .{ .component = .{
            .base = try renameExpr(arena, component.base, only_items),
            .name = component.name,
            .args = try renameExprSlice(arena, component.args, only_items),
            .has_parens = component.has_parens,
        } },
        .dim_range => |range| .{ .dim_range = .{
            .lower = try renameOptionalExpr(arena, range.lower, only_items),
            .upper = try renameExpr(arena, range.upper, only_items),
            .stride = try renameOptionalExpr(arena, range.stride, only_items),
            .assumed_shape = range.assumed_shape,
            .from_dotdot = range.from_dotdot,
        } },
        .unary => |unary| .{ .unary = .{
            .op = unary.op,
            .expr = try renameExpr(arena, unary.expr, only_items),
        } },
        .binary => |binary| .{ .binary = .{
            .op = binary.op,
            .left = try renameExpr(arena, binary.left, only_items),
            .right = try renameExpr(arena, binary.right, only_items),
        } },
        .complex_literal => |literal| .{ .complex_literal = .{
            .real = try renameExpr(arena, literal.real, only_items),
            .imag = try renameExpr(arena, literal.imag, only_items),
        } },
        .implied_do => |implied_do| .{ .implied_do = .{
            .items = try renameExprSlice(arena, implied_do.items, only_items),
            .var_name = implied_do.var_name,
            .start = try renameExpr(arena, implied_do.start, only_items),
            .end = try renameExpr(arena, implied_do.end, only_items),
            .step = try renameOptionalExpr(arena, implied_do.step, only_items),
        } },
    };
    return renamed;
}

fn renameArrayConstructor(
    arena: std.mem.Allocator,
    constructor: ast.ArrayConstructor,
    only_items: []const ast.UseOnlyItem,
) std.mem.Allocator.Error!ast.ArrayConstructor {
    var renamed = constructor;
    renamed.items = try renameExprSlice(arena, constructor.items, only_items);
    if (constructor.type_spec) |type_spec| {
        var renamed_type = type_spec;
        renamed_type.kind_selector = try renameOptionalExpr(arena, type_spec.kind_selector, only_items);
        if (type_spec.derived_type_name) |name| {
            renamed_type.derived_type_name = renamePreludeTypeName(name, only_items);
        }
        renamed.type_spec = renamed_type;
    }
    return renamed;
}

pub fn renamePreludeTypeName(name: []const u8, only_items: []const ast.UseOnlyItem) []const u8 {
    for (only_items) |item| {
        if (std.ascii.eqlIgnoreCase(item.remote_name, name)) return item.local_name;
    }
    return name;
}
