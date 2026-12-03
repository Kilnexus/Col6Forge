const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const case_insensitive = @import("../../../common/case_insensitive.zig");
const catalog = @import("../../../common/error_catalog.zig");
const assumed_size = @import("../assumed_size.zig");
const context = @import("../context.zig");
const decl_scan = @import("../decl_scan.zig");
const decl_diag = @import("../resolve_decls_diag_helpers.zig");
const symbols_mod = @import("../resolve_symbols.zig");

pub fn apply(self: *context.Context, decl: ast.NameListDecl) !void {
    if (decl.namelist_groups.len == 0 or isMirroredHostDecl(self)) return;
    if (self.unit.kind == .block_data) return emit(self, "NAMELIST is not allowed in BLOCK DATA");

    for (decl.namelist_groups) |group| {
        if (groupNameHasSaveAttribute(self.unit, group.name)) {
            return emit(self, "NAMELIST group cannot have the SAVE attribute");
        }
        if (groupConflictsWithFunctionResult(self.unit, group.name)) {
            return emit(self, "NAMELIST attribute conflicts with RESULT attribute");
        }

        const public_group = self.unit.kind == .module and
            self.unit.module_access.isPublic(group.name, false, false);
        for (group.objects) |name| {
            const existing_idx = symbols_mod.findSymbolIndex(self, name);
            if (existing_idx) |idx| {
                const existing = self.symbols.items[idx];
                if (existing.kind == .function or existing.kind == .subroutine) {
                    return emit(self, "PROCEDURE attribute conflicts with NAMELIST attribute");
                }
            } else if (symbols_mod.lookupKnownProcedureSig(self, name) != null) {
                return emit(self, "PROCEDURE attribute conflicts with NAMELIST attribute");
            }
            if (existing_idx == null and
                (symbols_mod.lookupDerivedType(self, name) != null or
                    symbols_mod.lookupKnownHostDerivedType(self, name) != null))
            {
                return emit(self, "Symbol conflicts with namelist object; a derived type of the same name is visible");
            }

            if (public_group and !objectIsPublic(self, name)) {
                return emit(self, "was declared PRIVATE and cannot be member of PUBLIC namelist");
            }

            const decl_idx = self.current_decl_index orelse self.unit.decls.len;
            if (decl_scan.implicitNoneActiveBefore(self, decl_idx) and
                (existing_idx == null or !self.symbols.items[existing_idx.?].type_explicit))
            {
                return emit(self, "must be declared before the namelist");
            }

            const symbol_idx = existing_idx orelse try symbols_mod.ensureDeclaredSymbol(self, name);
            const symbol = self.symbols.items[symbol_idx];
            if (symbol.kind == .parameter) {
                return emit(self, "PARAMETER attribute conflicts with NAMELIST attribute");
            }
            if (assumed_size.hasAssumedSizeDims(symbol.dims)) {
                return emit(self, "NAMELIST object is not allowed for an assumed-size array");
            }
            if (symbol.loweredKind() == .derived and try hasUseAssociatedPrivateComponents(self, symbol.type_spec.derived_type_name)) {
                return emit(self, "has use-associated PRIVATE components");
            }
        }
    }
}

fn isMirroredHostDecl(self: *const context.Context) bool {
    const decl_idx = self.current_decl_index orelse return false;
    return decl_idx < self.unit.prelude_decl_count;
}

fn groupNameHasSaveAttribute(unit: ast.ProgramUnit, group_name: []const u8) bool {
    for (unit.decls) |decl| {
        if (decl != .save or decl.save.save_all) continue;
        for (decl.save.items) |item| switch (item) {
            .name => |name| if (std.ascii.eqlIgnoreCase(name, group_name)) return true,
            .common => {},
        };
    }
    return false;
}

fn groupConflictsWithFunctionResult(unit: ast.ProgramUnit, group_name: []const u8) bool {
    if (unit.kind != .function) return false;
    return std.ascii.eqlIgnoreCase(group_name, unit.result_name orelse unit.name);
}

fn objectIsPublic(self: *const context.Context, name: []const u8) bool {
    var declared_private = false;
    var declared_public = false;
    const limit = self.current_decl_index orelse self.unit.decls.len;
    for (self.unit.decls[0..@min(limit, self.unit.decls.len)]) |decl| {
        if (decl != .type_decl) continue;
        for (decl.type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
            declared_private = decl.type_decl.private;
            declared_public = decl.type_decl.public;
        }
    }
    return self.unit.module_access.isPublic(name, declared_private, declared_public);
}

fn hasUseAssociatedPrivateComponents(self: *context.Context, type_name: ?[]const u8) !bool {
    const root_name = type_name orelse return false;
    var seen = case_insensitive.HashMap(void).init(self.arena);
    return derivedTypeHasUseAssociatedPrivateComponents(self, root_name, &seen);
}

fn derivedTypeHasUseAssociatedPrivateComponents(
    self: *context.Context,
    type_name: []const u8,
    seen: *case_insensitive.HashMap(void),
) !bool {
    if (seen.contains(type_name)) return false;
    try seen.put(type_name, {});

    const info = symbols_mod.lookupDerivedType(self, type_name) orelse return false;
    if (!symbols_mod.derivedTypeAccessibleFromCurrentUnit(self, type_name)) return true;
    for (info.components) |component| {
        if (!symbols_mod.componentAccessibleFromCurrentUnit(self, type_name, component)) return true;
        if (component.type_spec.lowered_kind != .derived) continue;
        const component_type = component.type_spec.derived_type_name orelse continue;
        if (try derivedTypeHasUseAssociatedPrivateComponents(self, component_type, seen)) return true;
    }
    if (info.parent_name) |parent_name| {
        if (try derivedTypeHasUseAssociatedPrivateComponents(self, parent_name, seen)) return true;
    }
    return false;
}

fn emit(self: *context.Context, message: []const u8) anyerror {
    decl_diag.emitCurrentDeclSimpleDiagnostic(self, catalog.semantic.duplicate_declaration.code, message);
    return error.DuplicateDeclaration;
}
