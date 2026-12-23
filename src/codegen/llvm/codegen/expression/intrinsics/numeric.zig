const std = @import("std");
const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const utils = @import("../../utils.zig");
const binary = @import("../binary.zig");
const casting = @import("../casting.zig");
const complex = @import("../complex.zig");
const dispatch = @import("../dispatch/mod.zig");
const const_eval = @import("../../context/support/const_eval.zig");
const literal_utils = @import("../../../../../semantic/evaluator/literals.zig");
const shared = @import("shared.zig");
const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;
const constI32 = shared.constI32;
const isIntegerType = shared.isIntegerType;
const isRealType = shared.isRealType;
const emitIntrinsicUnaryFloatValue = shared.emitIntrinsicUnaryFloatValue;
const constFloat = shared.constFloat;
pub fn emitIntrinsicAint(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicRoundedReal(ctx, builder, args, "trunc");
}

pub fn emitIntrinsicAnint(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicRoundedReal(ctx, builder, args, "round");
}

fn emitIntrinsicRoundedReal(ctx: *Context, builder: anytype, args: []*Expr, base: []const u8) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .f32 and value.ty != .f64) {
        value = try casting.coerce(ctx, builder, value, .f32);
    }
    const rounded = try emitIntrinsicUnaryFloatValue(ctx, builder, base, value);
    if (args.len == 1) return rounded;
    const result_ty = realKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse
        return error.UnsupportedIntrinsicType;
    return casting.coerce(ctx, builder, rounded, result_ty);
}

pub fn emitIntrinsicNint(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicRoundedInt(ctx, builder, args, "round");
}

pub fn emitIntrinsicCeiling(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicRoundedInt(ctx, builder, args, "ceil");
}

pub fn emitIntrinsicFloor(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicRoundedInt(ctx, builder, args, "floor");
}

fn emitIntrinsicRoundedInt(ctx: *Context, builder: anytype, args: []*Expr, base: []const u8) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .f32 and value.ty != .f64) {
        value = try casting.coerce(ctx, builder, value, .f32);
    }
    const rounded = try emitIntrinsicUnaryFloatValue(ctx, builder, base, value);
    const tmp = try ctx.nextTemp();
    const int_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    try builder.cast(tmp, "fptosi", rounded.ty, rounded, int_ty);
    return .{ .name = tmp, .ty = int_ty, .is_ptr = false };
}

pub fn emitIntrinsicAbs(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    return emitAbsValue(ctx, builder, value);
}

/// ABS of an already emitted value; shared with the elementwise array lowering.
pub fn emitAbsValue(ctx: *Context, builder: anytype, value: ValueRef) EmitError!ValueRef {
    if (complex.isComplexType(value.ty)) {
        const elem_ty = complex.complexElemType(value.ty) orelse return error.UnsupportedIntrinsicType;
        const real = try complex.extractComplex(ctx, builder, value, 0);
        const imag = try complex.extractComplex(ctx, builder, value, 1);
        const real_sq = try complex.emitBinaryOp(ctx, builder, "fmul", elem_ty, real, real);
        const imag_sq = try complex.emitBinaryOp(ctx, builder, "fmul", elem_ty, imag, imag);
        const sum = try complex.emitBinaryOp(ctx, builder, "fadd", elem_ty, real_sq, imag_sq);
        return emitIntrinsicUnaryFloatValue(ctx, builder, "sqrt", sum);
    }
    if (isIntegerType(value.ty)) {
        const zero = utils.zeroValue(value.ty);
        const cond_name = try ctx.nextTemp();
        try builder.compare(cond_name, "icmp", "slt", value.ty, value, zero);
        const cond = ValueRef{ .name = cond_name, .ty = .i1, .is_ptr = false };
        const neg = try complex.emitBinaryOp(ctx, builder, "sub", value.ty, zero, value);
        const tmp = try ctx.nextTemp();
        try builder.select(tmp, value.ty, cond, neg, value);
        return .{ .name = tmp, .ty = value.ty, .is_ptr = false };
    }
    if (value.ty == .f32 or value.ty == .f64) {
        return emitIntrinsicUnaryFloatValue(ctx, builder, "fabs", value);
    }
    return error.UnsupportedIntrinsicType;
}

pub fn emitIntrinsicMinMax(ctx: *Context, builder: anytype, args: []*Expr, is_max: bool) EmitError!ValueRef {
    if (args.len < 2) return error.InvalidIntrinsicCall;
    const operand_ty = casting.exprType(ctx, args[0]) catch null;
    const unsigned = casting.isUnsignedExpr(ctx, args[0]);
    var acc = try emitMinMaxOperand(ctx, builder, args[0], operand_ty, is_max);
    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        const next = try emitMinMaxOperand(ctx, builder, args[i], operand_ty, is_max);
        acc = try emitMinMaxValueWithSignedness(ctx, builder, acc, next, is_max, unsigned);
    }
    return acc;
}

fn emitMinMaxOperand(
    ctx: *Context,
    builder: anytype,
    arg: *Expr,
    operand_ty: ?IRType,
    is_max: bool,
) EmitError!ValueRef {
    if (operand_ty) |ty| {
        if (minMaxIdentity(ctx, ty, is_max)) |identity| {
            if (try emitAbsentOptionalValue(ctx, builder, arg, ty, identity)) |value| return value;
        }
    }
    return dispatch.emitExpr(ctx, builder, arg);
}

