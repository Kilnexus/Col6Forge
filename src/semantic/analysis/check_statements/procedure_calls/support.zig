const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const call_binding = @import("../../../../common/call_binding.zig");
const catalog = @import("../../../../common/error_catalog.zig");
const procedure_pass = @import("../../../../common/procedure_pass.zig");
const symbols = @import("../../../symbol/mod.zig");
const literal_utils = @import("../../../evaluator/literals.zig");
const context = @import("../../context.zig");
const resolve_expr = @import("../../resolve_expr.zig");
const resolve_symbols = @import("../../resolve_symbols.zig");
const type_bound_generics = @import("../../type_bound_generics.zig");
const leaf_helpers = @import("../leaf_helpers.zig");
const procedure_call_actual_traits = @import("../procedure_call_actual_traits.zig");
const procedure_call_diagnostics = @import("../procedure_call_diagnostics.zig");
const procedure_interfaces = @import("../procedure_interfaces.zig");
const do_iterators = @import("../do_iterators.zig");

pub const CheckError = anyerror;
const invalidArgumentAdvice = procedure_call_diagnostics.invalidArgumentAdvice;
const emitStructuredProcedureDiagnostic = procedure_call_diagnostics.emitStructuredProcedureDiagnostic;
const emitProcedureActualDiagnostic = procedure_call_diagnostics.emitProcedureActualDiagnostic;
const emitProcedureActualCallDiagnostic = procedure_call_diagnostics.emitProcedureActualCallDiagnostic;
const emitProcedureActualCallWarning = procedure_call_diagnostics.emitProcedureActualCallWarning;
const emitVariableDefinitionContextDiagnostic = procedure_call_diagnostics.emitVariableDefinitionContextDiagnostic;
const exprIsVariableDefinitionActual = procedure_call_diagnostics.exprIsVariableDefinitionActual;
const abstractPassedObjectTypeName = procedure_call_actual_traits.abstractPassedObjectTypeName;
const emitAbstractPassedObjectDiagnostic = procedure_call_actual_traits.emitAbstractPassedObjectDiagnostic;
const hasExplicitInterfaceSensitiveCallArg = procedure_call_actual_traits.hasExplicitInterfaceSensitiveCallArg;
const hasExplicitInterfaceSensitiveExprArg = procedure_call_actual_traits.hasExplicitInterfaceSensitiveExprArg;
const hasKeywordActualCallArg = procedure_call_actual_traits.hasKeywordActualCallArg;

const intrinsics = @import("support/intrinsics.zig");
const actuals = @import("support/actuals.zig");
const ambiguity = @import("support/ambiguity.zig");
const implicit_external = @import("support/implicit_external.zig");
const sequence_association = @import("support/sequence_association.zig");
const resolution = @import("support/resolution.zig");

