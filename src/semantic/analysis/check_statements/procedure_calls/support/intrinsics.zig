const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const common_diag = @import("../../../../../common/diagnostic.zig");
const catalog = @import("../../../../../common/error_catalog.zig");
const procedure_pass = @import("../../../../../common/procedure_pass.zig");
const free_form = @import("../../../../../frontend/free_form.zig");
const parser = @import("../../../../../frontend/parser/mod.zig");
const symbols = @import("../../../../symbol/mod.zig");
const literal_utils = @import("../../../../evaluator/literals.zig");
const procedure_inference = @import("../../../../split/api/procedure_inference.zig");
const context = @import("../../../context.zig");
const symbols_mod = @import("../../../resolve_symbols.zig");
const procedure_interfaces = @import("../../procedure_interfaces.zig");
const constants = @import("../../../resolve_const.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const assumed_size = @import("../../../assumed_size.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");
const abstract_expr_use = @import("../../abstract_expr_use.zig");
const leaf_helpers = @import("../../leaf_helpers.zig");
const procedure_call_diagnostics = @import("../../procedure_call_diagnostics.zig");
const c_funloc = @import("c_funloc.zig");
const procedure_size = @import("procedure_size.zig");
const present_intrinsic = @import("present_intrinsic.zig");
const shift_intrinsics = @import("shift_intrinsics.zig");
const reshape_intrinsic = @import("reshape_intrinsic.zig");
const type_inquiry_intrinsics = @import("type_inquiry_intrinsics.zig");
const coarray_intrinsics = @import("coarray_intrinsics.zig");
const mvbits_constraints = @import("mvbits_constraints.zig");
const c_pointer_intrinsics = @import("c_pointer_intrinsics.zig");
const command_intrinsics = @import("command_intrinsics.zig");
const static_shapes = @import("../../static_shapes.zig");
pub const CheckError = anyerror;
const exprIsVariableDefinitionActual = procedure_call_diagnostics.exprIsVariableDefinitionActual;
pub const CFPointerActuals = c_pointer_intrinsics.CFPointerActuals;
pub const collectCFPointerActuals = c_pointer_intrinsics.collectCFPointerActuals;
pub const checkCFPointerCallConstraints = c_pointer_intrinsics.checkCFPointerCallConstraints;
pub const checkCFProcPointerCallConstraints = c_pointer_intrinsics.checkCFProcPointerCallConstraints;
pub const isIsoCBindingDerivedType = c_pointer_intrinsics.isIsoCBindingDerivedType;
pub const isoCBindingAliasMatches = c_pointer_intrinsics.isoCBindingAliasMatches;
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

fn exprIsBozLiteral(expr_node: *ast.Expr) bool {
    if (expr_node.* != .literal or expr_node.literal.kind != .string) return false;
    return literal_utils.parseBozDigits(expr_node.literal.text) != null;
}

fn checkTransferExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 2) return;
    if (exprNamesProcedure(self, args[0])) {
        return emitIntrinsicArgDiagnostic(self, args[0], "'SOURCE' argument of 'TRANSFER' at (1) must be a variable");
    }
    if (exprNamesProcedure(self, args[1])) {
        return emitIntrinsicArgDiagnostic(self, args[1], "'MOLD' argument of 'TRANSFER' at (1) must be a variable");
    }
    if (resolve_expr.exprRank(self, args[1]) == 0) return;
    const mold_storage_bits = constants.exprMeasure(self, args[1], .storage_size_bits) orelse return;
    if (mold_storage_bits != 0) return;
    return emitIntrinsicArgDiagnostic(self, args[1], "MOLD argument at (1) to TRANSFER shall not have storage size 0");
}

fn checkStorageSizeExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len == 0) return;
    if (exprIsNullPointerIntrinsic(args[0])) {
        return emitIntrinsicArgDiagnostic(self, args[0], "cannot be an actual argument to STORAGE_SIZE");
    }
    if (args.len < 2) return;
    const kind_arg = args[1];
    if (resolve_expr.exprRank(self, kind_arg) != 0) {
        return emitIntrinsicArgDiagnostic(self, kind_arg, "must be a scalar");
    }
    const kind_spec = try resolve_expr.exprTypeSpec(self, kind_arg);
    if (kind_spec.lowered_kind != .integer) {
        return emitIntrinsicArgDiagnostic(self, kind_arg, "must be INTEGER");
    }
    _ = constants.evalConst(self, kind_arg) catch null orelse {
        return emitIntrinsicArgDiagnostic(self, kind_arg, "must be a constant");
    };
}

fn exprIsNullPointerIntrinsic(expr_node: *ast.Expr) bool {
    return switch (expr_node.*) {
        .call_or_subscript => |call| std.ascii.eqlIgnoreCase(call.name, "null"),
        else => false,
    };
}