/// The value that leaves a MIN/MAX result unchanged when the argument it
/// replaces is absent: the smallest representable value for MAX, the largest
/// for MIN. The backend writes infinities as the finite extremes, so those are
/// the identities here as well.
fn minMaxIdentity(ctx: *Context, ty: IRType, is_max: bool) ?ValueRef {
    return switch (ty) {
        .i32 => .{ .name = ctx.intLiteral(if (is_max) std.math.minInt(i32) else std.math.maxInt(i32)) catch return null, .ty = .i32, .is_ptr = false },
        .i64 => .{ .name = ctx.intLiteral(if (is_max) std.math.minInt(i64) else std.math.maxInt(i64)) catch return null, .ty = .i64, .is_ptr = false },
        .f32 => .{
            .name = utils.formatFloatValue(ctx.allocator, if (is_max) -@as(f64, std.math.floatMax(f32)) else @as(f64, std.math.floatMax(f32)), .f32),
            .ty = .f32,
            .is_ptr = false,
        },
        .f64 => .{
            .name = utils.formatFloatValue(ctx.allocator, if (is_max) -std.math.floatMax(f64) else std.math.floatMax(f64), .f64),
            .ty = .f64,
            .is_ptr = false,
        },
        else => null,
    };
}

/// Read a scalar actual that may be an absent OPTIONAL dummy. Absent arguments
/// arrive as a null placeholder, so the load address is selected instead of
/// dereferencing null: an absent argument yields `identity`. Only OPTIONAL
/// formals are guarded, which keeps every other operand's lowering unchanged.
fn emitAbsentOptionalValue(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    ty: IRType,
    identity: ValueRef,
) EmitError!?ValueRef {
    const name = switch (expr.*) {
        .identifier => |ident| ident,
        else => return null,
    };
    const sym = ctx.findSymbol(name) orelse return null;
    if (sym.storage != .dummy) return null;
    if (shared.optionalFormalOfUnit(ctx, name) != true) return null;
    const slot = ctx.locals.get(name) orelse return null;
    if (slot.ty != .ptr) return null;

    const identity_value = if (identity.ty == ty) identity else try casting.coerce(ctx, builder, identity, ty);
    const identity_slot = try ctx.nextTemp();
    try builder.alloca(identity_slot, ty);
    const identity_ptr = ValueRef{ .name = identity_slot, .ty = .ptr, .is_ptr = true };
    try builder.store(identity_value, identity_ptr);

    const present = try ctx.nextTemp();
    try builder.compare(present, "icmp", "ne", .ptr, slot, .{ .name = "null", .ty = .ptr, .is_ptr = false });
    const source = try ctx.nextTemp();
    try builder.select(source, .ptr, .{ .name = present, .ty = .i1, .is_ptr = false }, slot, identity_ptr);
    const value = try ctx.nextTemp();
    try builder.load(value, ty, .{ .name = source, .ty = .ptr, .is_ptr = true });
    return .{ .name = value, .ty = ty, .is_ptr = false };
}

pub fn emitIntrinsicConjg(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (!complex.isComplexType(value.ty)) return error.UnsupportedIntrinsicType;
    return complex.emitComplexConjg(ctx, builder, value);
}

pub fn emitIntrinsicDconjg(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    value = try complex.coerceToComplex(ctx, builder, value, .complex_f64);
    return complex.emitComplexConjg(ctx, builder, value);
}

/// CMPLX(x, absent) has a zero imaginary part, so an absent OPTIONAL second
/// argument contributes 0 instead of the null placeholder's contents.
fn emitCmplxPart(ctx: *Context, builder: anytype, expr: *Expr) EmitError!ValueRef {
    const part_ty = casting.exprType(ctx, expr) catch .f32;
    if (part_ty == .f32 or part_ty == .f64) {
        if (try emitAbsentOptionalValue(ctx, builder, expr, part_ty, utils.zeroValue(part_ty))) |value| return value;
    }
    return dispatch.emitExpr(ctx, builder, expr);
}

