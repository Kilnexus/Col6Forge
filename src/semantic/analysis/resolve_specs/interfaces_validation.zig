//! Interface-block validation helpers.
//!
//! Split out of `interfaces.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const common_diag = @import("../../../common/diagnostic.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const diagnostics = @import("interfaces/diagnostics.zig");

const appendUniqueDeclSource = diagnostics.appendUniqueDeclSource;
const declSourceSame = diagnostics.declSourceSame;

pub fn setInterfaceProcedureDerivedTypeDiagnostic(
    self: *context.Context,
    proc_header: ast.InterfaceProcedure,
    derived_name: []const u8,
) void {
    var note_buf: [256]u8 = undefined;
    const note_text = std.fmt.bufPrint(
        &note_buf,
        "derived type '{s}' is referenced from the INTERFACE body before it becomes visible there",
        .{derived_name},
    ) catch "derived type is referenced from the INTERFACE body before it becomes visible there";
    const helps = [_]common_diag.DiagnosticMessage{
        .{ .text = "define the derived type before the host INTERFACE uses it, or import a type that is already visible" },
    };
    if (findUnitDerivedTypeDeclSource(self, derived_name)) |decl_source| {
        if (!declSourceSame(decl_source, proc_header.source)) {
            const secondary_spans = [_]common_diag.DiagnosticSpan{.{
                .file_path = "",
                .line = if (decl_source.line == 0) 1 else decl_source.line,
                .column = if (decl_source.column == 0) 1 else decl_source.column,
                .line_text = decl_source.text,
                .label = "derived type declared later here",
            }};
            const notes = [_]common_diag.DiagnosticMessage{.{ .text = note_text }};
            self.setCurrentDeclSource(proc_header.source);
            self.setDiagnosticStructured(
                if (proc_header.source.line == 0) 1 else proc_header.source.line,
                if (proc_header.source.column == 0) 1 else proc_header.source.column,
                catalog.semantic.duplicate_declaration.code,
                "is being used before it is defined",
                proc_header.source.text,
                "uses derived type before definition here",
                notes[0..],
                helps[0..],
                secondary_spans[0..],
            );
            return;
        }
    }
    const notes = [_]common_diag.DiagnosticMessage{.{ .text = note_text }};
    self.setCurrentDeclSource(proc_header.source);
    self.setDiagnosticStructured(
        if (proc_header.source.line == 0) 1 else proc_header.source.line,
        if (proc_header.source.column == 0) 1 else proc_header.source.column,
        catalog.semantic.duplicate_declaration.code,
        "is being used before it is defined",
        proc_header.source.text,
        "uses derived type before definition here",
        notes[0..],
        helps[0..],
        &.{},
    );
}

pub fn formatTypeSpecForKnownProcedure(self: *context.Context, type_spec: symbols.TypeSpec) []const u8 {
    return switch (type_spec.lowered_kind) {
        .integer => std.fmt.allocPrint(self.arena, "INTEGER({d})", .{type_spec.kind_value orelse self.target_layout.default_integer_bits}) catch "INTEGER(4)",
        .real => std.fmt.allocPrint(self.arena, "REAL({d})", .{type_spec.kind_value orelse 4}) catch "REAL(4)",
        .double_precision => std.fmt.allocPrint(self.arena, "REAL({d})", .{type_spec.kind_value orelse 8}) catch "REAL(8)",
        .complex => std.fmt.allocPrint(self.arena, "COMPLEX({d})", .{type_spec.kind_value orelse 4}) catch "COMPLEX(4)",
        .complex_double => std.fmt.allocPrint(self.arena, "COMPLEX({d})", .{type_spec.kind_value orelse 8}) catch "COMPLEX(8)",
        .logical => std.fmt.allocPrint(self.arena, "LOGICAL({d})", .{type_spec.kind_value orelse self.target_layout.default_integer_bits}) catch "LOGICAL(4)",
        .character => blk: {
            const len_text = switch (type_spec.char_len_kind) {
                .assumed, .deferred => "*",
                .constant => std.fmt.allocPrint(self.arena, "{d}", .{type_spec.char_len orelse 1}) catch "1",
                .none => "1",
            };
            const kind_value = type_spec.kind_value orelse 1;
            break :blk if (kind_value == 1)
                std.fmt.allocPrint(self.arena, "CHARACTER({s})", .{len_text}) catch "CHARACTER(*)"
            else
                std.fmt.allocPrint(self.arena, "CHARACTER({s},{d})", .{ len_text, kind_value }) catch "CHARACTER(*)";
        },
        .derived => blk: {
            if (type_spec.assumed_type) break :blk "TYPE(*)";
            if (type_spec.polymorphic) {
                if (type_spec.derived_type_name) |name| {
                    break :blk std.fmt.allocPrint(self.arena, "CLASS({s})", .{name}) catch "CLASS(*)";
                }
                break :blk "CLASS(*)";
            }
            if (type_spec.derived_type_name) |name| {
                break :blk std.fmt.allocPrint(self.arena, "TYPE({s})", .{name}) catch "TYPE(*)";
            }
            break :blk "TYPE(*)";
        },
    };
}

