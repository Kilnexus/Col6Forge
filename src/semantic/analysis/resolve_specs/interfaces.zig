const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const common_diag = @import("../../../common/diagnostic.zig");
const type_specs = @import("../../../common/type_specs.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const decls = @import("../resolve_decls.zig");
const diagnostics = @import("interfaces/diagnostics.zig");
const generic_validation = @import("interfaces/generic_validation.zig");
const procedure_interfaces = @import("../check_statements/procedure_interfaces.zig");
const split_api = @import("../../split/api/mod.zig");
const helpers = @import("helpers.zig");

const setAttributeConflictDiagnostic = helpers.setAttributeConflictDiagnostic;
const resolvedDeclTypeSpec = helpers.resolvedDeclTypeSpec;
const typeKindName = helpers.typeKindName;
const constValueKindName = helpers.constValueKindName;
const appendUniqueDeclSource = diagnostics.appendUniqueDeclSource;
const declSourceSame = diagnostics.declSourceSame;
const genericSpecificDeclSource = diagnostics.genericSpecificDeclSource;
const setAbstractInterfaceNamedDiagnostic = diagnostics.setAbstractInterfaceNamedDiagnostic;
const setKindSelectorMustBeIntrinsicDiagnostic = diagnostics.setKindSelectorMustBeIntrinsicDiagnostic;
const setKnownProcedureCompatibilityDiagnostic = diagnostics.setKnownProcedureCompatibilityDiagnostic;
const setSingleNoteHelpSourceDiagnostic = diagnostics.setSingleNoteHelpSourceDiagnostic;
const setStructuredSourceDiagnostic = diagnostics.setStructuredSourceDiagnostic;
const interfaces_validation = @import("interfaces_validation.zig");
const validateHeaderTypeSpecs = interfaces_validation.validateHeaderTypeSpecs;
const interfaceProcedureDeclaresCurrentDummy = interfaces_validation.interfaceProcedureDeclaresCurrentDummy;
const validateInterfaceProcedureDerivedTypes = interfaces_validation.validateInterfaceProcedureDerivedTypes;
const validateVisiblePreludeGenericSpecificReuse = interfaces_validation.validateVisiblePreludeGenericSpecificReuse;
const formatTypeSpecForKnownProcedure = interfaces_validation.formatTypeSpecForKnownProcedure;

pub fn validateExplicitInterfaceBlock(self: *context.Context, interface_block: ast.InterfaceBlock) !void {
    const imported_prelude_decl = if (self.current_decl_index) |decl_idx|
        decl_idx < self.unit.prelude_decl_count
    else
        false;
    if (interface_block.abstract and interface_block.name != null) {
        setAbstractInterfaceNamedDiagnostic(self);
        return error.UnexpectedToken;
    }
    if (interface_block.abstract and interface_block.module_procedures.len != 0) {
        const source = interface_block.module_procedure_sources[0];
        setAbstractInterfaceModuleProcedureDiagnostic(self, source);
        return error.DuplicateDeclaration;
    }
    registerDtioInterfaceSpecifics(self, interface_block);
    var first_error: ?anyerror = null;
    for (interface_block.procedure_headers) |proc_header| {
        if (validateHeaderTypeSpecs(self, proc_header)) |err| {
            if (first_error == null) first_error = err;
        }
        if (validatePolymorphicInterfaceResult(self, proc_header)) |err| {
            if (first_error == null) first_error = err;
        }
        if (interfaceProcedureDeclaresCurrentDummy(self, proc_header.name)) {
            if (self.unit.elemental) {
                setDummyProcedureDiagnostic(self, proc_header, "Dummy procedure '{s}' not allowed in elemental procedure", "Dummy procedure not allowed in elemental procedure");
                if (first_error == null) first_error = error.InvalidArgumentCount;
                continue;
            }
            if (self.unit.pure and !proc_header.pure) {
                setDummyProcedureDiagnostic(self, proc_header, "Dummy procedure '{s}' of PURE procedure must also be PURE", "Dummy procedure of PURE procedure must also be PURE");
                if (first_error == null) first_error = error.InvalidArgumentCount;
                continue;
            }
        }
        if (!imported_prelude_decl and self.unit.owner_name == null and self.unit.kind == .subroutine and std.ascii.eqlIgnoreCase(proc_header.name, self.unit.name)) {
            setEnclosingProcedureDiagnostic(self, proc_header.source);
            if (first_error == null) first_error = error.DuplicateDeclaration;
            continue;
        }
        if (!imported_prelude_decl and self.unit.kind == .function and
            (std.ascii.eqlIgnoreCase(proc_header.name, self.unit.name) or
                (self.unit.result_name != null and std.ascii.eqlIgnoreCase(proc_header.name, self.unit.result_name.?))))
        {
            if (!interfaceArgsMatchEnclosing(self, proc_header.args)) {
                setEnclosingProcedureDiagnostic(self, proc_header.source);
                if (first_error == null) first_error = error.DuplicateDeclaration;
                continue;
            }
            const message = std.fmt.allocPrint(
                self.arena,
                "RESULT attribute in '{s}' conflicts with an interface procedure of the same name",
                .{proc_header.name},
            ) catch "RESULT attribute conflicts with an interface procedure";
            self.setDiagnostic(
                if (proc_header.source.line == 0) 1 else proc_header.source.line,
                if (proc_header.source.column == 0) 1 else proc_header.source.column,
                catalog.semantic.duplicate_declaration.code,
                message,
                proc_header.source.text,
            );
            if (first_error == null) first_error = error.DuplicateDeclaration;
            emitIllegalAssignmentForConflictingResult(self, proc_header.name);
            continue;
        }
        if (interface_block.abstract) {
            if (symbols_mod.findSymbolIndex(self, proc_header.name)) |idx| {
                const sym = self.symbols.items[idx];
                if (sym.is_pointer) {
                    self.setDiagnosticDetailed(
                        if (proc_header.source.line == 0) 1 else proc_header.source.line,
                        if (proc_header.source.column == 0) 1 else proc_header.source.column,
                        catalog.semantic.duplicate_declaration.code,
                        "PROCEDURE POINTER attribute conflicts with ABSTRACT attribute",
                        proc_header.source.text,
                        &.{.{ .text = "An ABSTRACT interface procedure name cannot reuse a visible POINTER object declaration of the same name." }},
                        &.{.{ .text = "Rename the POINTER object or the ABSTRACT interface procedure." }},
                    );
                    if (first_error == null) first_error = error.DuplicateDeclaration;
                    continue;
                }
            }
        }
        if (interface_block.abstract and proc_header.bind_name != null) {
            setAbstractInterfaceBindNameDiagnostic(self, proc_header);
            if (first_error == null) first_error = error.DuplicateDeclaration;
            continue;
        }
        if (interfaceBlockProcedureUsesIntrinsicTypeName(proc_header)) {
            setIntrinsicTypeNameConflictDiagnostic(self, proc_header.source);
            if (first_error == null) first_error = error.DuplicateDeclaration;
            continue;
        }
        if (!imported_prelude_decl) {
            if (validateInterfaceProcedureDerivedTypes(self, proc_header)) |err| {
                if (!self.usesExplicitDiagnosticBag()) return err;
                if (first_error == null) first_error = err;
                continue;
            }
        }
        if (!imported_prelude_decl and self.unit.kind != .module and !std.ascii.eqlIgnoreCase(proc_header.name, self.unit.name)) {
            if (!interfaceProcedureDeclaresCurrentDummy(self, proc_header.name)) {
                if (validateKnownProcedureCompatibility(self, proc_header)) |err| {
                    if (!self.usesExplicitDiagnosticBag()) return err;
                    if (first_error == null) first_error = err;
                    continue;
                }
            }
        }
        if (proc_header.kind != .function) continue;
        if (symbols_mod.findSymbolIndex(self, proc_header.name)) |idx| {
            const sym = self.symbols.items[idx];
            if (sym.dims.len != 0 or sym.is_allocatable) {
                setFunctionResultDeclaredOutsideInterfaceDiagnostic(self, proc_header.source);
                if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                if (first_error == null) first_error = error.DuplicateDeclaration;
                continue;
            }
        }
        const attrs = interfaceProcedureResultAttrs(proc_header);
        if (attrs.has_deferred_shape and !attrs.allocatable and !attrs.pointer) {
            setFunctionResultDeferredShapeDiagnostic(self, proc_header.source);
            if (!self.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
            if (first_error == null) first_error = error.DuplicateDeclaration;
        }
    }
    if (validateGenericInterfaceProcedures(self, interface_block)) |err| {
        if (!self.usesExplicitDiagnosticBag()) return err;
        if (first_error == null) first_error = err;
    }
    if (validateVisiblePreludeGenericSpecificReuse(self, interface_block)) |err| {
        if (!self.usesExplicitDiagnosticBag()) return err;
        if (first_error == null) first_error = err;
    }
    if (first_error) |err| return err;
}

fn setDummyProcedureDiagnostic(
    self: *context.Context,
    proc_header: ast.InterfaceProcedure,
    comptime message_format: []const u8,
    fallback: []const u8,
) void {
    const message = std.fmt.allocPrint(
        self.arena,
        message_format,
        .{proc_header.name},
    ) catch fallback;
    self.setCurrentDeclSource(proc_header.source);
    self.setDiagnostic(
        if (proc_header.source.line == 0) 1 else proc_header.source.line,
        if (proc_header.source.column == 0) 1 else proc_header.source.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        proc_header.source.text,
    );
}

fn setAbstractInterfaceModuleProcedureDiagnostic(self: *context.Context, source: ast.DeclSource) void {
    setSingleNoteHelpSourceDiagnostic(
        self,
        source,
        catalog.semantic.duplicate_declaration.code,
        "must be in a generic module interface",
        "invalid MODULE PROCEDURE here",
        "MODULE PROCEDURE is only valid inside a named generic interface, not inside ABSTRACT INTERFACE",
        "change this block to a concrete generic INTERFACE, or remove MODULE PROCEDURE from the ABSTRACT INTERFACE",
    );
}

fn setEnclosingProcedureDiagnostic(self: *context.Context, source: ast.DeclSource) void {
    setSingleNoteHelpSourceDiagnostic(
        self,
        source,
        catalog.semantic.duplicate_declaration.code,
        "enclosing procedure",
        "conflicts with enclosing procedure here",
        "a local explicit INTERFACE body may not declare a procedure with the same name as its enclosing procedure",
        "rename the explicit interface procedure, or move the interface to a scope where the enclosing procedure name does not conflict",
    );
}

fn setIntrinsicTypeNameConflictDiagnostic(self: *context.Context, source: ast.DeclSource) void {
    setSingleNoteHelpSourceDiagnostic(
        self,
        source,
        catalog.semantic.duplicate_declaration.code,
        "cannot be the same as an intrinsic type",
        "intrinsic type-name conflict here",
        "an explicit INTERFACE procedure name may not shadow an intrinsic type keyword",
        "rename the procedure so it no longer collides with the intrinsic type name",
    );
}

fn setFunctionResultDeclaredOutsideInterfaceDiagnostic(self: *context.Context, source: ast.DeclSource) void {
    setSingleNoteHelpSourceDiagnostic(
        self,
        source,
        catalog.semantic.duplicate_declaration.code,
        "function result declared outside its INTERFACE body",
        "outer result declaration conflicts here",
        "the function result symbol must be fully characterized inside the INTERFACE body itself",
        "move the function result declaration into the INTERFACE body, or remove the conflicting outer declaration",
    );
}

fn setFunctionResultDeferredShapeDiagnostic(self: *context.Context, source: ast.DeclSource) void {
    setSingleNoteHelpSourceDiagnostic(
        self,
        source,
        catalog.semantic.duplicate_declaration.code,
        "function result cannot have a deferred shape",
        "invalid deferred-shape result here",
        "an explicit interface function result may not have deferred shape unless it is POINTER or ALLOCATABLE",
        "remove the deferred-shape result, or mark the result POINTER/ALLOCATABLE if that is the intended interface",
    );
}

fn setAbstractInterfaceBindNameDiagnostic(
    self: *context.Context,
    proc_header: ast.InterfaceProcedure,
) void {
    const notes = [_]common_diag.DiagnosticMessage{
        .{ .text = "ABSTRACT INTERFACE procedure headers may use BIND(C), but they may not specify an explicit NAME= binding label" },
        .{ .text = "Expecting END INTERFACE statement" },
    };
    const helps = [_]common_diag.DiagnosticMessage{
        .{ .text = "remove NAME= from the ABSTRACT INTERFACE header, or make this a concrete interface if a binding label is required" },
    };
    const secondary_spans = [_]common_diag.DiagnosticSpan{.{
        .file_path = "",
        .line = if (proc_header.end_source.line == 0) 1 else proc_header.end_source.line,
        .column = if (proc_header.end_source.column == 0) 1 else proc_header.end_source.column,
        .line_text = proc_header.end_source.text,
        .label = "END INTERFACE expected here",
    }};
    self.setCurrentDeclSource(proc_header.source);
    self.setDiagnosticStructured(
        if (proc_header.source.line == 0) 1 else proc_header.source.line,
        if (proc_header.source.column == 0) 1 else proc_header.source.column,
        catalog.semantic.duplicate_declaration.code,
        "NAME not allowed on BIND.C. for ABSTRACT INTERFACE",
        proc_header.source.text,
        "invalid BIND(C) NAME here",
        notes[0..],
        helps[0..],
        secondary_spans[0..],
    );
}

fn validateGenericInterfaceProcedures(self: *context.Context, interface_block: ast.InterfaceBlock) ?anyerror {
    return generic_validation.validate(self, interface_block);
}

fn interfaceBlockProcedureUsesIntrinsicTypeName(proc_header: ast.InterfaceProcedure) bool {
    return std.ascii.eqlIgnoreCase(proc_header.name, "real") or
        std.ascii.eqlIgnoreCase(proc_header.name, "integer") or
        std.ascii.eqlIgnoreCase(proc_header.name, "logical") or
        std.ascii.eqlIgnoreCase(proc_header.name, "complex") or
        std.ascii.eqlIgnoreCase(proc_header.name, "character") or
        std.ascii.eqlIgnoreCase(proc_header.name, "doubleprecision");
}

fn kindSelectorMustBeIntrinsic(self: *context.Context, kind_selector: ?*ast.Expr) !void {
    const selector = kind_selector orelse return;
    switch (selector.*) {
        .call_or_subscript => |call| {
            if (symbols_mod.isIntrinsicName(call.name)) return;
            if (procedure_interfaces.hasVisibleProcedureReference(self, call.name)) {
                setKindSelectorMustBeIntrinsicDiagnostic(self, call.name);
                return error.UnexpectedTypeDecl;
            }
        },
        else => {},
    }
}

fn validateKnownProcedureCompatibility(self: *context.Context, proc_header: ast.InterfaceProcedure) ?anyerror {
    const known_sig = lookupKnownProcedureSigForInterfaceValidation(self, proc_header.name) orelse return null;
    if (known_sig.kind != proc_header.kind) {
        setKnownProcedureCompatibilityDiagnostic(
            self,
            proc_header,
            "Interface mismatch in dummy procedure",
            "explicit interface kind conflicts here",
            "the explicit INTERFACE body disagrees with the visible known procedure kind",
            "match the INTERFACE header to the visible procedure kind, or rename one of the procedures",
        );
        return error.InvalidArgumentCount;
    }
    const expected_args = split_api.inferInterfaceProcedureArgSigs(self.arena, self.unit, proc_header) catch return error.OutOfMemory;
    if (expected_args.len != known_sig.args.len or proc_header.alt_return_dummy_count != known_sig.alt_return_count) {
        setKnownProcedureCompatibilityDiagnostic(
            self,
            proc_header,
            "Interface mismatch in dummy procedure",
            "explicit interface dummy list conflicts here",
            "the explicit INTERFACE body disagrees with the visible known procedure dummy argument list",
            "match the dummy argument list between the INTERFACE body and the visible procedure",
        );
        return error.InvalidArgumentCount;
    }
    for (expected_args, known_sig.args) |expected_arg, known_arg| {
        if (knownProcedureDummyArgCompatible(expected_arg, known_arg)) continue;
        const message = std.fmt.allocPrint(
            self.arena,
            "Interface mismatch in dummy procedure ({s}/{s})",
            .{ formatProcedureDummyArgSig(self, expected_arg), formatProcedureDummyArgSig(self, known_arg) },
        ) catch "Interface mismatch in dummy procedure";
        setKnownProcedureCompatibilityDiagnostic(
            self,
            proc_header,
            message,
            "explicit interface dummy declaration conflicts here",
            "the explicit INTERFACE body disagrees with the visible known procedure dummy argument type",
            "match the dummy argument type between the INTERFACE body and the visible procedure",
        );
        return error.InvalidArgumentCount;
    }
    if (proc_header.kind != .function) return null;

    const expected_rank = split_api.interfaceProcedureResultRank(proc_header);
    if (known_sig.result_rank != expected_rank) {
        setKnownProcedureCompatibilityDiagnostic(
            self,
            proc_header,
            "Rank mismatch in function result",
            "function result rank conflicts here",
            "the explicit INTERFACE body disagrees with the visible known function result rank",
            "match the function result rank between the INTERFACE body and the visible procedure",
        );
        return error.InvalidArgumentCount;
    }

    const expected_type = interfaceProcedureResultTypeSpecForValidation(self, proc_header) orelse return null;
    const actual_type = known_sig.result_type_spec orelse symbols_mod.lookupKnownFunctionResolvedSpec(self, proc_header.name) orelse return null;
    if (expected_type.lowered_kind != actual_type.lowered_kind) {
        setKnownProcedureCompatibilityDiagnostic(
            self,
            proc_header,
            "Type mismatch in function result",
            "function result type conflicts here",
            "the explicit INTERFACE body disagrees with the visible known function result type",
            "match the function result type between the INTERFACE body and the visible procedure",
        );
        return error.InvalidArgumentCount;
    }
    if (interfaceResultIsPointer(proc_header) != known_sig.is_pointer) {
        setKnownProcedureCompatibilityDiagnostic(
            self,
            proc_header,
            "POINTER attribute mismatch in function result",
            "function result POINTER attribute conflicts here",
            "the explicit INTERFACE body disagrees with the visibility of the known function result POINTER attribute",
            "match the POINTER attribute of the function result between the INTERFACE body and the visible procedure",
        );
        return error.InvalidArgumentCount;
    }
    if (expected_type.lowered_kind == .derived) {
        if (expected_type.derived_type_name != null and actual_type.derived_type_name != null and
            !std.ascii.eqlIgnoreCase(expected_type.derived_type_name.?, actual_type.derived_type_name.?))
        {
            setKnownProcedureCompatibilityDiagnostic(
                self,
                proc_header,
                "Type mismatch in function result",
                "function result type conflicts here",
                "the explicit INTERFACE body disagrees with the visible known function result type",
                "match the function result type between the INTERFACE body and the visible procedure",
            );
            return error.InvalidArgumentCount;
        }
    }
    return null;
}

fn lookupKnownProcedureSigForInterfaceValidation(
    self: *context.Context,
    name: []const u8,
) ?context.Context.ProcedureSig {
    if (visiblePreludeInterfaceProcedureSig(self, name)) |sig| return sig;

    var match: ?context.Context.ProcedureSig = null;
    var it = self.known_procedure_sigs.iterator();
    while (it.next()) |entry| {
        const sig = entry.value_ptr.*;
        if (!sig.definition_known_from_current_program) continue;
        const key = entry.key_ptr.*;
        const base_name = if (std.mem.lastIndexOf(u8, key, "::")) |sep| key[sep + 2 ..] else key;
        if (!std.ascii.eqlIgnoreCase(base_name, name)) continue;
        if (match != null) return null;
        match = sig;
    }
    return match orelse symbols_mod.lookupKnownProcedureSig(self, name);
}

fn visiblePreludeInterfaceProcedureSig(
    self: *context.Context,
    name: []const u8,
) ?context.Context.ProcedureSig {
    var decl_idx: usize = 0;
    while (decl_idx < self.unit.prelude_decl_count and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .interface_block) continue;
        for (decl.interface_block.procedure_headers) |proc_header| {
            if (!std.ascii.eqlIgnoreCase(proc_header.name, name)) continue;
            return .{
                .kind = proc_header.kind,
                .arg_count = proc_header.args.len,
                .alt_return_count = proc_header.alt_return_dummy_count,
                .args = split_api.inferInterfaceProcedureArgSigs(self.arena, self.unit, proc_header) catch return null,
                .pure = proc_header.pure,
                .elemental = proc_header.elemental,
                .is_pointer = false,
                .result_rank = split_api.interfaceProcedureResultRank(proc_header),
                .result_type_spec = if (proc_header.kind == .function)
                    interfaceProcedureResultTypeSpecForValidation(self, proc_header)
                else
                    null,
                .result_shape_signature = &.{},
                .result_allocatable = if (proc_header.kind == .function) interfaceProcedureResultAttrs(proc_header).allocatable else false,
                .result_contiguous = false,
                .result_procedure_pointer = false,
                .actual_requires_explicit_interface = true,
                .definition_known_from_current_program = false,
            };
        }
    }
    return null;
}

fn knownProcedureDummyArgCompatible(
    expected: context.Context.ProcedureSig.ArgSig,
    known: context.Context.ProcedureSig.ArgSig,
) bool {
    if (expected.is_procedure != known.is_procedure) return false;
    if (expected.is_procedure) {
        return expected.procedure_kind == known.procedure_kind and
            expected.procedure_arg_count == known.procedure_arg_count and
            expected.procedure_alt_return_count == known.procedure_alt_return_count;
    }
    if (expected.rank != known.rank) return false;
    if (expected.assumed_rank != known.assumed_rank) return false;
    if (expected.pointer != known.pointer) return false;
    if (expected.allocatable != known.allocatable) return false;
    return typeSpecsMatchForKnownProcedure(expected.type_spec, known.type_spec);
}

fn typeSpecsMatchForKnownProcedure(a: symbols.TypeSpec, b: symbols.TypeSpec) bool {
    if (a.lowered_kind != b.lowered_kind) return false;
    if (a.kind_value != null and b.kind_value != null and a.kind_value.? != b.kind_value.?) return false;
    if (a.lowered_kind == .character) {
        if (a.char_len_kind != b.char_len_kind) return false;
        if (a.char_len != b.char_len) return false;
    }
    if (a.lowered_kind == .derived) {
        if (a.polymorphic != b.polymorphic) return false;
        if (a.assumed_type != b.assumed_type) return false;
        if (a.derived_type_name == null or b.derived_type_name == null) {
            return a.derived_type_name == null and b.derived_type_name == null;
        }
        if (!std.ascii.eqlIgnoreCase(a.derived_type_name.?, b.derived_type_name.?)) return false;
    }
    return true;
}

fn formatProcedureDummyArgSig(self: *context.Context, arg: context.Context.ProcedureSig.ArgSig) []const u8 {
    if (arg.is_procedure) {
        return switch (arg.procedure_kind orelse .subroutine) {
            .function => "FUNCTION",
            .subroutine => "SUBROUTINE",
            else => "PROCEDURE",
        };
    }
    return formatTypeSpecForKnownProcedure(self, arg.type_spec);
}

fn interfaceProcedureResultTypeSpecForValidation(
    self: *context.Context,
    proc_header: ast.InterfaceProcedure,
) ?symbols.TypeSpec {
    if (proc_header.kind != .function) return null;
    const result_name = proc_header.result_name orelse proc_header.name;
    for (proc_header.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                    return applyInterfaceResultDeclaratorCharLen(type_specs.typeSpecFromTypeDecl(type_decl), item);
                }
            },
            else => {},
        }
    }
    if (proc_header.type_spec) |type_spec| {
        return type_specs.typeSpecFromProcedureType(type_spec);
    }
    return symbols_mod.implicitTypeSpec(self, proc_header.name);
}

