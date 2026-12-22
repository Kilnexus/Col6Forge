const std = @import("std");
const identifier_chars = @import("../../../common/identifier_chars.zig");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const constants = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const spelling = @import("../spelling.zig");
const operators = @import("../resolve_expr/operators.zig");
const type_helpers = @import("../resolve_expr/type_helpers.zig");
const resolve_calls = @import("../resolve_expr/calls.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const resolve_const = @import("../resolve_const.zig");
const subscript_bounds = @import("../subscript_bounds.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const leaf_helpers = @import("leaf_helpers.zig");
const literal_substring = @import("literal_substring.zig");
const static_shapes = @import("static_shapes.zig");
const procedure_interfaces = @import("procedure_interfaces.zig");
const procedure_calls = @import("procedure_calls.zig");
const assumed_size = @import("../assumed_size.zig");
const array_constructor_items = @import("array_constructor_items.zig");
const kind_selector_validation = @import("../kind_selector_validation.zig");
const expr_attributes = @import("../expr_attributes.zig");
const expr_diagnostics = @import("../expr_diagnostics.zig");
const max_min_conformance = @import("max_min_conformance.zig");
const boz_intrinsic_constraints = @import("boz_intrinsic_constraints.zig");
const constant_expr = @import("constant_expr.zig");
const inquiry_result_kind = @import("inquiry_result_kind.zig");
const dim_intrinsics = @import("dim_intrinsics.zig");
const actual_keywords = @import("actual_keywords.zig");
const expr_targets = @import("expr_targets.zig");
const source_shape = @import("source_shape.zig");
const decl_scan = @import("../decl_scan.zig");
const ResolvedRefKind = symbols.ResolvedRefKind;
pub const CheckError = anyerror;
pub const resolvedKindFor = expr_targets.resolvedKindFor;
pub const symbolIndexForResolvedCall = expr_targets.symbolIndexForResolvedCall;
pub const exprUsesNonDefinableAlias = expr_targets.exprUsesNonDefinableAlias;
pub const exprRootIsIntentInNonpointerDummy = expr_targets.exprRootIsIntentInNonpointerDummy;
pub const selectorIsDefinableAlias = expr_targets.selectorIsDefinableAlias;
pub const isAssignmentTarget = expr_targets.isAssignmentTarget;
pub const exprIsUseAssociatedProtected = expr_targets.exprIsUseAssociatedProtected;
pub const protectedDefinitionProhibited = expr_targets.protectedDefinitionProhibited;
pub const isPointerTarget = expr_targets.isPointerTarget;
pub const isPointerValuedExpr = expr_targets.isPointerValuedExpr;
pub const isAddressableDataTargetExpr = expr_targets.isAddressableDataTargetExpr;
pub const isAssignmentCompatible = expr_targets.isAssignmentCompatible;
pub const isDefinedAssignmentCompatible = expr_targets.isDefinedAssignmentCompatible;

pub fn checkExpr(self: *context.Context, expr: *ast.Expr, comptime deps: anytype) CheckError!void {
    _ = try checkExprType(self, expr, deps);
}

pub fn checkLogicalConditionExpr(self: *context.Context, expr: *ast.Expr, comptime deps: anytype) CheckError!void {
    const ty = try checkExprType(self, expr, deps);
    if (ty != .logical) {
        self.setCurrentSource(self.sourceForExpr(expr));
        return error.InvalidConditionType;
    }
}

pub fn checkSpecialCallConstraints(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (!std.ascii.eqlIgnoreCase(name, "move_alloc")) return;
    if (args.len == 0) return;
    if (!exprIsAllocatableEntity(self, args[0])) {
        return emitExprConstraintDiagnostic(self, args[0], "must be ALLOCATABLE");
    }
    if (args.len > 1 and !exprIsAllocatableEntity(self, args[1])) {
        return emitExprConstraintDiagnostic(self, args[1], "must be ALLOCATABLE");
    }
}

pub fn checkSpecialExprCallConstraints(
    self: *context.Context,
    call_expr: *ast.Expr,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    try checkInquiryDimArg(self, name, args);
    try inquiry_result_kind.checkDefaultKindOverflow(self, name, args);
    try dim_intrinsics.checkMaxMinDimArgs(self, name, args);
    try dim_intrinsics.checkReductionAndSpreadDimArgs(self, name, args);
    try checkAssumedSizeInquiryArrayArg(self, name, args);
    try checkStaticMatmulConformance(self, call_expr, name, args);
    try max_min_conformance.checkStaticMaxMinConformance(self, name, args);
    try boz_intrinsic_constraints.checkExprCall(self, name, args);
    try checkLegacyWidecharExprCallConstraints(self, name, args);
    if ((std.ascii.eqlIgnoreCase(name, "sign") or
        std.ascii.eqlIgnoreCase(name, "dsign") or
        std.ascii.eqlIgnoreCase(name, "isign")) and
        leaf_helpers.callNameIsIntrinsic(self, name))
    {
        for (args) |arg| {
            if (arg.* == .identifier and procedure_calls.identifierIsProcedureDesignatorForDataActual(self, arg.identifier)) {
                return emitExprConstraintDiagnostic(self, arg, "must be the same type");
            }
        }
    }
    if (intrinsicRequiresDoublePrecisionArgs(name)) {
        for (args) |arg| {
            const spec = try resolve_expr.exprTypeSpec(self, arg);
            if (spec.lowered_kind != .double_precision) {
                return emitExprConstraintDiagnostic(self, arg, "must be double precision");
            }
        }
    }
    if (std.ascii.eqlIgnoreCase(name, "dprod")) {
        for (args) |arg| {
            const spec = try resolve_expr.exprTypeSpec(self, arg);
            if (spec.lowered_kind != .real) {
                return emitExprConstraintDiagnostic(self, arg, "must be default real");
            }
        }
    }
    if (std.ascii.eqlIgnoreCase(name, "parity") or std.ascii.eqlIgnoreCase(name, "norm2")) {
        if (args.len > 1 and resolve_expr.exprRank(self, args[1]) != 0) {
            return emitExprConstraintDiagnostic(self, args[1], "must be a scalar");
        }
    }
    if (std.ascii.eqlIgnoreCase(name, "allocated")) {
        if (args.len > 0 and !exprIsAllocatableEntity(self, args[0])) {
            return emitExprConstraintDiagnostic(self, args[0], "must be ALLOCATABLE");
        }
        if (args.len == 1) {
            if (inferFirstKeywordFromCallSource(self, call_expr, name)) |keyword| {
                if (std.ascii.eqlIgnoreCase(keyword, "scalar") and resolve_expr.exprRank(self, args[0]) != 0) {
                    return emitExprConstraintDiagnostic(self, args[0], "Scalar entity required");
                }
                if (std.ascii.eqlIgnoreCase(keyword, "array") and resolve_expr.exprRank(self, args[0]) == 0) {
                    return emitExprConstraintDiagnostic(self, args[0], "Array entity required");
                }
            }
        }
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "associated")) {
        if (args.len > 0 and !exprIsPointerEntity(self, args[0])) {
            return emitExprConstraintDiagnostic(self, args[0], "must be a POINTER");
        }
        if (args.len > 1 and source_shape.wrapsIdentifierInParens(self, args[1])) {
            return emitExprConstraintDiagnostic(self, args[1], "must be a VARIABLE or FUNCTION");
        }
    }
    if (std.ascii.eqlIgnoreCase(name, "c_associated")) {
        if (args.len == 0) return;
        const first_spec = try resolve_expr.exprTypeSpec(self, args[0]);
        const first_family = isoCBindingHandleFamily(first_spec);
        if (first_family == null) {
            return emitExprConstraintDiagnostic(self, args[0], "Argument shall have the type TYPE(C_PTR) or TYPE(C_FUNPTR)");
        }
        if (args.len < 2) return;
        const second_spec = try resolve_expr.exprTypeSpec(self, args[1]);
        const second_family = isoCBindingHandleFamily(second_spec);
        if (second_family == null) {
            return emitExprConstraintDiagnostic(self, args[1], "Argument shall have the type TYPE(C_PTR) or TYPE(C_FUNPTR)");
        }
        if (first_family.? == second_family.?) return;

        const expected_name = first_spec.derived_type_name orelse "c_ptr";
        const actual_name = second_spec.derived_type_name orelse "c_funptr";
        const message = std.fmt.allocPrint(
            self.arena,
            "Argument C_PTR_2 at (1) to C_ASSOCIATED shall have the same type as C_PTR_1, found TYPE({s}) instead of TYPE({s}).",
            .{ actual_name, expected_name },
        ) catch "Argument C_PTR_2 to C_ASSOCIATED shall have the same type as C_PTR_1.";
        return emitExprConstraintDiagnostic(self, args[1], message);
    }
}

fn checkAssumedSizeInquiryArrayArg(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (args.len == 0) return;
    if (std.ascii.eqlIgnoreCase(name, "shape")) {
        if (assumed_size.exprNeedsExplicitLastUpperBound(self, args[0])) {
            return assumed_size.emitExprDiagnostic(self, args[0], assumed_size.shapeAssumedSizeMessage(self, args[0]));
        }
        return;
    }
    if (!(std.ascii.eqlIgnoreCase(name, "size") or std.ascii.eqlIgnoreCase(name, "ubound"))) return;
    if (!assumed_size.exprNeedsExplicitLastUpperBound(self, args[0])) return;

    if (args.len < 2) {
        return assumed_size.emitExprDiagnostic(self, args[0], "upper bound in the last dimension");
    }
    const dim_value = (try constants.evalConst(self, args[1])) orelse {
        return emitExprConstraintDiagnostic(self, args[1], "Cannot simplify expression");
    };
    const dim_int = switch (dim_value) {
        .integer => |value| value,
        else => return,
    };
    const array_rank = assumed_size.exprAssumedSizeRank(self, args[0]) orelse resolve_expr.exprRank(self, args[0]);
    if (dim_int == @as(i64, @intCast(array_rank))) {
        return emitExprConstraintDiagnostic(self, args[1], "is not a valid dimension index");
    }
}

fn checkInquiryDimArg(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    // A visible generic interface shadows the intrinsic inquiry function, so
    // the intrinsic DIM rules do not apply to that call.
    if (procedure_interfaces.matchedVisibleGenericSigForExprArgs(self, name, args) != null) return;
    if (!(std.ascii.eqlIgnoreCase(name, "size") or std.ascii.eqlIgnoreCase(name, "lbound") or std.ascii.eqlIgnoreCase(name, "ubound")) or args.len < 2) return;
    if (actual_keywords.exprHasOwnKeyword(self, args[1], "kind")) return;
    if (resolve_expr.exprRank(self, args[1]) != 0) {
        return emitExprConstraintDiagnostic(self, args[1], "must be a scalar");
    }
    const dim_spec = try resolve_expr.exprTypeSpec(self, args[1]);
    if (dim_spec.lowered_kind != .integer) {
        return emitExprConstraintDiagnostic(self, args[1], "must be INTEGER");
    }
    const dim_value = (try constants.evalConst(self, args[1])) orelse return;
    const dim_int = switch (dim_value) {
        .integer => |value| value,
        else => return,
    };
    const array_rank = resolve_expr.exprRank(self, args[0]);
    if (dim_int < 1 or dim_int > array_rank) {
        return emitExprConstraintDiagnostic(self, args[1], "is not a valid dimension index");
    }
}

fn checkStaticMatmulConformance(
    self: *context.Context,
    call_expr: *ast.Expr,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (!std.ascii.eqlIgnoreCase(name, "matmul")) return;
    if (args.len != 2) return;

    const lhs_rank = resolve_expr.exprRank(self, args[0]);
    const rhs_rank = resolve_expr.exprRank(self, args[1]);
    if (!((lhs_rank == 1 or lhs_rank == 2) and (rhs_rank == 1 or rhs_rank == 2))) return;

    const lhs_shape = static_shapes.staticShapeForExpr(self, args[0]) orelse return;
    const rhs_shape = static_shapes.staticShapeForExpr(self, args[1]) orelse return;

    const lhs_inner = if (lhs_rank == 1) lhs_shape[0] else lhs_shape[1];
    const rhs_inner = rhs_shape[0];
    if (lhs_inner != rhs_inner) {
        return emitExprConstraintDiagnostic(self, call_expr, "Different shape");
    }
}

fn checkStaticElementalBinaryConformance(
    self: *context.Context,
    expr_node: *ast.Expr,
    bin: ast.BinaryExpr,
) CheckError!void {
    if (definedBinaryOperatorApplies(self, bin)) return;
    const left_shape = static_shapes.staticShapeForExpr(self, bin.left) orelse return;
    const right_shape = static_shapes.staticShapeForExpr(self, bin.right) orelse return;
    if (left_shape.len != right_shape.len) {
        return emitExprConstraintDiagnostic(self, expr_node, "not conformable");
    }
    for (left_shape, right_shape) |lhs, rhs| {
        if (lhs != rhs) return emitExprConstraintDiagnostic(self, expr_node, "not conformable");
    }
}

fn inferFirstKeywordFromCallSource(self: *context.Context, call_expr: *ast.Expr, callee_name: []const u8) ?[]const u8 {
    const source = self.sourceForExpr(call_expr) orelse return null;
    const line = source.text;
    const name_pos = std.ascii.findIgnoreCase(line, callee_name) orelse return null;
    var pos = name_pos + callee_name.len;
    while (pos < line.len and (line[pos] == ' ' or line[pos] == '\t')) : (pos += 1) {}
    if (pos >= line.len or line[pos] != '(') return null;
    pos += 1;
    while (pos < line.len and (line[pos] == ' ' or line[pos] == '\t')) : (pos += 1) {}
    const start = pos;
    while (pos < line.len and identifier_chars.isIdentifierChar(line[pos])) : (pos += 1) {}
    if (start == pos) return null;
    const keyword = line[start..pos];
    while (pos < line.len and (line[pos] == ' ' or line[pos] == '\t')) : (pos += 1) {}
    if (pos >= line.len or line[pos] != '=') return null;
    return keyword;
}

fn checkLegacyWidecharExprCallConstraints(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    const conversion_style =
        std.ascii.eqlIgnoreCase(name, "getcwd") or
        std.ascii.eqlIgnoreCase(name, "system");
    const char_positions: ?[]const usize = blk: {
        if (std.ascii.eqlIgnoreCase(name, "access")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "chdir")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "chmod")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "fget")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "fgetc")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "fput")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "fputc")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "getcwd")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "hostnm")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "link")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "lstat")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "stat")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "rename")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "symlnk")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "system")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "unlink")) break :blk &.{0};
        break :blk null;
    };
    if (char_positions) |positions| {
        for (positions) |pos| {
            if (pos >= args.len) continue;
            if (!exprIsScalarCharacterKindOne(self, args[pos])) {
                return emitWidecharExprDiagnostic(self, args[pos], conversion_style);
            }
        }
    }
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