pub fn emitIntrinsicCmplx(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 3) return error.InvalidIntrinsicCall;
    const real: ?ValueRef = if (isBozLiteral(args[0])) null else try dispatch.emitExpr(ctx, builder, args[0]);
    if (real != null and complex.isComplexType(real.?.ty)) {
        if (args.len == 2) return error.UnsupportedIntrinsicType;
        const target = if (args.len == 3)
            (switch (evalConstIntArg(ctx, args[2]) orelse return error.UnsupportedIntrinsicType) {
                8 => IRType.complex_f64,
                else => IRType.complex_f32,
            })
        else if (real.?.ty == .complex_f64)
            IRType.complex_f64
        else
            IRType.complex_f32;
        return complex.coerceToComplex(ctx, builder, real.?, target);
    }

    var imag: ?ValueRef = null;
    if (args.len >= 2) {
        if (!isBozLiteral(args[1])) {
            imag = try emitCmplxPart(ctx, builder, args[1]);
            if (complex.isComplexType(imag.?.ty)) return error.UnsupportedIntrinsicType;
        }
    }

    const elem_ty: IRType = if (args.len == 3)
        (realKindToIRType(evalConstIntArg(ctx, args[2]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else if ((real != null and real.?.ty == .f64) or (imag != null and imag.?.ty == .f64))
        .f64
    else
        .f32;
    const target_ty: IRType = if (elem_ty == .f64) .complex_f64 else .complex_f32;

    var real_val = real orelse try emitBozReal(ctx, builder, args[0], elem_ty);
    if (real_val.ty != elem_ty) real_val = try casting.coerce(ctx, builder, real_val, elem_ty);
    var imag_val = imag orelse if (args.len >= 2)
        try emitBozReal(ctx, builder, args[1], elem_ty)
    else
        utils.zeroValue(elem_ty);
    if (imag_val.ty != elem_ty) imag_val = try casting.coerce(ctx, builder, imag_val, elem_ty);

    return complex.buildComplex(ctx, builder, real_val, imag_val, target_ty);
}

pub fn emitIntrinsicDcmplx(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const real: ?ValueRef = if (isBozLiteral(args[0])) null else try dispatch.emitExpr(ctx, builder, args[0]);
    if (real != null and complex.isComplexType(real.?.ty)) {
        if (args.len != 1) return error.UnsupportedIntrinsicType;
        return complex.coerceToComplex(ctx, builder, real.?, .complex_f64);
    }

    var imag: ?ValueRef = null;
    if (args.len == 2) {
        if (!isBozLiteral(args[1])) {
            imag = try dispatch.emitExpr(ctx, builder, args[1]);
            if (complex.isComplexType(imag.?.ty)) return error.UnsupportedIntrinsicType;
        }
    }

    var real_val = real orelse try emitBozReal(ctx, builder, args[0], .f64);
    if (real_val.ty != .f64) real_val = try casting.coerce(ctx, builder, real_val, .f64);
    var imag_val = imag orelse if (args.len == 2)
        try emitBozReal(ctx, builder, args[1], .f64)
    else
        utils.zeroValue(.f64);
    if (imag_val.ty != .f64) imag_val = try casting.coerce(ctx, builder, imag_val, .f64);

    return complex.buildComplex(ctx, builder, real_val, imag_val, .complex_f64);
}

pub fn isBozLiteral(expr: *Expr) bool {
    return expr.* == .literal and expr.literal.kind == .string and literal_utils.parseBozDigits(expr.literal.text) != null;
}

pub fn emitBozReal(ctx: *Context, builder: anytype, expr: *Expr, real_ty: IRType) EmitError!ValueRef {
    const bit_width: u7 = if (real_ty == .f64) 64 else 32;
    const value = literal_utils.parseBozLowBits(expr.literal.text, bit_width) orelse return error.UnsupportedIntrinsicType;
    const int_ty: IRType = if (bit_width == 64) .i64 else .i32;
    const int_value = ValueRef{ .name = try ctx.intLiteral(value), .ty = int_ty, .is_ptr = false };
    const parsed = literal_utils.parseBozDigits(expr.literal.text) orelse return error.UnsupportedIntrinsicType;
    const bits_per_digit: u32 = switch (parsed.base) {
        2 => 1,
        8 => 3,
        else => 4,
    };
    const supplied_bits: u32 = @as(u32, @intCast(parsed.digits.len)) * bits_per_digit;
    if (supplied_bits >= bit_width) {
        const bits_name = try ctx.nextTemp();
        try builder.cast(bits_name, "bitcast", int_ty, int_value, real_ty);
        return .{ .name = bits_name, .ty = real_ty, .is_ptr = false };
    }
    return casting.coerce(ctx, builder, int_value, real_ty);
}

pub fn emitIntrinsicFloat(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const target_ty: IRType = if (args.len == 2)
        (realKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        .f32;
    if (isBozLiteral(args[0])) return emitBozReal(ctx, builder, args[0], target_ty);
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (complex.isComplexType(value.ty)) {
        const complex_ty: IRType = if (target_ty == .f64) .complex_f64 else .complex_f32;
        value = try complex.coerceToComplex(ctx, builder, value, complex_ty);
        // REAL(complex) returns the real component with the complex element kind.
        return complex.extractComplex(ctx, builder, value, 0);
    }
    // REAL(non-complex) converts to default real kind.
    return casting.coerce(ctx, builder, value, target_ty);
}

pub fn emitIntrinsicLogical(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (args.len == 2) {
        _ = integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType;
    }
    return emitLogicalTruthValue(ctx, builder, value);
}

fn emitLogicalTruthValue(ctx: *Context, builder: anytype, value: ValueRef) EmitError!ValueRef {
    return switch (value.ty) {
        .i1 => value,
        .i32, .i64 => blk: {
            const cmp_name = try ctx.nextTemp();
            try builder.compare(cmp_name, "icmp", "ne", value.ty, value, utils.zeroValue(value.ty));
            break :blk .{ .name = cmp_name, .ty = .i1, .is_ptr = false };
        },
        .f32, .f64 => blk: {
            const cmp_name = try ctx.nextTemp();
            try builder.compare(cmp_name, "fcmp", "une", value.ty, value, utils.zeroValue(value.ty));
            break :blk .{ .name = cmp_name, .ty = .i1, .is_ptr = false };
        },
        .complex_f32, .complex_f64 => blk: {
            const real = try complex.extractComplex(ctx, builder, value, 0);
            const imag = try complex.extractComplex(ctx, builder, value, 1);
            const real_nonzero_name = try ctx.nextTemp();
            try builder.compare(real_nonzero_name, "fcmp", "une", real.ty, real, utils.zeroValue(real.ty));
            const imag_nonzero_name = try ctx.nextTemp();
            try builder.compare(imag_nonzero_name, "fcmp", "une", imag.ty, imag, utils.zeroValue(imag.ty));
            const out_name = try ctx.nextTemp();
            try builder.binary(
                out_name,
                "or",
                .i1,
                .{ .name = real_nonzero_name, .ty = .i1, .is_ptr = false },
                .{ .name = imag_nonzero_name, .ty = .i1, .is_ptr = false },
            );
            break :blk .{ .name = out_name, .ty = .i1, .is_ptr = false };
        },
        else => error.UnsupportedIntrinsicType,
    };
}

pub fn emitIntrinsicIchar(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .ptr) return error.UnsupportedIntrinsicType;
    const tmp_byte = try ctx.nextTemp();
    try builder.load(tmp_byte, .i8, .{ .name = value.name, .ty = .ptr, .is_ptr = true });
    const tmp_int = try ctx.nextTemp();
    const int_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    try builder.cast(tmp_int, "zext", .i8, .{ .name = tmp_byte, .ty = .i8, .is_ptr = false }, int_ty);
    return .{ .name = tmp_int, .ty = int_ty, .is_ptr = false };
}

pub fn emitIntrinsicAchar(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    value = try casting.coerceCheckedI32(ctx, builder, value);
    if (args.len == 2) {
        _ = integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType;
    }

    const ch_tmp = try ctx.nextTemp();
    try builder.cast(ch_tmp, "trunc", .i32, value, .i8);

    const buf_name = try ctx.nextTemp();
    try builder.allocaArray(buf_name, .i8, 2);
    const buf_ptr = ValueRef{ .name = buf_name, .ty = .ptr, .is_ptr = true };

    const first_gep = try ctx.nextTemp();
    try builder.gep(first_gep, .i8, buf_ptr, try constI32(ctx, 0));
    try builder.store(
        .{ .name = ch_tmp, .ty = .i8, .is_ptr = false },
        .{ .name = first_gep, .ty = .ptr, .is_ptr = true },
    );

    const second_gep = try ctx.nextTemp();
    try builder.gep(second_gep, .i8, buf_ptr, try constI32(ctx, 1));
    try builder.store(
        .{ .name = "0", .ty = .i8, .is_ptr = false },
        .{ .name = second_gep, .ty = .ptr, .is_ptr = true },
    );

    return buf_ptr;
}

pub fn emitIntrinsicRand(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len > 1) return error.InvalidIntrinsicCall;
    if (args.len == 1) {
        _ = try dispatch.emitExpr(ctx, builder, args[0]);
    }

    const rand_name = try ctx.ensureDeclRaw("rand", .i32, &[_]IRType{}, false);
    const rand_tmp = try ctx.nextTemp();
    try builder.callTyped(rand_tmp, .i32, rand_name, &.{});
    const rand_i32 = ValueRef{ .name = rand_tmp, .ty = .i32, .is_ptr = false };
    const rand_f32 = try casting.coerce(ctx, builder, rand_i32, .f32);

    const scale = constFloat(ctx, .f32, 1.0 / 2147483647.0);
    const out_tmp = try ctx.nextTemp();
    try builder.binary(out_tmp, "fmul", .f32, rand_f32, scale);
    return .{ .name = out_tmp, .ty = .f32, .is_ptr = false };
}

pub fn emitIntrinsicEpsilon(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const arg_ty = try casting.exprType(ctx, args[0]);
    const target_ty: IRType = switch (arg_ty) {
        .f64, .complex_f64 => .f64,
        .f32, .complex_f32 => .f32,
        .i32, .i64, .i1 => .f32,
        else => return error.UnsupportedIntrinsicType,
    };
    return constFloat(ctx, target_ty, if (target_ty == .f64) std.math.floatEps(f64) else std.math.floatEps(f32));
}

pub fn emitIntrinsicHuge(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const arg_ty = try casting.exprType(ctx, args[0]);
    const integer_bits: u7 = integerWidthForExpr(ctx, args[0]) orelse if (arg_ty == .i64) 64 else 32;
    const unsigned = casting.isUnsignedExpr(ctx, args[0]);
    return switch (arg_ty) {
        .f64, .complex_f64 => constFloat(ctx, .f64, std.math.floatMax(f64)),
        .f32, .complex_f32 => constFloat(ctx, .f32, std.math.floatMax(f32)),
        .i32 => if (unsigned)
            (if (integer_bits <= 8)
                try constI32(ctx, std.math.maxInt(u8))
            else if (integer_bits <= 16)
                try constI32(ctx, std.math.maxInt(u16))
            else
                try constI32(ctx, -1))
        else if (integer_bits <= 8)
            try constI32(ctx, std.math.maxInt(i8))
        else if (integer_bits <= 16)
            try constI32(ctx, std.math.maxInt(i16))
        else
            try constI32(ctx, std.math.maxInt(i32)),
        .i64 => if (unsigned)
            .{ .name = "-1", .ty = .i64, .is_ptr = false }
        else
            .{ .name = try ctx.intLiteral(std.math.maxInt(i64)), .ty = .i64, .is_ptr = false },
        else => error.UnsupportedIntrinsicType,
    };
}

pub fn evalConstIntArg(ctx: *Context, arg: *Expr) ?i64 {
    return const_eval.evalConstInt(ctx, arg);
}

pub fn emitIntrinsicDpmpar(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const idx = evalConstIntArg(ctx, args[0]) orelse return error.UnsupportedIntrinsicType;
    return switch (idx) {
        1 => constFloat(ctx, .f64, std.math.floatEps(f64)),
        2 => constFloat(ctx, .f64, std.math.floatMin(f64)),
        3 => constFloat(ctx, .f64, std.math.floatMax(f64)),
        else => error.UnsupportedIntrinsicType,
    };
}

pub fn emitMinMaxValue(ctx: *Context, builder: anytype, left_in: ValueRef, right_in: ValueRef, is_max: bool) EmitError!ValueRef {
    return emitMinMaxValueWithSignedness(ctx, builder, left_in, right_in, is_max, false);
}

pub fn emitMinMaxValueWithSignedness(ctx: *Context, builder: anytype, left_in: ValueRef, right_in: ValueRef, is_max: bool, unsigned: bool) EmitError!ValueRef {
    if (complex.isComplexType(left_in.ty) or complex.isComplexType(right_in.ty)) return error.UnsupportedIntrinsicType;
    const common_ty = ir.commonType(left_in.ty, right_in.ty);
    if (!isIntegerType(common_ty) and !isRealType(common_ty)) return error.UnsupportedIntrinsicType;
    const left = try casting.coerce(ctx, builder, left_in, common_ty);
    const right = try casting.coerce(ctx, builder, right_in, common_ty);
    const is_int = isIntegerType(common_ty);
    const pred = if (is_int)
        (if (unsigned) (if (is_max) "ugt" else "ult") else (if (is_max) "sgt" else "slt"))
    else
        (if (is_max) "ogt" else "olt");
    const instr = if (is_int) "icmp" else "fcmp";
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, instr, pred, common_ty, left, right);
    const cond = ValueRef{ .name = cond_name, .ty = .i1, .is_ptr = false };
    const tmp = try ctx.nextTemp();
    try builder.select(tmp, common_ty, cond, left, right);
    return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
}