fn applyInterfaceResultDeclaratorCharLen(type_spec: symbols.TypeSpec, declarator: ast.Declarator) symbols.TypeSpec {
    if (declarator.char_len_deferred) return type_spec.withCharacterLength(.deferred, null);
    if (type_spec.lowered_kind != .character) return type_spec.withCharacterLength(.none, null);
    const char_len = switch ((declarator.char_len orelse return type_spec.withCharacterLength(.constant, 1)).*) {
        .literal => |lit| switch (lit.kind) {
            .integer => std.fmt.parseInt(usize, lit.text, 10) catch null,
            else => null,
        },
        else => null,
    };
    return type_spec.withCharacterLength(
        if (char_len != null) .constant else if (declarator.char_len != null) .deferred else .constant,
        char_len orelse if (declarator.char_len == null) 1 else null,
    );
}

const InterfaceProcedureResultAttrs = struct {
    has_deferred_shape: bool = false,
    pointer: bool = false,
    allocatable: bool = false,
};

fn interfaceProcedureResultAttrs(proc_header: ast.InterfaceProcedure) InterfaceProcedureResultAttrs {
    var attrs: InterfaceProcedureResultAttrs = .{};
    const result_name = proc_header.result_name orelse proc_header.name;
    for (proc_header.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                    if (hasDeferredShape(item.dims)) attrs.has_deferred_shape = true;
                    if (type_decl.pointer) attrs.pointer = true;
                    if (type_decl.allocatable) attrs.allocatable = true;
                }
            },
            .procedure => |procedure_decl| {
                for (procedure_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                    if (hasDeferredShape(item.dims)) attrs.has_deferred_shape = true;
                    if (procedure_decl.pointer) attrs.pointer = true;
                }
            },
            .dimension => |dimension_decl| {
                for (dimension_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                    if (hasDeferredShape(item.dims)) attrs.has_deferred_shape = true;
                    if (dimension_decl.pointer) attrs.pointer = true;
                    if (dimension_decl.allocatable) attrs.allocatable = true;
                }
            },
            else => {},
        }
    }
    return attrs;
}