pub const checkIntrinsicCallConstraintsForCallArgs = intrinsics.checkIntrinsicCallConstraintsForCallArgs;
pub const checkIntrinsicCallConstraintsForExprArgs = intrinsics.checkIntrinsicCallConstraintsForExprArgs;
const checkIntrinsicSpecialActualRestrictionsForCallArgs = intrinsics.checkIntrinsicSpecialActualRestrictionsForCallArgs;
const checkIntrinsicSpecialActualRestrictionsForExprArgs = intrinsics.checkIntrinsicSpecialActualRestrictionsForExprArgs;
const checkIntrinsicSpecialActualRestriction = intrinsics.checkIntrinsicSpecialActualRestriction;
const intrinsicAllowsNoArgCheck = intrinsics.intrinsicAllowsNoArgCheck;
const intrinsicAllowsAssumedRank = intrinsics.intrinsicAllowsAssumedRank;
const intrinsicAllowsAssumedType = intrinsics.intrinsicAllowsAssumedType;
const intrinsicAllowsInquiryArrayActual = intrinsics.intrinsicAllowsInquiryArrayActual;
const exprIsAssumedType = intrinsics.exprIsAssumedType;
const exprIsAssumedRank = intrinsics.exprIsAssumedRank;
const exprIsNoArgCheck = intrinsics.exprIsNoArgCheck;
const rootActualSymbolIndex = intrinsics.rootActualSymbolIndex;
const symbolIsAssumedRank = intrinsics.symbolIsAssumedRank;
const IntrinsicCallActual = intrinsics.IntrinsicCallActual;
const duplicateKeywordActual = intrinsics.duplicateKeywordActual;
const nthOrKeywordActual = intrinsics.nthOrKeywordActual;
const emitDuplicateIntrinsicKeywordDiagnostic = intrinsics.emitDuplicateIntrinsicKeywordDiagnostic;
const exprIsScalarIntegerVariableAtLeastKind = intrinsics.exprIsScalarIntegerVariableAtLeastKind;
const exprIsScalarCharacterVariableKindOne = intrinsics.exprIsScalarCharacterVariableKindOne;
const exprIsScalarCharacterKindOne = intrinsics.exprIsScalarCharacterKindOne;
const typeStringForCharacterActual = intrinsics.typeStringForCharacterActual;
const typeStringForProcedureTypeSpec = intrinsics.typeStringForProcedureTypeSpec;
const typeMismatchArgumentMessage = intrinsics.typeMismatchArgumentMessage;
const emitCharacterKindOneIntrinsicDiagnostic = intrinsics.emitCharacterKindOneIntrinsicDiagnostic;
const checkMoveAllocCallConstraints = intrinsics.checkMoveAllocCallConstraints;
const moveAllocViolatesIntentIn = intrinsics.moveAllocViolatesIntentIn;
const moveAllocDesignatorsConflict = intrinsics.moveAllocDesignatorsConflict;
const sameMoveAllocDesignator = intrinsics.sameMoveAllocDesignator;
const moveAllocAncestorOf = intrinsics.moveAllocAncestorOf;
const moveAllocParentDesignator = intrinsics.moveAllocParentDesignator;
const checkDateAndTimeCallConstraints = intrinsics.checkDateAndTimeCallConstraints;
const checkGetCommandCallConstraints = intrinsics.checkGetCommandCallConstraints;
const checkGetCommandArgumentCallConstraints = intrinsics.checkGetCommandArgumentCallConstraints;
const checkGetEnvironmentVariableCallConstraints = intrinsics.checkGetEnvironmentVariableCallConstraints;
const checkLegacyWidecharCallConstraints = intrinsics.checkLegacyWidecharCallConstraints;
const CFPointerActuals = intrinsics.CFPointerActuals;
const collectCFPointerActuals = intrinsics.collectCFPointerActuals;
const checkCFPointerCallConstraints = intrinsics.checkCFPointerCallConstraints;
const checkCFProcPointerCallConstraints = intrinsics.checkCFProcPointerCallConstraints;
const isIsoCBindingDerivedType = intrinsics.isIsoCBindingDerivedType;
const isoCBindingAliasMatches = intrinsics.isoCBindingAliasMatches;
const emitIntrinsicArgDiagnostic = intrinsics.emitIntrinsicArgDiagnostic;
const exprHasPointerAttribute = intrinsics.exprHasPointerAttribute;
const checkTypeBoundProcedureActual = actuals.checkTypeBoundProcedureActual;
const typeBoundProcedureSig = actuals.typeBoundProcedureSig;
const checkProcedureActualArg = actuals.checkProcedureActualArg;
const checkProcedureActualSigCompatibility = actuals.checkProcedureActualSigCompatibility;
pub const procedurePointerExprSig = actuals.procedurePointerExprSig;
const procedurePointerAssignmentValueSig = actuals.procedurePointerAssignmentValueSig;
const structureConstructorProcedureFormalArg = actuals.structureConstructorProcedureFormalArg;
const declareVariantAdjustKind = actuals.declareVariantAdjustKind;
const procedureComponentSig = actuals.procedureComponentSig;
const checkDataActualArgCompatibility = actuals.checkDataActualArgCompatibility;
const shouldWarnExternalExplicitInterfaceActualTypeMismatch = actuals.shouldWarnExternalExplicitInterfaceActualTypeMismatch;
const currentUnitDeclaresExternalProcedure = actuals.currentUnitDeclaresExternalProcedure;
pub const identifierIsProcedureDesignatorForDataActual = actuals.identifierIsProcedureDesignatorForDataActual;
pub const rejectDefinitelyNoncontiguousPointerAssociation = actuals.rejectDefinitelyNoncontiguousPointerAssociation;
const calleeAllowsElementalArrayActuals = actuals.calleeAllowsElementalArrayActuals;
const isNullPointerIntrinsic = actuals.isNullPointerIntrinsic;
const exprIsDeclaredContiguousPointerTarget = actuals.exprIsDeclaredContiguousPointerTarget;
const derivedComponentDeclaredContiguous = actuals.derivedComponentDeclaredContiguous;
const exprIsDefinitelyNoncontiguous = actuals.exprIsDefinitelyNoncontiguous;
const sectionIsDefinitelyNoncontiguous = actuals.sectionIsDefinitelyNoncontiguous;
const classifySectionArg = actuals.classifySectionArg;
const classifyDimRangeSection = actuals.classifyDimRangeSection;
const rangeMatchesWholeDimension = actuals.rangeMatchesWholeDimension;
const rangeExtent = actuals.rangeExtent;
pub const procedureActualExprRank = actuals.procedureActualExprRank;
const checkProcedureDummyCompatibility = actuals.checkProcedureDummyCompatibility;
const checkNestedProcedureDummyCompatibility = actuals.checkNestedProcedureDummyCompatibility;
const procedureDummyDataArgMismatchMessage = actuals.procedureDummyDataArgMismatchMessage;
const checkKnownImplicitProcedureScalarActualArgsForCall = actuals.checkKnownImplicitProcedureScalarActualArgsForCall;
const checkKnownImplicitProcedureScalarActualArgsForExprCall = actuals.checkKnownImplicitProcedureScalarActualArgsForExprCall;
const checkKnownImplicitProcedureScalarActualArg = actuals.checkKnownImplicitProcedureScalarActualArg;
const knownImplicitProcedureScalarTypeCheckEligibleActual = actuals.knownImplicitProcedureScalarTypeCheckEligibleActual;
const shapeSignatureMismatch = actuals.shapeSignatureMismatch;
const actualSigResultType = actuals.actualSigResultType;
const functionResultTypeMismatchMessage = actuals.functionResultTypeMismatchMessage;
const procedureKindMismatchMessage = actuals.procedureKindMismatchMessage;
const passingGlobalProcedureMessage = actuals.passingGlobalProcedureMessage;
const checkImplicitExternalCallConsistencyForCall = implicit_external.checkImplicitExternalCallConsistencyForCall;
const checkImplicitExternalCallConsistencyForExpr = implicit_external.checkImplicitExternalCallConsistencyForExpr;
const shouldTrackImplicitExternalCall = implicit_external.shouldTrackImplicitExternalCall;
const checkImplicitExternalCallConsistency = implicit_external.checkImplicitExternalCallConsistency;
const implicitActualArgSig = implicit_external.implicitActualArgSig;
const findImplicitCallSigPtr = implicit_external.findImplicitCallSigPtr;
const recordImplicitCallSig = implicit_external.recordImplicitCallSig;
const implicitExternalCallAdvice = implicit_external.implicitExternalCallAdvice;
const emitImplicitObservedArgumentMismatch = implicit_external.emitImplicitObservedArgumentMismatch;
const emitImplicitObservedCallMismatch = implicit_external.emitImplicitObservedCallMismatch;
const implicitActualTypesCompatible = implicit_external.implicitActualTypesCompatible;
const checkExplicitShapeElementSufficiency = sequence_association.checkExplicitShapeElementSufficiency;
const formalRequiredElementCount = sequence_association.formalRequiredElementCount;
const actualWholeArrayElementCount = sequence_association.actualWholeArrayElementCount;
pub const sequenceAssociationAvailableElements = sequence_association.sequenceAssociationAvailableElements;
const componentInfoForExpr = sequence_association.componentInfoForExpr;
const componentActualTypeCompatibleViaMetadata = sequence_association.componentActualTypeCompatibleViaMetadata;
const bindCallActualsToFormals = sequence_association.bindCallActualsToFormals;
const arrayElementCountForDims = sequence_association.arrayElementCountForDims;
const dimensionExtent = sequence_association.dimensionExtent;
const dimensionLowerBound = sequence_association.dimensionLowerBound;
const linearSubscriptOffset = sequence_association.linearSubscriptOffset;
const sectionHasArraySelection = sequence_association.sectionHasArraySelection;
const sectionElementCount = sequence_association.sectionElementCount;
const constIntValue = sequence_association.constIntValue;
const tripletExtent = sequence_association.tripletExtent;
const emitTooFewActualElementsDiagnostic = sequence_association.emitTooFewActualElementsDiagnostic;
const getLowercaseMapPtr = sequence_association.getLowercaseMapPtr;
const lookupProcedureDeclaratorSig = resolution.lookupProcedureDeclaratorSig;
const resolvedProcedureSigForExprActuals = resolution.resolvedProcedureSigForExprActuals;
const resolvedProcedureSigForCallActuals = resolution.resolvedProcedureSigForCallActuals;
const resolvedProcedureSig = resolution.resolvedProcedureSig;
const procedureDeclaratorUsesTypeSpecInterface = resolution.procedureDeclaratorUsesTypeSpecInterface;
const shouldFallbackVisibleGenericToIntrinsicForExprActuals = resolution.shouldFallbackVisibleGenericToIntrinsicForExprActuals;
const shouldFallbackVisibleGenericToIntrinsicForCallActuals = resolution.shouldFallbackVisibleGenericToIntrinsicForCallActuals;
const exprActualsCouldMatchProcedureSig = resolution.exprActualsCouldMatchProcedureSig;
const callActualsCouldMatchProcedureSig = resolution.callActualsCouldMatchProcedureSig;
const exprActualCouldMatchFormal = resolution.exprActualCouldMatchFormal;
const currentProcedureDiagnosticSource = ambiguity.currentProcedureDiagnosticSource;
pub const emitAmbiguousReferenceDiagnostic = ambiguity.emitAmbiguousReferenceDiagnostic;
pub const emitAmbiguousVisibleGenericDiagnostic = ambiguity.emitAmbiguousVisibleGenericDiagnostic;
pub const hasVisibleGenericInterface = ambiguity.hasVisibleGenericInterface;
pub const preludeSpecificInterfaceProcedureCount = ambiguity.preludeSpecificInterfaceProcedureCount;
pub const findPreludeSpecificInterfaceSource = ambiguity.findPreludeSpecificInterfaceSource;
pub const appendPreludeSpecificInterfaceSources = ambiguity.appendPreludeSpecificInterfaceSources;
pub const currentUnitConflictsWithPreludeProcedure = ambiguity.currentUnitConflictsWithPreludeProcedure;
pub const isCurrentUnitAmbiguousResultRef = ambiguity.isCurrentUnitAmbiguousResultRef;
pub const hasAmbiguousVisibleGenericInterface = ambiguity.hasAmbiguousVisibleGenericInterface;
pub const checkCallReference = ambiguity.checkCallReference;

