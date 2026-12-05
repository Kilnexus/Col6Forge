const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const use_association = @import("../../../../common/use_association.zig");
const context = @import("../../context.zig");
const procedure_interfaces = @import("../../check_statements/procedure_interfaces.zig");
const generic_interface_ambiguity = @import("../../generic_interface_ambiguity.zig");
const symbols_mod = @import("../../resolve_symbols.zig");
const helpers = @import("../helpers.zig");
const diagnostics = @import("diagnostics.zig");

const GenericSpecificSource = diagnostics.GenericSpecificSource;

const GenericInterfaceKind = enum { subroutine, function };
const GenericSpecific = struct {
    source: GenericSpecificSource,
    sig: context.Context.ProcedureSig,
};

pub fn validate(self: *context.Context, interface_block: ast.InterfaceBlock) ?anyerror {
    if (self.current_decl_index) |decl_idx| {
        if (decl_idx < self.unit.prelude_decl_count) return null;
        if (decl_idx < self.unit.decl_sources.len) {
            const owner = self.unit.decl_sources[decl_idx].owner_name orelse self.unit.name;
            if (!std.ascii.eqlIgnoreCase(owner, self.unit.name)) return null;
        }
    }
    const interface_name = interface_block.name orelse return null;
    if (isDefinedIoInterfaceName(interface_name)) {
        if (validateDefinedIoInterface(self, interface_block)) |err| return err;
    }
    if (duplicateSpecificSource(self, interface_name)) |source| {
        helpers.setSourceDiagnostic(self, source, "is already present in the interface; Ambiguous interfaces");
        return error.DuplicateDeclaration;
    }

    var generic_kind: ?GenericInterfaceKind = null;
    var generic_kind_source: ?GenericSpecificSource = null;
    var specifics = std.array_list.Managed(GenericSpecific).init(self.arena);

    for (interface_block.procedure_headers) |proc_header| {
        const sig = symbols_mod.lookupKnownProcedureSig(self, proc_header.name) orelse continue;
        const source: GenericSpecificSource = .{ .header = proc_header };
        if (appendSpecific(self, &specifics, &generic_kind, &generic_kind_source, source, sig)) |err| return err;
    }

    for (interface_block.specific_procedures, 0..) |procedure_name, idx| {
        const sig = symbols_mod.lookupKnownProcedureSig(self, procedure_name) orelse {
            if (!diagnostics.setNonProcedureSpecificDiagnostic(self, interface_block.specific_procedure_sources[idx], procedure_name)) {
                diagnostics.setUnknownSpecificProcedureDiagnostic(self, interface_block.specific_procedure_sources[idx]);
            }
            return error.UnknownSymbol;
        };
        const source: GenericSpecificSource = .{ .source = interface_block.specific_procedure_sources[idx] };
        if (appendSpecific(self, &specifics, &generic_kind, &generic_kind_source, source, sig)) |err| return err;
    }

    for (interface_block.module_procedures, 0..) |procedure_name, idx| {
        const source = interface_block.module_procedure_sources[idx];

        if (symbols_mod.isIntrinsicName(procedure_name) and
            symbols_mod.lookupKnownProcedureSigInOwner(self, self.unit.name, procedure_name) == null)
        {
            helpers.setSourceDiagnostic(self, source, "Intrinsic procedure cannot be a MODULE PROCEDURE");
            return error.DuplicateDeclaration;
        }
        if (!eligibleModuleProcedure(self, interface_name, procedure_name)) {
            helpers.setSourceDiagnostic(self, source, moduleProcedureDiagnostic(self, procedure_name));
            if (self.invalid_generic_names) |names| names.put(interface_name, {}) catch {};
            return error.DuplicateDeclaration;
        }
        const sig = symbols_mod.lookupKnownProcedureSig(self, procedure_name) orelse continue;
        const specific_source: GenericSpecificSource = .{ .source = source };
        if (appendSpecific(self, &specifics, &generic_kind, &generic_kind_source, specific_source, sig)) |err| return err;
    }

    for (interface_block.procedures, 0..) |procedure_name, idx| {
        const sig = symbols_mod.lookupKnownProcedureSig(self, procedure_name) orelse {
            if (!diagnostics.setNonProcedureSpecificDiagnostic(self, interface_block.procedure_sources[idx], procedure_name)) {
                diagnostics.setUnknownSpecificProcedureDiagnostic(self, interface_block.procedure_sources[idx]);
            }
            return error.UnknownSymbol;
        };
        const source: GenericSpecificSource = .{ .source = interface_block.procedure_sources[idx] };
        if (appendSpecific(self, &specifics, &generic_kind, &generic_kind_source, source, sig)) |err| return err;
    }

    for (specifics.items) |specific| {
        if (!conflictsWithIntrinsicGeneric(interface_name, specific.sig)) continue;
        helpers.setSourceDiagnostic(
            self,
            diagnostics.genericSpecificDeclSource(specific.source),
            if (std.ascii.eqlIgnoreCase(interface_name, "assignment(=)"))
                "must not redefine an INTRINSIC type assignment"
            else
                "conflicts with intrinsic interface",
        );
        return error.DuplicateDeclaration;
    }

    var best_current: ?GenericSpecificSource = null;
    var best_conflicting: []const GenericSpecificSource = &.{};
    for (specifics.items, 0..) |current, current_idx| {
        var conflicting = std.array_list.Managed(GenericSpecificSource).init(self.arena);
        for (specifics.items[0..current_idx]) |previous| {
            if (diagnostics.genericSpecificSourceSame(previous.source, current.source)) continue;
            if (!generic_interface_ambiguity.genericSpecificAmbiguousInInterface(interface_block.name, previous.sig, current.sig)) continue;
            diagnostics.appendUniqueGenericSpecificSource(&conflicting, previous.source) catch return error.OutOfMemory;
        }
        if (conflicting.items.len == 0) continue;
        if (best_current == null or conflicting.items.len >= best_conflicting.len) {
            best_current = current.source;
            best_conflicting = self.arena.dupe(GenericSpecificSource, conflicting.items) catch return error.OutOfMemory;
        }
    }

    if (best_current) |current| {
        diagnostics.setAmbiguousGenericSpecificDiagnostic(self, current, best_conflicting);
        return error.DuplicateDeclaration;
    }
    return null;
}