fn hasDeferredShape(dims: []const *ast.Expr) bool {
    for (dims) |dim| {
        switch (dim.*) {
            .dim_range => |range| {
                if (range.assumed_shape and range.lower == null) return true;
            },
            else => {},
        }
    }
    return false;
}

fn interfaceResultIsPointer(proc_header: ast.InterfaceProcedure) bool {
    for (proc_header.decls) |decl| {
        if (decl != .type_decl) continue;
        if (!decl.type_decl.pointer) continue;
        for (decl.type_decl.items) |item| {
            if (std.ascii.eqlIgnoreCase(item.name, proc_header.name)) return true;
            if (proc_header.result_name != null and std.ascii.eqlIgnoreCase(item.name, proc_header.result_name.?)) return true;
        }
    }
    return false;
}

fn interfaceArgsMatchEnclosing(self: *context.Context, args: []const []const u8) bool {
    if (args.len != self.unit.args.len) return false;
    for (args, self.unit.args) |left, right| {
        if (!std.ascii.eqlIgnoreCase(left, right)) return false;
    }
    return true;
}

fn emitIllegalAssignmentForConflictingResult(self: *context.Context, result_name: []const u8) void {
    for (self.unit.stmts) |stmt| {
        switch (stmt.node) {
            .assignment => |assign| {
                if (assign.target.* != .identifier) continue;
                if (!std.ascii.eqlIgnoreCase(assign.target.identifier, result_name)) continue;
                self.setDiagnostic(
                    if (stmt.source_line == 0) 1 else stmt.source_line,
                    if (stmt.source_column == 0) 1 else stmt.source_column,
                    catalog.semantic.invalid_arithmetic_operands.code,
                    "Illegal assignment at (1): the function result conflicts with an interface procedure of the same name",
                    stmt.source_text,
                );
            },
            else => {},
        }
    }
}

