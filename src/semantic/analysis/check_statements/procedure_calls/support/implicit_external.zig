const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const common_diag = @import("../../../../../common/diagnostic.zig");
const catalog = @import("../../../../../common/error_catalog.zig");
const procedure_pass = @import("../../../../../common/procedure_pass.zig");
const free_form = @import("../../../../../frontend/free_form.zig");
const parser = @import("../../../../../frontend/parser/mod.zig");
const symbols = @import("../../../../symbol/mod.zig");
const procedure_inference = @import("../../../../split/api/procedure_inference.zig");
const context = @import("../../../context.zig");
const semantic_intrinsics = @import("../../../intrinsics.zig");
const constants = @import("../../../resolve_const.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const abstract_expr_use = @import("../../abstract_expr_use.zig");
const leaf_helpers = @import("../../leaf_helpers.zig");
const procedure_call_actual_traits = @import("../../procedure_call_actual_traits.zig");
const procedure_call_diagnostics = @import("../../procedure_call_diagnostics.zig");
const procedure_interfaces = @import("../../procedure_interfaces.zig");
const resolution = @import("resolution.zig");
const sequence_association = @import("sequence_association.zig");

pub const CheckError = anyerror;
const DiagnosticSource = procedure_call_diagnostics.DiagnosticSource;
const Advice = procedure_call_diagnostics.Advice;
const invalidArgumentAdvice = procedure_call_diagnostics.invalidArgumentAdvice;
const appendUniqueDeclSource = procedure_call_diagnostics.appendUniqueDeclSource;
const emitStructuredProcedureDiagnostic = procedure_call_diagnostics.emitStructuredProcedureDiagnostic;
const emitProcedureActualDiagnostic = procedure_call_diagnostics.emitProcedureActualDiagnostic;
const emitProcedureActualCallDiagnostic = procedure_call_diagnostics.emitProcedureActualCallDiagnostic;
const emitProcedureActualCallWarning = procedure_call_diagnostics.emitProcedureActualCallWarning;
const emitVariableDefinitionContextDiagnostic = procedure_call_diagnostics.emitVariableDefinitionContextDiagnostic;
const exprIsVariableDefinitionActual = procedure_call_diagnostics.exprIsVariableDefinitionActual;
const abstractPassedObjectTypeName = procedure_call_actual_traits.abstractPassedObjectTypeName;
const emitAbstractPassedObjectDiagnostic = procedure_call_actual_traits.emitAbstractPassedObjectDiagnostic;
const hasProcedureActualCallArg = procedure_call_actual_traits.hasProcedureActualCallArg;
const hasProcedureActualExprArg = procedure_call_actual_traits.hasProcedureActualExprArg;
const hasExplicitInterfaceSensitiveCallArg = procedure_call_actual_traits.hasExplicitInterfaceSensitiveCallArg;
const hasExplicitInterfaceSensitiveExprArg = procedure_call_actual_traits.hasExplicitInterfaceSensitiveExprArg;
const hasKeywordActualCallArg = procedure_call_actual_traits.hasKeywordActualCallArg;
const resolvedProcedureSig = resolution.resolvedProcedureSig;
const sequenceAssociationAvailableElements = sequence_association.sequenceAssociationAvailableElements;
const getLowercaseMapPtr = sequence_association.getLowercaseMapPtr;

pub fn permitsLegacyArgumentMismatch(self: *context.Context) bool {
    return self.allow_argument_mismatch;
}

fn countCallExprArgs(args: []const ast.CallArg) usize {
    var count: usize = 0;
    for (args) |arg| {
        if (arg == .expr) count += 1;
    }
    return count;
}

fn currentProcedureSourceRef(self: *context.Context) ast.SourceRef {
    if (self.current_source) |src| return src;
    if (self.current_stmt) |stmt| {
        return .{
            .line = stmt.source_line,
            .column = stmt.source_column,
            .text = stmt.source_text,
        };
    }
    return .{};
}

pub fn checkImplicitExternalCallConsistencyForCall(
    self: *context.Context,
    name: []const u8,
    args: []const ast.CallArg,
) CheckError!void {
    const expr_count = countCallExprArgs(args);
    if (!shouldTrackImplicitExternalCall(self, name, expr_count)) return;
    const actuals = self.arena.alloc(context.Context.ImplicitCallArgSig, expr_count) catch return;
    var idx: usize = 0;
    for (args) |arg| {
        if (arg != .expr) continue;
        actuals[idx] = try implicitActualArgSig(self, arg.expr.value);
        idx += 1;
    }
    try checkImplicitExternalCallConsistency(self, name, actuals, currentProcedureSourceRef(self));
}

pub fn checkImplicitExternalCallConsistencyForExpr(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (!shouldTrackImplicitExternalCall(self, name, args.len)) return;
    const actuals = self.arena.alloc(context.Context.ImplicitCallArgSig, args.len) catch return;
    for (args, 0..) |arg, idx| {
        actuals[idx] = try implicitActualArgSig(self, arg);
    }
    try checkImplicitExternalCallConsistency(self, name, actuals, currentProcedureSourceRef(self));
}

fn shouldTrackImplicitExternalCall(self: *context.Context, name: []const u8, arg_count: usize) bool {
    if (resolve_symbols.hasDerivedType(self, name)) return false;
    if (resolve_symbols.lookupKnownProcedureSig(self, name) != null) return false;
    if (resolvedProcedureSig(self, name) != null) return false;
    if (procedure_interfaces.calleeHasVisibleExplicitInterface(self, name)) return false;
    if (procedure_interfaces.hasVisibleGenericInterface(self, name)) return false;
    if (leaf_helpers.lookupIntrinsicArity(self, name) != null) return false;
    if (semantic_intrinsics.arrayActualMode(name, arg_count) != null) return false;
    if (hasExplicitExternalDeclaration(self, name)) return false;
    if (hasStatementFunctionDefinition(self, name)) return false;
    if (resolve_symbols.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        if (sym.is_intrinsic) return false;
    }
    return true;
}

fn hasExplicitExternalDeclaration(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .external) continue;
        for (decl.external.names) |external_name| {
            if (std.ascii.eqlIgnoreCase(external_name, name)) return true;
        }
    }
    return false;
}