fn appendSpecific(
    self: *context.Context,
    specifics: *std.array_list.Managed(GenericSpecific),
    generic_kind: *?GenericInterfaceKind,
    generic_kind_source: *?GenericSpecificSource,
    source: GenericSpecificSource,
    sig: context.Context.ProcedureSig,
) ?anyerror {
    const kind: GenericInterfaceKind = switch (sig.kind) {
        .subroutine => .subroutine,
        .function => .function,
        else => return null,
    };
    specifics.append(.{ .source = source, .sig = sig }) catch return error.OutOfMemory;
    if (generic_kind.* == null) {
        generic_kind.* = kind;
        generic_kind_source.* = source;
    } else if (generic_kind.*.? != kind) {
        diagnostics.setMixedGenericSpecificKindDiagnostic(self, source, generic_kind_source.*.?);
        return error.DuplicateDeclaration;
    }
    return null;
}

fn eligibleModuleProcedure(self: *context.Context, interface_name: []const u8, name: []const u8) bool {
    if (!std.ascii.eqlIgnoreCase(interface_name, name) and procedure_interfaces.hasVisibleGenericInterface(self, name)) return false;
    if (symbols_mod.lookupKnownProcedureSigInOwner(self, self.unit.name, name)) |sig| {
        if (sig.definition_known_from_current_program) return true;
    }
    for (self.unit.use_imports) |use_stmt| {
        const remote_name = use_association.remoteNameForLocal(use_stmt, name) orelse continue;
        const sig = symbols_mod.lookupKnownProcedureSigInOwner(self, use_stmt.module_name, remote_name) orelse continue;
        if (sig.definition_known_from_current_program) return true;
    }
    return false;
}

