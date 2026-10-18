const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const decl_diag = @import("resolve_decls_diag_helpers.zig");
const binding_validation = @import("resolve_specs/bindings/validation.zig");
const procedure_interfaces = @import("check_statements/procedure_interfaces.zig");

pub fn validateProcedureDecl(self: *context.Context, decl: ast.ProcedureDecl) !void {
    if (decl.items.len == 0) return fail(self, "Syntax error in PROCEDURE statement");
    const interface_name = switch (decl.interface) {
        .name => |name| name,
        else => return,
    };

    for (decl.items) |item| {
        const owner_sig = if (self.current_decl_source) |source|
            if (source.owner_name) |owner_name|
                symbols_mod.lookupKnownProcedureSigInOwner(self, owner_name, interface_name)
            else
                null
        else
            null;
        if (declaresExternalBeforeCurrent(self, item.name)) {
            return fail(self, "Duplicate EXTERNAL attribute specified");
        }
        if (std.ascii.eqlIgnoreCase(interface_name, item.name)) {
            return fail(self, "may not be used as its own interface");
        }
        if (binding_validation.bindingInterfaceIsGeneric(self, interface_name) and
            !genericHasSpecificNamed(self, interface_name))
        {
            return fail(self, "may not be generic");
        }
        if (owner_sig != null or
            symbols_mod.lookupKnownProcedureSig(self, interface_name) != null or
            procedure_interfaces.visibleSpecificInterfaceSig(self, interface_name) != null or
            symbols_mod.isIntrinsicName(interface_name) or
            explicitProcedureDeclaredBeforeCurrent(self, interface_name)) continue;
        if (binding_validation.bindingInterfaceIsStatementFunction(self, interface_name)) {
            return fail(self, "may not be a statement function");
        }
        if (procedureDeclaredAfterCurrent(self, interface_name)) {
            return fail(self, "declared in a later PROCEDURE statement");
        }
        return fail(self, "interface must be explicit");
    }
}

fn genericHasSpecificNamed(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .interface_block) continue;
        const interface_name = decl.interface_block.name orelse continue;
        if (!std.ascii.eqlIgnoreCase(interface_name, name)) continue;
        for (decl.interface_block.procedure_headers) |header| {
            if (std.ascii.eqlIgnoreCase(header.name, name)) return true;
        }
        if (namesContain(decl.interface_block.module_procedures, name) or
            namesContain(decl.interface_block.specific_procedures, name) or
            namesContain(decl.interface_block.procedures, name)) return true;
    }
    return false;
}

fn declaresExternalBeforeCurrent(self: *context.Context, name: []const u8) bool {
    const current_idx = self.current_decl_index orelse return false;
    for (self.unit.decls[0..current_idx]) |decl| {
        switch (decl) {
            .external => |external_decl| if (namesContain(external_decl.names, name)) return true,
            .type_decl => |type_decl| if (type_decl.external and declaratorsContain(type_decl.items, name)) return true,
            else => {},
        }
    }
    return false;
}

fn explicitProcedureDeclaredBeforeCurrent(self: *context.Context, name: []const u8) bool {
    const current_idx = self.current_decl_index orelse return false;
    for (self.unit.decls[0..current_idx]) |decl| {
        if (decl != .procedure or decl.procedure.interface == .none) continue;
        if (declaratorsContain(decl.procedure.items, name)) return true;
    }
    return false;
}

fn procedureDeclaredAfterCurrent(self: *context.Context, name: []const u8) bool {
    const current_idx = self.current_decl_index orelse return false;
    for (self.unit.decls[current_idx + 1 ..]) |decl| {
        if (decl != .procedure) continue;
        if (declaratorsContain(decl.procedure.items, name)) return true;
    }
    return false;
}

fn namesContain(names: []const []const u8, name: []const u8) bool {
    for (names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) return true;
    }
    return false;
}

fn declaratorsContain(items: []const ast.Declarator, name: []const u8) bool {
    for (items) |item| {
        if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
    }
    return false;
}

fn fail(self: *context.Context, message: []const u8) anyerror {
    decl_diag.emitCurrentDeclSimpleDiagnostic(self, catalog.semantic.duplicate_declaration.code, message);
    return error.DuplicateDeclaration;
}