fn checkComplexExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (std.ascii.eqlIgnoreCase(name, "complex") and args.len < 2) {
        if (args.len == 0) return error.InvalidArgumentCount;
        return emitIntrinsicArgDiagnostic(self, args[0], "Missing actual argument");
    }
    for (args) |arg| {
        if (exprIsBozLiteral(arg)) continue;
        const spec = resolve_expr.exprTypeSpec(self, arg) catch continue;
        switch (spec.lowered_kind) {
            .integer, .real, .double_precision, .complex, .complex_double => {},
            else => return emitIntrinsicArgDiagnostic(self, arg, "must be INTEGER or REAL"),
        }
    }
}

const MinMaxFamily = enum { variadic, fixed_two };

fn minMaxFamily(name: []const u8) ?MinMaxFamily {
    if (std.ascii.eqlIgnoreCase(name, "max") or
        std.ascii.eqlIgnoreCase(name, "min") or
        std.ascii.eqlIgnoreCase(name, "max0") or
        std.ascii.eqlIgnoreCase(name, "min0") or
        std.ascii.eqlIgnoreCase(name, "amax0") or
        std.ascii.eqlIgnoreCase(name, "amin0")) return .variadic;
    if (std.ascii.eqlIgnoreCase(name, "max1") or
        std.ascii.eqlIgnoreCase(name, "amax1") or
        std.ascii.eqlIgnoreCase(name, "dmax1") or
        std.ascii.eqlIgnoreCase(name, "min1") or
        std.ascii.eqlIgnoreCase(name, "amin1") or
        std.ascii.eqlIgnoreCase(name, "dmin1")) return .fixed_two;
    return null;
}

fn minMaxKeywordNumber(keyword: []const u8) ?usize {
    if (keyword.len < 2) return null;
    if (keyword[0] != 'a' and keyword[0] != 'A') return null;
    var value: usize = 0;
    for (keyword[1..]) |ch| {
        if (!std.ascii.isDigit(ch)) return null;
        value = value * 10 + (ch - '0');
    }
    return if (value == 0) null else value;
}

fn checkMinMaxKeywordArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    const family = minMaxFamily(name) orelse return;
    if (args.len == 0) return;

    var used: [256]bool = [_]bool{false} ** 256;
    var positional: usize = 0;
    var saw_keyword = false;
    for (args) |arg| {
        const keyword = ast.assignmentKeywordBefore(self.sourceForExpr(arg) orelse .{});
        if (keyword) |kw| {
            saw_keyword = true;
            const number = minMaxKeywordNumber(kw) orelse {
                const message = std.fmt.allocPrint(self.arena, "Unknown argument '{s}'", .{kw}) catch "Unknown argument";
                return emitIntrinsicArgDiagnostic(self, arg, message);
            };
            if (number <= positional) {
                const message = std.fmt.allocPrint(self.arena, "Duplicate argument 'a{d}'", .{number}) catch "Duplicate argument";
                return emitIntrinsicArgDiagnostic(self, arg, message);
            }
            if (number < used.len and used[number]) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Argument keyword '{s}' has already appeared in the current argument list",
                    .{kw},
                ) catch "has already appeared in the current argument list";
                return emitIntrinsicArgDiagnostic(self, arg, message);
            }
            if (number < used.len) used[number] = true;
        } else {
            if (saw_keyword) {
                return emitIntrinsicArgDiagnostic(self, arg, "Missing keyword name in actual argument list");
            }
            positional += 1;
        }
    }

    const expected_count: usize = switch (family) {
        .variadic => args.len,
        .fixed_two => 2,
    };
    var number: usize = 1;
    while (number <= expected_count and number < used.len) : (number += 1) {
        if (number <= positional or used[number]) continue;
        const message = std.fmt.allocPrint(
            self.arena,
            "Missing 'a{d}' argument to the {s} intrinsic",
            .{ number, name },
        ) catch "Missing argument to the intrinsic";
        return emitIntrinsicArgDiagnostic(self, args[args.len - 1], message);
    }
}

fn checkAcharExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len == 0 or args.len > 2) return;
    const scalar_value = try constIntegerValue(self, args[0]) orelse return;
    if (scalar_value < 0) {
        return emitIntrinsicArgDiagnostic(self, args[0], "negative");
    }
    const max_value = try acharMaxValue(self, args);
    if (scalar_value > max_value) {
        return emitIntrinsicArgDiagnostic(self, args[0], "too large for the collating sequence");
    }
}

fn acharMaxValue(self: *context.Context, args: []*ast.Expr) CheckError!i64 {
    if (args.len < 2) return 255;
    const kind_value = try constIntegerValue(self, args[1]) orelse return 255;
    if (kind_value == 4) return std.math.maxInt(u21);
    return 255;
}