fn emitMinMaxValueInt(ctx: *Context, builder: anytype, left_in: ValueRef, right_in: ValueRef, int_ty: IRType, is_max: bool) EmitError!ValueRef {
    if (!isIntegerType(int_ty)) return error.UnsupportedIntrinsicType;
    var left = left_in;
    var right = right_in;
    if (complex.isComplexType(left.ty) or complex.isComplexType(right.ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, int_ty);
    right = try casting.coerce(ctx, builder, right, int_ty);
    const pred = if (is_max) "sgt" else "slt";
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", pred, int_ty, left, right);
    const cond = ValueRef{ .name = cond_name, .ty = .i1, .is_ptr = false };
    const tmp = try ctx.nextTemp();
    try builder.select(tmp, int_ty, cond, left, right);
    return .{ .name = tmp, .ty = int_ty, .is_ptr = false };
}

pub fn emitMinMaxNInt(ctx: *Context, builder: anytype, args: []*Expr, is_max: bool) EmitError!ValueRef {
    if (args.len < 2) return error.InvalidIntrinsicCall;
    const int_ty = ctx.defaultIntegerIRType();
    var acc = try dispatch.emitExpr(ctx, builder, args[0]);
    acc = try casting.coerce(ctx, builder, acc, int_ty);
    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        const next = try dispatch.emitExpr(ctx, builder, args[i]);
        acc = try emitMinMaxValueInt(ctx, builder, acc, next, int_ty, is_max);
    }
    return acc;
}

