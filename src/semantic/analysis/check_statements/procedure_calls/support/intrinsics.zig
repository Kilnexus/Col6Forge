const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const symbols = @import("../../../../symbol/mod.zig");
const context = @import("../../../context.zig");
const symbols_mod = @import("../../../resolve_symbols.zig");
const procedure_interfaces = @import("../../procedure_interfaces.zig");
const constants = @import("../../../resolve_const.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const assumed_size = @import("../../../assumed_size.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const leaf_helpers = @import("../../leaf_helpers.zig");
const c_funloc = @import("c_funloc.zig");
const procedure_size = @import("procedure_size.zig");
const present_intrinsic = @import("present_intrinsic.zig");
const shift_intrinsics = @import("shift_intrinsics.zig");
const reshape_intrinsic = @import("reshape_intrinsic.zig");
const type_inquiry_intrinsics = @import("type_inquiry_intrinsics.zig");
const coarray_intrinsics = @import("coarray_intrinsics.zig");
const c_pointer_intrinsics = @import("c_pointer_intrinsics.zig");
const command_intrinsics = @import("command_intrinsics.zig");
const intrinsics_call_constraints = @import("intrinsics_call_constraints.zig");
const intrinsics_expr_constraints = @import("intrinsics_expr_constraints.zig");
const actual_keywords = @import("../../actual_keywords.zig");

pub const CheckError = anyerror;

pub const CFPointerActuals = c_pointer_intrinsics.CFPointerActuals;
pub const collectCFPointerActuals = c_pointer_intrinsics.collectCFPointerActuals;
pub const checkCFPointerCallConstraints = c_pointer_intrinsics.checkCFPointerCallConstraints;
pub const checkCFProcPointerCallConstraints = c_pointer_intrinsics.checkCFProcPointerCallConstraints;
pub const isIsoCBindingDerivedType = c_pointer_intrinsics.isIsoCBindingDerivedType;
pub const isoCBindingAliasMatches = c_pointer_intrinsics.isoCBindingAliasMatches;

pub const typeMismatchArgumentMessage = intrinsics_expr_constraints.typeMismatchArgumentMessage;

// intrinsics_call_constraints
const checkMoveAllocCallConstraints = intrinsics_call_constraints.checkMoveAllocCallConstraints;
const checkMvbitsCallConstraints = intrinsics_call_constraints.checkMvbitsCallConstraints;
const checkRandomInitCallConstraints = intrinsics_call_constraints.checkRandomInitCallConstraints;
const checkRandomSeedCallConstraints = intrinsics_call_constraints.checkRandomSeedCallConstraints;
const checkDateAndTimeCallConstraints = intrinsics_call_constraints.checkDateAndTimeCallConstraints;
const checkGetCommandCallConstraints = intrinsics_call_constraints.checkGetCommandCallConstraints;
const checkGetCommandArgumentCallConstraints = intrinsics_call_constraints.checkGetCommandArgumentCallConstraints;
const checkGetEnvironmentVariableCallConstraints = intrinsics_call_constraints.checkGetEnvironmentVariableCallConstraints;
const checkLegacyWidecharCallConstraints = intrinsics_call_constraints.checkLegacyWidecharCallConstraints;

// intrinsics_expr_constraints
const exprIsBozLiteral = intrinsics_expr_constraints.exprIsBozLiteral;
const checkTransferExprArgs = intrinsics_expr_constraints.checkTransferExprArgs;
const checkStorageSizeExprArgs = intrinsics_expr_constraints.checkStorageSizeExprArgs;
const checkComplexExprArgs = intrinsics_expr_constraints.checkComplexExprArgs;
const checkMinMaxKeywordArgs = intrinsics_expr_constraints.checkMinMaxKeywordArgs;
const checkAcharExprArgs = intrinsics_expr_constraints.checkAcharExprArgs;
const checkBitExprIntrinsicConstraints = intrinsics_expr_constraints.checkBitExprIntrinsicConstraints;
const checkRepeatExprArgs = intrinsics_expr_constraints.checkRepeatExprArgs;
const checkSelectedCharKindExprArgs = intrinsics_expr_constraints.checkSelectedCharKindExprArgs;
const checkSelectedRealKindExprArgs = intrinsics_expr_constraints.checkSelectedRealKindExprArgs;
const checkSelectedIntKindExprArgs = intrinsics_expr_constraints.checkSelectedIntKindExprArgs;
const emitIntrinsicArgDiagnostic = intrinsics_expr_constraints.emitIntrinsicArgDiagnostic;
const exprNamesProcedure = intrinsics_expr_constraints.exprNamesProcedure;
const checkUnpackExprArgs = intrinsics_expr_constraints.checkUnpackExprArgs;
const checkEoshiftExprArgs = intrinsics_expr_constraints.checkEoshiftExprArgs;
const checkMatmulExprArgs = intrinsics_expr_constraints.checkMatmulExprArgs;
const checkMergeExprArgs = intrinsics_expr_constraints.checkMergeExprArgs;

pub fn checkIntrinsicCallConstraintsForCallArgs(
    self: *context.Context,
    name: []const u8,
    args: []const ast.CallArg,
) CheckError!void {
    if (std.ascii.eqlIgnoreCase(name, "random_init")) {
        try checkRandomInitCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "random_seed")) {
        try checkRandomSeedCallConstraints(self, args);
        return;
    }
    if (try command_intrinsics.checkCall(self, name, args)) return;
    if (leaf_helpers.lookupIntrinsicArity(self, name) == null) return;
    try checkIntrinsicSpecialActualRestrictionsForCallArgs(self, name, args);
    if (std.ascii.eqlIgnoreCase(name, "move_alloc")) {
        try checkMoveAllocCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "date_and_time")) {
        try checkDateAndTimeCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "get_command")) {
        try checkGetCommandCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "get_command_argument")) {
        try checkGetCommandArgumentCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "get_environment_variable")) {
        try checkGetEnvironmentVariableCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "mvbits")) {
        try checkMvbitsCallConstraints(self, args);
        return;
    }
    try checkLegacyWidecharCallConstraints(self, name, args);
    if (std.ascii.eqlIgnoreCase(name, "c_f_pointer")) {
        try checkCFPointerCallConstraints(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "c_f_procpointer")) {
        try checkCFProcPointerCallConstraints(self, args);
    }
}