pub fn identifierRequiresArgumentList(self: *context.Context, expr: *ast.Expr) bool {
    if (expr.* != .identifier) return false;
    const name = expr.identifier;
    if (resolvedProcedureSig(self, name)) |sig| {
        return sig.kind == .function;
    }
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    return sym.kind == .function;
}

pub fn isNumeric(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision, .complex, .complex_double => true,
        else => false,
    };
}

pub fn isIntegerLike(kind: ast.TypeKind) bool {
    return kind == .integer;
}

pub fn countCallExprArgs(args: []const ast.CallArg) usize {
    var count: usize = 0;
    for (args) |arg| {
        if (arg == .expr) count += 1;
    }
    return count;
}

pub fn collectCallExprArgsScratch(self: *context.Context, args: []const ast.CallArg) []*ast.Expr {
    const expr_count = countCallExprArgs(args);
    const exprs = self.arena.alloc(*ast.Expr, expr_count) catch return &.{};
    var out_idx: usize = 0;
    for (args) |arg| {
        switch (arg) {
            .expr => |actual| {
                exprs[out_idx] = actual.value;
                out_idx += 1;
            },
            .alt_return => {},
        }
    }
    return exprs;
}

fn rejectUndeclaredSelfProcedureActualForCall(
    self: *context.Context,
    callee_name: []const u8,
    args: []const ast.CallArg,
) CheckError!void {
    for (args) |arg| {
        if (arg != .expr) continue;
        try rejectUndeclaredSelfProcedureActual(self, callee_name, arg.expr.value);
    }
}

fn rejectUndeclaredSelfProcedureActualForExpr(
    self: *context.Context,
    callee_name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    for (args) |arg| {
        try rejectUndeclaredSelfProcedureActual(self, callee_name, arg);
    }
}

