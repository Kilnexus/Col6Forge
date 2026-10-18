const std = @import("std");
const ast = @import("nodes.zig");

pub const ExportedNameIterator = struct {
    decl_node: ast.Decl,
    index: usize = 0,

    pub fn next(self: *ExportedNameIterator) ?[]const u8 {
        const name = exportedNameAt(self.decl_node, self.index) orelse return null;
        self.index += 1;
        return name;
    }
};

pub fn exportedNames(decl_node: ast.Decl) ExportedNameIterator {
    return .{ .decl_node = decl_node };
}

pub fn exportsName(decl_node: ast.Decl, name: []const u8) bool {
    var names = exportedNames(decl_node);
    while (names.next()) |exported_name| {
        if (exportedNamesEqual(exported_name, name)) return true;
    }
    return false;
}

pub fn exportedName(decl_node: ast.Decl) ?[]const u8 {
    return switch (decl_node) {
        .derived_type_def => |derived| derived.name,
        .interface_block => |interface_block| interface_block.name,
        .type_decl => |type_decl| if (type_decl.items.len == 1) type_decl.items[0].name else null,
        .procedure => |procedure_decl| if (procedure_decl.items.len == 1) procedure_decl.items[0].name else null,
        .parameter => |parameter_decl| if (parameter_decl.assigns.len == 1) parameter_decl.assigns[0].name else null,
        else => null,
    };
}

fn exportedNameAt(decl_node: ast.Decl, index: usize) ?[]const u8 {
    return switch (decl_node) {
        .derived_type_def => |derived| if (index == 0) derived.name else null,
        .interface_block => |interface_block| interfaceExportedNameAt(interface_block, index),
        .type_decl => |type_decl| if (index < type_decl.items.len) type_decl.items[index].name else null,
        .procedure => |procedure_decl| if (index < procedure_decl.items.len) procedure_decl.items[index].name else null,
        .parameter => |parameter_decl| if (index < parameter_decl.assigns.len) parameter_decl.assigns[index].name else null,
        else => null,
    };
}

fn interfaceExportedNameAt(interface_block: ast.InterfaceBlock, index: usize) ?[]const u8 {
    var remaining = index;
    if (interface_block.name) |name| {
        if (remaining == 0) return name;
        remaining -= 1;
    }
    if (remaining < interface_block.procedure_headers.len) return interface_block.procedure_headers[remaining].name;
    remaining -= interface_block.procedure_headers.len;
    if (remaining < interface_block.specific_procedures.len) return interface_block.specific_procedures[remaining];
    remaining -= interface_block.specific_procedures.len;
    if (remaining < interface_block.module_procedures.len) return interface_block.module_procedures[remaining];
    remaining -= interface_block.module_procedures.len;
    if (remaining < interface_block.procedures.len) return interface_block.procedures[remaining];
    return null;
}

fn exportedNamesEqual(a: []const u8, b: []const u8) bool {
    if (std.ascii.eqlIgnoreCase(a, b)) return true;
    const a_operator = operatorSpelling(a) orelse return false;
    const b_operator = operatorSpelling(b) orelse return false;
    const equivalent_spellings = [_][2][]const u8{
        .{ "==", ".eq." },
        .{ "/=", ".ne." },
        .{ "<", ".lt." },
        .{ "<=", ".le." },
        .{ ">", ".gt." },
        .{ ">=", ".ge." },
    };
    for (equivalent_spellings) |spellings| {
        if ((std.ascii.eqlIgnoreCase(a_operator, spellings[0]) and std.ascii.eqlIgnoreCase(b_operator, spellings[1])) or
            (std.ascii.eqlIgnoreCase(a_operator, spellings[1]) and std.ascii.eqlIgnoreCase(b_operator, spellings[0]))) return true;
    }
    return false;
}

fn operatorSpelling(name: []const u8) ?[]const u8 {
    const prefix = "operator(";
    if (!std.ascii.startsWithIgnoreCase(name, prefix) or name.len <= prefix.len or name[name.len - 1] != ')') return null;
    return name[prefix.len .. name.len - 1];
}
