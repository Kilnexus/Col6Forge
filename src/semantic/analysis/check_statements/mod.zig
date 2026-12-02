const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const spelling = @import("../spelling.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const leaf_helpers = @import("leaf_helpers.zig");
const procedure_interfaces = @import("procedure_interfaces.zig");
const select_type_checks = @import("select_type.zig");
const allocate_checks = @import("allocate/mod.zig");
const procedure_calls = @import("procedure_calls.zig");
const expr_semantics = @import("expr_semantics.zig");
const abstract_expr_use = @import("abstract_expr_use.zig");
const assignment_diagnostics = @import("assignment_diagnostics.zig");
const static_shapes = @import("static_shapes.zig");
const statement_functions = @import("statement_functions.zig");
const data_stmt_checks = @import("data_stmt.zig");
const derived_io = @import("derived_io.zig");
const stmt_diagnostics = @import("diagnostics.zig");
const do_iterators = @import("do_iterators.zig");
const entry_constraints = @import("entry_constraints.zig");
const procedure_constraints = @import("procedure_constraints.zig");
const assumed_size = @import("../assumed_size.zig");
const decl_scan = @import("../decl_scan.zig");

pub const CheckError = anyerror;
const emitCurrentStmtConstraint = stmt_diagnostics.emitCurrentStmtConstraint;
const emitExprConstraint = stmt_diagnostics.emitExprConstraint;

pub fn checkStmt(self: *context.Context, stmt: ast.Stmt) CheckError!void {
    const prev_stmt = self.current_stmt;
    const prev_source = self.current_source;
    self.setCurrentStmt(stmt);
    defer self.current_stmt = prev_stmt;
    defer self.current_source = prev_source;
    return checkStmtNode(self, stmt.node);
}

pub fn noteDoLoopStart(self: *context.Context, stmt: ast.Stmt) CheckError!void {
    return do_iterators.noteLoopStart(self, stmt, stmt.node.do_loop);
}

pub fn closeCompletedDoRanges(self: *context.Context, stmt: ast.Stmt) void {
    do_iterators.closeLoopRangesEndingAt(self, stmt);
}

pub fn checkStmtNode(self: *context.Context, node: ast.StmtNode) CheckError!void {
    switch (node) {
        .assignment => |assign| {
            if (self.unit.kind == .block_data) {
                if (assign.target.* == .call_or_subscript) {
                    return emitExprConstraint(self, assign.target, "STATEMENT FUNCTION statement is not allowed inside of BLOCK DATA");
                }
                return emitExprConstraint(self, assign.target, "Assignment statement is not allowed in BLOCK DATA; Unexpected assignment statement");
            }
            try do_iterators.rejectActiveControlDefinition(self, assign.target);
            try statement_functions.validateAssignment(self, assign);
            try statement_functions.validateCalls(self, assign.value);
            try procedure_constraints.rejectNonPointerFunctionResultAssignment(self, assign.target);
            try rejectProcedureNameAssignment(self, assign.target);
            if (assignmentTargetHasNoImplicitType(self, assign.target)) return error.UnexpectedTypeDecl;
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
            try rejectAssignmentLiteralOverflow(self, assign.target, assign.value, target_spec);
            try abstract_expr_use.rejectNonpolymorphicAbstractExprUse(self, assign.target, error.AssignmentTypeMismatch);
            try abstract_expr_use.rejectNonpolymorphicAbstractExprUse(self, assign.value, error.AssignmentTypeMismatch);
            if (!expr_semantics.isAssignmentTarget(self, assign.target)) {
                self.setCurrentSource(self.sourceForExpr(assign.target));
                return error.AssignmentTypeMismatch;
            }
            if (procedure_constraints.pureProcedureAssignsImpureVariable(self, assign.target)) {
                return procedure_constraints.emitPureVariableDefinitionDiagnostic(self, assign.target);
            }
            try rejectCharacterLiteralAssignmentConversion(self, assign.value, target_spec, value_spec);
            try rejectMixedCharacterArrayConstructorLengths(self, assign.value, target_spec);
            const defined_assignment_compatible = expr_semantics.isDefinedAssignmentCompatible(self, assign.target, assign.value, .{
                .dummyArgTypeCompatible = dummyArgTypeCompatible,
            });
            if (self.unit.pure and defined_assignment_compatible and procedure_constraints.pureProcedureUsesImpureDefinedAssignment(self)) {
                return emitExprConstraint(self, assign.target, "is not PURE");
            }
            if (procedure_constraints.pureProcedureReadsImpurePointerComponentValue(self, assign.value, value_spec)) {
                return emitExprConstraint(self, assign.value, "pure subprogram");
            }
            try rejectInvalidPolymorphicIntrinsicAssignment(self, assign.target, target_spec, defined_assignment_compatible);
            if (!self.realloc_lhs) try rejectAllocatablePolymorphicAssignment(self, assign.target, target_spec);
            if (target_spec.polymorphic and
                assign.value.* == .literal and
                assign.value.literal.kind == .string and
                literal_utils.parseBozDigits(assign.value.literal.text) != null)
            {
                return emitExprConstraint(self, assign.value, "BOZ literal constant at (1) cannot appear in this context");
            }
            if (hollerithWithKindSelector(assign.value)) {
                return emitExprConstraint(self, assign.value, "Hollerith constant at (1) should be default kind");
            }
            if ((!intrinsicAssignmentTypeCompatible(self, target_ty, value_ty, target_spec, value_spec)) and
                !defined_assignment_compatible)
            {
                if (assignment_diagnostics.emitTypeBoundResultConversion(self, assign.value)) {
                    return error.AssignmentTypeMismatch;
                }
                self.setCurrentSource(self.sourceForExpr(assign.value) orelse self.sourceForExpr(assign.target));
                return error.AssignmentTypeMismatch;
            }
            try rejectStaticShapeMismatch(self, assign.target, assign.value);
        },
        .pointer_assignment => |assign| {
            if (assumed_size.exprNeedsExplicitLastUpperBound(self, assign.value) or assumed_size.exprReferencesInvalidDimensions(self, assign.value)) {
                return assumed_size.emitExprDiagnostic(self, assign.value, "upper bound in the last dimension");
            }
            if (pointerAssignmentTargetIsAbstractInterfaceName(self, assign.target)) {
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
            if (!procedure_pointer_target) try rejectVectorSubscriptPointerValue(self, assign.value);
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
            try rejectCharacterPointerLengthMismatch(self, assign.target, assign.value);
            try rejectNullPointerMoldMismatch(self, assign.target, assign.value);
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
            if (isCoarrayCollectiveName(call.name)) {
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
            try rejectElementalCallRankMismatch(self, call.name, call.args);
            for (call.args) |arg| {
                switch (arg) {
                    .expr => |actual| try expr_semantics.checkExpr(self, actual.value, .{
                        .dummyArgTypeCompatible = dummyArgTypeCompatible,
                    }),
                    .alt_return => |label| try leaf_helpers.checkCallAltReturnLabel(self, label),
                }
            }
        },
        .write => |write| {
            try expr_semantics.checkExpr(self, write.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            try validateIomsgControls(self, write.controls);
            try leaf_helpers.checkDataTransferUnit(self, write.unit);
            if (write.unit.* == .literal and write.unit.literal.kind == .string) {
                return emitExprConstraint(self, write.unit, "Invalid form of WRITE statement; the internal file unit must be a variable");
            }
            try leaf_helpers.checkFormatSpec(self, write.format);
            try checkFormatLabelReference(self, write.format);
            if (write.rec) |rec| try expr_semantics.checkExpr(self, rec, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            for (write.args) |arg| {
                try rejectConstantEvaluationFailureInExpr(self, arg);
                if (!self.allow_invalid_boz and
                    arg.* == .literal and arg.literal.kind == .string and
                    literal_utils.parseBozDigits(arg.literal.text) != null)
                {
                    return emitExprConstraint(self, arg, "BOZ literal constant cannot appear in an output IO list");
                }
                if (assumed_size.exprReferencesInvalidDimensions(self, arg)) {
                    return emitExprConstraint(self, arg, "has no IMPLICIT type; the symbol has no type");
                }
                if (arg.* == .identifier and writeItemNamesProcedure(self, arg.identifier)) {
                    return emitExprConstraint(self, arg, "Procedure name at (1) is not a floating constant; a procedure reference needs an argument list");
                }
                try expr_semantics.checkExpr(self, arg, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                try derived_io.rejectProcedurePointerComponent(self, arg);
                try derived_io.rejectAllocatableComponent(self, arg);
                try derived_io.rejectPolymorphic(self, arg);
                try derived_io.rejectInaccessiblePrivateComponent(self, arg);
            }
            if (write.iostat) |io| {
                try expr_semantics.checkExpr(self, io, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                try rejectProtectedOutputSpecifier(self, io);
            }
            try rejectProtectedIoControls(self, write.controls);
            for (write.controls) |ctrl| if (ctrl.name == null or !std.ascii.eqlIgnoreCase(ctrl.name.?, "NML"))
                try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            try validateDataTransferPosControls(self, write.unit, write.rec, write.controls);
            try leaf_helpers.rejectNamedIoControl(self, write.controls, "END", "END tag is not allowed in output statement");
            try leaf_helpers.checkAdvanceControls(self, write.controls);
            try leaf_helpers.checkDataTransferAsyncControls(self, write.controls);
            try leaf_helpers.checkNamedDefaultCharacterControls(self, write.controls, &.{ "BLANK", "DELIM", "PAD", "ROUND", "SIGN" });
        },
        .read => |read| {
            try expr_semantics.checkExpr(self, read.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            try validateIomsgControls(self, read.controls);
            try leaf_helpers.checkDataTransferUnit(self, read.unit);
            try leaf_helpers.checkFormatSpec(self, read.format);
            try checkFormatLabelReference(self, read.format);
            try leaf_helpers.checkReadFormatPositiveWidths(self, read.format);
            if (read.rec) |rec| try expr_semantics.checkExpr(self, rec, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            for (read.args) |arg| {
                try rejectReadListItemDefinition(self, arg);
                try do_iterators.rejectActiveControlDefinition(self, arg);
                if (assumed_size.exprReferencesInvalidDimensions(self, arg)) {
                    return emitExprConstraint(self, arg, "has no IMPLICIT type; the symbol has no type");
                }
                if (arg.* == .identifier and writeItemNamesProcedure(self, arg.identifier)) {
                    return emitExprConstraint(self, arg, "Procedure name at (1) is not a floating constant; a procedure reference needs an argument list");
                }
                try expr_semantics.checkExpr(self, arg, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                try derived_io.rejectProcedurePointerComponent(self, arg);
                try derived_io.rejectAllocatableComponent(self, arg);
                try derived_io.rejectPolymorphic(self, arg);
                try derived_io.rejectInaccessiblePrivateComponent(self, arg);
            }
            if (read.iostat) |io| {
                try do_iterators.rejectActiveControlDefinition(self, io);
                try expr_semantics.checkExpr(self, io, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            }
            for (read.controls) |ctrl| if (ctrl.name == null or !std.ascii.eqlIgnoreCase(ctrl.name.?, "NML")) {
                if (ctrl.name) |name| if (leaf_helpers.textInSet(name, &.{ "IOSTAT", "SIZE" })) try do_iterators.rejectActiveControlDefinition(self, ctrl.value);
                try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            };
            try leaf_helpers.checkAdvanceControls(self, read.controls);
            try leaf_helpers.checkDataTransferAsyncControls(self, read.controls);
            try leaf_helpers.checkNamedDefaultCharacterControls(self, read.controls, &.{ "BLANK", "DELIM", "PAD", "ROUND", "SIGN" });
        },
        .rewind => |rewind| {
            try expr_semantics.checkExpr(self, rewind.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (rewind.iomsg) |iomsg_expr| try validateIomsgSpecifier(self, iomsg_expr);
        },
        .backspace => |backspace| {
            try expr_semantics.checkExpr(self, backspace.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (backspace.iomsg) |iomsg_expr| try validateIomsgSpecifier(self, iomsg_expr);
        },
        .endfile => |endfile| {
            try expr_semantics.checkExpr(self, endfile.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (endfile.iomsg) |iomsg_expr| try validateIomsgSpecifier(self, iomsg_expr);
        },
        .flush => |flush_stmt| {
            try expr_semantics.checkExpr(self, flush_stmt.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (flush_stmt.iomsg) |iomsg_expr| try validateIomsgSpecifier(self, iomsg_expr);
        },
        .wait => |wait_stmt| {
            if (wait_stmt.unit) |unit_expr| {
                try expr_semantics.checkExpr(self, unit_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            }
            if (wait_stmt.iomsg) |iomsg_expr| try validateIomsgSpecifier(self, iomsg_expr);
        },
        .open => |open_stmt| {
            try expr_semantics.checkExpr(self, open_stmt.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            try validateIomsgControls(self, open_stmt.controls);
            if (open_stmt.newunit) |newunit_expr| {
                try expr_semantics.checkExpr(self, newunit_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                try rejectProtectedOutputSpecifier(self, newunit_expr);
                const newunit_spec = try resolve_expr.exprTypeSpec(self, newunit_expr);
                if (newunit_spec.lowered_kind != .integer or resolve_expr.exprRank(self, newunit_expr) != 0) {
                    return emitExprConstraint(self, newunit_expr, "NEWUNIT specifier must be an INTEGER scalar variable");
                }
                if (open_stmt.file == null and !openStatusIsScratch(open_stmt.status)) {
                    return stmt_diagnostics.emitCurrentStmtConstraint(self, "NEWUNIT specifier must have either FILE or STATUS='SCRATCH' provided");
                }
            }
            if (open_stmt.status) |status_expr| {
                try expr_semantics.checkExpr(self, status_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                const status_spec = try resolve_expr.exprTypeSpec(self, status_expr);
                if (status_spec.lowered_kind != .character) {
                    return stmt_diagnostics.emitCurrentStmtConstraint(self, "STATUS= specifier must be of type CHARACTER");
                }
                if (leaf_helpers.controlLiteralText(status_expr)) |status_text| {
                    const needs_file = leaf_helpers.textInSet(status_text, &.{ "NEW", "OLD", "REPLACE" });
                    const warning_message: ?[]const u8 = if (needs_file and open_stmt.file == null)
                        "no FILE specifier is present"
                    else if (std.ascii.eqlIgnoreCase(status_text, "SCRATCH") and open_stmt.file != null)
                        "cannot have the value SCRATCH if a FILE specifier is present"
                    else
                        null;
                    if (warning_message) |message| {
                        const source = self.current_source orelse ast.SourceRef{};
                        self.setDiagnosticStructuredWithSeverity(
                            if (source.line == 0) 1 else source.line,
                            if (source.column == 0) 1 else source.column,
                            catalog.semantic.invalid_io_control_value.code,
                            message,
                            source.text,
                            .warning,
                            "",
                            &.{},
                            &.{},
                            &.{},
                        );
                    }
                } else {
                    return stmt_diagnostics.emitCurrentStmtConstraint(self, "STATUS specifier in OPEN statement");
                }
            }
            if (open_stmt.recl) |recl| {
                try expr_semantics.checkExpr(self, recl, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                const recl_spec = try resolve_expr.exprTypeSpec(self, recl);
                if (recl_spec.lowered_kind != .integer or resolve_expr.exprRank(self, recl) != 0) {
                    return stmt_diagnostics.emitCurrentStmtConstraint(self, "RECL= specifier must be of type INTEGER");
                }
                if (try resolve_const.evalConst(self, recl)) |value| {
                    if (value == .integer and value.integer <= 0) {
                        return stmt_diagnostics.emitCurrentStmtConstraint(self, "RECL value must be positive");
                    }
                }
            }
            if (open_stmt.file) |file_expr| try expr_semantics.checkExpr(self, file_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (open_stmt.access) |access| try expr_semantics.checkExpr(self, access, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (open_stmt.form) |form| try expr_semantics.checkExpr(self, form, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (open_stmt.blank) |blank| try expr_semantics.checkExpr(self, blank, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (open_stmt.status) |status| try expr_semantics.checkExpr(self, status, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            try leaf_helpers.checkOpenControl(self, open_stmt.access, &.{ "DIRECT", "SEQUENTIAL" }, "ACCESS");
            try leaf_helpers.checkOpenControl(self, open_stmt.form, &.{ "FORMATTED", "UNFORMATTED" }, "FORM");
            try leaf_helpers.checkOpenControl(self, open_stmt.blank, &.{ "NULL", "ZERO" }, "BLANK");
            try leaf_helpers.checkOpenControl(self, open_stmt.status, &.{ "UNKNOWN", "OLD", "NEW", "SCRATCH", "REPLACE" }, "STATUS");
            for (open_stmt.controls) |ctrl| try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            try leaf_helpers.checkNamedDefaultCharacterControls(self, open_stmt.controls, &.{ "DECIMAL", "ENCODING", "ROUND", "SIGN" });
            if (open_stmt.form) |form_expr| {
                if (leaf_helpers.controlLiteralText(form_expr)) |form_text| {
                    if (std.ascii.eqlIgnoreCase(form_text, "UNFORMATTED")) {
                        for (open_stmt.controls) |ctrl| {
                            const name = ctrl.name orelse continue;
                            if (leaf_helpers.textInSet(name, &.{ "DELIM", "PAD", "BLANK" })) {
                                return stmt_diagnostics.emitCurrentStmtConstraint(self, "specifier is not allowed in OPEN statement for unformatted I/O");
                            }
                        }
                    }
                }
            }
            if (open_stmt.access) |access_expr| {
                if (leaf_helpers.controlLiteralText(access_expr)) |access_text| {
                    if (std.ascii.eqlIgnoreCase(access_text, "DIRECT")) {
                        for (open_stmt.controls) |ctrl| {
                            const name = ctrl.name orelse continue;
                            if (leaf_helpers.textInSet(name, &.{"POSITION"})) {
                                if (leaf_helpers.controlLiteralText(ctrl.value)) |pos_text| {
                                    if (std.ascii.eqlIgnoreCase(pos_text, "APPEND")) {
                                        return stmt_diagnostics.emitCurrentStmtConstraint(self, "POSITION= specifier only allowed for stream or sequential ACCESS");
                                    }
                                }
                            }
                        }
                    }
                }
            }
            for (open_stmt.controls) |ctrl| {
                const name = ctrl.name orelse continue;
                if (leaf_helpers.textInSet(name, &.{ "ACTION", "POSITION", "DELIM", "PAD", "ROUND", "ENCODING", "DECIMAL" })) {
                    const literal_text = leaf_helpers.controlLiteralText(ctrl.value);
                    const missing_literal = literal_text == null and leaf_helpers.textInSet(name, &.{ "ACTION", "POSITION", "PAD", "STATUS" });
                    if (literal_text) |text| {
                        const valid = if (std.ascii.eqlIgnoreCase(name, "ACTION"))
                            leaf_helpers.textInSet(text, &.{ "READ", "WRITE", "READWRITE" })
                        else if (std.ascii.eqlIgnoreCase(name, "POSITION"))
                            leaf_helpers.textInSet(text, &.{ "ASIS", "REWIND", "APPEND" })
                        else if (std.ascii.eqlIgnoreCase(name, "DELIM"))
                            leaf_helpers.textInSet(text, &.{ "APOSTROPHE", "QUOTE", "NONE" })
                        else if (std.ascii.eqlIgnoreCase(name, "PAD"))
                            leaf_helpers.textInSet(text, &.{ "YES", "NO" })
                        else if (std.ascii.eqlIgnoreCase(name, "ROUND"))
                            leaf_helpers.textInSet(text, &.{ "UP", "DOWN", "ZERO", "NEAREST", "PROCESSOR_DEFINED", "COMPATIBLE" })
                        else if (std.ascii.eqlIgnoreCase(name, "ENCODING"))
                            leaf_helpers.textInSet(text, &.{ "UTF-8", "DEFAULT" })
                        else
                            leaf_helpers.textInSet(text, &.{ "COMMA", "POINT" });
                        if (!valid) {
                            const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                            const message = std.fmt.allocPrint(self.arena, "{s} specifier in OPEN statement", .{name}) catch "specifier in OPEN statement";
                            self.setDiagnostic(
                                if (source.line == 0) 1 else source.line,
                                if (source.column == 0) 1 else source.column,
                                catalog.semantic.invalid_io_control_value.code,
                                message,
                                source.text,
                            );
                            return error.InvalidIoControlValue;
                        }
                    } else if (missing_literal) {
                        const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                        const message = std.fmt.allocPrint(self.arena, "{s} specifier in OPEN statement", .{name}) catch "specifier in OPEN statement";
                        self.setDiagnostic(
                            if (source.line == 0) 1 else source.line,
                            if (source.column == 0) 1 else source.column,
                            catalog.semantic.invalid_io_control_value.code,
                            message,
                            source.text,
                        );
                        return error.InvalidIoControlValue;
                    }
                }
            }
        },
        .inquire => |inq| {
            for (inq.controls) |ctrl| {
                if (ctrl.name) |name| if (leaf_helpers.textInSet(name, &.{ "IOLENGTH", "IOSTAT", "EXIST", "OPENED", "NUMBER", "NAMED", "NAME", "ACCESS", "SEQUENTIAL", "DIRECT", "FORM", "FORMATTED", "UNFORMATTED", "RECL", "NEXTREC", "BLANK", "POSITION", "ACTION", "READ", "WRITE", "READWRITE", "DELIM", "PAD", "ASYNCHRONOUS", "DECIMAL", "ENCODING", "SIGN", "STREAM", "ROUND", "SIZE" })) try do_iterators.rejectActiveControlDefinition(self, ctrl.value);
                try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            }
            try leaf_helpers.checkInquireControls(self, inq.controls);
        },
        .close => |cls| {
            var has_close_unit = false;
            for (cls.controls) |ctrl| {
                if (ctrl.name == null) has_close_unit = true;
                if (ctrl.name) |ctrl_name| {
                    if (std.ascii.eqlIgnoreCase(ctrl_name, "UNIT")) has_close_unit = true;
                }
            }
            if (!has_close_unit) {
                return stmt_diagnostics.emitCurrentStmtConstraint(self, "CLOSE statement requires a UNIT number");
            }
            try validateIomsgControls(self, cls.controls);
            for (cls.controls) |ctrl| {
                try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
                if (ctrl.name) |name| {
                    if (std.ascii.eqlIgnoreCase(name, "STATUS")) {
                        self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                        try leaf_helpers.checkCharControlExpr(self, ctrl.value);
                        const close_status_text = leaf_helpers.controlLiteralText(ctrl.value);
                        if (close_status_text) |text| {
                            if (!leaf_helpers.textInSet(text, &.{ "KEEP", "DELETE" })) {
                                const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                                self.setDiagnostic(
                                    if (source.line == 0) 1 else source.line,
                                    if (source.column == 0) 1 else source.column,
                                    catalog.semantic.invalid_io_control_value.code,
                                    "STATUS specifier in CLOSE statement",
                                    source.text,
                                );
                                return error.InvalidIoControlValue;
                            }
                        } else {
                            const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                            self.setDiagnostic(
                                if (source.line == 0) 1 else source.line,
                                if (source.column == 0) 1 else source.column,
                                catalog.semantic.invalid_io_control_value.code,
                                "STATUS specifier in CLOSE statement",
                                source.text,
                            );
                            return error.InvalidIoControlValue;
                        }
                    }
                }
            }
        },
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
            const allow_legacy_numeric_do = self.dialect == .f77_legacy and loop_sym.dims.len == 0 and isLegacyDialectDoControlKind(loop_kind);
            if ((loop_kind != .integer or loop_sym.dims.len != 0) and !allow_legacy_numeric_do) {
                return emitCurrentStmtConstraint(self, "DO variable must be a scalar INTEGER");
            }
            const start_ty = try expr_semantics.checkExprType(self, loop.start, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            const end_ty = try expr_semantics.checkExprType(self, loop.end, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
            if (self.dialect == .f77_legacy) {
                if (!isLegacyDialectDoControlKind(start_ty)) {
                    return emitExprConstraint(self, loop.start, "DO start must be numeric under -std=f77");
                }
                if (!isLegacyDialectDoControlKind(end_ty)) {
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
                    if (!isLegacyDialectDoControlKind(step_ty)) {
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
                try rejectDoControlValueOverflow(self, loop.start, kind_bytes);
                try rejectDoControlValueOverflow(self, loop.end, kind_bytes);
                if (loop.step) |step| try rejectDoControlValueOverflow(self, step, kind_bytes);
            }
        },
        .do_while => |loop| try expr_semantics.checkLogicalConditionExpr(self, loop.condition, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }),
        .do_infinite => {},
        .goto => {},
        .computed_goto => |cg| try expr_semantics.checkExpr(self, cg.selector, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible }),
        .assigned_goto => |gt| {
            if (!unitAssignsStatementLabel(self, gt.var_name)) {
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
            try rejectCharacterLiteralAssignmentConversion(self, where.value, target_spec, value_spec);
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
            if ((!intrinsicAssignmentTypeCompatible(self, target_ty, value_ty, target_spec, value_spec)) and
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

fn rejectElementalCallRankMismatch(
    self: *context.Context,
    call_name: []const u8,
    args: []const ast.CallArg,
) CheckError!void {
    const sig = resolve_symbols.lookupKnownProcedureSig(self, call_name) orelse return;
    if (!sig.elemental) return;

    var expected_rank: ?usize = null;
    for (args, 0..) |arg, idx| {
        if (arg != .expr) continue;
        if (idx >= sig.args.len or sig.args[idx].rank != 0) continue;
        const actual_rank = resolve_expr.exprRank(self, arg.expr.value);
        if (actual_rank == 0) continue;
        if (expected_rank == null) {
            expected_rank = actual_rank;
            continue;
        }
        if (expected_rank.? != actual_rank) {
            return emitExprConstraint(self, arg.expr.value, "Incompatible ranks in elemental procedure");
        }
    }
    const array_rank = expected_rank orelse return;
    for (args, 0..) |arg, idx| {
        if (arg != .expr) continue;
        if (idx >= sig.args.len or sig.args[idx].rank != 0) continue;
        const intent = sig.args[idx].intent orelse continue;
        if (intent != .out and intent != .inout) continue;
        if (resolve_expr.exprRank(self, arg.expr.value) == array_rank) continue;
        return emitExprConstraint(self, arg.expr.value, "is a scalar");
    }
}

fn rejectStaticShapeMismatch(
    self: *context.Context,
    target: *ast.Expr,
    value: *ast.Expr,
) CheckError!void {
    const target_rank = resolve_expr.exprRank(self, target);
    const value_rank = resolve_expr.exprRank(self, value);
    if (value_rank != 0 and target_rank != value_rank) {
        return emitExprConstraint(self, value, "Incompatible ranks");
    }

    const target_shape = static_shapes.staticShapeForExpr(self, target) orelse return;
    const value_shape = static_shapes.staticShapeForExpr(self, value) orelse return;
    if (target_shape.len != value_shape.len) {
        return emitExprConstraint(self, value, "Different shape");
    }
    for (target_shape, value_shape) |expected, actual| {
        if (expected != actual) return emitExprConstraint(self, value, "Different shape");
    }
}

fn pointerAssignmentTargetIsAbstractInterfaceName(self: *context.Context, expr: *ast.Expr) bool {
    const name = switch (expr.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    return procedure_interfaces.abstractInterfaceNameBlocksVariableUse(self, name);
}

pub fn dummyArgTypeCompatible(
    self: *context.Context,
    expected: symbols.TypeSpec,
    actual: symbols.TypeSpec,
) bool {
    if (expected.assumed_type) return true;
    if (actual.assumed_type) return false;
    if (expected.polymorphic and expected.derived_type_name == null) {
        return true;
    }
    if (expected.lowered_kind != actual.lowered_kind) return false;
    if (expected.lowered_kind != .derived) return true;

    const expected_name = expected.derived_type_name orelse return false;
    const actual_name = actual.derived_type_name orelse return false;
    const expected_iso_family = isoCBindingHandleFamily(expected_name);
    const actual_iso_family = isoCBindingHandleFamily(actual_name);
    if (expected_iso_family != null or actual_iso_family != null) {
        return expected_iso_family != null and actual_iso_family != null and expected_iso_family.? == actual_iso_family.?;
    }
    return if (expected.polymorphic)
        resolve_symbols.isSameOrExtension(self, actual_name, expected_name)
    else
        resolve_symbols.areConcreteDerivedTypesCompatible(self, expected_name, actual_name);
}

fn isoCBindingHandleFamily(name: []const u8) ?enum { c_ptr, c_funptr } {
    var lower_buf: [128]u8 = undefined;
    if (name.len > lower_buf.len) return null;
    for (name, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..name.len];
    if (std.mem.indexOf(u8, lower, "c_funptr") != null) return .c_funptr;
    if (std.mem.indexOf(u8, lower, "c_ptr") != null) return .c_ptr;
    return null;
}

fn checkFormatLabelReference(self: *context.Context, format_spec: ast.FormatSpec) CheckError!void {
    const label = switch (format_spec) {
        .label => |value| value,
        .expr => |expr_node| switch (expr_node.*) {
            .identifier => |name| name,
            else => return,
        },
        else => return,
    };
    if (label.len == 0) return;
    var all_digits = true;
    for (label) |ch| {
        if (!std.ascii.isDigit(ch)) {
            all_digits = false;
            break;
        }
    }
    if (!all_digits) {
        // A bare identifier may name a character format expression or an
        // integer variable assigned a statement label by ASSIGN.
        const idx = resolve_symbols.findSymbolIndex(self, label) orelse return;
        const sym = self.symbols.items[idx];
        if (sym.isCharacter() or sym.is_intrinsic) return;
        if (sym.loweredKind() != .integer or sym.dims.len != 0) return;
        if (!unitAssignsStatementLabel(self, label)) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Variable '{s}' at (1) has not been assigned a format label",
                .{label},
            ) catch "Variable has not been assigned a format label";
            return emitCurrentStmtConstraint(self, message);
        }
        return;
    }
    if (label.len > 5) return emitCurrentStmtConstraint(self, "Too many digits in statement label");
    var all_zero = true;
    for (label) |ch| {
        if (ch != '0') {
            all_zero = false;
            break;
        }
    }
    if (all_zero) return emitCurrentStmtConstraint(self, "Statement label (0) is zero");
    if (!unitHasFormatLabel(self, label)) {
        const message = std.fmt.allocPrint(self.arena, "FORMAT label ({s}) not defined", .{label}) catch "FORMAT label not defined";
        return emitCurrentStmtConstraint(self, message);
    }
}

fn unitAssignsStatementLabel(self: *context.Context, name: []const u8) bool {
    return stmtsAssignStatementLabel(self.unit.stmts, name);
}

fn stmtsAssignStatementLabel(stmts: []const ast.Stmt, name: []const u8) bool {
    for (stmts) |stmt| {
        if (stmtNodeAssignsStatementLabel(stmt.node, name)) return true;
    }
    return false;
}

fn stmtNodeAssignsStatementLabel(node: ast.StmtNode, name: []const u8) bool {
    switch (node) {
        .assign_label => |assign| return std.ascii.eqlIgnoreCase(assign.target, name),
        .if_single => |single| return stmtNodeAssignsStatementLabel(single.stmt.*, name),
        .if_block => |blk| {
            return stmtsAssignStatementLabel(blk.then_stmts, name) or
                stmtsAssignStatementLabel(blk.else_stmts, name);
        },
        .associate_block => |blk| {
            if (stmtsAssignStatementLabel(blk.stmts, name)) return true;
            if (blk.select_rank) |select_rank| {
                for (select_rank.clauses) |clause| {
                    if (stmtsAssignStatementLabel(clause.stmts, name)) return true;
                }
            }
            return false;
        },
        .select_type_block => |blk| {
            if (stmtsAssignStatementLabel(blk.leading_stmts, name)) return true;
            for (blk.clauses) |clause| {
                if (stmtsAssignStatementLabel(clause.stmts, name)) return true;
            }
            return false;
        },
        .orphan_select_type_clause => |clause| return stmtsAssignStatementLabel(clause.stmts, name),
        else => return false,
    }
}

fn unitHasFormatLabel(self: *context.Context, label: []const u8) bool {
    for (self.unit.stmts) |stmt| {
        if (stmt.node != .format) continue;
        const stmt_label = stmt.label orelse continue;
        if (labelsEqual(stmt_label, label)) return true;
    }
    return false;
}

fn labelsEqual(a: []const u8, b: []const u8) bool {
    var a_start: usize = 0;
    while (a_start + 1 < a.len and a[a_start] == '0') : (a_start += 1) {}
    var b_start: usize = 0;
    while (b_start + 1 < b.len and b[b_start] == '0') : (b_start += 1) {}
    return std.mem.eql(u8, a[a_start..], b[b_start..]);
}

fn intrinsicAssignmentTypeCompatible(
    self: *context.Context,
    target_ty: ast.TypeKind,
    value_ty: ast.TypeKind,
    target_spec: symbols.TypeSpec,
    value_spec: symbols.TypeSpec,
) bool {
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

fn rejectInvalidPolymorphicIntrinsicAssignment(
    self: *context.Context,
    target: *ast.Expr,
    target_spec: symbols.TypeSpec,
    defined_assignment_compatible: bool,
) CheckError!void {
    if (defined_assignment_compatible) return;
    if (target_spec.lowered_kind != .derived or !target_spec.polymorphic) return;
    if (assignmentTargetAllowsPolymorphicIntrinsicAssignment(self, target)) return;
    if (self.current_stmt) |stmt| {
        if (stmt.source_line != 0) {
            self.setDiagnostic(
                stmt.source_line,
                if (stmt.source_column == 0) 1 else stmt.source_column,
                catalog.semantic.invalid_arithmetic_operands.code,
                "Nonallocatable variable must not be polymorphic in intrinsic assignment; check that there is a matching specific subroutine for this type bound generic call",
                stmt.source_text,
            );
        }
    }
    return emitExprConstraint(self, target, "Nonallocatable variable must not be polymorphic in intrinsic assignment");
}

/// Assignment to an allocatable polymorphic variable reallocates the left-hand
/// side, which -fno-realloc-lhs disables (gfortran rejects it at compile time).
fn rejectAllocatablePolymorphicAssignment(
    self: *context.Context,
    target: *ast.Expr,
    target_spec: symbols.TypeSpec,
) CheckError!void {
    if (target_spec.lowered_kind != .derived or !target_spec.polymorphic) return;
    const name = switch (target.*) {
        .identifier => |ident| ident,
        else => return,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    if (!self.symbols.items[idx].is_allocatable) return;
    const source = self.sourceForExpr(target) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.realloc_lhs_required.code,
        "Assignment to an allocatable polymorphic variable at (1) requires '-frealloc-lhs'",
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn assignmentTargetAllowsPolymorphicIntrinsicAssignment(
    self: *context.Context,
    target: *ast.Expr,
) bool {
    return switch (target.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_allocatable;
        },
        .component => |comp| blk: {
            if (comp.has_parens) break :blk false;
            const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch break :blk false;
            if (base_spec.lowered_kind != .derived) break :blk false;
            const derived_name = base_spec.derived_type_name orelse break :blk false;
            const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse break :blk false;
            break :blk component.allocatable;
        },
        else => false,
    };
}

fn rejectCharacterLiteralAssignmentConversion(
    self: *context.Context,
    value: *ast.Expr,
    target_spec: symbols.TypeSpec,
    value_spec: symbols.TypeSpec,
) CheckError!void {
    if (!self.fbackslash) return;
    if (target_spec.lowered_kind != .character or value_spec.lowered_kind != .character) return;

    const target_kind = target_spec.kind_value orelse 1;
    const value_kind = value_spec.kind_value orelse 1;
    if (target_kind == value_kind) return;
    if (value.* != .literal or value.literal.kind != .string) return;

    const cp = literal_utils.firstBackslashEscapeExceedingCharacterKind(value.literal.text, target_kind) orelse return;
    const source = self.sourceForExpr(value) orelse ast.SourceRef{};
    const message = std.fmt.allocPrint(
        self.arena,
        "Unicode character U+{X} cannot be converted to character kind {d}",
        .{ cp, target_kind },
    ) catch "cannot be converted";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn rejectMixedCharacterArrayConstructorLengths(
    self: *context.Context,
    value: *ast.Expr,
    target_spec: symbols.TypeSpec,
) CheckError!void {
    if (target_spec.lowered_kind != .character) return;
    if (resolve_expr.exprRank(self, value) == 0) return;
    const ctor = switch (value.*) {
        .array_constructor => |ctor| ctor,
        else => return,
    };
    var expected_len: ?usize = null;
    for (ctor.items) |item| {
        const item_len = characterExprLogicalLen(self, item) orelse return;
        if (expected_len == null) {
            expected_len = item_len;
            continue;
        }
        if (expected_len.? != item_len) {
            return emitExprConstraint(self, value, "Different CHARACTER lengths");
        }
    }
}

fn characterExprLogicalLen(self: *context.Context, expr_node: *ast.Expr) ?usize {
    return switch (expr_node.*) {
        .literal => |lit| switch (lit.kind) {
            .string, .hollerith => literal_utils.literalByteLen(lit),
            else => null,
        },
        else => blk: {
            const spec = resolve_expr.exprTypeSpec(self, expr_node) catch break :blk null;
            if (spec.lowered_kind != .character) break :blk null;
            break :blk switch (spec.char_len_kind) {
                .constant => spec.char_len,
                .none => spec.char_len orelse 1,
                .assumed, .deferred => null,
            };
        },
    };
}

fn rejectDoControlValueOverflow(self: *context.Context, expr: *ast.Expr, kind_bytes: i64) CheckError!void {
    if (kind_bytes <= 0 or kind_bytes >= 8) return;
    const value = (try resolve_const.evalConst(self, expr)) orelse return;
    const v = switch (value) {
        .integer => |int_value| int_value,
        else => return,
    };
    const fits = switch (kind_bytes) {
        1 => v >= -128 and v <= 127,
        2 => v >= -32768 and v <= 32767,
        4 => v >= std.math.minInt(i32) and v <= std.math.maxInt(i32),
        else => true,
    };
    if (fits) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "overflow converting DO control value to INTEGER({d}) at (1)",
        .{kind_bytes},
    ) catch "overflow converting DO control value";
    return emitExprConstraint(self, expr, message);
}

fn isLegacyDialectDoControlKind(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision => true,
        else => false,
    };
}

fn rejectReadListItemDefinition(self: *context.Context, arg: *ast.Expr) CheckError!void {
    if (procedure_calls.procedurePointerExprSig(self, arg) != null) {
        return emitExprConstraint(self, arg, "Expecting variable");
    }
    const name = ioListItemName(arg) orelse return;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.kind == .parameter) {
        return emitExprConstraint(self, arg, "cannot be used in a variable definition context");
    }
    if (sym.is_protected and !resolve_symbols.ownerAccessibleFromCurrentUnit(self, sym.declaration_owner_name)) {
        const message = std.fmt.allocPrint(
            self.arena,
            "I/O list item at (1) contains the symbol '{s}' which may not be assigned",
            .{name},
        ) catch "I/O list item contains a symbol which may not be assigned";
        return emitExprConstraint(self, arg, message);
    }
}

fn ioListItemName(expr_node: *ast.Expr) ?[]const u8 {
    return switch (expr_node.*) {
        .identifier => |name| name,
        .call_or_subscript => |call| call.name,
        .substring => |sub| sub.name,
        .component => |comp| ioListItemName(comp.base),
        else => null,
    };
}

fn rejectProcedureNameAssignment(self: *context.Context, target: *ast.Expr) CheckError!void {
    const name = switch (target.*) {
        .identifier => |ident| ident,
        else => return,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.kind != .function and sym.kind != .subroutine) return;
    if (std.ascii.eqlIgnoreCase(name, self.unit.name)) return;
    if (self.unit.result_name) |result_name| {
        if (std.ascii.eqlIgnoreCase(name, result_name)) return;
    }
    const kind_text = if (sym.kind == .function) "Function" else "Subroutine";
    const message = std.fmt.allocPrint(
        self.arena,
        "{s} '{s}' at (1) is not a variable; it is not a VALUE",
        .{ kind_text, name },
    ) catch "is not a variable";
    return emitExprConstraint(self, target, message);
}

fn hollerithWithKindSelector(expr_node: *ast.Expr) bool {
    if (expr_node.* != .literal or expr_node.literal.kind != .hollerith) return false;
    const text = expr_node.literal.text;
    for (text, 0..) |ch, idx| {
        if (ch != 'h' and ch != 'H') continue;
        if (idx == 0) return false;
        return std.mem.indexOfScalar(u8, text[0..idx], '_') != null;
    }
    return false;
}

fn rejectVectorSubscriptPointerValue(self: *context.Context, value: *ast.Expr) CheckError!void {
    if (value.* != .call_or_subscript) return;
    const call = value.call_or_subscript;
    const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.dims.len == 0 or call.args.len != sym.dims.len) return;
    for (call.args) |arg| {
        if (resolve_expr.exprRank(self, arg) == 0) continue;
        return emitExprConstraint(self, value, "Array section with vector subscript is invalid in pointer assignment");
    }
}

fn rejectCharacterPointerLengthMismatch(self: *context.Context, target: *ast.Expr, value: *ast.Expr) CheckError!void {
    const target_spec = resolve_expr.exprTypeSpec(self, target) catch return;
    if (target_spec.lowered_kind != .character or target_spec.char_len_kind == .deferred) return;
    const target_len = target_spec.char_len orelse characterExprLogicalLen(self, target) orelse return;
    const value_len = pointerValueCharacterLength(self, value) orelse return;
    if (target_len == value_len) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "Unequal character lengths ({d}/{d})",
        .{ target_len, value_len },
    ) catch "Unequal character lengths";
    return emitExprConstraint(self, value, message);
}

/// Character length of a pointer-assignment value. Substring designators do
/// not resolve to a constant TypeSpec, so derive their length from the base
/// symbol length and the constant bounds.
fn pointerValueCharacterLength(self: *context.Context, expr_node: *ast.Expr) ?usize {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch null;
    if (spec) |resolved| {
        if (resolved.lowered_kind == .character and resolved.char_len_kind == .constant) {
            return resolved.char_len;
        }
    }
    return switch (expr_node.*) {
        .substring => |sub| substringLengthFromBounds(self, sub.name, sub.start, sub.end),
        .call_or_subscript => |call| blk: {
            if (call.args.len != 1 or call.args[0].* != .dim_range) break :blk null;
            const range = call.args[0].dim_range;
            break :blk substringLengthFromBounds(self, call.name, range.lower, range.upper);
        },
        else => null,
    };
}

fn substringLengthFromBounds(
    self: *context.Context,
    name: []const u8,
    start: ?*ast.Expr,
    end: ?*ast.Expr,
) ?usize {
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return null;
    const sym = self.symbols.items[idx];
    const base_len = sym.effectiveCharLen() orelse return null;
    const lower = if (start) |expr_node| constantBoundInteger(self, expr_node) orelse return null else 1;
    const upper = if (end) |expr_node| constantBoundInteger(self, expr_node) orelse @as(i64, @intCast(base_len)) else @as(i64, @intCast(base_len));
    if (upper < lower) return 0;
    const length = upper - lower + 1;
    if (length <= 0) return 0;
    return @intCast(length);
}

fn constantBoundInteger(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    const value = resolve_const.evalConst(self, expr_node) catch return null;
    return switch (value orelse return null) {
        .integer => |int_value| int_value,
        else => null,
    };
}

fn rejectNullPointerMoldMismatch(self: *context.Context, target: *ast.Expr, value: *ast.Expr) CheckError!void {
    const mold = nullPointerMold(value) orelse return;
    const target_spec = resolve_expr.exprTypeSpec(self, target) catch return;
    const mold_spec = resolve_expr.exprTypeSpec(self, mold) catch return;
    if (!pointerMoldTypeCompatible(self, target_spec, mold_spec)) {
        return emitExprConstraint(self, value, "types in pointer assignment");
    }
    if (resolve_expr.exprRank(self, target) != resolve_expr.exprRank(self, mold)) {
        return emitExprConstraint(self, value, "ranks in pointer assignment");
    }
}

fn nullPointerMold(value: *ast.Expr) ?*ast.Expr {
    return switch (value.*) {
        .call_or_subscript => |call| if (std.ascii.eqlIgnoreCase(call.name, "null") and call.args.len >= 1) call.args[0] else null,
        else => null,
    };
}

fn assignmentTargetHasNoImplicitType(self: *context.Context, target: *ast.Expr) bool {
    if (!decl_scan.implicitNoneActive(self)) return false;
    if (target.* != .identifier) return false;
    const idx = resolve_symbols.findSymbolIndex(self, target.identifier) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.type_explicit or sym.storage == .dummy or sym.storage == .common or sym.is_host_associated) return false;
    const source = self.sourceForExpr(target) orelse self.current_source orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        (if (spelling.suggestSymbol(self, target.identifier)) |suggestion|
            std.fmt.allocPrint(self.arena, "Symbol '{s}' at (1) has no IMPLICIT type; did you mean '{s}'?", .{ target.identifier, suggestion }) catch "has no IMPLICIT type"
        else
            std.fmt.allocPrint(self.arena, "Symbol '{s}' at (1) has no IMPLICIT type", .{target.identifier}) catch "has no IMPLICIT type"),
        source.text,
    );
    return true;
}

fn pointerMoldTypeCompatible(self: *context.Context, target: symbols.TypeSpec, mold: symbols.TypeSpec) bool {
    if (!dummyArgTypeCompatible(self, target, mold)) return false;
    if (target.kind_value != null and mold.kind_value != null and target.kind_value.? != mold.kind_value.?) return false;
    return true;
}

fn rejectAssignmentLiteralOverflow(
    self: *context.Context,
    target: *ast.Expr,
    value: *ast.Expr,
    target_spec: symbols.TypeSpec,
) !void {
    if (target.* == .identifier and declarationUsesUnsigned(self, target.identifier)) return;
    if (value.* != .literal) return;
    const lit = value.literal;
    if (target_spec.lowered_kind == .integer and lit.kind == .integer) {
        const kind = target_spec.kind_value orelse 4;
        if (kind >= 8) return;
        const parsed = literal_utils.parseInt(lit.text) catch return;
        const bits: u6 = @intCast(kind * 8);
        const limit = std.math.shl(i64, 1, bits - 1);
        if (parsed < -limit or parsed > limit - 1) {
            const source = self.sourceForExpr(value) orelse ast.SourceRef{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Arithmetic overflow converting to INTEGER({d}) at (1)",
                .{kind},
            ) catch "Arithmetic overflow";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.assignment_type_mismatch.code,
                message,
                source.text,
            );
            return error.AssignmentTypeMismatch;
        }
        return;
    }
    if ((target_spec.lowered_kind == .real or target_spec.lowered_kind == .double_precision) and lit.kind == .real) {
        const parsed = literal_utils.parseReal(lit.text) catch return;
        if (std.math.isFinite(parsed.value)) return;
        const source = self.sourceForExpr(value) orelse ast.SourceRef{};
        const message = std.fmt.allocPrint(
            self.arena,
            "Arithmetic overflow converting to REAL({d}) at (1)",
            .{target_spec.kind_value orelse 4},
        ) catch "Arithmetic overflow";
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
fn declarationUsesUnsigned(self: *context.Context, name: []const u8) bool {
    for (self.unit.decl_sources) |source| {
        if (source.text.len == 0) continue;
        if (std.ascii.indexOfIgnoreCase(source.text, "unsigned") == null) continue;
        if (std.ascii.indexOfIgnoreCase(source.text, name) == null) continue;
        return true;
    }
    return false;
}

fn isCoarrayCollectiveName(name: []const u8) bool {
    const collectives = [_][]const u8{ "CO_MAX", "CO_MIN", "CO_SUM", "CO_BROADCAST", "CO_REDUCE" };
    for (collectives) |entry| {
        if (std.ascii.eqlIgnoreCase(entry, name)) return true;
    }
    return false;
}

fn assignCallExprSource(call: ast.CallStmt) *ast.Expr {
    _ = call;
    return undefined;
}

fn rejectConstantEvaluationFailureInExpr(self: *context.Context, expr: *ast.Expr) CheckError!void {
    _ = resolve_const.evalConst(self, expr) catch |err| switch (err) {
        error.ArithmeticOverflow => {
            const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.arithmetic_overflow.code,
                "arithmetic overflow in constant expression",
                source.text,
            );
            return error.ArithmeticOverflow;
        },
        error.DivisionByZero => {
            const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.division_by_zero.code,
                "division by zero in constant expression",
                source.text,
            );
            return error.DivisionByZero;
        },
        else => {},
    };
}

fn openStatusIsScratch(status_expr: ?*ast.Expr) bool {
    const expr = status_expr orelse return false;
    if (expr.* != .literal or expr.literal.kind != .string) return false;
    const text = std.mem.trim(u8, expr.literal.text, " '\"");
    return std.ascii.eqlIgnoreCase(text, "SCRATCH");
}
fn rejectProtectedOutputSpecifier(self: *context.Context, expr: *ast.Expr) CheckError!void {
    if (!expr_semantics.protectedDefinitionProhibited(self, expr, true)) return;
    return stmt_diagnostics.emitCurrentStmtConstraint(self, "cannot be used in a variable definition context");
}

fn rejectProtectedIoControls(self: *context.Context, controls: []const ast.ControlItem) CheckError!void {
    const definition_specifiers = [_][]const u8{ "IOMSG", "SIZE", "NUMBER", "ENCODING", "FORMATTED", "UNFORMATTED", "NEXTREC", "NAME", "STREAM", "ACCESS", "SEQUENTIAL", "DIRECT", "FORM", "ACTION", "READWRITE", "READ", "WRITE" };
    for (controls) |ctrl| {
        const name = ctrl.name orelse continue;
        var is_definition_output = false;
        for (definition_specifiers) |specifier| {
            if (std.ascii.eqlIgnoreCase(name, specifier)) {
                is_definition_output = true;
                break;
            }
        }
        if (!is_definition_output) continue;
        try rejectProtectedOutputSpecifier(self, ctrl.value);
    }
}

fn validateDataTransferPosControls(
    self: *context.Context,
    unit_expr: *ast.Expr,
    rec_expr: ?*ast.Expr,
    controls: []const ast.ControlItem,
) CheckError!void {
    var has_pos = false;
    for (controls) |ctrl| {
        if (ctrl.name) |name| {
            if (std.ascii.eqlIgnoreCase(name, "POS")) has_pos = true;
        }
    }
    if (!has_pos) return;
    if (rec_expr != null) {
        return stmt_diagnostics.emitCurrentStmtConstraint(self, "POS= is not allowed with REC=");
    }
    const unit_spec = resolve_expr.exprTypeSpec(self, unit_expr) catch return;
    if (unit_spec.lowered_kind == .character) {
        return stmt_diagnostics.emitCurrentStmtConstraint(self, "POS= specifier is incompatible with internal unit");
    }
}

fn validateIomsgControls(self: *context.Context, controls: []const ast.ControlItem) CheckError!void {
    for (controls) |ctrl| {
        const name = ctrl.name orelse continue;
        if (!std.ascii.eqlIgnoreCase(name, "IOMSG")) continue;
        try validateIomsgSpecifier(self, ctrl.value);
    }
}

fn validateIomsgSpecifier(self: *context.Context, expr: *ast.Expr) CheckError!void {
    if (expr.* == .literal and expr.literal.kind == .string) {
        return emitExprConstraint(self, expr, "Non-variable expression in IOMSG= specifier");
    }
    const spec = try resolve_expr.exprTypeSpec(self, expr);
    if (spec.lowered_kind != .character) {
        return emitExprConstraint(self, expr, "IOMSG= variable must be of type CHARACTER");
    }
    if (resolve_expr.exprRank(self, expr) != 0) {
        return emitExprConstraint(self, expr, "IOMSG= variable must be scalar");
    }
}

fn writeItemNamesProcedure(self: *context.Context, name: []const u8) bool {
    if (resolve_symbols.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        if (!sym.is_pointer and (sym.kind == .function or sym.kind == .subroutine)) return true;
    }
    return resolve_symbols.lookupKnownProcedureSig(self, name) != null;
}