fn duplicateSpecificSource(self: *context.Context, interface_name: []const u8) ?ast.DeclSource {
    var seen = std.StringHashMap(void).init(self.arena);
    for (self.unit.decls[self.unit.prelude_decl_count..]) |decl| {
        if (decl != .interface_block) continue;
        const block = decl.interface_block;
        const candidate_name = block.name orelse continue;
        if (!genericNamesEquivalent(interface_name, candidate_name)) continue;
        for (block.module_procedures, 0..) |name, idx| {
            const key = specificKey(self, block.module_procedure_sources[idx], name) orelse return null;
            if (seen.contains(key)) return block.module_procedure_sources[idx];
            seen.put(key, {}) catch return null;
        }
        for (block.specific_procedures, 0..) |name, idx| {
            const key = specificKey(self, block.specific_procedure_sources[idx], name) orelse return null;
            if (seen.contains(key)) return block.specific_procedure_sources[idx];
            seen.put(key, {}) catch return null;
        }
        for (block.procedures, 0..) |name, idx| {
            const key = specificKey(self, block.procedure_sources[idx], name) orelse return null;
            if (seen.contains(key)) return block.procedure_sources[idx];
            seen.put(key, {}) catch return null;
        }
    }
    return null;
}

fn specificKey(self: *context.Context, source: ast.DeclSource, name: []const u8) ?[]const u8 {
    const owner = source.owner_name orelse self.unit.name;
    const key = self.arena.alloc(u8, owner.len + 2 + name.len) catch return null;
    for (owner, 0..) |ch, idx| key[idx] = std.ascii.toLower(ch);
    key[owner.len] = ':';
    key[owner.len + 1] = ':';
    for (name, 0..) |ch, idx| key[owner.len + 2 + idx] = std.ascii.toLower(ch);
    return key;
}

fn genericNamesEquivalent(a: []const u8, b: []const u8) bool {
    if (std.ascii.eqlIgnoreCase(a, b)) return true;
    const canonical_a = canonicalOperatorName(a) orelse return false;
    const canonical_b = canonicalOperatorName(b) orelse return false;
    return std.mem.eql(u8, canonical_a, canonical_b);
}

fn canonicalOperatorName(name: []const u8) ?[]const u8 {
    if (operatorNameIs(name, &.{ "operator(==)", "operator(.eq.)" })) return "operator(==)";
    if (operatorNameIs(name, &.{ "operator(/=)", "operator(.ne.)" })) return "operator(/=)";
    if (operatorNameIs(name, &.{ "operator(<)", "operator(.lt.)" })) return "operator(<)";
    if (operatorNameIs(name, &.{ "operator(<=)", "operator(.le.)" })) return "operator(<=)";
    if (operatorNameIs(name, &.{ "operator(>)", "operator(.gt.)" })) return "operator(>)";
    if (operatorNameIs(name, &.{ "operator(>=)", "operator(.ge.)" })) return "operator(>=)";
    return null;
}

fn moduleProcedureDiagnostic(self: *context.Context, name: []const u8) []const u8 {
    if (symbols_mod.lookupKnownProcedureSig(self, name) != null) return "is not a module procedure";
    for (self.unit.use_imports) |use_stmt| {
        if (use_association.remoteNameForLocal(use_stmt, name) != null) return "Cannot change attributes";
    }
    if (symbols_mod.findSymbolIndex(self, name) == null) return "is neither function nor subroutine";
    return "has no explicit interface";
}

