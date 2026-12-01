const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const common_diag = @import("../../../../../common/diagnostic.zig");
const use_association = @import("../../../../../common/use_association.zig");
const catalog = @import("../../../../../common/error_catalog.zig");
const context = @import("../../../context.zig");
const generic_interface_ambiguity = @import("../../../generic_interface_ambiguity.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const procedure_call_diagnostics = @import("../../procedure_call_diagnostics.zig");
const procedure_interfaces = @import("../../procedure_interfaces.zig");
const actuals = @import("actuals.zig");

const CheckError = anyerror;
const DiagnosticSource = procedure_call_diagnostics.DiagnosticSource;
const appendUniqueDeclSource = procedure_call_diagnostics.appendUniqueDeclSource;
const emitStructuredProcedureDiagnostic = procedure_call_diagnostics.emitStructuredProcedureDiagnostic;
const sourceFromDirectUseModule = actuals.sourceFromDirectUseModule;

pub fn emitAmbiguousReferenceDiagnostic(self: *context.Context, name: []const u8) void {
    const primary = currentProcedureDiagnosticSource(self) orelse return;
    const advice = ambiguousReferenceAdvice();
    var sources = std.array_list.Managed(ast.DeclSource).init(self.arena);
    appendPreludeSpecificInterfaceSources(self, &sources, name) catch {};
    if (sources.items.len != 0) {
        emitStructuredProcedureDiagnostic(
            self,
            primary,
            catalog.semantic.duplicate_declaration.code,
            "ambiguous reference",
            "ambiguous reference here",
            advice.notes,
            advice.helps,
            sources.items,
            "conflicting visible procedure here",
        );
        return;
    }
    self.setDiagnosticDetailed(
        primary.line,
        primary.column,
        catalog.semantic.duplicate_declaration.code,
        "ambiguous reference",
        primary.text,
        advice.notes,
        advice.helps,
    );
}

pub fn emitAmbiguousVisibleGenericDiagnostic(
    self: *context.Context,
    name: []const u8,
    err: anyerror,
) CheckError {
    const primary = currentProcedureDiagnosticSource(self) orelse return err;
    const advice = ambiguousVisibleGenericAdvice();
    var sources = std.array_list.Managed(ast.DeclSource).init(self.arena);
    procedure_interfaces.appendAmbiguousVisibleGenericSpecificSources(self, &sources, name) catch {};
    if (sources.items.len != 0) {
        emitStructuredProcedureDiagnostic(
            self,
            primary,
            catalog.semantic.duplicate_declaration.code,
            "Ambiguous interfaces in generic interface at (1)",
            "call site conflicts here",
            advice.notes,
            advice.helps,
            sources.items,
            "conflicting visible generic specific here",
        );
        return err;
    }
    self.setDiagnosticDetailed(
        primary.line,
        primary.column,
        catalog.semantic.duplicate_declaration.code,
        "Ambiguous interfaces in generic interface at (1)",
        primary.text,
        advice.notes,
        advice.helps,
    );
    return err;
}

pub fn currentProcedureDiagnosticSource(self: *context.Context) ?DiagnosticSource {
    if (self.current_source) |src| {
        return .{
            .line = if (src.line == 0) 1 else src.line,
            .column = if (src.column == 0) 1 else src.column,
            .text = src.text,
        };
    }
    if (self.current_stmt) |stmt| {
        return .{
            .line = if (stmt.source_line == 0) 1 else stmt.source_line,
            .column = if (stmt.source_column == 0) 1 else stmt.source_column,
            .text = stmt.source_text,
        };
    }
    return null;
}

fn ambiguousReferenceAdvice() struct {
    notes: []const common_diag.DiagnosticMessage,
    helps: []const common_diag.DiagnosticMessage,
} {
    return .{
        .notes = &[_]common_diag.DiagnosticMessage{
            .{ .text = "this reference resolves to more than one visible procedure with the same name" },
        },
        .helps = &[_]common_diag.DiagnosticMessage{
            .{ .text = "rename one declaration or avoid importing conflicting unnamed interfaces into the same scope" },
        },
    };
}

fn ambiguousVisibleGenericAdvice() struct {
    notes: []const common_diag.DiagnosticMessage,
    helps: []const common_diag.DiagnosticMessage,
} {
    return .{
        .notes = &[_]common_diag.DiagnosticMessage{
            .{ .text = "visible generic interface specifics are indistinguishable for this call" },
        },
        .helps = &[_]common_diag.DiagnosticMessage{
            .{ .text = "make one specific distinguishable by required dummy arguments or avoid importing conflicting generic interfaces" },
        },
    };
}

pub const hasVisibleGenericInterface = procedure_interfaces.hasVisibleGenericInterface;

pub fn preludeSpecificInterfaceProcedureCount(self: *context.Context, name: []const u8) usize {
    var count: usize = 0;
    var decl_idx: usize = 0;
    while (decl_idx < self.unit.prelude_decl_count and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .interface_block) continue;
        if (decl.interface_block.name != null) continue;
        for (decl.interface_block.procedure_headers) |proc_header| {
            if (std.ascii.eqlIgnoreCase(proc_header.name, name)) count += 1;
        }
        for (decl.interface_block.procedures) |proc_name| {
            if (procedure_interfaces.interfaceBlockHasProcedureHeader(decl.interface_block, proc_name)) continue;
            if (std.ascii.eqlIgnoreCase(proc_name, name)) count += 1;
        }
        for (decl.interface_block.specific_procedures) |proc_name| {
            if (std.ascii.eqlIgnoreCase(proc_name, name)) count += 1;
        }
    }
    return count;
}