pub fn emitIntrinsicInt(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const int_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    return emitIntrinsicIntToType(ctx, builder, args[0], int_ty);
}

pub fn emitIntrinsicUint(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const target_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    const value = if (isBozLiteral(args[0]))
        emitBozIntLiteral(ctx, args[0], target_ty) orelse return error.UnsupportedIntrinsicType
    else
        try dispatch.emitExpr(ctx, builder, args[0]);
    if (isIntegerType(value.ty) and casting.isUnsignedExpr(ctx, args[0])) {
        const source_width = integerWidthForExpr(ctx, args[0]) orelse irBitWidth(value.ty);
        const masked = try maskToBits(ctx, builder, value, source_width);
        return casting.coerce(ctx, builder, masked, target_ty);
    }
    return casting.coerce(ctx, builder, value, target_ty);
}

pub fn emitIntrinsicInt2(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    return emitIntrinsicIntToType(ctx, builder, args[0], .i32);
}

pub fn emitIntrinsicInt8(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    return emitIntrinsicIntToType(ctx, builder, args[0], .i64);
}

fn emitIntrinsicIntToType(ctx: *Context, builder: anytype, arg: *Expr, int_ty: IRType) EmitError!ValueRef {
    if (emitBozIntLiteral(ctx, arg, int_ty)) |boz| return boz;
    var value = try dispatch.emitExpr(ctx, builder, arg);
    if (complex.isComplexType(value.ty)) {
        const target = if (value.ty == .complex_f64) IRType.complex_f64 else IRType.complex_f32;
        value = try complex.coerceToComplex(ctx, builder, value, target);
        value = try complex.extractComplex(ctx, builder, value, 0);
    }
    if (value.ty == int_ty) return value;
    if (isIntegerType(value.ty) or isRealType(value.ty)) {
        return casting.coerce(ctx, builder, value, int_ty);
    }
    return error.UnsupportedIntrinsicType;
}

pub fn emitBozIntLiteral(ctx: *Context, expr: *Expr, int_ty: IRType) ?ValueRef {
    const lit = switch (expr.*) {
        .literal => |literal| literal,
        else => return null,
    };
    if (lit.kind != .string) return null;
    const parsed: i64 = (literal_utils.parseBozInt(lit.text) catch return null) orelse blk: {
        const decoded = utils.decodeStringLiteral(ctx.allocator, lit.text) catch return null;
        if (decoded.len == 0) return null;
        for (decoded) |ch| {
            if (!std.ascii.isHex(ch)) return null;
        }
        break :blk std.fmt.parseInt(i64, decoded, 16) catch return null;
    };
    return .{ .name = ctx.intLiteral(parsed) catch return null, .ty = int_ty, .is_ptr = false };
}

pub fn emitBitOperand(ctx: *Context, builder: anytype, expr: *Expr, int_ty: IRType) EmitError!ValueRef {
    if (emitBozIntLiteral(ctx, expr, int_ty)) |boz| return boz;
    return dispatch.emitExpr(ctx, builder, expr);
}

pub fn irBitWidth(ty: IRType) u7 {
    return switch (ty) {
        .i8 => 8,
        .i32 => 32,
        .i64 => 64,
        else => 32,
    };
}

pub fn integerBitsForKindValue(kind_value: i64) ?u7 {
    if (kind_value <= 0) return null;
    if (kind_value == 1) return 8;
    if (kind_value == 2) return 16;
    if (kind_value == 4) return 32;
    if (kind_value >= 8) return 64;
    return 32;
}