pub fn checkIntrinsicCallConstraintsForExprArgs(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (self.f2003_std and (std.ascii.eqlIgnoreCase(name, "parity") or
        std.ascii.eqlIgnoreCase(name, "norm2") or
        std.ascii.eqlIgnoreCase(name, "iall") or
        std.ascii.eqlIgnoreCase(name, "iany") or
        std.ascii.eqlIgnoreCase(name, "iparity")))
    {
        const message = std.fmt.allocPrint(self.arena, "Symbol '.{s}. at (1) has no IMPLICIT type", .{name}) catch "has no IMPLICIT type";
        return emitIntrinsicArgDiagnostic(self, args[0], message);
    }
    if (self.f2003_std and
        (std.ascii.eqlIgnoreCase(name, "asinh") or std.ascii.eqlIgnoreCase(name, "acosh") or std.ascii.eqlIgnoreCase(name, "atanh")))
    {
        const message = std.fmt.allocPrint(self.arena, "Symbol '.{s}. at (1) has no IMPLICIT type", .{name}) catch "has no IMPLICIT type";
        return emitIntrinsicArgDiagnostic(self, args[0], message);
    }
    if (std.ascii.eqlIgnoreCase(name, "selected_real_kind")) {
        for (args) |arg| {
            if (self.f2003_std and actual_keywords.exprHasOwnKeyword(self, arg, "radix")) {
                return emitIntrinsicArgDiagnostic(self, arg, "Fortran 2008: SELECTED_REAL_KIND with RADIX argument");
            }
        }
    }
    if (std.ascii.eqlIgnoreCase(name, "unpack")) {
        try checkUnpackExprArgs(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "eoshift")) {
        try checkEoshiftExprArgs(self, args);
    }
    if (std.ascii.eqlIgnoreCase(name, "matmul")) {
        try checkMatmulExprArgs(self, args);
    }
    try checkMinMaxKeywordArgs(self, name, args);
    if (leaf_helpers.lookupIntrinsicArity(self, name) == null) return;
    if (std.ascii.eqlIgnoreCase(name, "findloc") and args.len >= 2) {
        try checkFindlocTypeConformance(self, args[0], args[1]);
    }
    try checkIntrinsicSpecialActualRestrictionsForExprArgs(self, name, args);
    if (std.ascii.eqlIgnoreCase(name, "selected_char_kind")) {
        try checkSelectedCharKindExprArgs(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "selected_real_kind")) {
        try checkSelectedRealKindExprArgs(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "selected_int_kind")) {
        try checkSelectedIntKindExprArgs(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "achar") or std.ascii.eqlIgnoreCase(name, "char")) {
        try checkAcharExprArgs(self, args);
        return;
    }
    if (intrinsicRequiresCharacterFirstArg(name)) {
        if (args.len >= 1) try checkCharacterFirstActual(self, name, args);
    }
    if (std.ascii.eqlIgnoreCase(name, "complex") or std.ascii.eqlIgnoreCase(name, "dcmplx")) {
        try checkComplexExprArgs(self, name, args);
        return;
    }

    if (std.ascii.eqlIgnoreCase(name, "sum") and args.len == 1) {
        _ = constants.evalConst(self, args[0]) catch |err| switch (err) {
            error.ArithmeticOverflow => {
                return emitIntrinsicArgDiagnostic(self, args[0], "arithmetic overflow in constant expression while folding SUM");
            },
            else => {},
        };
    }
    if (std.ascii.eqlIgnoreCase(name, "transfer")) {
        try checkTransferExprArgs(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "storage_size")) {
        try checkStorageSizeExprArgs(self, args);
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "c_associated")) {
        if (args.len >= 1 and resolve_expr.exprRank(self, args[0]) != 0) return emitIntrinsicArgDiagnostic(self, args[0], "argument of 'c_associated' intrinsic at (1) must be a scalar");
        if (args.len >= 2 and resolve_expr.exprRank(self, args[1]) != 0) return emitIntrinsicArgDiagnostic(self, args[1], "argument of 'c_associated' intrinsic at (1) must be a scalar");
    }
    if (std.ascii.eqlIgnoreCase(name, "is_contiguous") and args.len >= 1 and
        args[0].* == .call_or_subscript and std.ascii.eqlIgnoreCase(args[0].call_or_subscript.name, "null"))
    {
        return emitIntrinsicArgDiagnostic(self, args[0], "argument of IS_CONTIGUOUS shall be an associated pointer");
    }
    try coarray_intrinsics.checkExprArgs(self, name, args);
    try shift_intrinsics.checkExprArgs(self, name, args);
    try reshape_intrinsic.checkExprArgs(self, name, args);
    try type_inquiry_intrinsics.checkExprArgs(self, name, args);
    try checkBitExprIntrinsicConstraints(self, name, args);
    try checkRepeatExprArgs(self, name, args);
    try checkMergeExprArgs(self, name, args);
}