fn emitWidecharExprDiagnostic(self: *context.Context, expr_node: *ast.Expr, use_conversion_text: bool) CheckError {
    const message = if (use_conversion_text)
        std.fmt.allocPrint(self.arena, "'{s}' to 'CHARACTER(*)'", .{typeStringForCharacterActual(self, expr_node)}) catch "character kind mismatch"
    else
        "must be of kind 1";
    return emitExprConstraintDiagnostic(self, expr_node, message);
}

fn validateCharacterLiteralRepresentability(
    self: *context.Context,
    expr_node: *ast.Expr,
    lit: ast.Literal,
) CheckError!void {
    if (!self.fbackslash or lit.kind != .string) return;
    const spec = try resolve_expr.exprTypeSpec(self, expr_node);
    if (spec.lowered_kind != .character) return;
    const kind_value = spec.kind_value orelse 1;
    const cp = literal_utils.firstBackslashEscapeExceedingCharacterKind(lit.text, kind_value) orelse return;
    const source = self.sourceForExpr(expr_node) orelse ast.SourceRef{};
    const message = std.fmt.allocPrint(
        self.arena,
        "Unicode character U+{X} is not representable in character kind {d}",
        .{ cp, kind_value },
    ) catch "is not representable";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn validateLogicalLiteralKind(
    self: *context.Context,
    expr_node: *ast.Expr,
    lit: ast.Literal,
) CheckError!void {
    if (lit.kind != .logical) return;
    const kind_value = type_helpers.integerLiteralKindValue(lit.text) orelse return;
    if (kind_value == 1 or kind_value == 2 or kind_value == 4 or kind_value == 8) return;
    return emitExprConstraintDiagnostic(self, expr_node, "kind for logical constant is not supported");
}

fn intrinsicRequiresDoublePrecisionArgs(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "dabs") or
        std.ascii.eqlIgnoreCase(name, "dacos") or
        std.ascii.eqlIgnoreCase(name, "dacosh") or
        std.ascii.eqlIgnoreCase(name, "dasin") or
        std.ascii.eqlIgnoreCase(name, "dasinh") or
        std.ascii.eqlIgnoreCase(name, "datan") or
        std.ascii.eqlIgnoreCase(name, "datan2") or
        std.ascii.eqlIgnoreCase(name, "datanh") or
        std.ascii.eqlIgnoreCase(name, "dbesj0") or
        std.ascii.eqlIgnoreCase(name, "dbesj1") or
        std.ascii.eqlIgnoreCase(name, "dbesy0") or
        std.ascii.eqlIgnoreCase(name, "dbesy1") or
        std.ascii.eqlIgnoreCase(name, "dcos") or
        std.ascii.eqlIgnoreCase(name, "dcosh") or
        std.ascii.eqlIgnoreCase(name, "ddim") or
        std.ascii.eqlIgnoreCase(name, "derf") or
        std.ascii.eqlIgnoreCase(name, "derfc") or
        std.ascii.eqlIgnoreCase(name, "dexp") or
        std.ascii.eqlIgnoreCase(name, "dgamma") or
        std.ascii.eqlIgnoreCase(name, "dlgama") or
        std.ascii.eqlIgnoreCase(name, "dlog") or
        std.ascii.eqlIgnoreCase(name, "dlog10") or
        std.ascii.eqlIgnoreCase(name, "dmod") or
        std.ascii.eqlIgnoreCase(name, "dsign") or
        std.ascii.eqlIgnoreCase(name, "dsin") or
        std.ascii.eqlIgnoreCase(name, "dsinh") or
        std.ascii.eqlIgnoreCase(name, "dsqrt") or
        std.ascii.eqlIgnoreCase(name, "dtan") or
        std.ascii.eqlIgnoreCase(name, "dtanh");
}