pub fn integerWidthForExpr(ctx: *Context, expr: *Expr) ?u7 {
    return switch (expr.*) {
        .literal => |lit| if (lit.kind == .integer) blk: {
            if (lit.unsigned_kind) |unsigned_kind| break :blk integerBitsForKindValue(@as(i64, unsigned_kind));
            const suffix = literal_utils.literalKindSuffix(lit.text) orelse break :blk null;
            const kind_value = std.fmt.parseInt(i64, suffix, 10) catch break :blk null;
            break :blk integerBitsForKindValue(kind_value);
        } else null,
        .unary => |un| integerWidthForExpr(ctx, un.expr),
        .binary => |bin| blk: {
            const left_bits = integerWidthForExpr(ctx, bin.left);
            const right_bits = integerWidthForExpr(ctx, bin.right);
            if (left_bits == null and right_bits == null) break :blk null;
            break :blk @max(left_bits orelse 32, right_bits orelse 32);
        },
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse break :blk null;
            if (!isIntegerType(ctx.typeForSymbol(sym))) break :blk null;
            const kind_value = sym.type_spec.kind_value orelse break :blk 32;
            break :blk integerBitsForKindValue(kind_value);
        },
        .call_or_subscript => |call_expr| blk: {
            if (call_expr.args.len == 0) break :blk null;
            const name = call_expr.name;
            if (std.ascii.eqlIgnoreCase(name, "ishft") or
                std.ascii.eqlIgnoreCase(name, "huge") or
                std.ascii.eqlIgnoreCase(name, "abs") or
                std.ascii.eqlIgnoreCase(name, "max") or
                std.ascii.eqlIgnoreCase(name, "min") or
                std.ascii.eqlIgnoreCase(name, "mod") or
                std.ascii.eqlIgnoreCase(name, "modulo") or
                std.ascii.eqlIgnoreCase(name, "shifta") or
                std.ascii.eqlIgnoreCase(name, "shiftl") or
                std.ascii.eqlIgnoreCase(name, "shiftr") or
                std.ascii.eqlIgnoreCase(name, "not") or
                std.ascii.eqlIgnoreCase(name, "ishftc") or
                std.ascii.eqlIgnoreCase(name, "ibits") or
                std.ascii.eqlIgnoreCase(name, "ibset") or
                std.ascii.eqlIgnoreCase(name, "ibclr") or
                std.ascii.eqlIgnoreCase(name, "iand") or
                std.ascii.eqlIgnoreCase(name, "ior") or
                std.ascii.eqlIgnoreCase(name, "ieor") or
                std.ascii.eqlIgnoreCase(name, "dshiftl") or
                std.ascii.eqlIgnoreCase(name, "dshiftr"))
            {
                break :blk integerWidthForExpr(ctx, call_expr.args[0]);
            }
            if (std.ascii.eqlIgnoreCase(name, "merge_bits")) {
                var max_bits: ?u7 = null;
                for (call_expr.args) |arg| {
                    if (integerWidthForExpr(ctx, arg)) |bits| {
                        max_bits = if (max_bits) |current| @max(current, bits) else bits;
                    }
                }
                break :blk max_bits;
            }
            break :blk null;
        },
        else => null,
    };
}

pub fn maskToBits(ctx: *Context, builder: anytype, value: ValueRef, bits: u7) EmitError!ValueRef {
    const width = irBitWidth(value.ty);
    if (bits >= width) return value;
    const mask: i64 = (@as(i64, 1) << @as(u6, @intCast(bits))) - 1;
    const mask_name = try ctx.intLiteral(mask);
    const masked = try ctx.nextTemp();
    try builder.binary(masked, "and", value.ty, value, .{ .name = mask_name, .ty = value.ty, .is_ptr = false });
    return .{ .name = masked, .ty = value.ty, .is_ptr = false };
}

pub fn signExtendFromBits(ctx: *Context, builder: anytype, value: ValueRef, bits: u7) EmitError!ValueRef {
    const width = irBitWidth(value.ty);
    if (bits >= width) return value;
    const masked = try maskToBits(ctx, builder, value, bits);
    const high_u: u64 = ~((@as(u64, 1) << @as(u6, @intCast(bits))) - 1);
    const high_i: i64 = @bitCast(high_u);
    const high_name = try ctx.intLiteral(high_i);
    const extended_name = try ctx.nextTemp();
    try builder.binary(extended_name, "or", value.ty, masked, .{ .name = high_name, .ty = value.ty, .is_ptr = false });
    const sign_const: i64 = @as(i64, 1) << @as(u6, @intCast(bits - 1));
    const sign_name = try ctx.intLiteral(sign_const);
    const sign_bit_name = try ctx.nextTemp();
    try builder.binary(sign_bit_name, "and", value.ty, masked, .{ .name = sign_name, .ty = value.ty, .is_ptr = false });
    const negative_name = try ctx.nextTemp();
    try builder.compare(negative_name, "icmp", "ne", value.ty, .{ .name = sign_bit_name, .ty = value.ty, .is_ptr = false }, utils.zeroValue(value.ty));
    const result = try ctx.nextTemp();
    try builder.select(result, value.ty, .{ .name = negative_name, .ty = .i1, .is_ptr = false }, .{ .name = extended_name, .ty = value.ty, .is_ptr = false }, masked);
    return .{ .name = result, .ty = value.ty, .is_ptr = false };
}

pub fn integerKindToIRType(kind_value: i64) ?IRType {
    if (kind_value <= 0) return null;
    if (kind_value >= 8) return .i64;
    return .i32;
}

fn realKindToIRType(kind_value: i64) ?IRType {
    if (kind_value <= 0) return null;
    if (kind_value >= 8) return .f64;
    return .f32;
}

pub fn emitIntrinsicIdint(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (complex.isComplexType(value.ty)) {
        const target = if (value.ty == .complex_f64) IRType.complex_f64 else IRType.complex_f32;
        value = try complex.coerceToComplex(ctx, builder, value, target);
        value = try complex.extractComplex(ctx, builder, value, 0);
    }
    // IDINT takes a DOUBLE PRECISION argument; coerce to f64 first to match legacy semantics.
    if (value.ty != .f64) {
        value = try casting.coerce(ctx, builder, value, .f64);
    }
    return casting.coerce(ctx, builder, value, ctx.defaultIntegerIRType());
}