fn registerDtioInterfaceSpecifics(self: *context.Context, interface_block: ast.InterfaceBlock) void {
    const modes = self.dtio_specific_modes orelse return;
    const raw_name = interface_block.name orelse return;
    var compact_buf: [64]u8 = undefined;
    var len: usize = 0;
    for (raw_name) |ch| {
        if (ch == 32 or ch == 9) continue;
        if (len >= compact_buf.len) break;
        compact_buf[len] = std.ascii.toLower(ch);
        len += 1;
    }
    const compact = compact_buf[0..len];
    const formatted = std.mem.eql(u8, compact, "write(formatted)") or std.mem.eql(u8, compact, "read(formatted)");
    const unformatted = std.mem.eql(u8, compact, "write(unformatted)") or std.mem.eql(u8, compact, "read(unformatted)");
    if (!formatted and !unformatted) return;
    const write_mode = std.mem.startsWith(u8, compact, "write");
    for (interface_block.module_procedures) |proc_name| {
        modes.put(proc_name, .{ .formatted = formatted, .write = write_mode }) catch {};
    }
    for (interface_block.specific_procedures) |proc_name| {
        modes.put(proc_name, .{ .formatted = formatted, .write = write_mode }) catch {};
    }
}

fn validatePolymorphicInterfaceResult(self: *context.Context, proc_header: ast.InterfaceProcedure) ?anyerror {
    if (proc_header.kind != .function) return null;
    const result_name = proc_header.result_name orelse proc_header.name;
    for (proc_header.decls) |decl_node| {
        if (decl_node != .type_decl) continue;
        const type_decl = decl_node.type_decl;
        for (type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
            if (!type_decl.polymorphic or type_decl.allocatable or type_decl.pointer) continue;
            const message = std.fmt.allocPrint(
                self.arena,
                "Function result '{s}' at (1) must be dummy, allocatable or pointer",
                .{item.name},
            ) catch "Function result must be dummy, allocatable or pointer";
            const source = if (proc_header.source.line != 0) proc_header.source else ast.DeclSource{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.assignment_type_mismatch.code,
                message,
                source.text,
            );
            return error.AssignmentTypeMismatch;
        }
    }
    return null;
}