fn checkIntrinsicSpecialActualRestrictionsForCallArgs(
    self: *context.Context,
    name: []const u8,
    args: []const ast.CallArg,
) CheckError!void {
    var actual_idx: usize = 0;
    for (args) |arg| {
        if (arg != .expr) continue;
        try checkIntrinsicSpecialActualRestriction(self, name, arg.expr.value, actual_idx);
        actual_idx += 1;
    }
}

fn checkFindlocTypeConformance(
    self: *context.Context,
    array: *ast.Expr,
    value: *ast.Expr,
) CheckError!void {
    const array_spec = resolve_expr.exprTypeSpec(self, array) catch return;
    const value_spec = resolve_expr.exprTypeSpec(self, value) catch return;
    const array_kind = array_spec.kind_value orelse 1;
    const value_kind = value_spec.kind_value orelse 1;
    if (array_spec.lowered_kind != value_spec.lowered_kind or array_kind != value_kind) {
        return emitIntrinsicArgDiagnostic(self, value, "ARRAY and VALUE in FINDLOC at (1) and (2) must be in type conformance");
    }
}

fn checkIntrinsicSpecialActualRestrictionsForExprArgs(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    for (args, 0..) |arg, actual_idx| {
        try checkIntrinsicSpecialActualRestriction(self, name, arg, actual_idx);
    }
}