fn hasStatementFunctionDefinition(self: *context.Context, name: []const u8) bool {
    for (self.unit.stmts) |stmt| {
        if (stmt.node != .assignment) continue;
        const target = stmt.node.assignment.target;
        if (target.* != .call_or_subscript) continue;
        const call = target.call_or_subscript;
        if (!std.ascii.eqlIgnoreCase(call.name, name) or call.args.len == 0) continue;
        var all_identifiers = true;
        for (call.args) |arg| {
            if (arg.* == .identifier) continue;
            all_identifiers = false;
            break;
        }
        if (all_identifiers) return true;
    }
    return false;
}

fn checkImplicitExternalCallConsistency(
    self: *context.Context,
    name: []const u8,
    actuals: []const context.Context.ImplicitCallArgSig,
    call_source: ast.SourceRef,
) CheckError!void {
    const observed = findImplicitCallSigPtr(self, name);
    if (observed == null) {
        try recordImplicitCallSig(self, name, actuals, call_source);
        return;
    }
    const existing = observed.?;
    if (existing.args.len != actuals.len) {
        if (self.allow_argument_mismatch) return;
        emitImplicitObservedCallMismatch(self, call_source, existing.call_source, "wrong number of arguments");
        return error.InvalidArgumentCount;
    }
    const count = @min(existing.args.len, actuals.len);
    var idx: usize = 0;
    while (idx < count) : (idx += 1) {
        const previous = &existing.args[idx];
        const current = actuals[idx];
        if (previous.procedure_kind != null and current.procedure_kind != null and
            previous.procedure_kind.? != current.procedure_kind.?)
        {
            if (self.allow_argument_mismatch) return;
            emitImplicitObservedArgumentMismatch(self, current.source, previous.source, "Interface mismatch in dummy procedure");
            previous.mismatch_reported = true;
            return error.InvalidArgumentCount;
        }
        if (!implicitActualClassesCompatible(previous.*, current)) {
            if (self.allow_argument_mismatch) return;
            emitImplicitObservedArgumentMismatch(self, current.source, previous.source, "Rank mismatch in argument");
            previous.mismatch_reported = true;
            return error.InvalidArgumentCount;
        }
        if (!implicitActualTypesCompatible(previous.type_spec, current.type_spec)) {
            if (self.allow_argument_mismatch) return;
            emitImplicitObservedArgumentMismatch(self, current.source, previous.source, "Type mismatch in argument");
            previous.mismatch_reported = true;
            return error.InvalidArgumentCount;
        }
    }
}

fn implicitActualArgSig(
    self: *context.Context,
    expr: *ast.Expr,
) CheckError!context.Context.ImplicitCallArgSig {
    const type_spec = try resolve_expr.exprTypeSpec(self, expr);
    return .{
        .type_spec = type_spec,
        .actual_class = if (resolve_expr.exprRank(self, expr) == 0) .scalar else .sequence,
        .procedure_kind = implicitActualProcedureKind(self, expr),
        .can_sequence_associate = try implicitActualCanSequenceAssociate(self, expr, type_spec),
        .source = self.sourceForExpr(expr) orelse ast.SourceRef{},
    };
}

fn implicitActualProcedureKind(self: *context.Context, expr: *ast.Expr) ?ast.ProgramUnitKind {
    const name = switch (expr.*) {
        .identifier => |identifier| identifier,
        else => return null,
    };
    if (self.unit.kind == .function and
        (std.ascii.eqlIgnoreCase(name, self.unit.name) or
            (self.unit.result_name != null and std.ascii.eqlIgnoreCase(name, self.unit.result_name.?))))
    {
        return null;
    }
    if (resolve_symbols.lookupKnownProcedureSig(self, name)) |sig| {
        if (sig.kind == .function or sig.kind == .subroutine) return sig.kind;
    }
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return null;
    const kind = self.symbols.items[idx].kind;
    return switch (kind) {
        .function => .function,
        .subroutine => .subroutine,
        else => null,
    };
}

