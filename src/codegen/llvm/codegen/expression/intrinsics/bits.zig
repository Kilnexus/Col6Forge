const std = @import("std");
const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const utils = @import("../../utils.zig");
const dispatch = @import("../dispatch/mod.zig");
const casting = @import("../casting.zig");
const shared = @import("shared.zig");
const literal_utils = @import("../../../../../semantic/evaluator/literals.zig");
const numeric = @import("numeric.zig");

const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;
const isIntegerType = shared.isIntegerType;

const emitBitOperand = numeric.emitBitOperand;
const emitBozIntLiteral = numeric.emitBozIntLiteral;
const isBozLiteral = numeric.isBozLiteral;
const irBitWidth = numeric.irBitWidth;
const integerWidthForExpr = numeric.integerWidthForExpr;
const maskToBits = numeric.maskToBits;
const signExtendFromBits = numeric.signExtendFromBits;
const integerKindToIRType = numeric.integerKindToIRType;
const evalConstIntArg = numeric.evalConstIntArg;

pub fn emitIntrinsicBitBinary(ctx: *Context, builder: anytype, args: []*Expr, op_text: []const u8) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var left = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    var right = try emitBitOperand(ctx, builder, args[1], ctx.defaultIntegerIRType());
    const common_ty = ir.commonType(left.ty, right.ty);
    if (common_ty != .i1 and !isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);
    const tmp = try ctx.nextTemp();
    try builder.binary(tmp, op_text, common_ty, left, right);
    return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
}

pub fn emitIntrinsicIshft(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const width_bits = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    const bit_value = try maskToBits(ctx, builder, value, width_bits);
    var shift = try dispatch.emitExpr(ctx, builder, args[1]);
    if (!isIntegerType(shift.ty)) return error.UnsupportedIntrinsicType;
    shift = try casting.coerce(ctx, builder, shift, value.ty);

    const zero = utils.zeroValue(value.ty);
    const is_right_name = try ctx.nextTemp();
    try builder.compare(is_right_name, "icmp", "slt", value.ty, shift, zero);
    const is_right = ValueRef{ .name = is_right_name, .ty = .i1, .is_ptr = false };

    const neg_shift_name = try ctx.nextTemp();
    try builder.binary(neg_shift_name, "sub", value.ty, zero, shift);
    const neg_shift = ValueRef{ .name = neg_shift_name, .ty = value.ty, .is_ptr = false };

    const amount_name = try ctx.nextTemp();
    try builder.select(amount_name, value.ty, is_right, neg_shift, shift);
    const amount = ValueRef{ .name = amount_name, .ty = value.ty, .is_ptr = false };
    const width_value = ValueRef{ .name = try ctx.intLiteral(width_bits), .ty = value.ty, .is_ptr = false };
    const too_far_name = try ctx.nextTemp();
    try builder.compare(too_far_name, "icmp", "sge", value.ty, amount, width_value);

    const left_name = try ctx.nextTemp();
    try builder.binary(left_name, "shl", value.ty, bit_value, amount);
    const left = ValueRef{ .name = left_name, .ty = value.ty, .is_ptr = false };

    const right_name = try ctx.nextTemp();
    try builder.binary(right_name, "lshr", value.ty, bit_value, amount);
    const right = ValueRef{ .name = right_name, .ty = value.ty, .is_ptr = false };

    const tmp = try ctx.nextTemp();
    try builder.select(tmp, value.ty, is_right, right, left);
    const far_name = try ctx.nextTemp();
    try builder.select(far_name, value.ty, .{ .name = too_far_name, .ty = .i1, .is_ptr = false }, zero, .{ .name = tmp, .ty = value.ty, .is_ptr = false });
    return signExtendFromBits(ctx, builder, .{ .name = far_name, .ty = value.ty, .is_ptr = false }, width_bits);
}