pub fn validateVisiblePreludeGenericSpecificReuse(self: *context.Context, interface_block: ast.InterfaceBlock) ?anyerror {
    const imported_prelude_decl = if (self.current_decl_index) |decl_idx|
        decl_idx < self.unit.prelude_decl_count
    else
        false;
    if (imported_prelude_decl) return null;
    if (interface_block.name == null) return null;

    for (interface_block.procedure_headers) |proc_header| {
        if (interfaceProcedureDeclaresCurrentDummy(self, proc_header.name)) continue;
        var conflicting = std.array_list.Managed(ast.DeclSource).init(self.arena);
        appendPreludeInterfaceProcedureSources(self, &conflicting, proc_header.name) catch return error.OutOfMemory;
        if (conflicting.items.len == 0) continue;
        setVisiblePreludeGenericSpecificReuseDiagnostic(self, proc_header.source, conflicting.items);
        return error.DuplicateDeclaration;
    }
    for (interface_block.specific_procedures, 0..) |procedure_name, idx| {
        if (interfaceProcedureDeclaresCurrentDummy(self, procedure_name)) continue;
        var conflicting = std.array_list.Managed(ast.DeclSource).init(self.arena);
        appendPreludeInterfaceProcedureSources(self, &conflicting, procedure_name) catch return error.OutOfMemory;
        if (conflicting.items.len == 0) continue;
        setVisiblePreludeGenericSpecificReuseDiagnostic(self, interface_block.specific_procedure_sources[idx], conflicting.items);
        return error.DuplicateDeclaration;
    }
    for (interface_block.module_procedures, 0..) |procedure_name, idx| {
        if (interfaceProcedureDeclaresCurrentDummy(self, procedure_name)) continue;
        var conflicting = std.array_list.Managed(ast.DeclSource).init(self.arena);
        appendPreludeInterfaceProcedureSources(self, &conflicting, procedure_name) catch return error.OutOfMemory;
        if (conflicting.items.len == 0) continue;
        setVisiblePreludeGenericSpecificReuseDiagnostic(self, interface_block.module_procedure_sources[idx], conflicting.items);
        return error.DuplicateDeclaration;
    }
    for (interface_block.procedures, 0..) |procedure_name, idx| {
        if (interfaceProcedureDeclaresCurrentDummy(self, procedure_name)) continue;
        var conflicting = std.array_list.Managed(ast.DeclSource).init(self.arena);
        appendPreludeInterfaceProcedureSources(self, &conflicting, procedure_name) catch return error.OutOfMemory;
        if (conflicting.items.len == 0) continue;
        setVisiblePreludeGenericSpecificReuseDiagnostic(self, interface_block.procedure_sources[idx], conflicting.items);
        return error.DuplicateDeclaration;
    }
    return null;
}