pub fn findPreludeSpecificInterfaceSource(self: *context.Context, name: []const u8) ?ast.DeclSource {
    var sources = std.array_list.Managed(ast.DeclSource).init(self.arena);
    appendPreludeSpecificInterfaceSources(self, &sources, name) catch return null;
    return if (sources.items.len != 0) sources.items[0] else null;
}

pub fn appendPreludeSpecificInterfaceSources(
    self: *context.Context,
    out: *std.array_list.Managed(ast.DeclSource),
    name: []const u8,
) !void {
    if (self.unit.is_module_procedure and std.ascii.eqlIgnoreCase(name, self.unit.name)) return;
    var decl_idx: usize = 0;
    while (decl_idx < self.unit.prelude_decl_count and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .interface_block) continue;
        if (decl.interface_block.name != null) continue;
        for (decl.interface_block.procedure_headers) |proc_header| {
            if (!std.ascii.eqlIgnoreCase(proc_header.name, name)) continue;
            try appendUniqueDeclSource(out, proc_header.source);
        }
        for (decl.interface_block.procedures, 0..) |proc_name, idx| {
            if (procedure_interfaces.interfaceBlockHasProcedureHeader(decl.interface_block, proc_name)) continue;
            if (!std.ascii.eqlIgnoreCase(proc_name, name)) continue;
            if (idx < decl.interface_block.procedure_sources.len) {
                try appendUniqueDeclSource(out, decl.interface_block.procedure_sources[idx]);
            }
        }
        for (decl.interface_block.specific_procedures, 0..) |proc_name, idx| {
            if (!std.ascii.eqlIgnoreCase(proc_name, name)) continue;
            if (idx < decl.interface_block.specific_procedure_sources.len) {
                try appendUniqueDeclSource(out, decl.interface_block.specific_procedure_sources[idx]);
            }
        }
    }
}

pub fn currentUnitConflictsWithPreludeProcedure(self: *context.Context, name: []const u8) bool {
    return findPreludeSpecificInterfaceSource(self, name) != null;
}