pub fn emitIntrinsicMask(ctx: *Context, builder: anytype, args: []*Expr, left_aligned: bool) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const result_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    if (!isIntegerType(result_ty)) return error.UnsupportedIntrinsicType;

    var bit_count = try dispatch.emitExpr(ctx, builder, args[0]);
    if (!isIntegerType(bit_count.ty)) return error.UnsupportedIntrinsicType;
    bit_count = try casting.coerce(ctx, builder, bit_count, result_ty);

    const bits = switch (result_ty) {
        .i32 => try ctx.constI32(32),
        .i64 => try ctx.constI64(64),
        else => return error.UnsupportedIntrinsicType,
    };
    const one = switch (result_ty) {
        .i32 => try ctx.constI32(1),
        .i64 => try ctx.constI64(1),
        else => return error.UnsupportedIntrinsicType,
    };
    const all_ones = switch (result_ty) {
        .i32 => try ctx.constI32(-1),
        .i64 => try ctx.constI64(-1),
        else => return error.UnsupportedIntrinsicType,
    };
    const zero = utils.zeroValue(result_ty);

    const nonpositive_name = try ctx.nextTemp();
    try builder.compare(nonpositive_name, "icmp", "sle", result_ty, bit_count, zero);
    const nonpositive = ValueRef{ .name = nonpositive_name, .ty = .i1, .is_ptr = false };

    const reaches_width_name = try ctx.nextTemp();
    try builder.compare(reaches_width_name, "icmp", "sge", result_ty, bit_count, bits);
    const reaches_width = ValueRef{ .name = reaches_width_name, .ty = .i1, .is_ptr = false };

    const at_least_one_name = try ctx.nextTemp();
    try builder.select(at_least_one_name, result_ty, nonpositive, one, bit_count);
    const at_least_one = ValueRef{ .name = at_least_one_name, .ty = result_ty, .is_ptr = false };

    const max_shiftable = switch (result_ty) {
        .i32 => try ctx.constI32(31),
        .i64 => try ctx.constI64(63),
        else => return error.UnsupportedIntrinsicType,
    };
    const bounded_count_name = try ctx.nextTemp();
    try builder.select(bounded_count_name, result_ty, reaches_width, max_shiftable, at_least_one);
    const bounded_count = ValueRef{ .name = bounded_count_name, .ty = result_ty, .is_ptr = false };

    const shifted_mask = if (left_aligned) blk: {
        const amount_name = try ctx.nextTemp();
        try builder.binary(amount_name, "sub", result_ty, bits, bounded_count);
        const amount = ValueRef{ .name = amount_name, .ty = result_ty, .is_ptr = false };
        const shifted_name = try ctx.nextTemp();
        try builder.binary(shifted_name, "shl", result_ty, all_ones, amount);
        break :blk ValueRef{ .name = shifted_name, .ty = result_ty, .is_ptr = false };
    } else blk: {
        const shifted_name = try ctx.nextTemp();
        try builder.binary(shifted_name, "shl", result_ty, one, bounded_count);
        const shifted = ValueRef{ .name = shifted_name, .ty = result_ty, .is_ptr = false };
        const mask_name = try ctx.nextTemp();
        try builder.binary(mask_name, "sub", result_ty, shifted, one);
        break :blk ValueRef{ .name = mask_name, .ty = result_ty, .is_ptr = false };
    };

    const full_or_partial_name = try ctx.nextTemp();
    try builder.select(full_or_partial_name, result_ty, reaches_width, all_ones, shifted_mask);
    const full_or_partial = ValueRef{ .name = full_or_partial_name, .ty = result_ty, .is_ptr = false };

    const out_name = try ctx.nextTemp();
    try builder.select(out_name, result_ty, nonpositive, zero, full_or_partial);
    return .{ .name = out_name, .ty = result_ty, .is_ptr = false };
}

