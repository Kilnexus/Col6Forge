const ast = @import("../../../../../input.zig");
const casting = @import("../../casting.zig");
const dispatch = @import("../../dispatch/mod.zig");
const shared = @import("../shared.zig");
const support = @import("../array_actuals_support.zig");

const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const ArgPointerResult = shared.ArgPointerResult;
const ArrayActualPlan = shared.ArrayActualPlan;
const validatedArrayActual = shared.validatedArrayActual;

pub fn emitMaterializedArrayExprActual(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    comptime hooks: anytype,
) !?ArgPointerResult {
    return switch (expr.*) {
        .binary => |bin| emitBinaryArrayExprActual(ctx, builder, expr, bin, hooks),
        .unary => |un| switch (un.op) {
            .plus => emitMaterializedArrayExprActual(ctx, builder, un.expr, hooks),
            .minus => emitNegatedArrayExprActual(ctx, builder, un.expr, hooks),
            else => null,
        },
        else => null,
    };
}

fn emitBinaryArrayExprActual(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    bin: ast.BinaryExpr,
    comptime hooks: anytype,
) !?ArgPointerResult {
    switch (bin.op) {
        .add, .sub, .mul, .div, .power, .eq, .ne, .lt, .le, .gt, .ge, .and_, .or_, .eqv, .neqv => {},
        else => return null,
    }

    const left_array = try hooks.resolveArrayActual(ctx, builder, bin.left);
    const right_array = try hooks.resolveArrayActual(ctx, builder, bin.right);

    if (left_array == null and right_array == null) return null;

    const result_actual = left_array orelse right_array.?;
    const scalar_operand_ty = switch (bin.op) {
        .eq, .ne, .lt, .le, .gt, .ge, .and_, .or_, .eqv, .neqv => result_actual.elem_ty,
        else => try casting.exprType(ctx, expr),
    };
    const left_value = if (left_array == null)
        try emitScalarArrayBinaryOperand(ctx, builder, bin.left, scalar_operand_ty)
    else
        null;
    const right_value = if (right_array == null)
        try emitScalarArrayBinaryOperand(ctx, builder, bin.right, scalar_operand_ty)
    else
        null;

    if (left_array != null and right_array != null) {
        if (left_array.?.extents.len != right_array.?.extents.len) return null;
        try hooks.emitRequireSameArrayShape(ctx, builder, left_array.?.extents, right_array.?.extents);
    } else if ((left_value == null and left_array == null) or (right_value == null and right_array == null)) {
        return null;
    }

    const result_ty: IRType = switch (bin.op) {
        .eq, .ne, .lt, .le, .gt, .ge, .and_, .or_, .eqv, .neqv => .i1,
        else => try casting.exprType(ctx, expr),
    };
    if (!support.isMaterializableArrayElementType(result_ty)) return null;

    const elem_count = try support.emitExtentProductI64(ctx, builder, result_actual.extents);
    const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, result_ty, elem_count);
    const multipliers = try support.emitContiguousMultipliers(ctx, builder, result_actual.extents);

    try support.emitBinaryArrayActualLoop(
        ctx,
        builder,
        bin.op,
        left_array,
        left_value,
        right_array,
        right_value,
        dst_ptr,
        result_ty,
        elem_count,
    );
    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, left_array);
    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, right_array);

    return .{
        .ptr = dst_ptr,
        .owned_heap_ptr = dst_ptr,
        .descriptor_actual = try validatedArrayActual(.{
            .base_ptr = dst_ptr,
            .elem_ty = result_ty,
            .extents = result_actual.extents,
            .multipliers = multipliers,
            .address_scale = support.i64Const(ctx, 1),
            .storage = .materialized_temp,
            .owned_heap_ptr = dst_ptr,
            .contiguous = true,
        }),
    };
}

fn emitScalarArrayBinaryOperand(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    target_ty: IRType,
) !?ValueRef {
    if (target_ty == .i8) {
        if (dispatch.constantCharacterLenForExpr(ctx, expr)) |char_len| {
            if (char_len == 1) {
                const char_plan = (try dispatch.emitCharacterValuePlan(ctx, builder, expr)) orelse return null;
                const byte_name = try ctx.nextTemp();
                try builder.load(byte_name, .i8, char_plan.ptr);
                return .{ .name = byte_name, .ty = .i8, .is_ptr = false };
            }
        }
    }
    const scalar_raw = try dispatch.emitExpr(ctx, builder, expr);
    if (scalar_raw.ty == .ptr) return null;
    return if (scalar_raw.ty == target_ty) scalar_raw else try casting.coerce(ctx, builder, scalar_raw, target_ty);
}

fn emitNegatedArrayExprActual(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    comptime hooks: anytype,
) !?ArgPointerResult {
    const src_actual = (try hooks.resolveArrayActual(ctx, builder, expr)) orelse return null;
    if (!support.isNegatableArrayElementType(src_actual.elem_ty)) return null;

    const elem_count = try support.emitExtentProductI64(ctx, builder, src_actual.extents);
    const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, src_actual.elem_ty, elem_count);
    const multipliers = try support.emitContiguousMultipliers(ctx, builder, src_actual.extents);
    try support.emitNegatedArrayActualLoop(
        ctx,
        builder,
        src_actual.base_ptr,
        src_actual.elem_ty,
        src_actual.extents,
        src_actual.multipliers,
        src_actual.address_scale,
        src_actual.contiguous,
        dst_ptr,
        elem_count,
    );
    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, src_actual);
    return .{
        .ptr = dst_ptr,
        .owned_heap_ptr = dst_ptr,
        .descriptor_actual = try validatedArrayActual(.{
            .base_ptr = dst_ptr,
            .elem_ty = src_actual.elem_ty,
            .extents = src_actual.extents,
            .multipliers = multipliers,
            .address_scale = support.i64Const(ctx, 1),
            .storage = .materialized_temp,
            .owned_heap_ptr = dst_ptr,
            .contiguous = true,
        }),
    };
}