fn checkIntrinsicSpecialActualRestriction(
    self: *context.Context,
    name: []const u8,
    expr_node: *ast.Expr,
    actual_idx: usize,
) CheckError!void {
    if (actual_idx == 0 and std.ascii.eqlIgnoreCase(name, "norm2")) {
        const norm_spec = resolve_expr.exprTypeSpec(self, expr_node) catch null;
        if (norm_spec) |spec| {
            if (spec.lowered_kind != .real and spec.lowered_kind != .double_precision) {
                return emitIntrinsicArgDiagnostic(self, expr_node, "Argument of 'norm2' at (1) must be REAL");
            }
        }
        if (resolve_expr.exprRank(self, expr_node) == 0) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "must be an array");
        }
    }
    if (actual_idx == 0 and std.ascii.eqlIgnoreCase(name, "parity")) {
        const parity_spec = resolve_expr.exprTypeSpec(self, expr_node) catch null;
        if (parity_spec) |spec| {
            if (spec.lowered_kind != .logical) {
                return emitIntrinsicArgDiagnostic(self, expr_node, "Argument of 'parity' at (1) must be LOGICAL");
            }
        }
        if (resolve_expr.exprRank(self, expr_node) == 0) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "must be an array");
        }
    }
    if (actual_idx == 0 and isGammaFamilyName(name)) {
        const gamma_spec = resolve_expr.exprTypeSpec(self, expr_node) catch null;
        if (gamma_spec) |spec| {
            if (spec.lowered_kind != .real) {
                if (std.ascii.eqlIgnoreCase(name, "gamma")) {
                    return emitIntrinsicArgDiagnostic(self, expr_node, "Intrinsic 'gamma' at (1) is not consistent with a specific intrinsic interface");
                }
                const message = std.fmt.allocPrint(self.arena, "Argument of '{s}' at (1) must be REAL", .{name}) catch "Argument must be REAL";
                return emitIntrinsicArgDiagnostic(self, expr_node, message);
            }
        }
    }
    if (std.ascii.eqlIgnoreCase(name, "kind") and actual_idx == 0) {
        if (exprNamesProcedure(self, expr_node)) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Argument of KIND at (1) must be a data entity");
        }
        const kind_spec = resolve_expr.exprTypeSpec(self, expr_node) catch null;
        if (kind_spec) |spec| {
            if (spec.lowered_kind == .derived or spec.assumed_type) {
                return emitIntrinsicArgDiagnostic(self, expr_node, "Argument of KIND at (1) must be of intrinsic type");
            }
        }
    }
    if (exprIsNoArgCheck(self, expr_node) and !intrinsicAllowsNoArgCheck(name)) {
        return emitIntrinsicArgDiagnostic(self, expr_node, "Variable with NO_ARG_CHECK attribute at (1) is only permitted as argument to the intrinsic functions C_LOC and PRESENT");
    }
    if (std.ascii.eqlIgnoreCase(name, "c_loc") and actual_idx == 0 and !expr_attributes.isCAddressableDataTarget(self, expr_node)) return emitIntrinsicArgDiagnostic(self, expr_node, "Argument X at (1) to C_LOC shall have either the POINTER or the TARGET attribute");
    if (std.ascii.eqlIgnoreCase(name, "c_funloc") and actual_idx == 0) {
        return c_funloc.checkActual(self, expr_node, emitIntrinsicArgDiagnostic);
    }
    if ((std.ascii.eqlIgnoreCase(name, "c_sizeof") or std.ascii.eqlIgnoreCase(name, "sizeof")) and actual_idx == 0) {
        try procedure_size.checkActual(self, name, expr_node, emitIntrinsicArgDiagnostic);
    }
    if (std.ascii.eqlIgnoreCase(name, "present") and actual_idx == 0) {
        return present_intrinsic.checkActual(self, expr_node, emitIntrinsicArgDiagnostic);
    }
    if (exprIsBozLiteral(expr_node)) {
        if (std.ascii.eqlIgnoreCase(name, "c_sizeof")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "cannot appear");
        }
        if (std.ascii.eqlIgnoreCase(name, "sizeof") or
            std.ascii.eqlIgnoreCase(name, "storage_size") or
            std.ascii.eqlIgnoreCase(name, "transfer"))
        {
            return emitIntrinsicArgDiagnostic(self, expr_node, "cannot be an actual argument");
        }
    }
    if (exprIsAssumedRank(self, expr_node)) {
        if (intrinsicAllowsAssumedRank(name, actual_idx)) return;
        if (std.ascii.eqlIgnoreCase(name, "ubound")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-rank argument at (1) is only permitted as first actual argument to the intrinsic inquiry function ubound");
        }
        return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-rank argument at (1) is only permitted as actual argument to intrinsic inquiry functions");
    }
    if (exprIsAssumedType(self, expr_node)) {
        if (std.ascii.eqlIgnoreCase(name, "sizeof")) {
            const arg_name = if (expr_node.* == .identifier) expr_node.identifier else "argument";
            const message = std.fmt.allocPrint(
                self.arena,
                "'{s}' argument of 'sizeof' intrinsic at (1) shall not be TYPE(*)",
                .{arg_name},
            ) catch "Argument of 'sizeof' intrinsic at (1) shall not be TYPE(*)";
            return emitIntrinsicArgDiagnostic(self, expr_node, message);
        }
        if (std.ascii.eqlIgnoreCase(name, "c_sizeof")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-type argument at (1) is not permitted as actual argument to the intrinsic c_sizeof");
        }
        if (std.ascii.eqlIgnoreCase(name, "storage_size")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-type argument at (1) is not permitted as actual argument to the intrinsic storage_size");
        }
        if (intrinsicAllowsAssumedType(name, actual_idx)) return;
        if (std.ascii.eqlIgnoreCase(name, "ubound")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-type argument at (1) is only permitted as first actual argument to the intrinsic ubound");
        }

        if (std.ascii.eqlIgnoreCase(name, "transfer")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-type argument at (1) is not permitted as actual argument to the intrinsic transfer");
        }
        return emitIntrinsicArgDiagnostic(self, expr_node, "Assumed-type argument at (1) is only permitted as actual argument to intrinsic inquiry functions");
    }
    if (assumed_size.exprHasAssumedSizeArray(self, expr_node)) {
        if (actual_idx == 0 and
            (std.ascii.eqlIgnoreCase(name, "lbound") or
                std.ascii.eqlIgnoreCase(name, "loc") or
                std.ascii.eqlIgnoreCase(name, "c_loc") or
                std.ascii.eqlIgnoreCase(name, "len"))) return;
        if (actual_idx == 0 and std.ascii.eqlIgnoreCase(name, "storage_size")) return;
        if (actual_idx == 0 and std.ascii.eqlIgnoreCase(name, "sizeof")) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "Argument of 'sizeof' intrinsic at (1) shall not be an assumed-size array");
        }
        if (actual_idx == 0 and std.ascii.eqlIgnoreCase(name, "shape")) {
            if (assumed_size.exprNeedsExplicitLastUpperBound(self, expr_node)) {
                return emitIntrinsicArgDiagnostic(self, expr_node, assumed_size.shapeAssumedSizeMessage(self, expr_node));
            }
            return;
        }
        if (actual_idx == 0 and
            (std.ascii.eqlIgnoreCase(name, "size") or std.ascii.eqlIgnoreCase(name, "ubound")))
        {
            return;
        }
        if (assumed_size.exprNeedsExplicitLastUpperBound(self, expr_node)) {
            return emitIntrinsicArgDiagnostic(self, expr_node, "upper bound in the last dimension");
        }
    }
}