fn constIntegerValue(self: *context.Context, expr_node: *ast.Expr) CheckError!?i64 {
    const value = (try constants.evalConst(self, expr_node)) orelse return null;
    return switch (value) {
        .integer => |int_value| int_value,
        else => null,
    };
}

fn constIntegerScalarOrSingleElement(self: *context.Context, expr_node: *ast.Expr) CheckError!?i64 {
    if (expr_node.* == .array_constructor and expr_node.array_constructor.items.len == 1) {
        return constIntegerValue(self, expr_node.array_constructor.items[0]);
    }
    if (exprIsBozLiteral(expr_node)) return literal_utils.parseBozInt(expr_node.literal.text) catch null;
    return constIntegerValue(self, expr_node);
}

fn integerStorageBits(self: *context.Context, expr_node: *ast.Expr) CheckError!?i64 {
    if (exprIsBozLiteral(expr_node)) return self.target_layout.default_integer_bits;
    const spec = try resolve_expr.exprTypeSpec(self, expr_node);
    if (spec.lowered_kind != .integer) return null;
    const kind_bytes = spec.kind_value orelse @divTrunc(@as(i64, self.target_layout.default_integer_bits), 8);
    return kind_bytes * 8;
}

fn checkBitExprIntrinsicConstraints(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (std.ascii.eqlIgnoreCase(name, "ibclr") or std.ascii.eqlIgnoreCase(name, "ibset")) {
        if (args.len < 2) return;
        const pos = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        if (pos < 0) return emitIntrinsicArgDiagnostic(self, args[1], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse return;
        if (pos >= bits) return emitIntrinsicArgDiagnostic(self, args[1], "must be less than");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "ibits")) {
        if (args.len < 3) return;
        const pos = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        const len = try constIntegerScalarOrSingleElement(self, args[2]) orelse return;
        if (pos < 0) return emitIntrinsicArgDiagnostic(self, args[1], "must be nonnegative");
        if (len < 0) return emitIntrinsicArgDiagnostic(self, args[2], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse return;
        if (pos + len > bits) return emitIntrinsicArgDiagnostic(self, args[2], "must be less than");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "ishft") or std.ascii.eqlIgnoreCase(name, "ishftc")) {
        if (args.len < 2) return;
        const shift = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        const size = if (args.len >= 3)
            try constIntegerScalarOrSingleElement(self, args[2]) orelse return
        else
            try integerStorageBits(self, args[0]) orelse return;
        if (size <= 0) return emitIntrinsicArgDiagnostic(self, args[2], "must be positive");
        if (@abs(shift) > size) return emitIntrinsicArgDiagnostic(self, args[1], "absolute value of SHIFT");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "dshiftl") or std.ascii.eqlIgnoreCase(name, "dshiftr")) {
        if (args.len < 3) return;
        if (exprIsBozLiteral(args[0]) and exprIsBozLiteral(args[1])) {
            return emitIntrinsicArgDiagnostic(self, args[1], "cannot both be");
        }
        if (!exprIsBozLiteral(args[0]) and !exprIsBozLiteral(args[1])) {
            const left_spec = try resolve_expr.exprTypeSpec(self, args[0]);
            const right_spec = try resolve_expr.exprTypeSpec(self, args[1]);
            if (left_spec.lowered_kind != right_spec.lowered_kind or left_spec.kind_value != right_spec.kind_value) {
                return emitIntrinsicArgDiagnostic(self, args[1], "must be the same type and kind");
            }
        }
        const shift = try constIntegerScalarOrSingleElement(self, args[2]) orelse return;
        if (shift < 0) return emitIntrinsicArgDiagnostic(self, args[2], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse try integerStorageBits(self, args[1]) orelse return;
        if (shift > bits) return emitIntrinsicArgDiagnostic(self, args[2], "must be less than or equal");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "maskl") or std.ascii.eqlIgnoreCase(name, "maskr")) {
        if (args.len < 1) return;
        const bits = try constIntegerScalarOrSingleElement(self, args[0]) orelse return;
        if (bits < 0) return emitIntrinsicArgDiagnostic(self, args[0], "must be nonnegative");
        const kind_bits: i64 = if (args.len >= 2)
            (try constIntegerScalarOrSingleElement(self, args[1]) orelse 4) * 8
        else
            self.target_layout.default_integer_bits;
        if (bits > kind_bits) return emitIntrinsicArgDiagnostic(self, args[0], "must be less than or equal");
    }
}

