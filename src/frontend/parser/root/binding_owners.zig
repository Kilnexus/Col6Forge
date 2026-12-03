const std = @import("std");
const ast = @import("../../../ast/nodes.zig");

const Decl = ast.Decl;

pub fn annotateDeclOwners(
    allocator: std.mem.Allocator,
    decls: []const Decl,
    owner_name: []const u8,
    owner_kind: ast.LexicalOwnerKind,
) std.mem.Allocator.Error![]const Decl {
    if (decls.len == 0) return decls;

    var needs_copy = false;
    for (decls) |decl_node| {
        needs_copy = declNeedsOwner(decl_node);
        if (needs_copy) break;
    }
    if (!needs_copy) return decls;

    const annotated = try allocator.alloc(Decl, decls.len);
    for (decls, 0..) |decl_node, idx| {
        annotated[idx] = switch (decl_node) {
            .derived_type_def => |derived| .{ .derived_type_def = try annotateDerivedBindingOwners(allocator, derived, owner_name, owner_kind) },
            .interface_block => |interface_block| .{ .interface_block = try annotateInterfaceOwners(allocator, interface_block, owner_name, owner_kind) },
            else => decl_node,
        };
    }
    return annotated;
}

fn declNeedsOwner(decl_node: Decl) bool {
    return switch (decl_node) {
        .derived_type_def => |derived| for (derived.bindings) |binding| {
            if (binding.owner_name == null or binding.owner_kind == null) break true;
        } else false,
        .interface_block => |interface_block| interfaceNeedsOwner(interface_block),
        else => false,
    };
}

fn interfaceNeedsOwner(interface_block: ast.InterfaceBlock) bool {
    if (sourcesNeedOwner(interface_block.module_procedure_sources) or
        sourcesNeedOwner(interface_block.specific_procedure_sources) or
        sourcesNeedOwner(interface_block.procedure_sources)) return true;
    for (interface_block.procedure_headers) |header| {
        if (header.source.owner_name == null or header.end_source.owner_name == null or
            sourcesNeedOwner(header.decl_sources)) return true;
        for (header.decls) |decl_node| {
            if (declNeedsOwner(decl_node)) return true;
        }
    }
    return false;
}

fn annotateInterfaceOwners(
    allocator: std.mem.Allocator,
    interface_block: ast.InterfaceBlock,
    owner_name: []const u8,
    owner_kind: ast.LexicalOwnerKind,
) std.mem.Allocator.Error!ast.InterfaceBlock {
    var annotated = interface_block;
    annotated.module_procedure_sources = try annotateSourceOwners(allocator, interface_block.module_procedure_sources, owner_name);
    annotated.specific_procedure_sources = try annotateSourceOwners(allocator, interface_block.specific_procedure_sources, owner_name);
    annotated.procedure_sources = try annotateSourceOwners(allocator, interface_block.procedure_sources, owner_name);

    const headers = try allocator.alloc(ast.InterfaceProcedure, interface_block.procedure_headers.len);
    for (interface_block.procedure_headers, 0..) |header, idx| {
        headers[idx] = header;
        if (headers[idx].source.owner_name == null) headers[idx].source.owner_name = owner_name;
        if (headers[idx].end_source.owner_name == null) headers[idx].end_source.owner_name = owner_name;
        headers[idx].decl_sources = try annotateSourceOwners(allocator, header.decl_sources, owner_name);
        headers[idx].decls = try annotateDeclOwners(allocator, header.decls, owner_name, owner_kind);
    }
    annotated.procedure_headers = headers;
    return annotated;
}

fn sourcesNeedOwner(sources: []const ast.DeclSource) bool {
    for (sources) |source| {
        if (source.owner_name == null) return true;
    }
    return false;
}

fn annotateSourceOwners(
    allocator: std.mem.Allocator,
    sources: []const ast.DeclSource,
    owner_name: []const u8,
) ![]const ast.DeclSource {
    if (!sourcesNeedOwner(sources)) return sources;
    const annotated = try allocator.alloc(ast.DeclSource, sources.len);
    for (sources, 0..) |source, idx| {
        annotated[idx] = source;
        if (annotated[idx].owner_name == null) annotated[idx].owner_name = owner_name;
    }
    return annotated;
}

fn annotateDerivedBindingOwners(
    allocator: std.mem.Allocator,
    derived: ast.DerivedTypeDef,
    owner_name: []const u8,
    owner_kind: ast.LexicalOwnerKind,
) !ast.DerivedTypeDef {
    var needs_copy = false;
    for (derived.bindings) |binding| {
        if (binding.owner_name == null or binding.owner_kind == null) {
            needs_copy = true;
            break;
        }
    }
    if (!needs_copy) return derived;

    const bindings = try allocator.alloc(ast.TypeBoundProcedureBinding, derived.bindings.len);
    for (derived.bindings, 0..) |binding, idx| {
        bindings[idx] = binding;
        if (bindings[idx].owner_name == null) bindings[idx].owner_name = owner_name;
        if (bindings[idx].owner_kind == null) bindings[idx].owner_kind = owner_kind;
    }

    return .{
        .name = derived.name,
        .parameters = derived.parameters,
        .parameter_list_present = derived.parameter_list_present,
        .parent_name = derived.parent_name,
        .private = derived.private,
        .public = derived.public,
        .abstract = derived.abstract,
        .sequence = derived.sequence,
        .bind_c = derived.bind_c,
        .components = derived.components,
        .component_sources = derived.component_sources,
        .procedure_components = derived.procedure_components,
        .procedure_component_sources = derived.procedure_component_sources,
        .bindings = bindings,
        .final_subroutines = derived.final_subroutines,
    };
}