pub fn validateInterfaceProcedureDerivedTypes(self: *context.Context, proc_header: ast.InterfaceProcedure) ?anyerror {
    if (self.unit.kind == .module) return null;
    if (proc_header.type_spec) |type_spec| {
        if (type_spec.type_kind == .derived) {
            const derived_name = type_spec.derived_type_name orelse return error.UnexpectedTypeDecl;
            if (!interfaceProcedureCanUseDerivedType(self, proc_header, derived_name)) {
                setInterfaceProcedureDerivedTypeDiagnostic(self, proc_header, derived_name);
                return error.UnexpectedTypeDecl;
            }
        }
    }
    for (proc_header.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (type_decl.type_kind != .derived) continue;
                const derived_name = type_decl.derived_type_name orelse return error.UnexpectedTypeDecl;
                if (interfaceProcedureCanUseDerivedType(self, proc_header, derived_name)) continue;
                setInterfaceProcedureDerivedTypeDiagnostic(self, proc_header, derived_name);
                return error.UnexpectedTypeDecl;
            },
            .procedure => |procedure_decl| {
                switch (procedure_decl.interface) {
                    .type_spec => |proc_type| {
                        if (proc_type.type_kind != .derived) continue;
                        const derived_name = proc_type.derived_type_name orelse return error.UnexpectedTypeDecl;
                        if (interfaceProcedureCanUseDerivedType(self, proc_header, derived_name)) continue;
                        setInterfaceProcedureDerivedTypeDiagnostic(self, proc_header, derived_name);
                        return error.UnexpectedTypeDecl;
                    },
                    else => {},
                }
            },
            else => {},
        }
    }
    return null;
}

pub fn validateHeaderTypeSpecs(self: *context.Context, proc_header: ast.InterfaceProcedure) ?anyerror {
    for (proc_header.decls, 0..) |decl, idx| {
        if (decl != .type_decl) continue;
        const selector = decl.type_decl.kind_selector orelse continue;
        if (selector.* != .identifier) continue;
        if (symbols_mod.findSymbolIndex(self, selector.identifier)) |symbol_idx| {
            const symbol = self.symbols.items[symbol_idx];
            if (symbol.kind == .parameter) continue;
            if (!symbol.type_explicit and symbol.storage != .dummy) continue;
        } else if (headerDeclaresNamedConstant(proc_header, selector.identifier)) {
            continue;
        } else if (symbols_mod.findBuiltinConstant(self, selector.identifier) != null or
            symbols_mod.lookupUseAssociatedBuiltinConstant(self, selector.identifier) != null or
            symbols_mod.lookupHostAssociatedParameter(self, selector.identifier) != null or
            symbols_mod.isIntrinsicName(selector.identifier))
        {
            continue;
        } else if (self.unit.use_imports.len != 0) {
            continue;
        }
        const source = if (idx < proc_header.decl_sources.len) proc_header.decl_sources[idx] else ast.DeclSource{};
        const message = std.fmt.allocPrint(
            self.arena,
            "Symbol '{s}' at (1) has not been declared or is a variable, which does not reduce to a constant expression",
            .{selector.identifier},
        ) catch "has not been declared or is a variable";
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        return error.UnexpectedTypeDecl;
    }
    return null;
}

fn appendPreludeInterfaceProcedureSources(
    self: *context.Context,
    out: *std.array_list.Managed(ast.DeclSource),
    procedure_name: []const u8,
) !void {
    var decl_idx: usize = 0;
    while (decl_idx < self.unit.prelude_decl_count and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .interface_block) continue;
        for (decl.interface_block.procedure_headers) |proc_header| {
            if (!std.ascii.eqlIgnoreCase(proc_header.name, procedure_name)) continue;
            try appendUniqueDeclSource(out, proc_header.source);
        }
        for (decl.interface_block.specific_procedures, 0..) |proc_name, idx| {
            if (!std.ascii.eqlIgnoreCase(proc_name, procedure_name)) continue;
            try appendUniqueDeclSource(out, decl.interface_block.specific_procedure_sources[idx]);
        }
        for (decl.interface_block.module_procedures, 0..) |proc_name, idx| {
            if (!std.ascii.eqlIgnoreCase(proc_name, procedure_name)) continue;
            try appendUniqueDeclSource(out, decl.interface_block.module_procedure_sources[idx]);
        }
        for (decl.interface_block.procedures, 0..) |proc_name, idx| {
            if (!std.ascii.eqlIgnoreCase(proc_name, procedure_name)) continue;
            try appendUniqueDeclSource(out, decl.interface_block.procedure_sources[idx]);
        }
    }
}