fn rejectUndeclaredSelfProcedureActual(
    self: *context.Context,
    callee_name: []const u8,
    actual: *ast.Expr,
) CheckError!void {
    if (actual.* != .identifier) return;
    const actual_name = actual.identifier;
    if (!std.ascii.eqlIgnoreCase(actual_name, callee_name)) return;
    if (currentUnitDeclaresExternalProcedure(self, actual_name)) return;
    if (!knownProcedureRequiresExternalActualDeclaration(self, actual_name)) return;

    const message = std.fmt.allocPrint(
        self.arena,
        "Procedure '{s}' used as actual argument must be explicitly declared EXTERNAL",
        .{actual_name},
    ) catch "procedure used as actual argument must be explicitly declared EXTERNAL";
    return emitProcedureActualDiagnostic(self, actual, error.InvalidArgumentCount, message);
}

fn knownProcedureRequiresExternalActualDeclaration(self: *context.Context, name: []const u8) bool {
    if (procedure_interfaces.findVisibleProcedureSource(self, name) != null) return false;
    if (resolve_symbols.lookupKnownProcedureSig(self, name) != null) return true;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.storage == .dummy or sym.is_host_associated or sym.is_intrinsic) return false;
    return sym.kind == .function or sym.kind == .subroutine;
}

pub fn checkProcedureActualArgsForCall(
    self: *context.Context,
    callee_name: []const u8,
    args: []const ast.CallArg,
    comptime deps: anytype,
) CheckError!void {
    if (!resolve_symbols.isIntrinsicName(callee_name)) {
        for (args) |arg| switch (arg) {
            .expr => |actual| if (exprIsBozLiteral(actual.value)) {
                return emitProcedureActualDiagnostic(self, actual.value, error.InvalidArgumentCount, "BOZ literal constant cannot appear as an actual argument");
            },
            .alt_return => {},
        };
    }
    try rejectUndeclaredSelfProcedureActualForCall(self, callee_name, args);
    try checkImplicitExternalCallConsistencyForCall(self, callee_name, args);
    const sig = try resolvedProcedureSigForCallActuals(self, callee_name, args, deps) orelse return;
    if (resolve_symbols.isIntrinsicName(callee_name) and !(try callActualsCouldMatchProcedureSig(self, sig, args, deps))) return;
    try rejectImpureProcedureReference(self, callee_name, sig, true);
    if (!procedure_interfaces.calleeHasVisibleExplicitInterface(self, callee_name)) {
        try checkKnownImplicitProcedureScalarActualArgsForCall(self, sig, args, deps);
        return;
    }
    try rejectUnknownCallKeywords(self, sig, args);
    if (sig.args.len == 0) return;
    try checkCallKeywordBinding(self, sig, args);
    const bound_actuals = try bindCallActualsToFormals(self, sig, args);
    for (sig.args, 0..) |formal, formal_idx| {
        const actual = bound_actuals[formal_idx] orelse continue;
        if (declareVariantAdjustKind(self, callee_name, formal.name)) |kind| {
            if (kind != .nothing) {
                try resolve_expr.resolveExpr(self, actual.value);
                continue;
            }
        }
        try checkProcedureActualArg(self, callee_name, formal, actual.value, deps);
    }
}

pub fn checkProcedureActualArgsForExprCall(
    self: *context.Context,
    callee_name: []const u8,
    args: []*ast.Expr,
    comptime deps: anytype,
) CheckError!void {
    if (!resolve_symbols.isIntrinsicName(callee_name)) {
        for (args) |arg| {
            if (exprIsBozLiteral(arg)) {
                return emitProcedureActualDiagnostic(self, arg, error.InvalidArgumentCount, "BOZ literal constant cannot appear as an actual argument");
            }
        }
    }
    try rejectUndeclaredSelfProcedureActualForExpr(self, callee_name, args);
    try checkImplicitExternalCallConsistencyForExpr(self, callee_name, args);
    const sig = try resolvedProcedureSigForExprActuals(self, callee_name, args, deps) orelse return;
    if (resolve_symbols.isIntrinsicName(callee_name) and !(try exprActualsCouldMatchProcedureSig(self, sig, args, deps))) return;
    try rejectImpureProcedureReference(self, callee_name, sig, false);
    if (!procedure_interfaces.calleeHasVisibleExplicitInterface(self, callee_name)) {
        try checkKnownImplicitProcedureScalarActualArgsForExprCall(self, sig, args, deps);
        return;
    }
    if (sig.args.len == 0) return;
    const count = @min(sig.args.len, args.len);
    var idx: usize = 0;
    while (idx < count) : (idx += 1) {
        if (declareVariantAdjustKind(self, callee_name, sig.args[idx].name)) |kind| {
            if (kind != .nothing) {
                try resolve_expr.resolveExpr(self, args[idx]);
                continue;
            }
        }
        try checkProcedureActualArg(self, callee_name, sig.args[idx], args[idx], deps);
    }
}

fn rejectUnknownCallKeywords(
    self: *context.Context,
    sig: context.Context.ProcedureSig,
    args: []const ast.CallArg,
) CheckError!void {
    for (args) |arg| {
        if (arg != .expr) continue;
        const actual = arg.expr;
        const keyword = actual.keyword orelse continue;
        var found = false;
        var best_name: ?[]const u8 = null;
        var best_distance: usize = std.math.maxInt(usize);
        for (sig.args) |formal| {
            if (std.ascii.eqlIgnoreCase(formal.name, keyword)) {
                found = true;
                break;
            }
            const distance = keywordEditDistance(keyword, formal.name);
            if (distance < best_distance) {
                best_distance = distance;
                best_name = formal.name;
            }
        }
        if (found) continue;
        const message = if (best_name != null and best_distance <= 2)
            std.fmt.allocPrint(
                self.arena,
                "Keyword argument '{s}' at (1) is not in the procedure; did you mean '{s}'?",
                .{ keyword, best_name.? },
            ) catch "is not in the procedure"
        else
            std.fmt.allocPrint(
                self.arena,
                "Keyword argument '{s}' at (1) is not in the procedure",
                .{keyword},
            ) catch "is not in the procedure";
        return emitProcedureActualDiagnostic(self, actual.value, error.InvalidArgumentCount, message);
    }
}