fn isoCBindingHandleFamily(spec: symbols.TypeSpec) ?enum { c_ptr, c_funptr } {
    if (spec.lowered_kind != .derived) return null;
    const name = spec.derived_type_name orelse return null;
    var lower_buf: [128]u8 = undefined;
    if (name.len > lower_buf.len) return null;
    for (name, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..name.len];
    if (std.mem.indexOf(u8, lower, "c_funptr") != null) return .c_funptr;
    if (std.mem.indexOf(u8, lower, "c_ptr") != null) return .c_ptr;
    return null;
}

pub fn checkExprType(self: *context.Context, expr: *ast.Expr, comptime deps: anytype) CheckError!ast.TypeKind {
    switch (expr.*) {
        .identifier => |name| {
            try rejectNoImplicitType(self, expr, name);
            return try resolve_expr.exprType(self, expr);
        },
        .literal => |lit| {
            try kind_selector_validation.requireLiteralKindConstant(self, expr);
            try validateCharacterLiteralRepresentability(self, expr, lit);
            try validateLogicalLiteralKind(self, expr, lit);
            return try resolve_expr.exprType(self, expr);
        },
        .array_constructor => |ctor| {
            for (ctor.items) |item| _ = try checkExprType(self, item, deps);
            try array_constructor_items.checkAbstractItems(self, expr, ctor.items);
            try array_constructor_items.checkTypedItems(self, expr, ctor, deps);
            return try resolve_expr.exprType(self, expr);
        },
        .unary => |un| {
            _ = try checkExprType(self, un.expr, deps);
            return try resolve_expr.exprType(self, expr);
        },
        .binary => |bin| {
            _ = try checkExprType(self, bin.left, deps);
            _ = try checkExprType(self, bin.right, deps);
            try constant_expr.rejectDivisionByZero(self, expr, bin, deps);
            try checkStaticElementalBinaryConformance(self, expr, bin);
            return try resolve_expr.exprType(self, expr);
        },
        .complex_literal => |lit| {
            _ = try checkExprType(self, lit.real, deps);
            _ = try checkExprType(self, lit.imag, deps);
            return try resolve_expr.exprType(self, expr);
        },
        .dim_range => |range| {
            if (range.lower) |lower| {
                const lower_ty = try checkExprType(self, lower, deps);
                if (!procedure_calls.isIntegerLike(lower_ty)) {
                    self.setCurrentSource(self.sourceForExpr(lower));
                    return error.InvalidSubscript;
                }
            }
            const upper_ty = try checkExprType(self, range.upper, deps);
            if (!procedure_calls.isIntegerLike(upper_ty)) {
                self.setCurrentSource(self.sourceForExpr(range.upper));
                return error.InvalidSubscript;
            }
            if (range.stride) |stride| {
                const stride_ty = try checkExprType(self, stride, deps);
                if (!procedure_calls.isIntegerLike(stride_ty)) {
                    self.setCurrentSource(self.sourceForExpr(stride));
                    return error.InvalidSubscript;
                }
                try constant_expr.rejectZeroStride(self, stride);
            }
            return .integer;
        },
        .substring => |sub| {
            const resolved_ty = try resolve_expr.exprType(self, expr);
            if (resolved_ty != .character) {
                if (sub.args.len != 0) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                if (sub.start) |start_expr| {
                    const start_ty = try checkExprType(self, start_expr, deps);
                    if (!procedure_calls.isIntegerLike(start_ty)) {
                        self.setCurrentSource(self.sourceForExpr(start_expr));
                        return error.InvalidSubscript;
                    }
                }
                if (sub.end) |end_expr| {
                    const end_ty = try checkExprType(self, end_expr, deps);
                    if (!procedure_calls.isIntegerLike(end_ty)) {
                        self.setCurrentSource(self.sourceForExpr(end_expr));
                        return error.InvalidSubscript;
                    }
                }
                return resolved_ty;
            }
            for (sub.args) |arg| _ = try checkExprType(self, arg, deps);
            if (sub.start) |start| {
                const start_ty = try checkExprType(self, start, deps);
                if (!procedure_calls.isIntegerLike(start_ty)) {
                    self.setCurrentSource(self.sourceForExpr(start));
                    return error.InvalidSubscript;
                }
            }
            if (sub.end) |end_expr| {
                const end_ty = try checkExprType(self, end_expr, deps);
                if (!procedure_calls.isIntegerLike(end_ty)) {
                    self.setCurrentSource(self.sourceForExpr(end_expr));
                    return error.InvalidSubscript;
                }
            }
            return .character;
        },
        .component => |comp| {
            _ = try checkExprType(self, comp.base, deps);
            const base_spec = try resolve_expr.exprTypeSpec(self, comp.base);
            if (resolve_calls.pseudoComponentInfo(base_spec, comp.name) != null) {
                if (comp.has_parens or comp.args.len != 0) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                return try resolve_expr.exprType(self, expr);
            }
            if (base_spec.lowered_kind != .derived) {
                self.setCurrentSource(self.sourceForExpr(comp.base));
                return error.InvalidSubscript;
            }
            const derived_name = base_spec.derived_type_name orelse return error.InvalidSubscript;
            if (resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name)) |component| {
                if (component.procedure) {
                    if (!comp.has_parens) return try resolve_expr.exprType(self, expr);
                    try procedure_calls.checkProcedureComponent(self, comp.base, component, comp.args, false, .{
                        .dummyArgTypeCompatible = deps.dummyArgTypeCompatible,
                    });
                    return try resolve_expr.exprType(self, expr);
                }
                if (resolve_calls.isCharacterComponentSubstringRef(component, comp)) {
                    try resolve_calls.validateCharacterComponentSubstringArgs(self, expr, component.dims, comp.args, .{
                        .resolvedExprType = resolve_expr.exprType,
                    });
                    return .character;
                }
                if (component.dims.len == 0 and comp.args.len != 0) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                if (component.dims.len != 0 and comp.args.len != 0 and comp.args.len != component.dims.len) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                for (comp.args) |arg| {
                    switch (arg.*) {
                        .dim_range => |range| {
                            if (range.lower) |lower| {
                                const lower_ty = try checkExprType(self, lower, deps);
                                if (!procedure_calls.isIntegerLike(lower_ty)) {
                                    self.setCurrentSource(self.sourceForExpr(lower));
                                    return error.InvalidSubscript;
                                }
                            }
                            if (!(range.upper.* == .literal and range.upper.literal.kind == .assumed_size)) {
                                const upper_ty = try checkExprType(self, range.upper, deps);
                                if (!procedure_calls.isIntegerLike(upper_ty)) {
                                    self.setCurrentSource(self.sourceForExpr(range.upper));
                                    return error.InvalidSubscript;
                                }
                            }
                            if (range.stride) |stride| {
                                const stride_ty = try checkExprType(self, stride, deps);
                                if (!procedure_calls.isIntegerLike(stride_ty)) {
                                    self.setCurrentSource(self.sourceForExpr(stride));
                                    return error.InvalidSubscript;
                                }
                            }
                        },
                        else => {
                            const arg_ty = try checkExprType(self, arg, deps);
                            if (!procedure_calls.isIntegerLike(arg_ty)) {
                                self.setCurrentSource(self.sourceForExpr(arg));
                                return error.InvalidSubscript;
                            }
                        },
                    }
                }
            } else if (resolve_symbols.lookupDerivedBinding(self, derived_name, comp.name)) |binding| {
                if (!comp.has_parens) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                try procedure_calls.checkTypeBoundProcedureComponent(self, comp.base, binding, comp.args, false, .{
                    .dummyArgTypeCompatible = deps.dummyArgTypeCompatible,
                });
            } else {
                return error.InvalidSubscript;
            }
            return try resolve_expr.exprType(self, expr);
        },
        .call_or_subscript => |call| {
            if (call.args.len != 0) try rejectIntrinsicConversionOverflow(self, expr, call.name, call.args);
            // A derived type name is not a value: it cannot be passed as an
            // actual argument even though the name exists in this scope.
            for (call.args) |arg| {
                if (arg.* != .identifier) continue;
                const arg_name = arg.identifier;
                if (resolve_symbols.findSymbolIndex(self, arg_name) != null) continue;
                if (resolve_symbols.lookupDerivedType(self, arg_name) == null) continue;
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Derived type '{s}' at (1) is being used as an actual argument",
                    .{arg_name},
                ) catch "Derived type is being used as an actual argument";
                return expr_diagnostics.emitExprKindDiagnostic(self, arg, .invalid_argument, message);
            }
            if (literal_substring.isLiteralSubstringCall(call.name)) {
                try literal_substring.checkBounds(self, call.args);
                return try resolve_expr.exprType(self, expr);
            }
            const matched_generic_sig = procedure_interfaces.matchedVisibleGenericSigForExprArgs(self, call.name, call.args);
            if (procedure_calls.hasAmbiguousVisibleGenericInterface(self, call.name) and
                matched_generic_sig == null)
            {
                return procedure_calls.emitAmbiguousVisibleGenericDiagnostic(self, call.name, error.DuplicateDeclaration);
            }
            if (procedure_calls.preludeSpecificInterfaceProcedureCount(self, call.name) > 1) {
                procedure_calls.emitAmbiguousReferenceDiagnostic(self, call.name);
                return error.DuplicateDeclaration;
            }
            var maybe_idx = symbolIndexForResolvedCall(self, expr) orelse resolve_symbols.findSymbolIndex(self, call.name);
            if (maybe_idx == null and resolve_symbols.isIntrinsicName(call.name)) {
                for (call.args) |arg| _ = try checkExprType(self, arg, deps);
                try checkSpecialExprCallConstraints(self, expr, call.name, call.args);
                try procedure_calls.checkIntrinsicCallConstraintsForExprArgs(self, call.name, call.args);
                return try resolve_expr.exprType(self, expr);
            }
            if (maybe_idx == null) {
                try resolve_expr.resolveExpr(self, expr);
                maybe_idx = symbolIndexForResolvedCall(self, expr) orelse resolve_symbols.findSymbolIndex(self, call.name);
            }
            const idx = maybe_idx orelse return error.MissingScope;
            const sym = self.symbols.items[idx];
            const kind: ResolvedRefKind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind == .call and sym.is_alias and sym.dims.len == 0) {
                if (call.args.len != 0) return try resolve_expr.exprType(self, expr);
                const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.assignment_type_mismatch.code,
                    "Expected array subscript",
                    source.text,
                );
                return error.AssignmentTypeMismatch;
            }
            if (kind == .subscript) {
                if (sym.dims.len == 0) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                if (call.args.len != sym.dims.len) {
                    self.setCurrentSource(self.sourceForExpr(expr));
                    return error.InvalidSubscript;
                }
                for (call.args) |arg| {
                    const arg_ty = try checkExprType(self, arg, deps);
                    if (!procedure_calls.isIntegerLike(arg_ty)) {
                        self.setCurrentSource(self.sourceForExpr(arg));
                        return error.InvalidSubscript;
                    }
                }
                try subscript_bounds.validateExpr(self, expr);
            } else {
                const check_homogeneous = sym.is_intrinsic and leaf_helpers.isHomogeneousMaxMinIntrinsic(call.name);
                if (procedure_interfaces.isAbstractInterfaceProcedure(self, call.name)) {
                    return procedure_calls.emitNamedProcedureDiagnostic(self, call.name, error.InvalidArgumentCount, "must not be referenced");
                }
                var first_ty: ?ast.TypeKind = null;
                for (call.args) |arg| {
                    const arg_ty = try checkExprType(self, arg, deps);
                    if (check_homogeneous) {
                        if (first_ty == null) {
                            if (!procedure_calls.isNumeric(arg_ty) or arg_ty == .complex or arg_ty == .complex_double) {
                                self.setCurrentSource(self.sourceForExpr(arg));
                                return error.InvalidArithmeticOperands;
                            }
                            first_ty = arg_ty;
                        } else if (maxMinCategory(arg_ty) != maxMinCategory(first_ty.?)) {
                            // MAX/MIN require the same type but gfortran (and this
                            // frontend) allow different kind type parameters, e.g.
                            // REAL(4) with REAL(8).
                            self.setCurrentSource(self.sourceForExpr(arg));
                            return error.InvalidArithmeticOperands;
                        }
                    }
                }
                if (structureConstructorTypeName(self, call.name, sym)) |type_name| {
                    try checkStructureConstructorProcedureComponentActuals(self, type_name, call.args, deps);
                    return try resolve_expr.exprType(self, expr);
                }
                if (resolve_symbols.lookupKnownProcedureSig(self, call.name) == null and
                    matched_generic_sig == null and
                    procedure_interfaces.visibleSingleTargetGenericSig(self, call.name) == null and
                    resolve_symbols.lookupKnownFunctionResolvedSpec(self, call.name) == null and
                    procedure_calls.hasVisibleGenericInterface(self, call.name))
                {
                    return procedure_calls.emitNamedProcedureDiagnostic(self, call.name, error.InvalidArgumentCount, "no specific function");
                }
                try checkSpecialExprCallConstraints(self, expr, call.name, call.args);
                try procedure_calls.checkIntrinsicCallConstraintsForExprArgs(self, call.name, call.args);
                try procedure_calls.checkExplicitInterfaceRequirementForExprArgs(self, call.name, call.args, idx);
                try procedure_calls.checkKnownProcedureCallArity(self, call.name, matched_generic_sig, call.args.len, 0, false, idx);
                try procedure_calls.checkProcedureActualArgsForExprCall(self, call.name, call.args, .{
                    .dummyArgTypeCompatible = deps.dummyArgTypeCompatible,
                });
                try rejectElementalExprCallRankMismatch(self, call.name, call.args);
            }
            return try resolve_expr.exprType(self, expr);
        },
        .implied_do => |implied| {
            var bind_index: ?usize = null;
            var saved_const: ?symbols.ConstValue = null;
            if (resolve_symbols.findSymbolIndex(self, implied.var_name)) |idx| {
                if (self.symbols.items[idx].kind == .parameter) {
                    return expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, "cannot be used in a variable definition context");
                }
                const start_const = constants.evalConst(self, implied.start) catch null;
                const end_const = constants.evalConst(self, implied.end) catch null;
                if (start_const != null and end_const != null and start_const.? == .integer and end_const.? == .integer and
                    start_const.?.integer == end_const.?.integer)
                {
                    const step_nonzero = if (implied.step) |step| blk: {
                        const step_const = constants.evalConst(self, step) catch null;
                        if (step_const) |value| {
                            if (value == .integer) break :blk value.integer != 0;
                        }
                        break :blk true;
                    } else true;
                    if (step_nonzero and self.symbols.items[idx].kind == .variable) {
                        saved_const = self.symbols.items[idx].const_value;
                        self.symbols.items[idx].const_value = start_const.?;
                        bind_index = idx;
                    }
                }
            }
            defer if (bind_index) |idx| {
                self.symbols.items[idx].const_value = saved_const;
            };
            _ = try checkExprType(self, implied.start, deps);
            _ = try checkExprType(self, implied.end, deps);
            if (implied.step) |step| _ = try checkExprType(self, step, deps);
            for (implied.items) |item| _ = try checkExprType(self, item, deps);
            return try resolve_expr.exprType(self, expr);
        },
    }
}

