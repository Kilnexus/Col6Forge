const std = @import("std");
const ast = @import("../../ast/nodes.zig");

pub const NameDeclaration = enum {
    cray_pointee,
    external,
};

/// True when a declaration of the requested kind in `unit` introduces `name`.
pub fn unitDeclaresName(unit: ast.ProgramUnit, name: []const u8, kind: NameDeclaration) bool {
    for (unit.decls) |decl| {
        const names: []const []const u8 = switch (kind) {
            .cray_pointee => switch (decl) {
                .type_decl => |type_decl| type_decl.cray_pointee_names,
                else => continue,
            },
            .external => switch (decl) {
                .external => |external| external.names,
                else => continue,
            },
        };
        for (names) |candidate| {
            if (std.ascii.eqlIgnoreCase(candidate, name)) return true;
        }
    }
    return false;
}

pub const PointerDeclaration = enum {
    procedure,
    type_decl,
};

/// True when `name` is declared with the POINTER attribute by a declaration of
/// the requested kind (a `procedure(iface), pointer` or a typed pointer decl).
pub fn declaratorIsPointer(unit: ast.ProgramUnit, name: []const u8, kind: PointerDeclaration) bool {
    for (unit.decls) |decl| {
        const items = switch (kind) {
            .procedure => switch (decl) {
                .procedure => |procedure_decl| if (procedure_decl.pointer) procedure_decl.items else continue,
                else => continue,
            },
            .type_decl => switch (decl) {
                .type_decl => |type_decl| if (type_decl.pointer) type_decl.items else continue,
                else => continue,
            },
        };
        for (items) |item| {
            if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
        }
    }
    return false;
}