fn checkRepeatExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (!std.ascii.eqlIgnoreCase(name, "repeat") or args.len < 2) return;
    const copies = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
    if (copies < 0) return emitIntrinsicArgDiagnostic(self, args[1], "Argument NCOPIES of REPEAT intrinsic is negative");
    const spec = try resolve_expr.exprTypeSpec(self, args[0]);
    const char_len = spec.char_len orelse return;
    if (char_len > 0 and copies > @divTrunc(std.math.maxInt(i64), @as(i64, @intCast(char_len)))) {
        return emitIntrinsicArgDiagnostic(self, args[1], "Argument NCOPIES of REPEAT intrinsic is too large");
    }
}

fn checkSelectedCharKindExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    try checkSelectedKindScalarArg(self, args, true, "must be CHARACTER");
}

fn checkSelectedRealKindExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    for (args) |arg| {
        if (resolve_expr.exprRank(self, arg) != 0) {
            return emitIntrinsicArgDiagnostic(self, arg, "must be a scalar");
        }
        const arg_spec = try resolve_expr.exprTypeSpec(self, arg);
        if (arg_spec.lowered_kind != .integer) {
            return emitIntrinsicArgDiagnostic(self, arg, "must be INTEGER");
        }
    }
}

fn checkSelectedIntKindExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    try checkSelectedKindScalarArg(self, args, false, "must be INTEGER");
}