/// The keyword list itself is legal Fortran only when every keyword names a
/// distinct dummy and no positional actual follows one. Both violations used to
/// be silent (the later binding simply overwrote the earlier one) and made a
/// call look bound to the wrong dummy.
fn checkCallKeywordBinding(
    self: *context.Context,
    sig: context.Context.ProcedureSig,
    args: []const ast.CallArg,
) CheckError!void {
    const binding = try call_binding.bindSignature(self.arena, sig.args, args);
    if (binding.duplicate) |duplicate| {
        const keyword = duplicate.keyword orelse "";
        const message = std.fmt.allocPrint(
            self.arena,
            "Keyword '{s}' at (1) has already appeared in the current argument list",
            .{keyword},
        ) catch "keyword argument already specified";
        return emitProcedureActualDiagnostic(self, duplicate.value, error.InvalidArgumentCount, message);
    }
    if (binding.positional_after_keyword) |positional| {
        return emitProcedureActualDiagnostic(self, positional.value, error.InvalidArgumentCount, "Missing keyword name in actual argument list");
    }
}

fn keywordEditDistance(left: []const u8, right: []const u8) usize {
    if (left.len == 0) return right.len;
    if (right.len == 0) return left.len;
    var row: [128]usize = undefined;
    if (right.len >= row.len) return std.math.maxInt(usize);
    for (0..right.len + 1) |j| row[j] = j;
    for (left, 0..) |left_ch, i| {
        var previous = row[0];
        row[0] = i + 1;
        for (right, 0..) |right_ch, j| {
            const current = row[j + 1];
            const substitution = previous + @intFromBool(std.ascii.toLower(left_ch) != std.ascii.toLower(right_ch));
            row[j + 1] = @min(@min(row[j + 1] + 1, row[j] + 1), substitution);
            previous = current;
        }
    }
    return row[right.len];
}

fn exprIsBozLiteral(expr: *ast.Expr) bool {
    return expr.* == .literal and expr.literal.kind == .string and literal_utils.parseBozDigits(expr.literal.text) != null;
}

fn rejectImpureProcedureReference(
    self: *context.Context,
    name: []const u8,
    sig: context.Context.ProcedureSig,
    is_call_stmt: bool,
) CheckError!void {
    if (!do_iterators.requiresPureProcedureReference(self) or sig.pure) return;
    return emitNamedProcedureDiagnostic(
        self,
        name,
        error.InvalidArgumentCount,
        if (is_call_stmt) "Subroutine call to an impure procedure is not PURE" else "Reference to impure function",
    );
}

pub fn rejectImpureIntrinsicCall(self: *context.Context, name: []const u8) CheckError!void {
    if (!do_iterators.requiresPureProcedureReference(self)) return;
    if (!std.ascii.eqlIgnoreCase(name, "random_number") and
        !std.ascii.eqlIgnoreCase(name, "random_seed") and
        !std.ascii.eqlIgnoreCase(name, "random_init")) return;
    if (currentUnitDeclaresExternalProcedure(self, name)) return;
    return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "Intrinsic subroutine is not PURE");
}

pub fn checkTypeBoundProcedureComponent(
    self: *context.Context,
    passed_object: *ast.Expr,
    binding: context.Context.DerivedTypeInfo.BindingInfo,
    args: []*ast.Expr,
    is_call_stmt: bool,
    comptime deps: anytype,
) CheckError!void {
    if (abstractPassedObjectTypeName(self, passed_object)) |derived_name| {
        return emitAbstractPassedObjectDiagnostic(
            self,
            passed_object,
            derived_name,
            if (is_call_stmt) error.InvalidArgumentCount else error.InvalidSubscript,
        );
    }
    const generic_specific = if (binding.is_generic)
        try type_bound_generics.lookupTypeBoundGenericSpecific(
            self,
            binding.name,
            passed_object,
            args,
            if (is_call_stmt) .subroutine else .function,
            deps,
        )
    else
        null;
    const sig = if (binding.is_generic)
        (generic_specific orelse return emitProcedureActualDiagnostic(
            self,
            passed_object,
            if (is_call_stmt) error.InvalidArgumentCount else error.InvalidSubscript,
            "no matching specific binding",
        )).sig
    else
        typeBoundProcedureSig(self, binding) orelse {
            return if (is_call_stmt)
                emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "should be a SUBROUTINE")
            else
                emitProcedureActualDiagnostic(self, passed_object, error.InvalidSubscript, "should be a FUNCTION");
        };
    if (do_iterators.requiresPureProcedureReference(self) and !sig.pure) {
        return if (is_call_stmt)
            emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "is not PURE")
        else
            emitProcedureActualDiagnostic(self, passed_object, error.InvalidSubscript, "Reference to impure function");
    }
    if (is_call_stmt and sig.kind != .subroutine) {
        return emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "should be a SUBROUTINE");
    }
    if (!is_call_stmt and sig.kind != .function) {
        return emitProcedureActualDiagnostic(self, passed_object, error.InvalidSubscript, "should be a FUNCTION");
    }
    if (binding.nopass and resolve_expr.exprRank(self, passed_object) != 0) {
        return emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "must be scalar");
    }

    const actual_count = args.len + @as(usize, if (binding.nopass) 0 else 1);
    const min_count = minimumRequiredProcedureArgs(sig);
    if (actual_count < min_count or actual_count > sig.arg_count) {
        return error.InvalidArgumentCount;
    }

    const pass_idx = if (generic_specific) |specific|
        specific.pass_idx
    else if (binding.nopass)
        null
    else
        procedure_pass.procedurePassArgIndex(sig.args, binding.pass_name);
    var actual_idx: usize = 0;
    var formal_idx: usize = 0;
    while (formal_idx < sig.args.len) : (formal_idx += 1) {
        if (pass_idx != null and formal_idx == pass_idx.?) {
            try checkTypeBoundProcedureActual(self, sig.args[formal_idx], passed_object, deps);
            continue;
        }
        if (actual_idx >= args.len) break;
        try checkTypeBoundProcedureActual(self, sig.args[formal_idx], args[actual_idx], deps);
        actual_idx += 1;
    }
}

