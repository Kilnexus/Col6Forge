const std = @import("std");
const shared = @import("shared.zig");
const dispatch = @import("../dispatch/mod.zig");
const casting = @import("../casting.zig");

const Context = shared.Context;
const ValueRef = shared.ValueRef;
const IRType = shared.IRType;
const EmitError = shared.EmitError;

fn emitRealBits(ctx: *Context, builder: anytype, value: ValueRef) !struct { bits: ValueRef, int_ty: IRType, mant_bits: u6, bias: i64 } {
    const int_ty: IRType = if (value.ty == .f32) .i32 else .i64;
    const name = try ctx.nextTemp();
    try builder.cast(name, "bitcast", value.ty, value, int_ty);
    return .{
        .bits = .{ .name = name, .ty = int_ty, .is_ptr = false },
        .int_ty = int_ty,
        .mant_bits = if (value.ty == .f32) 23 else 52,
        .bias = if (value.ty == .f32) 127 else 1023,
    };
}

pub fn emitIntrinsicFraction(ctx: *Context, builder: anytype, args: []*shared.Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const x = try dispatch.emitExpr(ctx, builder, args[0]);
    if (x.ty != .f32 and x.ty != .f64) return error.UnsupportedIntrinsicType;
    const parts = try emitRealBits(ctx, builder, x);
    const sign_mask: i64 = if (parts.int_ty == .i32) std.math.minInt(i32) else std.math.minInt(i64);
    const mant_mask: i64 = (@as(i64, 1) << parts.mant_bits) - 1;
    const frac_exp: i64 = if (parts.int_ty == .i32) (@as(i64, 126) << 23) else (@as(i64, 1022) << 52);
    const sign_name = try ctx.nextTemp();
    try builder.binary(sign_name, "and", parts.int_ty, parts.bits, .{ .name = try ctx.intLiteral(sign_mask | mant_mask), .ty = parts.int_ty, .is_ptr = false });
    const frac_bits_name = try ctx.nextTemp();
    try builder.binary(frac_bits_name, "or", parts.int_ty, .{ .name = sign_name, .ty = parts.int_ty, .is_ptr = false }, .{ .name = try ctx.intLiteral(frac_exp), .ty = parts.int_ty, .is_ptr = false });
    const is_zero = try ctx.nextTemp();
    try builder.compare(is_zero, "fcmp", "oeq", x.ty, x, .{ .name = if (x.ty == .f32) "0.000000e+00" else "0.000000e+00", .ty = x.ty, .is_ptr = false });
    var zero_bits = parts.bits;
    if (args[0].* == .unary and args[0].unary.op == .minus) {
        const inner = try dispatch.emitExpr(ctx, builder, args[0].unary.expr);
        if (inner.ty == x.ty) {
            const inner_parts = try emitRealBits(ctx, builder, inner);
            const flipped_name = try ctx.nextTemp();
            try builder.binary(flipped_name, "xor", parts.int_ty, inner_parts.bits, .{ .name = try ctx.intLiteral(sign_mask), .ty = parts.int_ty, .is_ptr = false });
            zero_bits = .{ .name = flipped_name, .ty = parts.int_ty, .is_ptr = false };
        }
    }
    const selected = try ctx.nextTemp();
    try builder.select(selected, parts.int_ty, .{ .name = is_zero, .ty = .i1, .is_ptr = false }, zero_bits, .{ .name = frac_bits_name, .ty = parts.int_ty, .is_ptr = false });
    const out = try ctx.nextTemp();
    try builder.cast(out, "bitcast", parts.int_ty, .{ .name = selected, .ty = parts.int_ty, .is_ptr = false }, x.ty);
    return .{ .name = out, .ty = x.ty, .is_ptr = false };
}

pub fn emitIntrinsicExponent(ctx: *Context, builder: anytype, args: []*shared.Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const x = try dispatch.emitExpr(ctx, builder, args[0]);
    if (x.ty != .f32 and x.ty != .f64) return error.UnsupportedIntrinsicType;
    const parts = try emitRealBits(ctx, builder, x);
    const field_mask: i64 = if (parts.int_ty == .i32) (@as(i64, 255) << 23) else (@as(i64, 2047) << 52);
    const raw_name = try ctx.nextTemp();
    try builder.binary(raw_name, "and", parts.int_ty, parts.bits, .{ .name = try ctx.intLiteral(field_mask), .ty = parts.int_ty, .is_ptr = false });
    const shifted_name = try ctx.nextTemp();
    try builder.binary(shifted_name, "lshr", parts.int_ty, .{ .name = raw_name, .ty = parts.int_ty, .is_ptr = false }, .{ .name = try ctx.intLiteral(parts.mant_bits), .ty = parts.int_ty, .is_ptr = false });
    const biased_name = try ctx.nextTemp();
    try builder.binary(biased_name, "sub", parts.int_ty, .{ .name = shifted_name, .ty = parts.int_ty, .is_ptr = false }, .{ .name = try ctx.intLiteral(parts.bias - 1), .ty = parts.int_ty, .is_ptr = false });
    const result_ty = ctx.defaultIntegerIRType();
    if (parts.int_ty == result_ty) return .{ .name = biased_name, .ty = result_ty, .is_ptr = false };
    const out = try ctx.nextTemp();
    try builder.cast(out, "trunc", parts.int_ty, .{ .name = biased_name, .ty = parts.int_ty, .is_ptr = false }, result_ty);
    return .{ .name = out, .ty = result_ty, .is_ptr = false };
}

pub fn emitIntrinsicScale(ctx: *Context, builder: anytype, args: []*shared.Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const x = try dispatch.emitExpr(ctx, builder, args[0]);
    if (x.ty != .f32 and x.ty != .f64) return error.UnsupportedIntrinsicType;
    var exponent = try dispatch.emitExpr(ctx, builder, args[1]);
    if (!shared.isIntegerType(exponent.ty) and exponent.ty != .f32 and exponent.ty != .f64) return error.UnsupportedIntrinsicType;
    exponent = try casting.coerce(ctx, builder, exponent, .i32);
    const name = if (x.ty == .f32) "ldexpf" else "ldexp";
    _ = try ctx.ensureDeclRaw(name, x.ty, &[_]IRType{ x.ty, .i32 }, false);
    const out = try ctx.nextTemp();
    try builder.callTyped(out, x.ty, name, &.{ x, exponent });
    return .{ .name = out, .ty = x.ty, .is_ptr = false };
}