fn rejectNoImplicitType(
    self: *context.Context,
    expr: *ast.Expr,
    name: []const u8,
) CheckError!void {
    if (!decl_scan.implicitNoneActive(self)) return;
    if (resolve_symbols.lookupKnownProcedureSig(self, name) != null or
        resolve_symbols.lookupKnownFunctionResolvedSpec(self, name) != null) return;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.type_explicit or sym.is_host_associated or sym.is_intrinsic) return;

    const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
    const message = if (spelling.suggestSymbol(self, name)) |suggestion|
        std.fmt.allocPrint(self.arena, "Symbol '{s}' at (1) has no IMPLICIT type; did you mean '{s}'?", .{ name, suggestion }) catch "has no IMPLICIT type"
    else
        std.fmt.allocPrint(self.arena, "Symbol '{s}' at (1) has no IMPLICIT type", .{name}) catch "has no IMPLICIT type";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

fn structureConstructorTypeName(
    self: *context.Context,
    name: []const u8,
    sym: symbols.Symbol,
) ?[]const u8 {
    const info = resolve_symbols.lookupDerivedType(self, name) orelse return null;
    const local_derived_shadow = sym.is_host_associated and resolve_symbols.hasLocalDerivedType(self, name);
    if (sym.is_intrinsic or (!local_derived_shadow and sym.is_external) or sym.dims.len != 0) return null;
    if (resolve_symbols.lookupKnownProcedureSig(self, name) != null) return null;
    if (!local_derived_shadow and sym.type_explicit and sym.loweredKind() != .derived) return null;
    return info.name;
}