pub fn emitIntrinsicBitSetClear(ctx: *Context, builder: anytype, args: []*Expr, set: bool) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const pos = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[1]), value.ty);
    const one = ValueRef{ .name = "1", .ty = value.ty, .is_ptr = false };
    const shifted = try ctx.nextTemp();
    try builder.binary(shifted, "shl", value.ty, one, pos);
    const result = try ctx.nextTemp();
    if (set) {
        try builder.binary(result, "or", value.ty, value, .{ .name = shifted, .ty = value.ty, .is_ptr = false });
    } else {
        const inverted = try ctx.nextTemp();
        try builder.binary(inverted, "xor", value.ty, .{ .name = shifted, .ty = value.ty, .is_ptr = false }, .{ .name = "-1", .ty = value.ty, .is_ptr = false });
        try builder.binary(result, "and", value.ty, value, .{ .name = inverted, .ty = value.ty, .is_ptr = false });
    }
    const width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    const raw_result = ValueRef{ .name = result, .ty = value.ty, .is_ptr = false };
    if (casting.isUnsignedExpr(ctx, args[0])) return maskToBits(ctx, builder, raw_result, width);
    return signExtendFromBits(ctx, builder, raw_result, width);
}

pub fn emitIntrinsicIbits(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    const value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const pos = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[1]), value.ty);
    const len = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[2]), value.ty);
    const width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    const one = ValueRef{ .name = "1", .ty = value.ty, .is_ptr = false };
    const shifted_len = try ctx.nextTemp();
    try builder.binary(shifted_len, "shl", value.ty, one, len);
    const mask_partial = try ctx.nextTemp();
    try builder.binary(mask_partial, "sub", value.ty, .{ .name = shifted_len, .ty = value.ty, .is_ptr = false }, one);
    const width_value = ValueRef{ .name = try ctx.intLiteral(width), .ty = value.ty, .is_ptr = false };
    const len_full_name = try ctx.nextTemp();
    try builder.compare(len_full_name, "icmp", "sge", value.ty, len, width_value);
    const full_mask_value: i64 = if (width >= irBitWidth(value.ty)) -1 else (@as(i64, 1) << @as(u6, @intCast(width))) - 1;
    const mask_full = try ctx.nextTemp();
    try builder.select(mask_full, value.ty, .{ .name = len_full_name, .ty = .i1, .is_ptr = false }, .{ .name = try ctx.intLiteral(full_mask_value), .ty = value.ty, .is_ptr = false }, .{ .name = mask_partial, .ty = value.ty, .is_ptr = false });
    const source = try ctx.nextTemp();
    try builder.binary(source, "lshr", value.ty, value, pos);
    const result = try ctx.nextTemp();
    try builder.binary(result, "and", value.ty, .{ .name = source, .ty = value.ty, .is_ptr = false }, .{ .name = mask_full, .ty = value.ty, .is_ptr = false });
    const raw_result = ValueRef{ .name = result, .ty = value.ty, .is_ptr = false };
    if (casting.isUnsignedExpr(ctx, args[0])) return maskToBits(ctx, builder, raw_result, width);
    return signExtendFromBits(ctx, builder, raw_result, width);
}