fn checkSelectedKindScalarArg(
    self: *context.Context,
    args: []*ast.Expr,
    expect_character: bool,
    expected_message: []const u8,
) CheckError!void {
    if (args.len != 1) return;
    const arg = args[0];
    if (resolve_expr.exprRank(self, arg) != 0) {
        return emitIntrinsicArgDiagnostic(self, arg, "must be a scalar");
    }
    const arg_spec = try resolve_expr.exprTypeSpec(self, arg);
    const is_match = if (expect_character)
        arg_spec.lowered_kind == .character
    else
        arg_spec.lowered_kind == .integer;
    if (!is_match) {
        return emitIntrinsicArgDiagnostic(self, arg, expected_message);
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

const IntrinsicCallActual = struct {
    keyword: ?[]const u8 = null,
    value: *ast.Expr,
};

fn duplicateKeywordActual(args: []const ast.CallArg, keyword_name: []const u8) ?IntrinsicCallActual {
    var seen = false;
    for (args) |arg| {
        if (arg != .expr) continue;
        const actual = arg.expr;
        const keyword = actual.keyword orelse continue;
        if (!std.ascii.eqlIgnoreCase(keyword, keyword_name)) continue;
        if (seen) return .{ .keyword = keyword, .value = actual.value };
        seen = true;
    }
    return null;
}

fn nthOrKeywordActual(args: []const ast.CallArg, position: usize, keyword_name: ?[]const u8) ?IntrinsicCallActual {
    if (keyword_name) |keyword| {
        for (args) |arg| {
            if (arg != .expr) continue;
            const actual = arg.expr;
            if (actual.keyword) |kw| {
                if (std.ascii.eqlIgnoreCase(kw, keyword)) return .{ .keyword = kw, .value = actual.value };
            }
        }
    }
    var positional_idx: usize = 0;
    for (args) |arg| {
        if (arg != .expr) continue;
        const actual = arg.expr;
        if (actual.keyword != null) continue;
        if (positional_idx == position) return .{ .keyword = null, .value = actual.value };
        positional_idx += 1;
    }
    return null;
}

fn emitDuplicateIntrinsicKeywordDiagnostic(
    self: *context.Context,
    actual: IntrinsicCallActual,
    keyword_name: []const u8,
) CheckError {
    return emitIntrinsicArgDiagnostic(
        self,
        actual.value,
        std.fmt.allocPrint(self.arena, "Keyword '{s}' at (1) has already appeared in the current argument list", .{keyword_name}) catch "duplicate keyword in intrinsic call",
    );
}

fn exprIsScalarIntegerVariableAtLeastKind(self: *context.Context, expr_node: *ast.Expr, min_kind: i64) bool {
    if (!exprIsVariableDefinitionActual(self, expr_node)) return false;
    if (resolve_expr.exprRank(self, expr_node) != 0) return false;
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    if (spec.lowered_kind != .integer) return false;
    return spec.kind_value == null or spec.kind_value.? >= min_kind;
}

fn exprIsScalarCharacterVariableKindOne(self: *context.Context, expr_node: *ast.Expr) bool {
    if (!exprIsVariableDefinitionActual(self, expr_node)) return false;
    if (resolve_expr.exprRank(self, expr_node) != 0) return false;
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    if (spec.lowered_kind != .character) return false;
    return spec.kind_value == null or spec.kind_value.? == 1;
}

fn exprIsScalarCharacterKindOne(self: *context.Context, expr_node: *ast.Expr) bool {
    if (resolve_expr.exprRank(self, expr_node) != 0) return false;
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    if (spec.lowered_kind != .character) return false;
    return spec.kind_value == null or spec.kind_value.? == 1;
}

fn typeStringForCharacterActual(self: *context.Context, expr_node: *ast.Expr) []const u8 {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return "CHARACTER(*)";
    if (spec.lowered_kind != .character) return "CHARACTER(*)";
    const len_text = if (spec.char_len) |len|
        std.fmt.allocPrint(self.arena, "{d}", .{len}) catch "*"
    else
        "*";
    const kind_value = spec.kind_value orelse 1;
    return std.fmt.allocPrint(self.arena, "CHARACTER({s},{d})", .{ len_text, kind_value }) catch "CHARACTER(*)";
}

fn typeStringForProcedureTypeSpec(self: *context.Context, type_spec: symbols.TypeSpec) []const u8 {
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

pub fn typeMismatchArgumentMessage(self: *context.Context, actual: symbols.TypeSpec, formal: symbols.TypeSpec) []const u8 {
    return std.fmt.allocPrint(
        self.arena,
        "passed {s} to {s}",
        .{ typeStringForProcedureTypeSpec(self, actual), typeStringForProcedureTypeSpec(self, formal) },
    ) catch "Type mismatch in argument";
}

fn emitCharacterKindOneIntrinsicDiagnostic(
    self: *context.Context,
    expr_node: *ast.Expr,
    use_conversion_text: bool,
) CheckError {
    const message = if (use_conversion_text)
        std.fmt.allocPrint(self.arena, "'{s}' to 'CHARACTER(*)'", .{typeStringForCharacterActual(self, expr_node)}) catch "character kind mismatch"
    else
        "must be of kind 1";
    return emitIntrinsicArgDiagnostic(self, expr_node, message);
}

fn checkMoveAllocCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    if (duplicateKeywordActual(args, "stat")) |dup| return emitDuplicateIntrinsicKeywordDiagnostic(self, dup, "stat");
    if (duplicateKeywordActual(args, "errmsg")) |dup| return emitDuplicateIntrinsicKeywordDiagnostic(self, dup, "errmsg");

    const from_actual = nthOrKeywordActual(args, 0, "from");
    const to_actual = nthOrKeywordActual(args, 1, "to");

    if (from_actual) |actual| {
        if (moveAllocViolatesIntentIn(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "cannot be INTENT(IN)");
        }
    }
    if (to_actual) |actual| {
        if (moveAllocViolatesIntentIn(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "cannot be INTENT(IN)");
        }
    }
    if (from_actual != null and to_actual != null) {
        if (moveAllocDesignatorsConflict(from_actual.?.value, to_actual.?.value)) {
            return emitIntrinsicArgDiagnostic(self, to_actual.?.value, "violates aliasing restrictions");
        }
        const from_spec = resolve_expr.exprTypeSpec(self, from_actual.?.value) catch null;
        const to_spec = resolve_expr.exprTypeSpec(self, to_actual.?.value) catch null;
        if (from_spec != null and to_spec != null and from_spec.?.polymorphic and !to_spec.?.polymorphic) {
            return emitIntrinsicArgDiagnostic(self, to_actual.?.value, "must be polymorphic if FROM is polymorphic");
        }
    }

    if (nthOrKeywordActual(args, 2, "stat")) |actual| {
        if (!exprIsScalarIntegerVariableAtLeastKind(self, actual.value, 2)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "STAT= argument at (1) must be a scalar INTEGER variable of at least kind 2");
        }
    }
    if (nthOrKeywordActual(args, 3, "errmsg")) |actual| {
        if (!exprIsScalarCharacterVariableKindOne(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "ERRMSG= argument at (1) must be a scalar CHARACTER variable of at least kind 1");
        }
    }
}

fn checkMvbitsCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    try mvbits_constraints.checkShapeConformance(self, args);

    const from = nthOrKeywordActual(args, 0, "from") orelse return;
    const frompos = nthOrKeywordActual(args, 1, "frompos") orelse return;
    const len = nthOrKeywordActual(args, 2, "len") orelse return;
    const to = nthOrKeywordActual(args, 3, "to") orelse return;
    const topos = nthOrKeywordActual(args, 4, "topos") orelse return;

    const from_pos_value = try constIntegerScalarOrSingleElement(self, frompos.value) orelse return;
    const len_value = try constIntegerScalarOrSingleElement(self, len.value) orelse return;
    const to_pos_value = try constIntegerScalarOrSingleElement(self, topos.value) orelse return;
    if (from_pos_value < 0) return emitIntrinsicArgDiagnostic(self, frompos.value, "must be nonnegative");
    if (len_value < 0) return emitIntrinsicArgDiagnostic(self, len.value, "must be nonnegative");
    if (to_pos_value < 0) return emitIntrinsicArgDiagnostic(self, topos.value, "must be nonnegative");
    const from_bits = try integerStorageBits(self, from.value) orelse return;
    const to_bits = try integerStorageBits(self, to.value) orelse return;
    if (from_pos_value + len_value > from_bits) return emitIntrinsicArgDiagnostic(self, frompos.value, "must be less than");
    if (to_pos_value + len_value > to_bits) return emitIntrinsicArgDiagnostic(self, topos.value, "must be less than");
}