fn rejectElementalExprCallRankMismatch(
    self: *context.Context,
    call_name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    const sig = resolve_symbols.lookupKnownProcedureSig(self, call_name) orelse return;
    if (!sig.elemental) return;

    var expected_rank: ?usize = null;
    for (args, 0..) |arg, idx| {
        if (idx >= sig.args.len or sig.args[idx].rank != 0) continue;
        const actual_rank = resolve_expr.exprRank(self, arg);
        if (actual_rank == 0) continue;
        if (expected_rank == null) {
            expected_rank = actual_rank;
            continue;
        }
        if (expected_rank.? != actual_rank) {
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.assignment_type_mismatch.code,
                "Incompatible ranks in elemental procedure",
                source.text,
            );
            return error.AssignmentTypeMismatch;
        }
    }
}

fn checkStructureConstructorProcedureComponentActuals(
    self: *context.Context,
    type_name: []const u8,
    args: []*ast.Expr,
    comptime deps: anytype,
) CheckError!void {
    var actual_idx: usize = 0;
    try checkStructureConstructorProcedureComponentActualsForType(self, type_name, args, &actual_idx, deps);
}

fn checkStructureConstructorProcedureComponentActualsForType(
    self: *context.Context,
    type_name: []const u8,
    args: []*ast.Expr,
    actual_idx: *usize,
    comptime deps: anytype,
) CheckError!void {
    const derived = resolve_symbols.lookupDerivedType(self, type_name) orelse return;
    if (derived.parent_name) |parent_name| {
        try checkStructureConstructorProcedureComponentActualsForType(self, parent_name, args, actual_idx, deps);
    }
    for (derived.components) |component| {
        if (actual_idx.* >= args.len) return;
        if (component.procedure) {
            try procedure_calls.checkStructureConstructorProcedureComponentActual(self, component, args[actual_idx.*], deps);
        }
        actual_idx.* += 1;
    }
}