pub fn emitIntrinsicIshftc(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len < 2 or args.len > 3) return error.InvalidIntrinsicCall;
    const raw_value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(raw_value.ty)) return error.UnsupportedIntrinsicType;
    const shift = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[1]), raw_value.ty);
    const kind_bits = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(raw_value.ty);
    const width_text = try ctx.intLiteral(kind_bits);
    const width_minus_one_text = try ctx.intLiteral(kind_bits - 1);
    const size = if (args.len == 3)
        try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[2]), raw_value.ty)
    else
        ValueRef{ .name = width_text, .ty = raw_value.ty, .is_ptr = false };
    const zero = utils.zeroValue(raw_value.ty);
    const negative_shift_name = try ctx.nextTemp();
    try builder.compare(negative_shift_name, "icmp", "slt", raw_value.ty, shift, zero);
    const negative_shift = ValueRef{ .name = negative_shift_name, .ty = .i1, .is_ptr = false };
    const negated_shift_name = try ctx.nextTemp();
    try builder.binary(negated_shift_name, "sub", raw_value.ty, zero, shift);
    const magnitude_name = try ctx.nextTemp();
    try builder.select(magnitude_name, raw_value.ty, negative_shift, .{ .name = negated_shift_name, .ty = raw_value.ty, .is_ptr = false }, shift);
    const effective_name = try ctx.nextTemp();
    try builder.binary(effective_name, "urem", raw_value.ty, .{ .name = magnitude_name, .ty = raw_value.ty, .is_ptr = false }, size);
    const effective = ValueRef{ .name = effective_name, .ty = raw_value.ty, .is_ptr = false };
    const one = ValueRef{ .name = "1", .ty = raw_value.ty, .is_ptr = false };
    const width_value = ValueRef{ .name = width_text, .ty = raw_value.ty, .is_ptr = false };
    const width_minus_one = ValueRef{ .name = width_minus_one_text, .ty = raw_value.ty, .is_ptr = false };
    const ir_width = irBitWidth(raw_value.ty);
    const ir_width_mask_text = try ctx.intLiteral(ir_width - 1);
    const ir_width_mask = ValueRef{ .name = ir_width_mask_text, .ty = raw_value.ty, .is_ptr = false };
    const kind_mask_value: i64 = if (kind_bits >= ir_width) -1 else (@as(i64, 1) << @as(u6, @intCast(kind_bits))) - 1;
    const kind_mask_text = try ctx.intLiteral(kind_mask_value);
    const size_is_width_name = try ctx.nextTemp();
    try builder.compare(size_is_width_name, "icmp", "eq", raw_value.ty, size, width_value);
    const bounded_size_name = try ctx.nextTemp();
    try builder.binary(bounded_size_name, "and", raw_value.ty, size, width_minus_one);
    const size_mask_shifted_name = try ctx.nextTemp();
    try builder.binary(size_mask_shifted_name, "shl", raw_value.ty, one, .{ .name = bounded_size_name, .ty = raw_value.ty, .is_ptr = false });
    const size_mask_partial_name = try ctx.nextTemp();
    try builder.binary(size_mask_partial_name, "sub", raw_value.ty, .{ .name = size_mask_shifted_name, .ty = raw_value.ty, .is_ptr = false }, one);
    const size_mask_name = try ctx.nextTemp();
    try builder.select(size_mask_name, raw_value.ty, .{ .name = size_is_width_name, .ty = .i1, .is_ptr = false }, .{ .name = kind_mask_text, .ty = raw_value.ty, .is_ptr = false }, .{ .name = size_mask_partial_name, .ty = raw_value.ty, .is_ptr = false });
    const size_mask = ValueRef{ .name = size_mask_name, .ty = raw_value.ty, .is_ptr = false };
    const value_name = try ctx.nextTemp();
    try builder.binary(value_name, "and", raw_value.ty, raw_value, size_mask);
    const value = ValueRef{ .name = value_name, .ty = raw_value.ty, .is_ptr = false };
    const complement_raw_name = try ctx.nextTemp();
    try builder.binary(complement_raw_name, "sub", raw_value.ty, size, effective);
    const safe_complement_name = try ctx.nextTemp();
    try builder.binary(safe_complement_name, "and", raw_value.ty, .{ .name = complement_raw_name, .ty = raw_value.ty, .is_ptr = false }, ir_width_mask);
    const complement = ValueRef{ .name = safe_complement_name, .ty = raw_value.ty, .is_ptr = false };
    const left_hi_name = try ctx.nextTemp();
    try builder.binary(left_hi_name, "shl", raw_value.ty, value, effective);
    const left_lo_name = try ctx.nextTemp();
    try builder.binary(left_lo_name, "lshr", raw_value.ty, value, complement);
    const left_rotated_raw_name = try ctx.nextTemp();
    try builder.binary(left_rotated_raw_name, "or", raw_value.ty, .{ .name = left_hi_name, .ty = raw_value.ty, .is_ptr = false }, .{ .name = left_lo_name, .ty = raw_value.ty, .is_ptr = false });
    const right_hi_name = try ctx.nextTemp();
    try builder.binary(right_hi_name, "lshr", raw_value.ty, value, effective);
    const right_lo_name = try ctx.nextTemp();
    try builder.binary(right_lo_name, "shl", raw_value.ty, value, complement);
    const right_rotated_raw_name = try ctx.nextTemp();
    try builder.binary(right_rotated_raw_name, "or", raw_value.ty, .{ .name = right_hi_name, .ty = raw_value.ty, .is_ptr = false }, .{ .name = right_lo_name, .ty = raw_value.ty, .is_ptr = false });
    const left_rotated_name = try ctx.nextTemp();
    try builder.binary(left_rotated_name, "and", raw_value.ty, .{ .name = left_rotated_raw_name, .ty = raw_value.ty, .is_ptr = false }, size_mask);
    const right_rotated_name = try ctx.nextTemp();
    try builder.binary(right_rotated_name, "and", raw_value.ty, .{ .name = right_rotated_raw_name, .ty = raw_value.ty, .is_ptr = false }, size_mask);
    const result = try ctx.nextTemp();
    try builder.select(result, raw_value.ty, negative_shift, .{ .name = right_rotated_name, .ty = raw_value.ty, .is_ptr = false }, .{ .name = left_rotated_name, .ty = raw_value.ty, .is_ptr = false });
    const inverted_mask_name = try ctx.nextTemp();
    try builder.binary(inverted_mask_name, "xor", raw_value.ty, size_mask, .{ .name = "-1", .ty = raw_value.ty, .is_ptr = false });
    const preserved_high_name = try ctx.nextTemp();
    try builder.binary(preserved_high_name, "and", raw_value.ty, raw_value, .{ .name = inverted_mask_name, .ty = raw_value.ty, .is_ptr = false });
    const combined_name = try ctx.nextTemp();
    try builder.binary(combined_name, "or", raw_value.ty, .{ .name = preserved_high_name, .ty = raw_value.ty, .is_ptr = false }, .{ .name = result, .ty = raw_value.ty, .is_ptr = false });
    return signExtendFromBits(ctx, builder, .{ .name = combined_name, .ty = raw_value.ty, .is_ptr = false }, kind_bits);
}