pub fn checkProcedureComponent(
    self: *context.Context,
    passed_object: *ast.Expr,
    component: context.Context.DerivedTypeInfo.ComponentInfo,
    args: []*ast.Expr,
    is_call_stmt: bool,
    comptime deps: anytype,
) CheckError!void {
    const sig = procedureComponentSig(self, component);
    const procedure_kind = if (sig) |resolved_sig| resolved_sig.kind else component.procedure_kind orelse {
        return if (is_call_stmt)
            emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "should be a SUBROUTINE")
        else
            emitProcedureActualDiagnostic(self, passed_object, error.InvalidSubscript, "should be a FUNCTION");
    };
    if (sig) |resolved_sig| {
        if (do_iterators.requiresPureProcedureReference(self) and !resolved_sig.pure) {
            return if (is_call_stmt)
                emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "is not PURE")
            else
                emitProcedureActualDiagnostic(self, passed_object, error.InvalidSubscript, "Reference to impure function");
        }
    }
    if (is_call_stmt and procedure_kind != .subroutine) {
        return emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "should be a SUBROUTINE");
    }
    if (!is_call_stmt and procedure_kind != .function) {
        return emitProcedureActualDiagnostic(self, passed_object, error.InvalidSubscript, "should be a FUNCTION");
    }
    if (component.procedure_nopass and resolve_expr.exprRank(self, passed_object) != 0) {
        return emitProcedureActualDiagnostic(self, passed_object, error.InvalidArgumentCount, "must be scalar");
    }
    if (!component.procedure_has_explicit_interface) return;

    const resolved_sig = sig orelse return;

    const actual_count = args.len + @as(usize, if (component.procedure_nopass) 0 else 1);
    const min_count = minimumRequiredProcedureArgs(resolved_sig);
    if (actual_count < min_count or actual_count > resolved_sig.arg_count) {
        return error.InvalidArgumentCount;
    }

    const pass_idx = if (component.procedure_nopass) null else procedure_pass.procedurePassArgIndex(resolved_sig.args, component.procedure_pass_name);
    var actual_idx: usize = 0;
    var formal_idx: usize = 0;
    while (formal_idx < resolved_sig.args.len) : (formal_idx += 1) {
        if (pass_idx != null and formal_idx == pass_idx.?) {
            try checkTypeBoundProcedureActual(self, resolved_sig.args[formal_idx], passed_object, deps);
            continue;
        }
        if (actual_idx >= args.len) break;
        try checkTypeBoundProcedureActual(self, resolved_sig.args[formal_idx], args[actual_idx], deps);
        actual_idx += 1;
    }
}

pub fn isTypeBoundProcedurePointerResult(self: *context.Context, comp: ast.ComponentExpr) bool {
    const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch return false;
    if (base_spec.lowered_kind != .derived) return false;
    const derived_name = base_spec.derived_type_name orelse return false;
    const binding = resolve_symbols.lookupDerivedBinding(self, derived_name, comp.name) orelse return false;
    const sig = typeBoundProcedureSig(self, binding) orelse return false;
    return sig.kind == .function and sig.is_pointer;
}

pub fn checkProcedurePointerAssignmentCompatibility(
    self: *context.Context,
    target_expr: *ast.Expr,
    value_expr: *ast.Expr,
    comptime deps: anytype,
) CheckError!void {
    try rejectArrayPassedObjectProcedureComponentPointerAssignment(self, target_expr);
    const target_sig = procedurePointerExprSig(self, target_expr) orelse return;
    const value_sig = procedurePointerAssignmentValueSig(self, value_expr) orelse return;
    if (value_sig.elemental and !procedurePointerAssignmentValueIsIntrinsic(value_expr)) {
        const proc_name = procedurePointerAssignmentValueName(value_expr) orelse "procedure";
        const message = std.fmt.allocPrint(
            self.arena,
            "Nonintrinsic elemental procedure '{s}' is invalid in procedure pointer assignment",
            .{proc_name},
        ) catch "Nonintrinsic elemental procedure is invalid in procedure pointer assignment";
        return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, message);
    }
    if (target_sig.pure and !value_sig.pure and !procedurePointerAssignmentValueIsIntrinsic(value_expr)) {
        return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Mismatch in PURE attribute");
    }
    const target_uses_type_spec_interface = procedurePointerAssignmentUsesTypeSpecInterface(self, target_expr);
    if (target_sig.kind != value_sig.kind) {
        if (target_uses_type_spec_interface) {
            return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "is invalid in procedure pointer assignment");
        }
        return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, procedureKindMismatchMessage(target_sig.kind));
    }
    const generic_only_target = if (procedurePointerAssignmentValueName(value_expr)) |name|
        std.ascii.eqlIgnoreCase(name, "scale") or
            std.ascii.eqlIgnoreCase(name, "fraction") or
            std.ascii.eqlIgnoreCase(name, "exponent")
    else
        false;
    if (target_uses_type_spec_interface and generic_only_target) {
        return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "is invalid in procedure pointer assignment");
    }
    if (!target_uses_type_spec_interface) {
        if (target_sig.arg_count != value_sig.arg_count or target_sig.alt_return_count != value_sig.alt_return_count) {
            return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "wrong number of arguments");
        }

        const count = @min(target_sig.args.len, value_sig.args.len);
        var idx: usize = 0;
        while (idx < count) : (idx += 1) {
            const expected = target_sig.args[idx];
            const actual = value_sig.args[idx];
            if (expected.is_procedure != actual.is_procedure) {
                return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Interface mismatch in procedure pointer assignment");
            }
            if (expected.optional != actual.optional) {
                return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Interface mismatch in procedure pointer assignment");
            }
            if (expected.intent != null and actual.intent != null and expected.intent.? != actual.intent.?) {
                return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Interface mismatch in procedure pointer assignment");
            }
            if (!expected.is_procedure and procedureDummyDataArgMismatchMessage(self, expected, actual, deps) != null) {
                return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Interface mismatch in procedure pointer assignment");
            }
        }
    }
    if (target_sig.result_rank != value_sig.result_rank) {
        return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Type mismatch in function result");
    }
    if (target_sig.result_type_spec != null and value_sig.result_type_spec != null) {
        if (!deps.dummyArgTypeCompatible(self, target_sig.result_type_spec.?, value_sig.result_type_spec.?)) {
            return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Type mismatch in function result");
        }
    }
}