fn emitExprConstraintDiagnostic(
    self: *context.Context,
    expr_node: *ast.Expr,
    message: []const u8,
) CheckError {
    return expr_diagnostics.emitExprKindDiagnostic(self, expr_node, .assignment_mismatch, message);
}

fn exprIsAllocatableEntity(self: *context.Context, expr_node: *ast.Expr) bool {
    return expr_attributes.isAllocatableEntity(self, expr_node);
}

fn exprIsPointerEntity(self: *context.Context, expr_node: *ast.Expr) bool {
    return expr_attributes.isPointerEntity(self, expr_node);
}

fn maxMinCategory(ty: ast.TypeKind) ast.TypeKind {
    return switch (ty) {
        .real, .double_precision => .real,
        .complex, .complex_double => .complex,
        else => ty,
    };
}

fn rejectIntrinsicConversionOverflow(
    self: *context.Context,
    expr: *ast.Expr,
    name: []const u8,
    args: []const *ast.Expr,
) !void {
    const is_real = std.ascii.eqlIgnoreCase(name, "real");
    const is_dble = std.ascii.eqlIgnoreCase(name, "dble");
    if (!is_real and !is_dble) return;
    const value = (resolve_const.evalConst(self, args[0]) catch null) orelse return;
    const real = switch (value) {
        .real => |real_value| real_value,
        else => return,
    };
    var target_kind: i64 = if (is_dble) 8 else 4;
    if (args.len >= 2) {
        if (resolve_const.evalConst(self, args[1]) catch null) |kind_value| {
            target_kind = switch (kind_value) {
                .integer => |kind| kind,
                else => target_kind,
            };
        }
    }
    if (target_kind > 4) return;
    if (!std.math.isFinite(real.value)) return;
    if (@abs(real.value) <= std.math.floatMax(f32)) return;
    const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        "Arithmetic overflow converting to REAL(4) at (1)",
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn definedBinaryOperatorApplies(self: *context.Context, bin: ast.BinaryExpr) bool {
    const op_name = operators.binaryDefinedOperatorName(bin.op) orelse return false;
    const sig = resolve_symbols.lookupKnownProcedureSig(self, op_name) orelse return false;
    if (sig.kind != .function or sig.args.len != 2) return false;
    const left_spec = resolve_expr.exprTypeSpec(self, bin.left) catch return false;
    const right_spec = resolve_expr.exprTypeSpec(self, bin.right) catch return false;
    return sig.args[0].type_spec.lowered_kind == left_spec.lowered_kind and
        sig.args[1].type_spec.lowered_kind == right_spec.lowered_kind;
}