fn intrinsicAllowsNoArgCheck(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "c_loc") or std.ascii.eqlIgnoreCase(name, "present");
}

fn intrinsicAllowsAssumedRank(name: []const u8, actual_idx: usize) bool {
    if (std.ascii.eqlIgnoreCase(name, "c_loc") or
        std.ascii.eqlIgnoreCase(name, "present") or
        std.ascii.eqlIgnoreCase(name, "c_sizeof") or
        std.ascii.eqlIgnoreCase(name, "sizeof"))
    {
        return actual_idx == 0;
    }
    return intrinsicAllowsInquiryArrayActual(name, actual_idx);
}

fn intrinsicAllowsAssumedType(name: []const u8, actual_idx: usize) bool {
    if (std.ascii.eqlIgnoreCase(name, "c_loc") or
        std.ascii.eqlIgnoreCase(name, "present") or
        std.ascii.eqlIgnoreCase(name, "c_sizeof") or
        std.ascii.eqlIgnoreCase(name, "sizeof"))
    {
        return actual_idx == 0;
    }
    return intrinsicAllowsInquiryArrayActual(name, actual_idx);
}

fn intrinsicAllowsInquiryArrayActual(name: []const u8, actual_idx: usize) bool {
    if (actual_idx != 0) return false;
    return std.ascii.eqlIgnoreCase(name, "associated") or
        std.ascii.eqlIgnoreCase(name, "lbound") or
        std.ascii.eqlIgnoreCase(name, "ubound") or
        std.ascii.eqlIgnoreCase(name, "shape") or
        std.ascii.eqlIgnoreCase(name, "size") or
        std.ascii.eqlIgnoreCase(name, "rank") or
        std.ascii.eqlIgnoreCase(name, "storage_size") or
        std.ascii.eqlIgnoreCase(name, "is_contiguous");
}

