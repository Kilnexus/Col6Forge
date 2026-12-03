const std = @import("std");
const ast = @import("../../../../../../input.zig");
const ir = @import("../../../../../../ir.zig");
const casting = @import("../../../casting.zig");
const dispatch = @import("../../../dispatch/mod.zig");
const shared = @import("../../shared.zig");
const support = @import("../support/loops.zig");
const primitives = @import("../support/primitives.zig");

const Context = shared.Context;
const IRType = shared.IRType;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;
const validatedArrayActual = shared.validatedArrayActual;

pub fn analyzeElementalBitBinaryActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    comptime hooks: anytype,
) !?ArrayActualPlan {
    const op = classifyBitBinary(call.name) orelse return null;
    if (call.args.len != 2) return null;
    const callee = ctx.findSymbol(call.name) orelse return null;
    if (!callee.is_intrinsic) return null;

    const left_actual = try hooks.resolveArrayActual(ctx, builder, call.args[0]);
    const right_actual = try hooks.resolveArrayActual(ctx, builder, call.args[1]);
    if (left_actual == null and right_actual == null) return null;

    const left_scalar = if (left_actual == null)
        try dispatch.emitExpr(ctx, builder, call.args[0])
    else
        null;
    const right_scalar = if (right_actual == null)
        try dispatch.emitExpr(ctx, builder, call.args[1])
    else
        null;
    const left_ty = if (left_actual) |actual| actual.elem_ty else left_scalar.?.ty;
    const right_ty = if (right_actual) |actual| actual.elem_ty else right_scalar.?.ty;
    const result_ty = ir.commonType(left_ty, right_ty);
    if (!isIntegerType(left_ty) or !isIntegerType(right_ty) or !isIntegerType(result_ty)) return null;

    const shape_actual = left_actual orelse right_actual.?;
    if (left_actual != null and right_actual != null) {
        if (left_actual.?.extents.len != right_actual.?.extents.len) return null;
        try hooks.emitRequireSameArrayShape(ctx, builder, left_actual.?.extents, right_actual.?.extents);
    }

    const elem_count = try primitives.emitExtentProductI64(ctx, builder, shape_actual.extents);
    const dst_ptr = try primitives.emitHeapArrayTempPointer(ctx, builder, result_ty, elem_count);
    try emitBitBinaryLoop(
        ctx,
        builder,
        op,
        left_actual,
        left_scalar,
        right_actual,
        right_scalar,
        dst_ptr,
        result_ty,
        elem_count,
    );
    try primitives.emitMaybeFreeOwnedArrayActual(ctx, builder, left_actual);
    try primitives.emitMaybeFreeOwnedArrayActual(ctx, builder, right_actual);

    return try validatedArrayActual(.{
        .base_ptr = dst_ptr,
        .elem_ty = result_ty,
        .extents = shape_actual.extents,
        .multipliers = try primitives.emitContiguousMultipliers(ctx, builder, shape_actual.extents),
        .address_scale = primitives.i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = dst_ptr,
        .contiguous = true,
    });
}

fn emitBitBinaryLoop(
    ctx: *Context,
    builder: anytype,
    op: []const u8,
    left_actual: ?ArrayActualPlan,
    left_scalar: ?ValueRef,
    right_actual: ?ArrayActualPlan,
    right_scalar: ?ValueRef,
    dst_ptr: ValueRef,
    result_ty: IRType,
    elem_count: ValueRef,
) !void {
    const preheader = try ctx.nextLabel("bit_array_preheader");
    const body = try ctx.nextLabel("bit_array_body");
    const exit = try ctx.nextLabel("bit_array_exit");
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(primitives.i64Const(ctx, 0), idx_ptr);
    try builder.br(preheader);

    try builder.label(preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx, elem_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, body, exit);

    try builder.label(body);
    var lhs = if (left_actual) |actual|
        try support.emitArrayActualElement(ctx, builder, idx, actual)
    else
        left_scalar.?;
    var rhs = if (right_actual) |actual|
        try support.emitArrayActualElement(ctx, builder, idx, actual)
    else
        right_scalar.?;
    if (lhs.ty != result_ty) lhs = try casting.coerce(ctx, builder, lhs, result_ty);
    if (rhs.ty != result_ty) rhs = try casting.coerce(ctx, builder, rhs, result_ty);
    const result_name = try ctx.nextTemp();
    try builder.binary(result_name, op, result_ty, lhs, rhs);
    const dst_elem_name = try ctx.nextTemp();
    try builder.gep(dst_elem_name, result_ty, dst_ptr, idx);
    try builder.store(
        .{ .name = result_name, .ty = result_ty, .is_ptr = false },
        .{ .name = dst_elem_name, .ty = .ptr, .is_ptr = true },
    );

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx, primitives.i64Const(ctx, 1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(preheader);
    try builder.label(exit);
}

fn classifyBitBinary(name: []const u8) ?[]const u8 {
    if (std.ascii.eqlIgnoreCase(name, "iand")) return "and";
    if (std.ascii.eqlIgnoreCase(name, "ieor")) return "xor";
    if (std.ascii.eqlIgnoreCase(name, "ior")) return "or";
    return null;
}

fn isIntegerType(ty: IRType) bool {
    return ty == .i32 or ty == .i64;
}