fn setVisiblePreludeGenericSpecificReuseDiagnostic(
    self: *context.Context,
    current_source: ast.DeclSource,
    conflicting: []const ast.DeclSource,
) void {
    const notes = [_]common_diag.DiagnosticMessage{
        .{ .text = "a specific already made visible through USE is being introduced again in this INTERFACE block" },
    };
    const helps = [_]common_diag.DiagnosticMessage{
        .{ .text = "remove the duplicate specific from the local INTERFACE block or rename the visible imported entry" },
    };
    const secondary_spans = self.arena.alloc(common_diag.DiagnosticSpan, conflicting.len) catch return;
    for (conflicting, 0..) |source, idx| {
        secondary_spans[idx] = .{
            .file_path = "",
            .line = if (source.line == 0) 1 else source.line,
            .column = if (source.column == 0) 1 else source.column,
            .line_text = source.text,
            .label = "visible prelude specific here",
        };
    }
    self.setCurrentDeclSource(current_source);
    self.setDiagnosticStructured(
        if (current_source.line == 0) 1 else current_source.line,
        if (current_source.column == 0) 1 else current_source.column,
        catalog.semantic.duplicate_declaration.code,
        "is already present in the interface",
        current_source.text,
        "duplicate specific here",
        notes[0..],
        helps[0..],
        secondary_spans,
    );
}

fn interfaceProcedureCanUseDerivedType(
    self: *context.Context,
    proc_header: ast.InterfaceProcedure,
    target_name: []const u8,
) bool {
    if (interfaceProcedureDefinesDerivedType(proc_header, target_name)) return true;
    if (!interfaceProcedureImportsName(proc_header, target_name)) return false;
    const current_decl_index = self.current_decl_index orelse self.unit.decls.len;
    for (self.unit.decls, 0..) |decl, decl_index| {
        if (decl_index >= current_decl_index) break;
        if (decl != .derived_type_def) continue;
        if (std.ascii.eqlIgnoreCase(decl.derived_type_def.name, target_name)) return true;
    }
    return false;
}

fn interfaceProcedureDefinesDerivedType(proc_header: ast.InterfaceProcedure, target_name: []const u8) bool {
    for (proc_header.decls) |decl| {
        if (decl != .derived_type_def) continue;
        if (std.ascii.eqlIgnoreCase(decl.derived_type_def.name, target_name)) return true;
    }
    return false;
}

fn interfaceProcedureImportsName(proc_header: ast.InterfaceProcedure, target_name: []const u8) bool {
    for (proc_header.decls) |decl| {
        if (decl != .import) continue;
        if (decl.import.names.len == 0) return true;
        for (decl.import.names) |name| {
            if (std.ascii.eqlIgnoreCase(name, target_name)) return true;
        }
    }
    return false;
}

fn findUnitDerivedTypeDeclSource(self: *context.Context, target_name: []const u8) ?ast.DeclSource {
    for (self.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .derived_type_def) continue;
        if (!std.ascii.eqlIgnoreCase(decl.derived_type_def.name, target_name)) continue;
        if (decl_idx < self.unit.decl_sources.len) return self.unit.decl_sources[decl_idx];
        return null;
    }
    return null;
}

fn headerDeclaresNamedConstant(proc_header: ast.InterfaceProcedure, name: []const u8) bool {
    for (proc_header.decls) |decl| {
        switch (decl) {
            .parameter => |parameter| {
                for (parameter.assigns) |assign| {
                    if (std.ascii.eqlIgnoreCase(assign.name, name)) return true;
                }
            },
            .type_decl => |type_decl| {
                if (!type_decl.parameter) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

pub fn interfaceProcedureDeclaresCurrentDummy(self: *context.Context, name: []const u8) bool {
    for (self.unit.args) |arg_name| {
        if (std.ascii.eqlIgnoreCase(arg_name, name)) return true;
    }
    return false;
}
