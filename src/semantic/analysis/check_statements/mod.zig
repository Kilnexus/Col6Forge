const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const leaf_helpers = @import("leaf_helpers.zig");
const procedure_interfaces = @import("procedure_interfaces.zig");
const select_type_checks = @import("select_type.zig");
const allocate_checks = @import("allocate/mod.zig");
const procedure_calls = @import("procedure_calls.zig");
const expr_semantics = @import("expr_semantics.zig");
const abstract_expr_use = @import("abstract_expr_use.zig");
const assignment_diagnostics = @import("assignment_diagnostics.zig");
const statement_functions = @import("statement_functions.zig");
const data_stmt_checks = @import("data_stmt.zig");
const stmt_diagnostics = @import("diagnostics.zig");
const do_iterators = @import("do_iterators.zig");
const entry_constraints = @import("entry_constraints.zig");
const procedure_constraints = @import("procedure_constraints.zig");
const assumed_size = @import("../assumed_size.zig");
const statements_assignment = @import("statements_assignment.zig");
const statements_control = @import("statements_control.zig");
const statements_io = @import("statements_io.zig");

pub const CheckError = anyerror;
const emitCurrentStmtConstraint = stmt_diagnostics.emitCurrentStmtConstraint;
const emitExprConstraint = stmt_diagnostics.emitExprConstraint;

/// Shared dummy/actual argument type-compatibility predicate.
const dummyArgTypeCompatible = statements_assignment.dummyArgTypeCompatible;

pub fn checkStmt(self: *context.Context, stmt: ast.Stmt) CheckError!void {
    const prev_stmt = self.current_stmt;
    const prev_source = self.current_source;
    self.setCurrentStmt(stmt);
    defer self.current_stmt = prev_stmt;
    defer self.current_source = prev_source;
    return checkStmtNode(self, stmt.node);
}

fn rejectBlockDataAssignment(self: *context.Context, target: *ast.Expr) CheckError!void {
    if (target.* == .call_or_subscript) {
        return emitExprConstraint(self, target, "STATEMENT FUNCTION statement is not allowed inside of BLOCK DATA");
    }
    return emitExprConstraint(self, target, "Assignment statement is not allowed in BLOCK DATA; Unexpected assignment statement");
}

pub fn noteDoLoopStart(self: *context.Context, stmt: ast.Stmt) CheckError!void {
    return do_iterators.noteLoopStart(self, stmt, stmt.node.do_loop);
}

pub fn closeCompletedDoRanges(self: *context.Context, stmt: ast.Stmt) void {
    do_iterators.closeLoopRangesEndingAt(self, stmt);
}