fn exprIsAssumedType(self: *context.Context, expr_node: *ast.Expr) bool {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    return spec.assumed_type;
}

fn exprIsAssumedRank(self: *context.Context, expr_node: *ast.Expr) bool {
    const idx = rootActualSymbolIndex(self, expr_node) orelse return false;
    return symbolIsAssumedRank(self, self.symbols.items[idx]);
}

fn exprIsNoArgCheck(self: *context.Context, expr_node: *ast.Expr) bool {
    const idx = rootActualSymbolIndex(self, expr_node) orelse return false;
    return self.symbols.items[idx].no_arg_check;
}

fn rootActualSymbolIndex(self: *context.Context, expr_node: *ast.Expr) ?usize {
    return switch (expr_node.*) {
        .identifier => |name| self.ref_symbol_index.get(@intFromPtr(expr_node)) orelse resolve_symbols.findSymbolIndex(self, name),
        .call_or_subscript => |call| self.ref_symbol_index.get(@intFromPtr(expr_node)) orelse resolve_symbols.findSymbolIndex(self, call.name),
        .substring => |sub| resolve_symbols.findSymbolIndex(self, sub.name),
        .component => |comp| rootActualSymbolIndex(self, comp.base),
        else => null,
    };
}

fn symbolIsAssumedRank(_: *context.Context, sym: symbols.Symbol) bool {
    if (sym.dims.len != 1) return false;
    const dim = sym.dims[0];
    return switch (dim.*) {
        .dim_range => |range| range.from_dotdot,
        else => false,
    };
}

fn intrinsicRequiresCharacterFirstArg(name: []const u8) bool {
    const names = [_][]const u8{
        "LEN", "LEN_TRIM", "TRIM", "ADJUSTL", "ADJUSTR", "INDEX", "SCAN", "VERIFY", "REPEAT",
    };
    for (names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) return true;
    }
    return false;
}

fn checkCharacterFirstActual(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (procedure_interfaces.hasVisibleGenericInterface(self, name)) return;
    if (symbols_mod.lookupKnownProcedureSig(self, name) != null) return;
    if (std.ascii.eqlIgnoreCase(name, "len") and args.len >= 2) {
        const kind_spec = resolve_expr.exprTypeSpec(self, args[1]) catch return;
        if (kind_spec.lowered_kind != .integer) return;
    }
    const arg = args[0];
    const spec = resolve_expr.exprTypeSpec(self, arg) catch return;
    if (spec.lowered_kind == .character) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "argument of '{s}' intrinsic at (1) must be CHARACTER",
        .{name},
    ) catch "argument of intrinsic at (1) must be CHARACTER";
    return emitIntrinsicArgDiagnostic(self, arg, message);
}

fn isGammaFamilyName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "gamma") or
        std.ascii.eqlIgnoreCase(name, "lgamma") or
        std.ascii.eqlIgnoreCase(name, "dgamma") or
        std.ascii.eqlIgnoreCase(name, "algama") or
        std.ascii.eqlIgnoreCase(name, "dlgama");
}
