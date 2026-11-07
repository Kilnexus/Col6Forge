//! Ordering of declarations imported through USE preludes.
//!
//! Imported PARAMETER declarations must be visible before a copied derived
//! type that references them as kind selectors, regardless of USE order (for
//! example `use ModelParams` before `use precision` copies a derived type whose
//! component is `real(dl)`). Only the imported block is reordered, so
//! unit-local declaration order and ambiguity diagnostics stay unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const case_insensitive = @import("../../../common/case_insensitive.zig");

const Decl = ast.Decl;
const DeclSource = ast.DeclSource;
const CaseInsensitiveStringHashMap = case_insensitive.HashMap;

pub const OrderedDecls = struct {
    decls: []const Decl,
    decl_sources: []const DeclSource,
};

pub fn hoistParameterDecls(
    arena: std.mem.Allocator,
    decls: []const Decl,
    sources: []const DeclSource,
) !OrderedDecls {
    var parameter_names = CaseInsensitiveStringHashMap(void).initContext(arena, .{});
    defer parameter_names.deinit();
    for (decls) |decl| switch (decl) {
        .parameter => |parameter_decl| for (parameter_decl.assigns) |assign| {
            try parameter_names.put(assign.name, {});
        },
        else => {},
    };

    var needs_reorder = false;
    var seen_non_parameter = false;
    var has_derived_type = false;
    for (decls) |decl| {
        if (decl == .derived_type_def) has_derived_type = true;
        if (declBelongsToParameterGroup(decl, &parameter_names)) {
            if (seen_non_parameter) {
                needs_reorder = true;
                break;
            }
        } else {
            seen_non_parameter = true;
        }
    }
    // Reordering only matters when a copied derived type references a kind
    // parameter; keep the original order for plain constant imports so
    // constant folding of unrelated declarations is unaffected.
    if (!needs_reorder or !has_derived_type) return .{ .decls = decls, .decl_sources = sources };

    const out_decls = try arena.alloc(Decl, decls.len);
    const out_sources = try arena.alloc(DeclSource, decls.len);
    var write_index: usize = 0;
    // 1. type declarations that establish parameter entities (attribute form or
    //    the type of a later PARAMETER statement)
    for (decls, 0..) |decl, idx| {
        if (decl != .type_decl) continue;
        if (!declBelongsToParameterGroup(decl, &parameter_names)) continue;
        out_decls[write_index] = decl;
        out_sources[write_index] = if (idx < sources.len) sources[idx] else DeclSource{};
        write_index += 1;
    }
    // 2. PARAMETER statements themselves
    for (decls, 0..) |decl, idx| {
        if (decl != .parameter) continue;
        out_decls[write_index] = decl;
        out_sources[write_index] = if (idx < sources.len) sources[idx] else DeclSource{};
        write_index += 1;
    }
    // 3. everything else in its original order
    for (decls, 0..) |decl, idx| {
        if (decl == .parameter or (decl == .type_decl and declBelongsToParameterGroup(decl, &parameter_names))) continue;
        out_decls[write_index] = decl;
        out_sources[write_index] = if (idx < sources.len) sources[idx] else DeclSource{};
        write_index += 1;
    }
    return .{ .decls = out_decls, .decl_sources = out_sources };
}

fn declBelongsToParameterGroup(decl: Decl, parameter_names: *const CaseInsensitiveStringHashMap(void)) bool {
    return switch (decl) {
        .parameter => true,
        .type_decl => |type_decl| blk: {
            if (type_decl.parameter) break :blk true;
            for (type_decl.items) |item| {
                if (parameter_names.contains(item.name)) break :blk true;
            }
            break :blk false;
        },
        else => false,
    };
}