pub fn emitIntrinsicMergeBits(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    var values: [3]?ValueRef = .{ null, null, null };
    var common_ty = ctx.defaultIntegerIRType();
    for (args, 0..) |arg, idx| {
        if (isBozLiteral(arg)) continue;
        const emitted = try dispatch.emitExpr(ctx, builder, arg);
        values[idx] = emitted;
        common_ty = ir.commonType(common_ty, emitted.ty);
    }
    if (!isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    for (args, 0..) |arg, idx| {
        var operand = values[idx] orelse (emitBozIntLiteral(ctx, arg, common_ty) orelse return error.UnsupportedIntrinsicType);
        if (operand.ty != common_ty) operand = try casting.coerce(ctx, builder, operand, common_ty);
        values[idx] = operand;
    }
    const left = values[0].?;
    const right = values[1].?;
    const mask = values[2].?;
    const selected = try ctx.nextTemp();
    try builder.binary(selected, "and", common_ty, left, mask);
    const inverted = try ctx.nextTemp();
    try builder.binary(inverted, "xor", common_ty, mask, .{ .name = "-1", .ty = common_ty, .is_ptr = false });
    const kept = try ctx.nextTemp();
    try builder.binary(kept, "and", common_ty, right, .{ .name = inverted, .ty = common_ty, .is_ptr = false });
    const result = try ctx.nextTemp();
    try builder.binary(result, "or", common_ty, .{ .name = selected, .ty = common_ty, .is_ptr = false }, .{ .name = kept, .ty = common_ty, .is_ptr = false });
    return .{ .name = result, .ty = common_ty, .is_ptr = false };
}

pub fn emitIntrinsicDoubleShift(ctx: *Context, builder: anytype, args: []*Expr, left_form: bool) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    var left = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    var right = try emitBitOperand(ctx, builder, args[1], ctx.defaultIntegerIRType());
    const common_ty = ir.commonType(left.ty, right.ty);
    if (!isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);
    const shift = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[2]), common_ty);
    const width_text = if (common_ty == .i8) "8" else if (common_ty == .i32) "32" else "64";
    const width = ValueRef{ .name = width_text, .ty = common_ty, .is_ptr = false };
    const width_mask_text = if (common_ty == .i8) "7" else if (common_ty == .i32) "31" else "63";
    const width_mask = ValueRef{ .name = width_mask_text, .ty = common_ty, .is_ptr = false };
    const zero = utils.zeroValue(common_ty);
    const shift_is_zero_name = try ctx.nextTemp();
    try builder.compare(shift_is_zero_name, "icmp", "eq", common_ty, shift, zero);
    const shift_is_zero = ValueRef{ .name = shift_is_zero_name, .ty = .i1, .is_ptr = false };
    const shift_reaches_width_name = try ctx.nextTemp();
    try builder.compare(shift_reaches_width_name, "icmp", "sge", common_ty, shift, width);
    const shift_reaches_width = ValueRef{ .name = shift_reaches_width_name, .ty = .i1, .is_ptr = false };
    const safe_shift_name = try ctx.nextTemp();
    try builder.binary(safe_shift_name, "and", common_ty, shift, width_mask);
    const safe_shift = ValueRef{ .name = safe_shift_name, .ty = common_ty, .is_ptr = false };
    const complement_raw_name = try ctx.nextTemp();
    try builder.binary(complement_raw_name, "sub", common_ty, width, safe_shift);
    const complement_name = try ctx.nextTemp();
    try builder.binary(complement_name, "and", common_ty, .{ .name = complement_raw_name, .ty = common_ty, .is_ptr = false }, width_mask);
    const complement = ValueRef{ .name = complement_name, .ty = common_ty, .is_ptr = false };
    const result = try ctx.nextTemp();
    if (left_form) {
        const high = try ctx.nextTemp();
        try builder.binary(high, "shl", common_ty, left, safe_shift);
        const low = try ctx.nextTemp();
        try builder.binary(low, "lshr", common_ty, right, complement);
        try builder.binary(result, "or", common_ty, .{ .name = high, .ty = common_ty, .is_ptr = false }, .{ .name = low, .ty = common_ty, .is_ptr = false });
    } else {
        const high = try ctx.nextTemp();
        try builder.binary(high, "lshr", common_ty, right, safe_shift);
        const low = try ctx.nextTemp();
        try builder.binary(low, "shl", common_ty, left, complement);
        try builder.binary(result, "or", common_ty, .{ .name = high, .ty = common_ty, .is_ptr = false }, .{ .name = low, .ty = common_ty, .is_ptr = false });
    }
    const zero_result_name = try ctx.nextTemp();
    const zero_first = if (left_form) left else right;
    try builder.select(zero_result_name, common_ty, shift_is_zero, zero_first, .{ .name = result, .ty = common_ty, .is_ptr = false });
    const wide_result_name = try ctx.nextTemp();
    const wide_first = if (left_form) right else left;
    try builder.select(wide_result_name, common_ty, shift_reaches_width, wide_first, .{ .name = zero_result_name, .ty = common_ty, .is_ptr = false });
    return .{ .name = wide_result_name, .ty = common_ty, .is_ptr = false };
}