fn checkRandomInitCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    const repeatable = nthOrKeywordActual(args, 0, "repeatable");
    const image_distinct = nthOrKeywordActual(args, 1, "image_distinct");
    if (repeatable) |actual| try checkRandomInitLogicalScalar(self, actual.value);
    if (image_distinct) |actual| try checkRandomInitLogicalScalar(self, actual.value);
}

fn checkRandomInitLogicalScalar(self: *context.Context, expr_node: *ast.Expr) CheckError!void {
    if (resolve_expr.exprRank(self, expr_node) != 0) {
        return emitIntrinsicArgDiagnostic(self, expr_node, "must be a scalar");
    }
    const spec = try resolve_expr.exprTypeSpec(self, expr_node);
    if (spec.lowered_kind != .logical) {
        return emitIntrinsicArgDiagnostic(self, expr_node, "must be LOGICAL");
    }
}

fn checkRandomSeedCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    const size_actual = nthOrKeywordActual(args, 0, "size");
    const put_actual = nthOrKeywordActual(args, 1, "put");
    const get_actual = nthOrKeywordActual(args, 2, "get");

    if (get_actual) |actual| try checkRandomSeedActualSize(self, actual, "get");
    if (put_actual) |actual| try checkRandomSeedActualSize(self, actual, "put");

    if (size_actual) |actual| {
        if (moveAllocViolatesIntentIn(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "cannot be INTENT(IN)");
        }
    }

    var guaranteed_present: usize = 0;
    if (size_actual) |actual| {
        if (!exprIsOptionalDummy(self, actual.value)) guaranteed_present += 1;
    }
    if (put_actual) |actual| {
        if (!exprIsOptionalDummy(self, actual.value)) guaranteed_present += 1;
    }
    if (get_actual) |actual| {
        if (!exprIsOptionalDummy(self, actual.value)) guaranteed_present += 1;
    }
    if (guaranteed_present > 1) {
        const diagnostic_actual = get_actual orelse put_actual orelse size_actual orelse return;
        return emitIntrinsicArgDiagnostic(self, diagnostic_actual.value, "Too many arguments");
    }
}

fn checkRandomSeedActualSize(self: *context.Context, actual: IntrinsicCallActual, word: []const u8) CheckError!void {
    const count = staticActualElementCount(self, actual.value) orelse return;
    // libgfortran's RNG master state is 32 bytes; with default 4-byte integers
    // GET/PUT need at least 8 elements.
    const needed: i64 = 8;
    if (count >= needed) return;
    const message = try std.fmt.allocPrint(
        self.arena,
        "Size of '{s}' argument of 'random_seed' intrinsic at (1) too small ({d}/{d})",
        .{ word, count, needed },
    );
    return emitIntrinsicArgDiagnostic(self, actual.value, message);
}

fn staticActualElementCount(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    if (resolve_expr.exprRank(self, expr_node) == 0) return 1;
    const shape = static_shapes.staticShapeForExpr(self, expr_node) orelse return null;
    var total: i64 = 1;
    for (shape) |extent| total = std.math.mul(i64, total, extent) catch return null;
    return total;
}