pub fn isCurrentUnitAmbiguousResultRef(self: *context.Context, expr: *ast.Expr) bool {
    const name = switch (expr.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    if (!std.ascii.eqlIgnoreCase(name, self.unit.name)) return false;
    if (!currentUnitConflictsWithPreludeProcedure(self, name)) return false;
    emitAmbiguousReferenceDiagnostic(self, name);
    return true;
}

pub fn hasAmbiguousVisibleGenericInterface(self: *context.Context, name: []const u8) bool {
    var sources = std.array_list.Managed(ast.DeclSource).init(self.arena);
    procedure_interfaces.appendAmbiguousVisibleGenericSpecificSources(self, &sources, name) catch return false;
    if (sources.items.len == 0) return false;

    var has_direct_use_source = false;
    var has_non_direct_use_source = false;
    for (sources.items) |source| {
        if (sourceFromDirectUseModule(self, source)) {
            has_direct_use_source = true;
        } else {
            has_non_direct_use_source = true;
        }
        if (has_direct_use_source and has_non_direct_use_source) return false;
    }
    return true;
}

pub fn checkCallReference(
    self: *context.Context,
    name: []const u8,
    has_derived_actual: bool,
    matched_visible_generic: ?context.Context.ProcedureSig,
) CheckError!void {
    if (!has_derived_actual and hasAmbiguousVisibleGenericInterface(self, name) and matched_visible_generic == null) {
        return emitAmbiguousVisibleGenericDiagnostic(self, name, error.DuplicateDeclaration);
    }
    if (useAssociatedProcedureSigsAmbiguous(self, name) or
        (matched_visible_generic != null and
            matchedGenericConflictsWithUseAssociatedProcedure(self, name, matched_visible_generic.?)))
    {
        emitAmbiguousReferenceDiagnostic(self, name);
        return error.DuplicateDeclaration;
    }
    const visible_specific_count = preludeSpecificInterfaceProcedureCount(self, name);
    if ((visible_specific_count != 0 and hasVisibleGenericInterface(self, name)) or
        visible_specific_count > 1 or
        (std.ascii.eqlIgnoreCase(name, self.unit.name) and currentUnitConflictsWithPreludeProcedure(self, name)))
    {
        emitAmbiguousReferenceDiagnostic(self, name);
        return error.DuplicateDeclaration;
    }
}

fn matchedGenericConflictsWithUseAssociatedProcedure(
    self: *context.Context,
    name: []const u8,
    matched: context.Context.ProcedureSig,
) bool {
    for (self.unit.use_imports) |use_stmt| {
        const remote_name = use_association.remoteNameForLocal(use_stmt, name) orelse continue;
        const candidate = resolve_symbols.lookupKnownProcedureSigInOwner(self, use_stmt.module_name, remote_name) orelse continue;
        if (sameProcedureDefinition(candidate, matched)) continue;
        if (generic_interface_ambiguity.genericSpecificAmbiguous(candidate, matched)) return true;
    }
    return false;
}

fn useAssociatedProcedureSigsAmbiguous(self: *context.Context, name: []const u8) bool {
    var sigs = std.array_list.Managed(context.Context.ProcedureSig).init(self.arena);
    for (self.unit.use_imports) |use_stmt| {
        const remote_name = use_association.remoteNameForLocal(use_stmt, name) orelse continue;
        const sig = resolve_symbols.lookupKnownProcedureSigInOwner(self, use_stmt.module_name, remote_name) orelse continue;
        for (sigs.items) |previous| {
            if (sameProcedureDefinition(previous, sig)) continue;
            if (generic_interface_ambiguity.genericSpecificAmbiguous(previous, sig)) return true;
        }
        sigs.append(sig) catch return false;
    }
    return false;
}

fn sameProcedureDefinition(a: context.Context.ProcedureSig, b: context.Context.ProcedureSig) bool {
    const a_key = a.definition_key orelse return false;
    const b_key = b.definition_key orelse return false;
    return std.ascii.eqlIgnoreCase(a_key, b_key);
}