pub fn emitIntrinsicNot(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    const inverted_name = try ctx.nextTemp();
    try builder.binary(inverted_name, "xor", value.ty, value, .{ .name = "-1", .ty = value.ty, .is_ptr = false });
    const inverted = ValueRef{ .name = inverted_name, .ty = value.ty, .is_ptr = false };
    if (casting.isUnsignedExpr(ctx, args[0])) return maskToBits(ctx, builder, inverted, width);
    return signExtendFromBits(ctx, builder, inverted, width);
}

pub fn emitIntrinsicBtest(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    value = try maskToBits(ctx, builder, value, width);
    var position = try dispatch.emitExpr(ctx, builder, args[1]);
    if (!isIntegerType(position.ty)) return error.UnsupportedIntrinsicType;
    position = try casting.coerce(ctx, builder, position, value.ty);
    const shifted_name = try ctx.nextTemp();
    try builder.binary(shifted_name, "lshr", value.ty, value, position);
    const bit_name = try ctx.nextTemp();
    try builder.binary(bit_name, "and", value.ty, .{ .name = shifted_name, .ty = value.ty, .is_ptr = false }, .{ .name = "1", .ty = value.ty, .is_ptr = false });
    const result_name = try ctx.nextTemp();
    try builder.compare(result_name, "icmp", "ne", value.ty, .{ .name = bit_name, .ty = value.ty, .is_ptr = false }, utils.zeroValue(value.ty));
    return .{ .name = result_name, .ty = .i1, .is_ptr = false };
}