fn exprIsOptionalDummy(self: *context.Context, expr_node: *ast.Expr) bool {
    const name = switch (expr_node.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.optional) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .procedure => |procedure_decl| {
                if (!procedure_decl.optional) continue;
                for (procedure_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .optional => |optional_decl| {
                for (optional_decl.names) |opt_name| {
                    if (std.ascii.eqlIgnoreCase(opt_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn moveAllocViolatesIntentIn(self: *context.Context, expr_node: *ast.Expr) bool {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const sig = resolve_symbols.lookupKnownProcedureSig(self, self.unit.name) orelse break :blk false;
            for (sig.args) |arg| {
                if (!std.ascii.eqlIgnoreCase(arg.name, name)) continue;
                break :blk arg.intent == .in and !arg.pointer;
            }
            break :blk false;
        },
        .component => |comp| blk: {
            if (exprHasPointerAttribute(self, comp.base)) break :blk false;
            break :blk moveAllocViolatesIntentIn(self, comp.base);
        },
        else => false,
    };
}

fn moveAllocDesignatorsConflict(a: *ast.Expr, b: *ast.Expr) bool {
    return sameMoveAllocDesignator(a, b) or moveAllocAncestorOf(a, b) or moveAllocAncestorOf(b, a);
}

fn sameMoveAllocDesignator(a: *ast.Expr, b: *ast.Expr) bool {
    return switch (a.*) {
        .identifier => switch (b.*) {
            .identifier => std.ascii.eqlIgnoreCase(a.identifier, b.identifier),
            else => false,
        },
        .component => |a_comp| switch (b.*) {
            .component => |b_comp| !a_comp.has_parens and !b_comp.has_parens and std.ascii.eqlIgnoreCase(a_comp.name, b_comp.name) and sameMoveAllocDesignator(a_comp.base, b_comp.base),
            else => false,
        },
        else => false,
    };
}

fn moveAllocAncestorOf(ancestor: *ast.Expr, expr_node: *ast.Expr) bool {
    var current = moveAllocParentDesignator(expr_node);
    while (current) |parent| : (current = moveAllocParentDesignator(parent)) {
        if (sameMoveAllocDesignator(ancestor, parent)) return true;
    }
    return false;
}

fn moveAllocParentDesignator(expr_node: *ast.Expr) ?*ast.Expr {
    return switch (expr_node.*) {
        .component => |comp| comp.base,
        else => null,
    };
}

fn checkDateAndTimeCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkDateAndTime(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

fn checkGetCommandCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkGetCommand(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

fn checkGetCommandArgumentCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkGetCommandArgument(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

fn checkGetEnvironmentVariableCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkGetEnvironmentVariable(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .exprIsScalarCharacterKindOne = exprIsScalarCharacterKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

fn checkLegacyWidecharCallConstraints(self: *context.Context, name: []const u8, args: []const ast.CallArg) CheckError!void {
    const conversion_style =
        std.ascii.eqlIgnoreCase(name, "getenv") or
        std.ascii.eqlIgnoreCase(name, "system");
    const char_positions: ?[]const usize = blk: {
        if (std.ascii.eqlIgnoreCase(name, "ctime")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "chdir")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "chmod")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "fdate")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "gerror")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "getcwd")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "getenv")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "getarg")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "getlog")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "fgetc")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "fget")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "fputc")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "fput")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "hostnm")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "link")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "perror")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "rename")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "lstat")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "stat")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "symlnk")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "system")) break :blk &.{0};
        break :blk null;
    };
    if (char_positions) |positions| {
        for (positions) |pos| {
            if (nthOrKeywordActual(args, pos, null)) |actual| {
                if (!exprIsScalarCharacterVariableKindOne(self, actual.value)) {
                    return emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, conversion_style);
                }
            }
        }
    }
}

fn emitIntrinsicArgDiagnostic(self: *context.Context, expr_node: *ast.Expr, message: []const u8) CheckError {
    return expr_diagnostics.emitExprKindDiagnostic(self, expr_node, .invalid_argument, message);
}

fn exprHasPointerAttribute(self: *context.Context, expr_node: *ast.Expr) bool {
    return expr_attributes.isPointerEntity(self, expr_node);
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

fn exprNamesProcedure(self: *context.Context, expr: *ast.Expr) bool {
    if (expr.* != .identifier) return false;
    const name = expr.identifier;
    if (self.unit.kind == .function) {
        if (std.ascii.eqlIgnoreCase(name, self.unit.name)) return false;
        if (self.unit.result_name) |result_name| {
            if (std.ascii.eqlIgnoreCase(name, result_name)) return false;
        }
    }
    if (symbols_mod.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        return (sym.kind == .function or sym.kind == .subroutine) and !sym.is_pointer;
    }
    return symbols_mod.lookupKnownProcedureSig(self, name) != null;
}

fn checkUnpackExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 3) return;
    if (static_shapes.staticElementCountForExpr(self, args[1])) |mask_elements| {
        if (static_shapes.staticElementCountForExpr(self, args[2])) |field_elements| {
            if (mask_elements != field_elements) {
                const shape_error = emitIntrinsicArgDiagnostic(self, args[2], "MASK and FIELD arguments of UNPACK at (1) must have identical shape");
                const source = self.sourceForExpr(args[2]) orelse self.current_source orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_argument_count.code,
                    "Cannot simplify expression",
                    source.text,
                );
                return shape_error;
            }
        }
    }
    const mask_count = parameterLogicalTrueCount(self, args[1]) orelse return;
    const vector_size = constructorElementCount(args[0]) orelse return;
    if (vector_size >= mask_count) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "Field argument of UNPACK must provide at least {d} elements",
        .{mask_count},
    ) catch "Field argument of UNPACK must provide at least enough elements";
    return emitIntrinsicArgDiagnostic(self, args[0], message);
}