fn implicitActualCanSequenceAssociate(
    self: *context.Context,
    expr: *ast.Expr,
    type_spec: symbols.TypeSpec,
) CheckError!bool {
    if (type_spec.lowered_kind == .character) return false;
    return (try sequenceAssociationAvailableElements(self, expr)) != null;
}

fn implicitActualClassesCompatible(
    previous: context.Context.ImplicitCallArgSig,
    current: context.Context.ImplicitCallArgSig,
) bool {
    if (previous.actual_class == current.actual_class) return true;
    return previous.can_sequence_associate and current.can_sequence_associate;
}

fn findImplicitCallSigPtr(self: *context.Context, name: []const u8) ?*context.Context.ImplicitCallSig {
    if (getLowercaseMapPtr(context.Context.ImplicitCallSig, &self.implicit_call_sigs, name)) |sig| return sig;
    if (self.known_host_implicit_call_sigs) |host| {
        if (getLowercaseMapPtr(context.Context.ImplicitCallSig, host, name)) |sig| return sig;
    }
    const program = self.known_program_implicit_call_sigs orelse return null;
    return getLowercaseMapPtr(context.Context.ImplicitCallSig, program, name);
}

fn recordImplicitCallSig(
    self: *context.Context,
    name: []const u8,
    actuals: []const context.Context.ImplicitCallArgSig,
    call_source: ast.SourceRef,
) !void {
    const key = try leaf_helpers.lowerDup(self.arena, name);
    const owned = try self.arena.dupe(context.Context.ImplicitCallArgSig, actuals);
    try self.implicit_call_sigs.put(key, .{ .args = owned, .call_source = call_source });
}

fn implicitExternalCallAdvice() Advice {
    return .{
        .notes = &.{.{ .text = "calls to the same implicitly resolved external procedure must stay consistent across observed call sites" }},
        .helps = &.{.{ .text = "add an explicit interface or keep the actual argument counts, ranks, and types consistent" }},
    };
}

fn emitImplicitObservedArgumentMismatch(
    self: *context.Context,
    current: ast.SourceRef,
    previous: ast.SourceRef,
    message: []const u8,
) void {
    const advice = implicitExternalCallAdvice();
    if (previous.line != 0 and previous.column != 0) {
        const related = [_]ast.DeclSource{.{
            .line = previous.line,
            .column = previous.column,
            .text = previous.text,
        }};
        emitStructuredProcedureDiagnostic(
            self,
            .{
                .line = if (current.line == 0) 1 else current.line,
                .column = if (current.column == 0) 1 else current.column,
                .text = current.text,
            },
            catalog.semantic.invalid_argument_count.code,
            message,
            "implicit external actual conflicts here",
            advice.notes,
            advice.helps,
            related[0..],
            "previous implicit external actual here",
        );
        return;
    }
    self.setDiagnosticDetailed(
        if (current.line == 0) 1 else current.line,
        if (current.column == 0) 1 else current.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        current.text,
        advice.notes,
        advice.helps,
    );
}

fn emitImplicitObservedCallMismatch(
    self: *context.Context,
    current: ast.SourceRef,
    previous: ast.SourceRef,
    message: []const u8,
) void {
    const advice = implicitExternalCallAdvice();
    if (previous.line != 0 and previous.column != 0) {
        const related = [_]ast.DeclSource{.{
            .line = previous.line,
            .column = previous.column,
            .text = previous.text,
        }};
        emitStructuredProcedureDiagnostic(
            self,
            .{
                .line = if (current.line == 0) 1 else current.line,
                .column = if (current.column == 0) 1 else current.column,
                .text = current.text,
            },
            catalog.semantic.invalid_argument_count.code,
            message,
            "implicit external call conflicts here",
            advice.notes,
            advice.helps,
            related[0..],
            "previous implicit external call here",
        );
        return;
    }
    self.setDiagnosticDetailed(
        if (current.line == 0) 1 else current.line,
        if (current.column == 0) 1 else current.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        current.text,
        advice.notes,
        advice.helps,
    );
}

fn implicitActualTypesCompatible(previous: symbols.TypeSpec, current: symbols.TypeSpec) bool {
    if (previous.lowered_kind != current.lowered_kind) return false;
    if (previous.lowered_kind == .character) {
        return true;
    }
    if (previous.lowered_kind != .derived) return true;
    if (previous.derived_type_name == null or current.derived_type_name == null) return false;
    return std.ascii.eqlIgnoreCase(previous.derived_type_name.?, current.derived_type_name.?);
}