pub fn emitIntrinsicShiftFill(ctx: *Context, builder: anytype, args: []*Expr, shift_left: bool) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    value = try maskToBits(ctx, builder, value, width);
    var count = try dispatch.emitExpr(ctx, builder, args[1]);
    if (!isIntegerType(count.ty)) return error.UnsupportedIntrinsicType;
    count = try casting.coerce(ctx, builder, count, value.ty);
    const zero = utils.zeroValue(value.ty);
    const is_negative_name = try ctx.nextTemp();
    try builder.compare(is_negative_name, "icmp", "slt", value.ty, count, zero);
    const neg_count_name = try ctx.nextTemp();
    try builder.binary(neg_count_name, "sub", value.ty, zero, count);
    const amount_name = try ctx.nextTemp();
    try builder.select(amount_name, value.ty, .{ .name = is_negative_name, .ty = .i1, .is_ptr = false }, .{ .name = neg_count_name, .ty = value.ty, .is_ptr = false }, count);
    const amount = ValueRef{ .name = amount_name, .ty = value.ty, .is_ptr = false };
    const width_value = ValueRef{ .name = try ctx.intLiteral(width), .ty = value.ty, .is_ptr = false };
    const too_far_name = try ctx.nextTemp();
    try builder.compare(too_far_name, "icmp", "sge", value.ty, amount, width_value);
    const amount_safe_name = try ctx.nextTemp();
    try builder.select(amount_safe_name, value.ty, .{ .name = too_far_name, .ty = .i1, .is_ptr = false }, zero, amount);
    const amount_safe = ValueRef{ .name = amount_safe_name, .ty = value.ty, .is_ptr = false };
    const left_name = try ctx.nextTemp();
    try builder.binary(left_name, "shl", value.ty, value, amount_safe);
    const right_name = try ctx.nextTemp();
    try builder.binary(right_name, "lshr", value.ty, value, amount_safe);
    const chosen_name = try ctx.nextTemp();
    if (shift_left) {
        const not_negative_name = try ctx.nextTemp();
        try builder.binary(not_negative_name, "xor", .i1, .{ .name = is_negative_name, .ty = .i1, .is_ptr = false }, .{ .name = "1", .ty = .i1, .is_ptr = false });
        try builder.select(chosen_name, value.ty, .{ .name = not_negative_name, .ty = .i1, .is_ptr = false }, .{ .name = left_name, .ty = value.ty, .is_ptr = false }, .{ .name = right_name, .ty = value.ty, .is_ptr = false });
    } else {
        try builder.select(chosen_name, value.ty, .{ .name = is_negative_name, .ty = .i1, .is_ptr = false }, .{ .name = left_name, .ty = value.ty, .is_ptr = false }, .{ .name = right_name, .ty = value.ty, .is_ptr = false });
    }
    const far_name = try ctx.nextTemp();
    try builder.select(far_name, value.ty, .{ .name = too_far_name, .ty = .i1, .is_ptr = false }, zero, .{ .name = chosen_name, .ty = value.ty, .is_ptr = false });
    return maskToBits(ctx, builder, .{ .name = far_name, .ty = value.ty, .is_ptr = false }, width);
}