pub fn checkStmtNode(self: *context.Context, node: ast.StmtNode) CheckError!void {
    if (self.unit.kind == .block_data) {
        switch (node) {
            .assignment => |assign| return rejectBlockDataAssignment(self, assign.target),
            else => {},
        }
    }
    switch (node) {
        .assignment => |assign| {
            try do_iterators.rejectActiveControlDefinition(self, assign.target);
            try statement_functions.validateAssignment(self, assign);
            try statement_functions.validateCalls(self, assign.value);
            try procedure_constraints.rejectNonPointerFunctionResultAssignment(self, assign.target);
            try statements_assignment.rejectProcedureNameAssignment(self, assign.target);
            if (statements_assignment.assignmentTargetHasNoImplicitType(self, assign.target)) return error.UnexpectedTypeDecl;
            if (assumed_size.exprNeedsExplicitLastUpperBound(self, assign.target)) {
                return assumed_size.emitExprDiagnostic(self, assign.target, "upper bound in the last dimension");
            }
            if (assumed_size.exprNeedsExplicitLastUpperBound(self, assign.value) or assumed_size.exprReferencesInvalidDimensions(self, assign.value)) {
                return assumed_size.emitExprDiagnostic(self, assign.value, "upper bound in the last dimension");
            }
            if (procedure_calls.isCurrentUnitAmbiguousResultRef(self, assign.target)) return error.DuplicateDeclaration;
            if (procedure_calls.procedurePointerExprSig(self, assign.target) != null and
                expr_semantics.isPointerTarget(self, assign.target))
            {
                const source = self.sourceForExpr(assign.target) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "Illegal assignment",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            const target_ty = try expr_semantics.checkExprType(self, assign.target, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            const value_ty = try expr_semantics.checkExprType(self, assign.value, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
                .defer_array_constructor_division_by_zero = true,
            });
            const target_spec = try resolve_expr.exprTypeSpec(self, assign.target);
            const value_spec = try resolve_expr.exprTypeSpec(self, assign.value);
            try statements_assignment.rejectAssignmentLiteralOverflow(self, assign.target, assign.value, target_spec);
            try abstract_expr_use.rejectNonpolymorphicAbstractExprUse(self, assign.target, error.AssignmentTypeMismatch);
            try abstract_expr_use.rejectNonpolymorphicAbstractExprUse(self, assign.value, error.AssignmentTypeMismatch);
            if (!expr_semantics.isAssignmentTarget(self, assign.target)) {
                self.setCurrentSource(self.sourceForExpr(assign.target));
                return error.AssignmentTypeMismatch;
            }
            if (procedure_constraints.pureProcedureAssignsImpureVariable(self, assign.target)) {
                return procedure_constraints.emitPureVariableDefinitionDiagnostic(self, assign.target);
            }
            try statements_assignment.rejectCharacterLiteralAssignmentConversion(self, assign.value, target_spec, value_spec);
            try statements_assignment.rejectMixedCharacterArrayConstructorLengths(self, assign.value, target_spec);
            const defined_assignment_compatible = expr_semantics.isDefinedAssignmentCompatible(self, assign.target, assign.value, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            if (!defined_assignment_compatible and assign.value.* == .call_or_subscript and
                std.ascii.eqlIgnoreCase(assign.value.call_or_subscript.name, "null") and
                assign.value.call_or_subscript.args.len <= 1)
            {
                return emitExprConstraint(self, assign.value, "NULL appears on right-hand side of assignment");
            }
            if (self.unit.pure and defined_assignment_compatible and procedure_constraints.pureProcedureUsesImpureDefinedAssignment(self)) {
                return emitExprConstraint(self, assign.target, "is not PURE");
            }
            if (procedure_constraints.pureProcedureReadsImpurePointerComponentValue(self, assign.value, value_spec)) {
                return emitExprConstraint(self, assign.value, "pure subprogram");
            }
            try statements_assignment.rejectInvalidPolymorphicIntrinsicAssignment(self, assign.target, target_spec, defined_assignment_compatible);
            if (!self.realloc_lhs) try statements_assignment.rejectAllocatablePolymorphicAssignment(self, assign.target, target_spec);
            if (target_spec.polymorphic and
                assign.value.* == .literal and
                assign.value.literal.kind == .string and
                literal_utils.parseBozDigits(assign.value.literal.text) != null)
            {
                return emitExprConstraint(self, assign.value, "BOZ literal constant at (1) cannot appear in this context");
            }
            if (statements_assignment.hollerithWithKindSelector(assign.value)) {
                return emitExprConstraint(self, assign.value, "Hollerith constant at (1) should be default kind");
            }
            if ((!intrinsicAssignmentTypeCompatible(self, target_ty, value_ty, target_spec, value_spec, assign.value)) and
                !defined_assignment_compatible)
            {
                if (assignment_diagnostics.emitTypeBoundResultConversion(self, assign.value)) {
                    return error.AssignmentTypeMismatch;
                }
                self.setCurrentSource(self.sourceForExpr(assign.value) orelse self.sourceForExpr(assign.target));
                return error.AssignmentTypeMismatch;
            }
            try statements_assignment.rejectStaticShapeMismatch(self, assign.target, assign.value);
        },
        .pointer_assignment => |assign| {
            if (assumed_size.exprNeedsExplicitLastUpperBound(self, assign.value) or assumed_size.exprReferencesInvalidDimensions(self, assign.value)) {
                return assumed_size.emitExprDiagnostic(self, assign.value, "upper bound in the last dimension");
            }
            if (statements_assignment.pointerAssignmentTargetIsAbstractInterfaceName(self, assign.target)) {
                const source = self.sourceForExpr(assign.target) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "is not a variable",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            const procedure_pointer_target = procedure_calls.procedurePointerExprSig(self, assign.target) != null;
            if (!procedure_pointer_target) {
                _ = try expr_semantics.checkExprType(self, assign.target, .{
                    .dummyArgTypeCompatible = dummyArgTypeCompatible,
                });
            }
            if (procedure_pointer_target) {
                if (assign.value.* == .call_or_subscript) {
                    for (assign.value.call_or_subscript.args) |arg| {
                        _ = expr_semantics.checkExprType(self, arg, .{
                            .dummyArgTypeCompatible = dummyArgTypeCompatible,
                        }) catch |err| {
                            if (!self.usesExplicitDiagnosticBag()) return err;
                            self.recordSemanticError(err);
                            continue;
                        };
                    }
                }
            } else {
                _ = try expr_semantics.checkExprType(self, assign.value, .{
                    .dummyArgTypeCompatible = dummyArgTypeCompatible,
                });
            }
            try abstract_expr_use.rejectNonpolymorphicAbstractExprUse(self, assign.target, error.AssignmentTypeMismatch);
            try abstract_expr_use.rejectNonpolymorphicAbstractExprUse(self, assign.value, error.AssignmentTypeMismatch);
            if (expr_semantics.exprUsesNonDefinableAlias(self, assign.target)) {
                const source = self.sourceForExpr(assign.target) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "in variable definition context",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            if (expr_semantics.protectedDefinitionProhibited(self, assign.target, true)) {
                return emitExprConstraint(self, assign.target, "is PROTECTED");
            }
            if (expr_semantics.exprRootIsIntentInNonpointerDummy(self, assign.target)) {
                const source = self.sourceForExpr(assign.target) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "in pointer association context",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            if (procedure_constraints.pureProcedureAssignsImpureVariable(self, assign.target)) {
                return procedure_constraints.emitPureVariableDefinitionDiagnostic(self, assign.target);
            }
            if (!expr_semantics.isPointerTarget(self, assign.target)) {
                const source = self.sourceForExpr(assign.target) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "Non-POINTER in pointer association context",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            if (!procedure_pointer_target) try statements_assignment.rejectVectorSubscriptPointerValue(self, assign.value);
            if (procedure_pointer_target) {
                try procedure_calls.validateProcedurePointerAssignmentValue(self, assign.value);
            } else if (!expr_semantics.isPointerValuedExpr(self, assign.value) and !expr_semantics.isAddressableDataTargetExpr(self, assign.value)) {
                const source = self.sourceForExpr(assign.value) orelse self.sourceForExpr(assign.target) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "Pointer assignment target is neither TARGET nor POINTER",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            if (expr_semantics.exprIsUseAssociatedProtected(self, assign.value) and
                !expr_semantics.isPointerValuedExpr(self, assign.value))
            {
                return emitExprConstraint(self, assign.value, "target has PROTECTED attribute");
            }
            if (procedure_constraints.pureProcedureUsesImpurePointerTarget(self, assign.value)) {
                return emitExprConstraint(self, assign.value, "Bad target");
            }
            try statements_assignment.rejectCharacterPointerLengthMismatch(self, assign.target, assign.value);
            try statements_assignment.rejectNullPointerMoldMismatch(self, assign.target, assign.value);
            try procedure_calls.rejectDefinitelyNoncontiguousPointerAssociation(self, assign.target, assign.value);
            try procedure_calls.checkProcedurePointerAssignmentCompatibility(self, assign.target, assign.value, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
        },
        .nullify => |nullify| {
            for (nullify.items) |item| {
                _ = try expr_semantics.checkExprType(self, item, .{
                    .dummyArgTypeCompatible = dummyArgTypeCompatible,
                });
                if (!expr_semantics.isPointerTarget(self, item)) {
                    self.setCurrentSource(self.sourceForExpr(item));
                    return error.AssignmentTypeMismatch;
                }
            }
        },
        .associate_block => |associate| {
            try select_type_checks.checkAssociateBlock(self, associate, .{
                .checkStmt = checkStmt,
                .checkExprType = expr_semantics.checkExprType,
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
        },
        .select_type_block => |select_type| {
            try select_type_checks.checkSelectTypeBlock(self, select_type, .{
                .checkStmt = checkStmt,
                .checkExprType = expr_semantics.checkExprType,
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
        },
        .orphan_select_type_clause => |clause| {
            const message = switch (clause.kind) {
                .type_is => "Unexpected TYPE IS statement",
                .class_is => "Syntax error in CLASS IS",
                .class_default => "Unexpected CLASS DEFAULT statement",
            };
            const stmt = self.current_stmt orelse return error.UnexpectedToken;
            self.setDiagnostic(
                if (stmt.source_line == 0) 1 else stmt.source_line,
                if (stmt.source_column == 0) 1 else stmt.source_column,
                catalog.parser.unexpected_token.code,
                message,
                stmt.source_text,
            );
            return error.UnexpectedToken;
        },
        .assign_label => |assign| {
            _ = std.fmt.parseInt(i64, assign.label, 10) catch return error.InvalidLabelValue;
            const idx = resolve_symbols.findSymbolIndex(self, assign.target) orelse return error.AssignmentTypeMismatch;
            const sym = self.symbols.items[idx];
            if (sym.loweredKind() != .integer or sym.dims.len != 0) return error.AssignmentTypeMismatch;
        },
        .use_stmt => |use_stmt| {
            if (use_stmt.syntax_error_message) |message| {
                self.setDiagnostic(
                    if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
                    if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
                    catalog.parser.unexpected_token.code,
                    message,
                    use_stmt.source.text,
                );
                return error.UnexpectedToken;
            }
            if (std.ascii.eqlIgnoreCase(use_stmt.module_name, self.unit.name) or procedure_calls.currentUnitConflictsWithPreludeProcedure(self, self.unit.name)) {
                self.setDiagnostic(
                    if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
                    if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
                    catalog.semantic.duplicate_declaration.code,
                    "is also the name of the current program unit",
                    use_stmt.source.text,
                );
                return error.DuplicateDeclaration;
            }
        },
        .call => |call| {
            const call_idx = resolve_symbols.findSymbolIndex(self, call.name);
            self.setCurrentSource(if (call.source.line != 0) call.source else null);
            if (self.unit.kind == .program and std.ascii.eqlIgnoreCase(call.name, self.unit.name)) {
                const header_source = self.unit.source;
                const header_message = std.fmt.allocPrint(
                    self.arena,
                    "Global name '{s}' at (1) conflicts with a procedure name",
                    .{self.unit.name},
                ) catch "Global name conflicts with a procedure name";
                self.setDiagnostic(
                    if (header_source.line == 0) 1 else header_source.line,
                    if (header_source.column == 0) 1 else header_source.column,
                    catalog.semantic.duplicate_declaration.code,
                    header_message,
                    header_source.text,
                );
                const call_source = self.current_source orelse ast.SourceRef{};
                const call_message = std.fmt.allocPrint(
                    self.arena,
                    "Symbol '{s}' at (1) is the name of the main program and cannot be called",
                    .{call.name},
                ) catch "cannot call the main program";
                self.setDiagnostic(
                    if (call_source.line == 0) 1 else call_source.line,
                    if (call_source.column == 0) 1 else call_source.column,
                    catalog.semantic.duplicate_declaration.code,
                    call_message,
                    call_source.text,
                );
                return error.DuplicateDeclaration;
            }
            if (statements_control.isCoarrayCollectiveName(call.name)) {
                const source = self.current_source orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_argument_count.code,
                    "Coarrays disabled at (1), use '-fcoarray=' to enable",
                    source.text,
                );
                return error.InvalidArgumentCount;
            }
            if (call.binding_base) |base| {
                try expr_semantics.checkExpr(self, base, .{
                    .dummyArgTypeCompatible = dummyArgTypeCompatible,
                });
                for (call.args) |arg| {
                    switch (arg) {
                        .expr => |actual| try expr_semantics.checkExpr(self, actual.value, .{
                            .dummyArgTypeCompatible = dummyArgTypeCompatible,
                        }),
                        .alt_return => |label| try leaf_helpers.checkCallAltReturnLabel(self, label),
                    }
                }
                const base_spec = try resolve_expr.exprTypeSpec(self, base);
                if (base_spec.lowered_kind != .derived) return error.InvalidArgumentCount;
                const derived_name = base_spec.derived_type_name orelse return error.InvalidArgumentCount;
                if (resolve_symbols.lookupDerivedComponent(self, derived_name, call.name)) |component| {
                    if (!component.procedure) return error.InvalidArgumentCount;
                    return procedure_calls.checkProcedureComponent(self, base, component, procedure_calls.collectCallExprArgsScratch(self, call.args), true, .{
                        .dummyArgTypeCompatible = dummyArgTypeCompatible,
                    });
                }
                const binding = resolve_symbols.lookupDerivedBinding(self, derived_name, call.name) orelse return error.InvalidArgumentCount;
                if (!resolve_symbols.bindingAccessibleFromCurrentUnit(self, binding)) {
                    return procedure_calls.emitNamedProcedureDiagnostic(self, call.name, error.InvalidArgumentCount, "type-bound procedure is PRIVATE");
                }
                return procedure_calls.checkTypeBoundProcedureComponent(self, base, binding, procedure_calls.collectCallExprArgsScratch(self, call.args), true, .{
                    .dummyArgTypeCompatible = dummyArgTypeCompatible,
                });
            }
            const matched_generic_sig = procedure_interfaces.matchedVisibleGenericSigForCallArgs(self, call.name, call.args);
            try procedure_calls.checkCallReference(
                self,
                call.name,
                procedure_interfaces.callHasDerivedActuals(self, call.args),
                matched_generic_sig,
            );
            try procedure_calls.rejectImpureIntrinsicCall(self, call.name);
            if (procedure_constraints.shouldRejectNonRecursiveCurrentProcedureCall(self, call.name)) {
                self.setDiagnostic(
                    if (call.source.line == 0) 1 else call.source.line,
                    if (call.source.column == 0) 1 else call.source.column,
                    catalog.semantic.invalid_argument_count.code,
                    "Procedure is not RECURSIVE",
                    call.source.text,
                );
                return error.InvalidArgumentCount;
            }
            if (procedure_interfaces.isAbstractInterfaceProcedure(self, call.name)) {
                return procedure_calls.emitNamedProcedureDiagnostic(self, call.name, error.InvalidArgumentCount, "must not be referenced");
            }
            try expr_semantics.checkSpecialCallConstraints(self, call.name, procedure_calls.collectCallExprArgsScratch(self, call.args));
            try procedure_calls.checkIntrinsicCallConstraintsForCallArgs(self, call.name, call.args);
            try procedure_calls.checkExplicitInterfaceRequirementForCallArgs(self, call.name, call.args, call_idx);
            try procedure_calls.checkKnownProcedureCallArity(
                self,
                call.name,
                matched_generic_sig,
                procedure_calls.countCallExprArgs(call.args),
                procedure_calls.countCallAltReturnArgs(call.args),
                true,
                call_idx,
            );
            try procedure_calls.checkProcedureActualArgsForCall(self, call.name, call.args, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            try statements_control.rejectElementalCallRankMismatch(self, call.name, call.args);
            for (call.args) |arg| {
                switch (arg) {
                    .expr => |actual| try expr_semantics.checkExpr(self, actual.value, .{
                        .dummyArgTypeCompatible = dummyArgTypeCompatible,
                    }),
                    .alt_return => |label| try leaf_helpers.checkCallAltReturnLabel(self, label),
                }
            }
        },
        .write => |write| try statements_io.checkWrite(self, write),
        .read => |read| try statements_io.checkRead(self, read),
        .rewind => |rewind| {
            try expr_semantics.checkExpr(self, rewind.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (rewind.iomsg) |iomsg_expr| try statements_io.validateIomsgSpecifier(self, iomsg_expr);
        },
        .backspace => |backspace| {
            try expr_semantics.checkExpr(self, backspace.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (backspace.iomsg) |iomsg_expr| try statements_io.validateIomsgSpecifier(self, iomsg_expr);
        },
        .endfile => |endfile| {
            try expr_semantics.checkExpr(self, endfile.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (endfile.iomsg) |iomsg_expr| try statements_io.validateIomsgSpecifier(self, iomsg_expr);
        },
        .flush => |flush_stmt| {
            try expr_semantics.checkExpr(self, flush_stmt.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (flush_stmt.iomsg) |iomsg_expr| try statements_io.validateIomsgSpecifier(self, iomsg_expr);
        },
        .wait => |wait_stmt| {
            if (wait_stmt.unit) |unit_expr| {
                try expr_semantics.checkExpr(self, unit_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            }
            if (wait_stmt.iomsg) |iomsg_expr| try statements_io.validateIomsgSpecifier(self, iomsg_expr);
        },
        .open => |open_stmt| try statements_io.checkOpen(self, open_stmt),
        .inquire => |inq| try statements_io.checkInquire(self, inq),
        .close => |cls| try statements_io.checkClose(self, cls),
        .allocate => |allocate| {
            try allocate_checks.checkAllocateStmt(self, allocate, .{
                .checkExprType = expr_semantics.checkExprType,
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
                .resolvedKindFor = expr_semantics.resolvedKindFor,
                .symbolIndexForResolvedCall = expr_semantics.symbolIndexForResolvedCall,
                .identifierRequiresArgumentList = procedure_calls.identifierRequiresArgumentList,
            });
        },
        .deallocate => |deallocate| {
            try allocate_checks.checkDeallocateStmt(self, deallocate, .{
                .checkExprType = expr_semantics.checkExprType,
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
                .resolvedKindFor = expr_semantics.resolvedKindFor,
                .symbolIndexForResolvedCall = expr_semantics.symbolIndexForResolvedCall,
                .identifierRequiresArgumentList = procedure_calls.identifierRequiresArgumentList,
            });
        },
        .data => |data| {
            for (data.inits) |init| {
                try data_stmt_checks.checkDataInit(self, init);
                try expr_semantics.checkExpr(self, init.target, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                try expr_semantics.checkExpr(self, init.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            }
        },
        .format => {
            if (self.unit.kind == .block_data) {
                return stmt_diagnostics.emitCurrentStmtConstraint(self, "FORMAT statement is not allowed inside of BLOCK DATA");
            }
            if (self.current_stmt == null or self.current_stmt.?.label == null) {
                return error.InvalidFormatStatement;
            }
        },
        .arith_if => |arith| try expr_semantics.checkExpr(self, arith.condition, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }),
        .pause => {},
        .stop => {},
        .do_loop => |loop| {
            try do_iterators.validateConcurrentHeader(self, loop);
            try do_iterators.rejectActiveControlNameDefinition(self, loop.var_name);
            const loop_idx = resolve_symbols.findSymbolIndex(self, loop.var_name) orelse return error.UnknownSymbol;
            const loop_sym = self.symbols.items[loop_idx];
            var loop_target = ast.Expr{ .identifier = loop.var_name };
            if (!expr_semantics.isAssignmentTarget(self, &loop_target)) return error.AssignmentTypeMismatch;
            if (expr_semantics.exprRootIsIntentInNonpointerDummy(self, &loop_target)) {
                return emitCurrentStmtConstraint(self, "INTENT(IN) dummy cannot be used as a DO variable");
            }
            if (procedure_constraints.pureProcedureAssignsImpureVariable(self, &loop_target)) {
                return procedure_constraints.emitPureVariableDefinitionDiagnostic(self, &loop_target);
            }
            const loop_kind = loop_sym.loweredKind();
            const allow_legacy_numeric_do = self.dialect == .f77_legacy and loop_sym.dims.len == 0 and statements_control.isLegacyDialectDoControlKind(loop_kind);
            if ((loop_kind != .integer or loop_sym.dims.len != 0) and !allow_legacy_numeric_do) {
                return emitCurrentStmtConstraint(self, "DO variable must be a scalar INTEGER");
            }
            const start_ty = expr_semantics.checkExprType(self, loop.start, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }) catch |err| {
                // The count already failed to type; gfortran reports the failed
                // conversion for the unknown bound as well.
                if (self.hasDiagnostic()) return emitExprConstraint(self, loop.start, "Cannot convert UNKNOWN to INTEGER");
                return err;
            };
            const end_ty = expr_semantics.checkExprType(self, loop.end, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }) catch |err| {
                if (self.hasDiagnostic()) return emitExprConstraint(self, loop.end, "Cannot convert UNKNOWN to INTEGER");
                return err;
            };
            if (self.dialect == .f77_legacy) {
                if (!statements_control.isLegacyDialectDoControlKind(start_ty)) {
                    return emitExprConstraint(self, loop.start, "DO start must be numeric under -std=f77");
                }
                if (!statements_control.isLegacyDialectDoControlKind(end_ty)) {
                    return emitExprConstraint(self, loop.end, "DO end must be numeric under -std=f77");
                }
            } else {
                if (start_ty != .integer) {
                    return emitExprConstraint(self, loop.start, "DO start must be INTEGER");
                }
                if (end_ty != .integer) {
                    return emitExprConstraint(self, loop.end, "DO end must be INTEGER");
                }
            }
            if (loop.step) |step| {
                const step_ty = try expr_semantics.checkExprType(self, step, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                if (self.dialect == .f77_legacy) {
                    if (!statements_control.isLegacyDialectDoControlKind(step_ty)) {
                        return emitExprConstraint(self, step, "DO step must be numeric under -std=f77");
                    }
                } else if (step_ty != .integer) {
                    return emitExprConstraint(self, step, "DO step must be INTEGER");
                }
                if (try resolve_const.evalConst(self, step)) |value| {
                    switch (value) {
                        .integer => |v| if (v == 0) {
                            return emitExprConstraint(self, step, "DO step must not be zero");
                        },
                        .real => |v| if (v.value == 0.0) {
                            return emitExprConstraint(self, step, "DO step must not be zero");
                        },
                        else => {},
                    }
                }
            }
            if (loop_sym.loweredKind() == .integer) {
                const kind_bytes = loop_sym.type_spec.kind_value orelse 4;
                try statements_control.rejectDoControlValueOverflow(self, loop.start, kind_bytes);
                try statements_control.rejectDoControlValueOverflow(self, loop.end, kind_bytes);
                if (loop.step) |step| try statements_control.rejectDoControlValueOverflow(self, step, kind_bytes);
            }
        },
        .do_while => |loop| try expr_semantics.checkLogicalConditionExpr(self, loop.condition, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }),
        .do_infinite => {},
        .goto => {},
        .computed_goto => |cg| try expr_semantics.checkExpr(self, cg.selector, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }),
        .assigned_goto => |gt| {
            if (!statements_io.unitAssignsStatementLabel(self, gt.var_name)) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Variable '{s}' at (1) has not been assigned a target label",
                    .{gt.var_name},
                ) catch "Variable has not been assigned a target label";
                return emitCurrentStmtConstraint(self, message);
            }
        },
        .if_single => |ifs| {
            try expr_semantics.checkLogicalConditionExpr(self, ifs.condition, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (ifs.stmt.* == .if_single or ifs.stmt.* == .if_block) {
                return error.InvalidLogicalIfNesting;
            }
            try checkStmtNode(self, ifs.stmt.*);
        },
        .if_block => |ifb| {
            try expr_semantics.checkLogicalConditionExpr(self, ifb.condition, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            for (ifb.then_stmts) |inner| try checkStmt(self, inner);
            for (ifb.else_stmts) |inner| try checkStmt(self, inner);
        },
        .where_stmt => |where| {
            try expr_semantics.checkLogicalConditionExpr(self, where.mask, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            const target_ty = try expr_semantics.checkExprType(self, where.target, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            const value_ty = try expr_semantics.checkExprType(self, where.value, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            const target_spec = try resolve_expr.exprTypeSpec(self, where.target);
            const value_spec = try resolve_expr.exprTypeSpec(self, where.value);
            if (!expr_semantics.isAssignmentTarget(self, where.target)) {
                self.setCurrentSource(self.sourceForExpr(where.target));
                return error.AssignmentTypeMismatch;
            }
            try statements_assignment.rejectCharacterLiteralAssignmentConversion(self, where.value, target_spec, value_spec);
            const defined_assignment_compatible = expr_semantics.isDefinedAssignmentCompatible(self, where.target, where.value, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            if (defined_assignment_compatible) {
                if (resolve_symbols.lookupKnownProcedureSig(self, "assignment(=)")) |sig| {
                    if (!sig.elemental) {
                        return emitExprConstraint(self, where.value, "Non-ELEMENTAL user-defined assignment in WHERE");
                    }
                }
            }
            if ((!intrinsicAssignmentTypeCompatible(self, target_ty, value_ty, target_spec, value_spec, where.value)) and
                !defined_assignment_compatible)
            {
                self.setCurrentSource(self.sourceForExpr(where.value) orelse self.sourceForExpr(where.target));
                return error.AssignmentTypeMismatch;
            }
        },
        .ret => |ret| {
            if (ret.value) |value| try expr_semantics.checkExpr(self, value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        },
        .cont => {},
        .entry => |entry| try entry_constraints.validate(self, entry),
    }
}

fn intrinsicAssignmentTypeCompatible(
    self: *context.Context,
    target_ty: ast.TypeKind,
    value_ty: ast.TypeKind,
    target_spec: symbols.TypeSpec,
    value_spec: symbols.TypeSpec,
    value_expr: *ast.Expr,
) bool {
    // Hollerith constants may be assigned to non-character intrinsic targets
    // as a legacy extension with an implementation-defined result.
    if (target_ty != .character and statements_assignment.isHollerithLiteral(value_expr)) {
        statements_assignment.emitHollerithAssignmentWarnings(self, value_expr, target_ty) catch return false;
        return true;
    }
    // Unlimited polymorphic targets (CLASS(*)) accept any intrinsic value; the
    // dynamic type is established at run time by the assignment itself.
    if (target_spec.polymorphic and target_spec.derived_type_name == null) return true;
    const logical_integer_extension =
        (target_ty == .logical and value_ty == .integer) or
        (target_ty == .integer and value_ty == .logical);
    if (!logical_integer_extension and !expr_semantics.isAssignmentCompatible(target_ty, value_ty)) return false;

    if (target_spec.polymorphic or value_spec.polymorphic) {
        return dummyArgTypeCompatible(self, target_spec, value_spec);
    }

    if (target_spec.lowered_kind == .derived or value_spec.lowered_kind == .derived) {
        return dummyArgTypeCompatible(self, target_spec, value_spec);
    }

    return true;
}