fn conflictsWithIntrinsicGeneric(name: []const u8, sig: context.Context.ProcedureSig) bool {
    if (std.ascii.eqlIgnoreCase(name, "assignment(=)")) return intrinsicAssignmentConflict(sig);
    if (!std.ascii.startsWithIgnoreCase(name, "operator(") or sig.kind != .function or sig.args.len != 2) return false;
    const left = sig.args[0];
    const right = sig.args[1];
    if (!elementalRanksConform(left.rank, right.rank)) return false;

    if (operatorNameIs(name, &.{ "operator(+)", "operator(-)", "operator(*)", "operator(/)", "operator(**)" })) {
        return isNumeric(left.type_spec.lowered_kind) and isNumeric(right.type_spec.lowered_kind);
    }
    if (operatorNameIs(name, &.{ "operator(==)", "operator(/=)", "operator(<)", "operator(<=)", "operator(>)", "operator(>=)", "operator(.eq.)", "operator(.ne.)", "operator(.lt.)", "operator(.le.)", "operator(.gt.)", "operator(.ge.)" })) {
        return (isNumeric(left.type_spec.lowered_kind) and isNumeric(right.type_spec.lowered_kind)) or
            (left.type_spec.lowered_kind == .character and right.type_spec.lowered_kind == .character);
    }
    if (operatorNameIs(name, &.{ "operator(.and.)", "operator(.or.)", "operator(.eqv.)", "operator(.neqv.)" })) {
        return left.type_spec.lowered_kind == .logical and right.type_spec.lowered_kind == .logical;
    }
    return std.ascii.eqlIgnoreCase(name, "operator(//)") and
        left.type_spec.lowered_kind == .character and right.type_spec.lowered_kind == .character;
}

fn intrinsicAssignmentConflict(sig: context.Context.ProcedureSig) bool {
    if (sig.kind != .subroutine or sig.args.len != 2) return false;
    const lhs = sig.args[0];
    const rhs = sig.args[1];
    if (lhs.rank != rhs.rank and rhs.rank != 0) return false;
    if (isNumeric(lhs.type_spec.lowered_kind) and isNumeric(rhs.type_spec.lowered_kind)) return true;
    return lhs.type_spec.lowered_kind == rhs.type_spec.lowered_kind and
        (lhs.type_spec.lowered_kind == .logical or lhs.type_spec.lowered_kind == .character);
}

fn elementalRanksConform(a: usize, b: usize) bool {
    return a == b or a == 0 or b == 0;
}

fn isNumeric(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision, .complex, .complex_double => true,
        else => false,
    };
}

fn operatorNameIs(name: []const u8, candidates: []const []const u8) bool {
    for (candidates) |candidate| {
        if (std.ascii.eqlIgnoreCase(name, candidate)) return true;
    }
    return false;
}

fn isDefinedIoInterfaceName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "write") or std.ascii.eqlIgnoreCase(name, "read");
}

fn validateDefinedIoInterface(self: *context.Context, interface_block: ast.InterfaceBlock) ?anyerror {
    for (interface_block.specific_procedures, 0..) |procedure_name, idx| {
        const sig = symbols_mod.lookupKnownProcedureSig(self, procedure_name) orelse continue;
        if (sig.args.len != 6) continue;
        const iomsg = sig.args[5];
        if (iomsg.type_spec.lowered_kind != .character) continue;
        if (iomsg.type_spec.char_len_kind == .assumed) continue;
        const source = definedProcedureSource(self, procedure_name) orelse
            (if (idx < interface_block.specific_procedure_sources.len)
                interface_block.specific_procedure_sources[idx]
            else
                ast.DeclSource{});
        const message = std.fmt.allocPrint(
            self.arena,
            "Character dummy argument '{s}' at (1) must have assumed length",
            .{iomsg.name},
        ) catch "must have assumed length";
        helpers.setSourceDiagnostic(self, source, message);
        continue;
    }
    return null;
}

fn definedProcedureSource(self: *context.Context, name: []const u8) ?ast.DeclSource {
    if (self.program_unit_sources) |sources| {
        if (sources.get(name)) |source| {
            if (source.line != 0) return source;
        }
    }
    return procedure_interfaces.findVisibleProcedureSource(self, name);
}