fn procedurePointerAssignmentValueName(expr: *ast.Expr) ?[]const u8 {
    return switch (expr.*) {
        .identifier => |name| name,
        .call_or_subscript => |call| call.name,
        else => null,
    };
}

fn procedurePointerAssignmentValueIsIntrinsic(expr: *ast.Expr) bool {
    const name = procedurePointerAssignmentValueName(expr) orelse return false;
    return resolve_symbols.isIntrinsicName(name);
}

fn procedurePointerAssignmentUsesTypeSpecInterface(
    self: *context.Context,
    target_expr: *ast.Expr,
) bool {
    return switch (target_expr.*) {
        .identifier => |name| procedureDeclaratorUsesTypeSpecInterface(self, name),
        else => false,
    };
}

pub fn validateProcedurePointerAssignmentValue(
    self: *context.Context,
    value_expr: *ast.Expr,
) CheckError!void {
    if (isNullPointerIntrinsic(value_expr)) return;
    if (procedurePointerAssignmentValueSig(self, value_expr) != null) return;
    switch (value_expr.*) {
        .identifier => |name| {
            if (std.ascii.eqlIgnoreCase(name, self.unit.name) and !self.unit.recursive) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Function '{s}' at (1) is invalid as proc-target in procedure pointer assignment",
                    .{name},
                ) catch "is invalid as proc-target in procedure pointer assignment";
                return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, message);
            }
            if (resolvedProcedureSig(self, name) != null) return;
            if (procedure_interfaces.hasVisibleProcedureReference(self, name)) return;
            if (resolve_symbols.isIntrinsicName(name)) return;
        },
        .call_or_subscript => |call| {
            if (resolvedProcedureSig(self, call.name)) |sig| {
                if (sig.result_procedure_pointer) return;
                if (sig.kind == .function) {
                    return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Type mismatch in function result");
                }
            }
            if (!resolve_symbols.isIntrinsicName(call.name)) {
                if (procedure_interfaces.hasVisibleProcedureReference(self, call.name)) {
                    return emitProcedureActualDiagnostic(self, value_expr, error.InvalidArgumentCount, "Type mismatch in function result");
                }
            }
        },
        else => {},
    }
    return emitProcedureActualDiagnostic(self, value_expr, error.AssignmentTypeMismatch, "Invalid procedure pointer assignment");
}

pub fn checkStructureConstructorProcedureComponentActual(
    self: *context.Context,
    component: context.Context.DerivedTypeInfo.ComponentInfo,
    actual_expr: *ast.Expr,
    comptime deps: anytype,
) CheckError!void {
    if (!component.procedure or !component.procedure_has_explicit_interface) return;
    const target_sig = procedureComponentSig(self, component) orelse return;
    const actual_sig = procedurePointerExprSig(self, actual_expr) orelse
        return emitProcedureActualDiagnostic(self, actual_expr, error.InvalidArgumentCount, "Type mismatch in argument");
    const formal = structureConstructorProcedureFormalArg(component, target_sig);
    try checkProcedureActualSigCompatibility(self, null, formal, actual_sig, actual_expr, deps);
}

fn rejectArrayPassedObjectProcedureComponentPointerAssignment(
    self: *context.Context,
    target_expr: *ast.Expr,
) CheckError!void {
    const comp = switch (target_expr.*) {
        .component => |comp| comp,
        else => return,
    };
    if (comp.has_parens) return;

    const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch return;
    if (base_spec.lowered_kind != .derived) return;
    const derived_name = base_spec.derived_type_name orelse return;
    const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse return;
    if (!component.procedure or component.procedure_nopass) return;
    if (resolve_expr.exprRank(self, comp.base) == 0) return;

    return emitProcedureActualDiagnostic(self, target_expr, error.InvalidArgumentCount, "must not have the POINTER attribute");
}

pub fn countCallAltReturnArgs(args: []ast.CallArg) usize {
    var count: usize = 0;
    for (args) |arg| {
        if (arg == .alt_return) count += 1;
    }
    return count;
}