pub fn emitIntrinsicMerge(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    var true_value = try dispatch.emitExpr(ctx, builder, args[0]);
    var false_value = try dispatch.emitExpr(ctx, builder, args[1]);
    var mask = try dispatch.emitExpr(ctx, builder, args[2]);
    if (true_value.ty == .ptr or false_value.ty == .ptr) return error.UnsupportedIntrinsicType;

    const result_ty = ir.commonType(true_value.ty, false_value.ty);
    if (true_value.ty != result_ty) true_value = try casting.coerce(ctx, builder, true_value, result_ty);
    if (false_value.ty != result_ty) false_value = try casting.coerce(ctx, builder, false_value, result_ty);
    if (mask.ty != .i1) mask = try casting.coerce(ctx, builder, mask, .i1);

    const result_name = try ctx.nextTemp();
    try builder.select(result_name, result_ty, mask, true_value, false_value);
    return .{ .name = result_name, .ty = result_ty, .is_ptr = false };
}

fn emitIntegerAbsValue(ctx: *Context, builder: anytype, value_in: ValueRef) EmitError!ValueRef {
    if (!isIntegerType(value_in.ty)) return error.UnsupportedIntrinsicType;
    const intrinsic_name = switch (value_in.ty) {
        .i32 => "llvm.abs.i32",
        .i64 => "llvm.abs.i64",
        else => return error.UnsupportedIntrinsicType,
    };
    var sig_types = [_]IRType{ value_in.ty, .i1 };
    _ = try ctx.ensureDeclRaw(intrinsic_name, value_in.ty, sig_types[0..], false);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, value_in.ty, intrinsic_name, &.{ value_in, utils.zeroValue(.i1) });
    return .{ .name = tmp, .ty = value_in.ty, .is_ptr = false };
}

pub fn emitIntrinsicIabs(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (complex.isComplexType(value.ty)) return error.UnsupportedIntrinsicType;
    const int_ty: IRType = if (value.ty == .i64) .i64 else .i32;
    value = try casting.coerce(ctx, builder, value, int_ty);
    return emitIntegerAbsValue(ctx, builder, value);
}

pub fn emitIntrinsicSign(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var mag = try dispatch.emitExpr(ctx, builder, args[0]);
    var sign = try dispatch.emitExpr(ctx, builder, args[1]);
    if (complex.isComplexType(mag.ty) or complex.isComplexType(sign.ty)) return error.UnsupportedIntrinsicType;
    const common_ty = ir.commonType(mag.ty, sign.ty);
    if (!isIntegerType(common_ty) and !isRealType(common_ty)) return error.UnsupportedIntrinsicType;
    mag = try casting.coerce(ctx, builder, mag, common_ty);
    sign = try casting.coerce(ctx, builder, sign, common_ty);
    var sign_bits_source = sign;
    var invert_sign_condition = false;
    if (isRealType(common_ty) and ctx.options.sign_zero and args[1].* == .unary and args[1].unary.op == .minus) {
        var inner_sign = try dispatch.emitExpr(ctx, builder, args[1].unary.expr);
        if (inner_sign.ty != common_ty) inner_sign = try casting.coerce(ctx, builder, inner_sign, common_ty);
        sign_bits_source = inner_sign;
        invert_sign_condition = true;
    }

    const abs_val = if (isIntegerType(common_ty))
        try emitIntegerAbsValue(ctx, builder, mag)
    else
        try emitIntrinsicUnaryFloatValue(ctx, builder, "fabs", mag);

    const zero = utils.zeroValue(common_ty);
    const cond_name = try ctx.nextTemp();
    if (isIntegerType(common_ty)) {
        try builder.compare(cond_name, "icmp", "slt", common_ty, sign, zero);
    } else if (ctx.options.sign_zero) {
        const sign_int_ty: IRType = if (common_ty == .f32) .i32 else .i64;
        const sign_bits_name = try ctx.nextTemp();
        try builder.cast(sign_bits_name, "bitcast", common_ty, sign_bits_source, sign_int_ty);
        const sign_mask_value: i64 = if (sign_int_ty == .i32) std.math.minInt(i32) else std.math.minInt(i64);
        const sign_bit_name = try ctx.nextTemp();
        try builder.binary(sign_bit_name, "and", sign_int_ty, .{ .name = sign_bits_name, .ty = sign_int_ty, .is_ptr = false }, .{ .name = try ctx.intLiteral(sign_mask_value), .ty = sign_int_ty, .is_ptr = false });
        try builder.compare(cond_name, "icmp", if (invert_sign_condition) "eq" else "ne", sign_int_ty, .{ .name = sign_bit_name, .ty = sign_int_ty, .is_ptr = false }, utils.zeroValue(sign_int_ty));
    } else {
        try builder.compare(cond_name, "fcmp", "olt", common_ty, sign, zero);
    }
    const cond = ValueRef{ .name = cond_name, .ty = .i1, .is_ptr = false };
    const neg = try ctx.nextTemp();
    const neg_op = if (isIntegerType(common_ty)) "sub" else "fsub";
    try builder.binary(neg, neg_op, common_ty, zero, abs_val);
    const tmp = try ctx.nextTemp();
    try builder.select(tmp, common_ty, cond, .{ .name = neg, .ty = common_ty, .is_ptr = false }, abs_val);
    return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
}