fn parameterLogicalTrueCount(self: *context.Context, mask: *ast.Expr) ?usize {
    if (mask.* != .identifier) return null;
    const name = mask.identifier;
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
                    const init_expr = item.init orelse return null;
                    return logicalTrueCountInExpr(init_expr);
                }
            },
            else => {},
        }
    }
    return null;
}

fn logicalTrueCountInExpr(expr: *ast.Expr) ?usize {
    return switch (expr.*) {
        .array_constructor => |constructor| blk: {
            var count: usize = 0;
            for (constructor.items) |item| {
                if (item.* == .implied_do) break :blk null;
                count += logicalTrueCountInExpr(item) orelse break :blk null;
            }
            break :blk count;
        },
        .call_or_subscript => |call| blk: {
            if (!std.ascii.eqlIgnoreCase(call.name, "reshape") or call.args.len == 0) break :blk null;
            break :blk logicalTrueCountInExpr(call.args[0]);
        },
        .literal => |lit| if (lit.kind == .logical)
            (if (lit.text.len > 0 and (lit.text[0] == '1' or std.mem.indexOfAny(u8, lit.text, "TtRr") != null)) @as(?usize, 1) else @as(?usize, 0))
        else
            null,
        else => null,
    };
}

fn constructorElementCount(expr: *ast.Expr) ?usize {
    if (expr.* != .array_constructor) return null;
    for (expr.array_constructor.items) |item| {
        if (item.* == .implied_do) return null;
    }
    return expr.array_constructor.items.len;
}

fn checkEoshiftExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 3) return;
    const array_shape = static_shapes.staticShapeForExpr(self, args[0]) orelse return;
    const array_spec = resolve_expr.exprTypeSpec(self, args[0]) catch return;
    const boundary_rank = resolve_expr.exprRank(self, args[2]);
    if (boundary_rank == 0) {
        const boundary_spec = resolve_expr.exprTypeSpec(self, args[2]) catch return;
        if (boundary_spec.lowered_kind != array_spec.lowered_kind or
            (array_spec.lowered_kind == .character and boundary_spec.char_len != array_spec.char_len))
        {
            return emitIntrinsicArgDiagnostic(self, args[2], "BOUNDARY argument of EOSHIFT at (1) must be of the same type and kind as ARRAY");
        }
        return;
    }
    const boundary_shape = static_shapes.staticShapeForExpr(self, args[2]) orelse return;
    if (array_shape.len == 0) return;
    const expected = array_shape[0 .. array_shape.len - 1];
    if (boundary_shape.len != expected.len) {
        return emitIntrinsicArgDiagnostic(self, args[2], "BOUNDARY argument of EOSHIFT at (1) has invalid shape");
    }
    for (boundary_shape, expected) |actual, wanted| {
        if (actual != wanted) {
            return emitIntrinsicArgDiagnostic(self, args[2], "BOUNDARY argument of EOSHIFT at (1) has invalid shape");
        }
    }
}

fn checkMatmulExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 2) return;
    const left = resolve_expr.exprTypeSpec(self, args[0]) catch return;
    const right = resolve_expr.exprTypeSpec(self, args[1]) catch return;
    const left_ok = left.lowered_kind != .character;
    const right_ok = right.lowered_kind != .character;
    if (!left_ok or !right_ok) {
        _ = emitIntrinsicArgDiagnostic(self, args[0], "MATMUL arguments must be numeric or LOGICAL") catch {};
        return;
    }
    if (left.lowered_kind != right.lowered_kind or left.kind_value != right.kind_value) {
        _ = emitIntrinsicArgDiagnostic(self, args[0], "MATMUL argument types must match") catch {};
    }
}

fn checkMergeExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (!std.ascii.eqlIgnoreCase(name, "merge") or args.len < 3) return;
    const first_len = mergeCharacterLength(self, args[0]) orelse return;
    const second_len = mergeCharacterLength(self, args[1]) orelse return;
    if (first_len == second_len) return;
    return emitIntrinsicArgDiagnostic(self, args[1], "Unequal character lengths in MERGE");
}

fn mergeCharacterLength(self: *context.Context, expr_node: *ast.Expr) ?usize {
    if (expr_node.* == .literal and expr_node.literal.kind == .string) {
        return expr_node.literal.text.len;
    }
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return null;
    if (spec.lowered_kind != .character) return null;
    return spec.char_len;
}

fn isGammaFamilyName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "gamma") or
        std.ascii.eqlIgnoreCase(name, "lgamma") or
        std.ascii.eqlIgnoreCase(name, "dgamma") or
        std.ascii.eqlIgnoreCase(name, "algama") or
        std.ascii.eqlIgnoreCase(name, "dlgama");
}