pub fn checkKnownProcedureCallArity(
    self: *context.Context,
    name: []const u8,
    matched_generic_sig: ?context.Context.ProcedureSig,
    got_expr: usize,
    got_alt_return: usize,
    is_call_stmt: bool,
    symbol_idx: ?usize,
) CheckError!void {
    if (symbol_idx orelse resolve_symbols.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        if (sym.storage == .dummy) return;
    }

    if (leaf_helpers.lookupIntrinsicArity(self, name)) |arity| {
        // A user procedure of the same name overrides the intrinsic, so its own
        // interface governs the argument count instead of the intrinsic arity.
        const user_sig = resolve_symbols.lookupKnownProcedureSig(self, name);
        const user_overrides = if (user_sig) |sig|
            (if (is_call_stmt) sig.kind == .subroutine else sig.kind == .function)
        else
            false;
        if (user_overrides or currentUnitDeclaresExternalProcedure(self, name)) return;
        if (got_alt_return != 0) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "wrong number of arguments");
        }
        if (got_expr < arity.min) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "Missing actual argument");
        }
        if (arity.max) |max| {
            if (got_expr > max) return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "wrong number of arguments");
        }
        return;
    }

    if (matched_generic_sig == null and
        resolve_symbols.isIntrinsicName(name) and
        !currentUnitDeclaresExternalProcedure(self, name) and
        resolve_symbols.lookupKnownProcedureSig(self, name) == null) return;

    const sig = matched_generic_sig orelse resolvedProcedureSig(self, name);
    if (!procedure_interfaces.calleeHasVisibleExplicitInterface(self, name) and
        !(sig != null and sig.?.definition_known_from_current_program)) return;

    if (sig) |resolved_sig| {
        if (is_call_stmt and resolved_sig.kind != .subroutine) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "actual argument is not a subroutine; the function has a type");
        }
        if (!is_call_stmt and resolved_sig.kind != .function) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "actual argument is not a function");
        }
        const min_expr = minimumRequiredProcedureArgs(resolved_sig);
        if (got_expr < min_expr) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "Missing actual argument");
        }
        if (got_expr > resolved_sig.arg_count) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "wrong number of arguments");
        }
        if (is_call_stmt and got_alt_return != resolved_sig.alt_return_count) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "wrong number of arguments");
        }
        if (!is_call_stmt and got_alt_return != 0) {
            return emitNamedProcedureDiagnostic(self, name, error.InvalidArgumentCount, "wrong number of arguments");
        }
        return;
    }
}

pub fn emitNamedProcedureDiagnostic(
    self: *context.Context,
    name: []const u8,
    err: anyerror,
    message: []const u8,
) CheckError {
    const advice = invalidArgumentAdvice();
    const primary = currentProcedureDiagnosticSource(self) orelse return err;
    const related_source = procedure_interfaces.findVisibleProcedureSource(self, name);
    if (related_source) |decl_source| {
        const related = [_]ast.DeclSource{decl_source};
        emitStructuredProcedureDiagnostic(
            self,
            primary,
            catalog.semantic.invalid_argument_count.code,
            message,
            "call site conflicts here",
            advice.notes,
            advice.helps,
            related[0..],
            "visible interface here",
        );
        return err;
    }
    self.setDiagnosticDetailed(
        primary.line,
        primary.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        primary.text,
        advice.notes,
        advice.helps,
    );
    return err;
}

pub fn checkExplicitInterfaceRequirementForCallArgs(
    self: *context.Context,
    name: []const u8,
    args: []const ast.CallArg,
    symbol_idx: ?usize,
) CheckError!void {
    if (leaf_helpers.lookupIntrinsicArity(self, name) != null) return;
    if (symbol_idx orelse resolve_symbols.findSymbolIndex(self, name)) |idx| {
        if (self.symbols.items[idx].is_intrinsic) return;
    }
    if (procedure_interfaces.calleeHasVisibleExplicitInterface(self, name)) return;
    if (procedure_interfaces.calleeRequiresExplicitInterface(self, name)) {
        return error.ExplicitInterfaceRequired;
    }
    const has_interface_sensitive_actual = hasExplicitInterfaceSensitiveCallArg(self, args);
    const has_keyword_actual = hasKeywordActualCallArg(args);
    if (symbol_idx orelse resolve_symbols.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        if (sym.is_intrinsic or (sym.is_external and !has_interface_sensitive_actual and !has_keyword_actual)) return;
    }
    if (has_keyword_actual) {
        return error.ExplicitInterfaceRequired;
    }
    for (args) |arg| {
        if (arg != .expr) continue;
        if (procedure_interfaces.requiresExplicitInterfaceForActual(self, arg.expr.value)) {
            self.setCurrentSource(self.sourceForExpr(arg.expr.value));
            if (procedure_interfaces.explicitInterfaceRestrictionMessageForActual(self, arg.expr.value)) |message| {
                return emitProcedureActualDiagnostic(self, arg.expr.value, error.InvalidArgumentCount, message);
            }
            return error.ExplicitInterfaceRequired;
        }
    }
}

pub fn minimumRequiredProcedureArgs(sig: context.Context.ProcedureSig) usize {
    if (sig.args.len == 0) return sig.arg_count;
    var required: usize = 0;
    for (sig.args) |arg| {
        if (!arg.optional) required += 1;
    }
    return required;
}

pub fn checkExplicitInterfaceRequirementForExprArgs(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
    symbol_idx: ?usize,
) CheckError!void {
    if (std.ascii.eqlIgnoreCase(name, "null")) return;
    if (leaf_helpers.lookupIntrinsicArity(self, name) != null) return;
    if (procedure_interfaces.calleeHasVisibleExplicitInterface(self, name)) return;
    if (procedure_interfaces.calleeRequiresExplicitInterface(self, name)) {
        return error.ExplicitInterfaceRequired;
    }
    const has_interface_sensitive_actual = hasExplicitInterfaceSensitiveExprArg(self, args);
    if (symbol_idx orelse resolve_symbols.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        if (sym.is_intrinsic or (sym.is_external and !has_interface_sensitive_actual)) return;
    }
    for (args) |arg| {
        if (procedure_interfaces.requiresExplicitInterfaceForActual(self, arg)) {
            self.setCurrentSource(self.sourceForExpr(arg));
            if (procedure_interfaces.explicitInterfaceRestrictionMessageForActual(self, arg)) |message| {
                return emitProcedureActualDiagnostic(self, arg, error.InvalidArgumentCount, message);
            }
            return error.ExplicitInterfaceRequired;
        }
    }
}