pub fn emitIntrinsicDim(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var left = try dispatch.emitExpr(ctx, builder, args[0]);
    var right = try dispatch.emitExpr(ctx, builder, args[1]);
    if (complex.isComplexType(left.ty) or complex.isComplexType(right.ty)) return error.UnsupportedIntrinsicType;
    const common_ty = ir.commonType(left.ty, right.ty);
    if (!isIntegerType(common_ty) and !isRealType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);

    const diff_name = try ctx.nextTemp();
    const sub_op = if (isIntegerType(common_ty)) "sub" else "fsub";
    try builder.binary(diff_name, sub_op, common_ty, left, right);
    const diff = ValueRef{ .name = diff_name, .ty = common_ty, .is_ptr = false };

    const cond_name = try ctx.nextTemp();
    if (isIntegerType(common_ty)) {
        try builder.compare(cond_name, "icmp", "sgt", common_ty, left, right);
    } else {
        try builder.compare(cond_name, "fcmp", "ogt", common_ty, left, right);
    }
    const cond = ValueRef{ .name = cond_name, .ty = .i1, .is_ptr = false };
    const zero = utils.zeroValue(common_ty);
    const tmp = try ctx.nextTemp();
    try builder.select(tmp, common_ty, cond, diff, zero);
    return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
}

/// `MODULO(a, p)` is the remainder adjusted so the result carries the sign of
/// `p`: a non-zero truncated remainder whose sign differs from `p` gains `p`.
pub fn emitIntrinsicModulo(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var left = try dispatch.emitExpr(ctx, builder, args[0]);
    var right = try dispatch.emitExpr(ctx, builder, args[1]);
    if (complex.isComplexType(left.ty) or complex.isComplexType(right.ty)) return error.UnsupportedIntrinsicType;
    const ty = ir.commonType(left.ty, right.ty);
    if (!isIntegerType(ty) and !isRealType(ty)) return error.UnsupportedIntrinsicType;
    const is_real = isRealType(ty);
    left = try casting.coerce(ctx, builder, left, ty);
    right = try casting.coerce(ctx, builder, right, ty);
    if (!is_real and casting.isUnsignedExpr(ctx, args[0])) {
        const unsigned_remainder = try ctx.nextTemp();
        try builder.binary(unsigned_remainder, "urem", ty, left, right);
        return .{ .name = unsigned_remainder, .ty = ty, .is_ptr = false };
    }

    const remainder = try ctx.nextTemp();
    try builder.binary(remainder, if (is_real) "frem" else "srem", ty, left, right);
    const zero = utils.zeroValue(ty);
    const is_real_op = if (is_real) "fcmp" else "icmp";
    const less_pred = if (is_real) "olt" else "slt";
    const non_zero = try ctx.nextTemp();
    try builder.compare(non_zero, is_real_op, if (is_real) "one" else "ne", ty, .{ .name = remainder, .ty = ty, .is_ptr = false }, zero);
    const remainder_negative = try ctx.nextTemp();
    try builder.compare(remainder_negative, is_real_op, less_pred, ty, .{ .name = remainder, .ty = ty, .is_ptr = false }, zero);
    const divisor_negative = try ctx.nextTemp();
    try builder.compare(divisor_negative, is_real_op, less_pred, ty, right, zero);
    const signs_differ = try ctx.nextTemp();
    try builder.binary(signs_differ, "xor", .i1, .{ .name = remainder_negative, .ty = .i1, .is_ptr = false }, .{ .name = divisor_negative, .ty = .i1, .is_ptr = false });
    const adjust = try ctx.nextTemp();
    try builder.binary(adjust, "and", .i1, .{ .name = non_zero, .ty = .i1, .is_ptr = false }, .{ .name = signs_differ, .ty = .i1, .is_ptr = false });
    const bumped = try ctx.nextTemp();
    try builder.binary(bumped, if (is_real) "fadd" else "add", ty, .{ .name = remainder, .ty = ty, .is_ptr = false }, right);
    const result = try ctx.nextTemp();
    try builder.select(result, ty, .{ .name = adjust, .ty = .i1, .is_ptr = false }, .{ .name = bumped, .ty = ty, .is_ptr = false }, .{ .name = remainder, .ty = ty, .is_ptr = false });
    if (is_real) {
        const intrinsic = try shared.llvmIntrinsicName(ctx.allocator, "copysign", ty);
        _ = try ctx.ensureDeclRaw(intrinsic, ty, &[_]IRType{ ty, ty }, false);
        const signed_name = try ctx.nextTemp();
        try builder.callTyped(signed_name, ty, intrinsic, &.{ .{ .name = result, .ty = ty, .is_ptr = false }, right });
        return .{ .name = signed_name, .ty = ty, .is_ptr = false };
    }
    return .{ .name = result, .ty = ty, .is_ptr = false };
}

pub fn emitIntrinsicRemainder(ctx: *Context, builder: anytype, args: []*Expr, allow_int: bool, allow_float: bool) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var left = try dispatch.emitExpr(ctx, builder, args[0]);
    var right = try dispatch.emitExpr(ctx, builder, args[1]);
    if (complex.isComplexType(left.ty) or complex.isComplexType(right.ty)) return error.UnsupportedIntrinsicType;
    const common_ty = ir.commonType(left.ty, right.ty);
    if (isIntegerType(common_ty) and allow_int) {
        left = try casting.coerce(ctx, builder, left, common_ty);
        right = try casting.coerce(ctx, builder, right, common_ty);
        const tmp = try ctx.nextTemp();
        try builder.binary(tmp, if (casting.isUnsignedExpr(ctx, args[0])) "urem" else "srem", common_ty, left, right);
        return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
    }
    if (isRealType(common_ty) and allow_float) {
        left = try casting.coerce(ctx, builder, left, common_ty);
        right = try casting.coerce(ctx, builder, right, common_ty);
        const tmp = try ctx.nextTemp();
        try builder.binary(tmp, "frem", common_ty, left, right);
        return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
    }
    return error.UnsupportedIntrinsicType;
}