pub fn emitIntrinsicShifta(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var value = try emitBitOperand(ctx, builder, args[0], ctx.defaultIntegerIRType());
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
    value = try maskToBits(ctx, builder, value, width);
    const signed_value = try signExtendFromBits(ctx, builder, value, width);
    var count = try dispatch.emitExpr(ctx, builder, args[1]);
    if (!isIntegerType(count.ty)) return error.UnsupportedIntrinsicType;
    count = try casting.coerce(ctx, builder, count, value.ty);
    const zero = utils.zeroValue(value.ty);
    const is_negative_name = try ctx.nextTemp();
    try builder.compare(is_negative_name, "icmp", "slt", value.ty, count, zero);
    const neg_count_name = try ctx.nextTemp();
    try builder.binary(neg_count_name, "sub", value.ty, zero, count);
    const amount_name = try ctx.nextTemp();
    try builder.select(amount_name, value.ty, .{ .name = is_negative_name, .ty = .i1, .is_ptr = false }, .{ .name = neg_count_name, .ty = value.ty, .is_ptr = false }, count);
    const amount = ValueRef{ .name = amount_name, .ty = value.ty, .is_ptr = false };
    const width_value = ValueRef{ .name = try ctx.intLiteral(width), .ty = value.ty, .is_ptr = false };
    const too_far_name = try ctx.nextTemp();
    try builder.compare(too_far_name, "icmp", "sge", value.ty, amount, width_value);
    const left_amount_name = try ctx.nextTemp();
    try builder.select(left_amount_name, value.ty, .{ .name = too_far_name, .ty = .i1, .is_ptr = false }, zero, amount);
    const left_amount = ValueRef{ .name = left_amount_name, .ty = value.ty, .is_ptr = false };
    const width_minus_one = ValueRef{ .name = try ctx.intLiteral(width - 1), .ty = value.ty, .is_ptr = false };
    const right_amount_name = try ctx.nextTemp();
    try builder.select(right_amount_name, value.ty, .{ .name = too_far_name, .ty = .i1, .is_ptr = false }, width_minus_one, amount);
    const right_amount = ValueRef{ .name = right_amount_name, .ty = value.ty, .is_ptr = false };
    const right_name = try ctx.nextTemp();
    try builder.binary(right_name, "ashr", value.ty, signed_value, right_amount);
    const left_name = try ctx.nextTemp();
    try builder.binary(left_name, "shl", value.ty, value, left_amount);
    const chosen_name = try ctx.nextTemp();
    try builder.select(chosen_name, value.ty, .{ .name = is_negative_name, .ty = .i1, .is_ptr = false }, .{ .name = left_name, .ty = value.ty, .is_ptr = false }, .{ .name = right_name, .ty = value.ty, .is_ptr = false });
    const chosen = ValueRef{ .name = chosen_name, .ty = value.ty, .is_ptr = false };
    if (casting.isUnsignedExpr(ctx, args[0])) return maskToBits(ctx, builder, chosen, width);
    return signExtendFromBits(ctx, builder, chosen, width);
}
