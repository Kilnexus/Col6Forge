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
    var acc = try emitMinMaxOperand(ctx, builder, args[0], operand_ty, is_max);
    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        const next = try emitMinMaxOperand(ctx, builder, args[i], operand_ty, is_max);
        acc = try emitMinMaxValue(ctx, builder, acc, next, is_max);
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

fn isBozLiteral(expr: *Expr) bool {
    return expr.* == .literal and expr.literal.kind == .string and literal_utils.parseBozDigits(expr.literal.text) != null;
}

fn emitBozReal(ctx: *Context, builder: anytype, expr: *Expr, real_ty: IRType) EmitError!ValueRef {
    const bit_width: u7 = if (real_ty == .f64) 64 else 32;
    const value = literal_utils.parseBozLowBits(expr.literal.text, bit_width) orelse return error.UnsupportedIntrinsicType;
    const int_ty: IRType = if (bit_width == 64) .i64 else .i32;
    return casting.coerce(ctx, builder, .{ .name = try ctx.intLiteral(value), .ty = int_ty, .is_ptr = false }, real_ty);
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
    return switch (arg_ty) {
        .f64, .complex_f64 => constFloat(ctx, .f64, std.math.floatMax(f64)),
        .f32, .complex_f32 => constFloat(ctx, .f32, std.math.floatMax(f32)),
        .i32 => try constI32(ctx, std.math.maxInt(i32)),
        .i64 => .{ .name = try ctx.intLiteral(std.math.maxInt(i64)), .ty = .i64, .is_ptr = false },
        else => error.UnsupportedIntrinsicType,
    };
}

fn evalConstIntArg(ctx: *Context, arg: *Expr) ?i64 {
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
    if (complex.isComplexType(left_in.ty) or complex.isComplexType(right_in.ty)) return error.UnsupportedIntrinsicType;
    const common_ty = ir.commonType(left_in.ty, right_in.ty);
    if (!isIntegerType(common_ty) and !isRealType(common_ty)) return error.UnsupportedIntrinsicType;
    const left = try casting.coerce(ctx, builder, left_in, common_ty);
    const right = try casting.coerce(ctx, builder, right_in, common_ty);
    const is_int = isIntegerType(common_ty);
    const pred = if (is_int) (if (is_max) "sgt" else "slt") else (if (is_max) "ogt" else "olt");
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

fn emitBozIntLiteral(ctx: *Context, expr: *Expr, int_ty: IRType) ?ValueRef {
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

fn integerKindToIRType(kind_value: i64) ?IRType {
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

pub fn emitIntrinsicBitBinary(ctx: *Context, builder: anytype, args: []*Expr, op_text: []const u8) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var left = try dispatch.emitExpr(ctx, builder, args[0]);
    var right = try dispatch.emitExpr(ctx, builder, args[1]);
    const common_ty = ir.commonType(left.ty, right.ty);
    if (common_ty != .i1 and !isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);
    const tmp = try ctx.nextTemp();
    try builder.binary(tmp, op_text, common_ty, left, right);
    return .{ .name = tmp, .ty = common_ty, .is_ptr = false };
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

pub fn emitIntrinsicIshft(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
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

    const left_name = try ctx.nextTemp();
    try builder.binary(left_name, "shl", value.ty, value, amount);
    const left = ValueRef{ .name = left_name, .ty = value.ty, .is_ptr = false };

    const right_name = try ctx.nextTemp();
    try builder.binary(right_name, "lshr", value.ty, value, amount);
    const right = ValueRef{ .name = right_name, .ty = value.ty, .is_ptr = false };

    const tmp = try ctx.nextTemp();
    try builder.select(tmp, value.ty, is_right, right, left);
    return .{ .name = tmp, .ty = value.ty, .is_ptr = false };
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

    const abs_val = if (isIntegerType(common_ty))
        try emitIntegerAbsValue(ctx, builder, mag)
    else
        try emitIntrinsicUnaryFloatValue(ctx, builder, "fabs", mag);

    const zero = utils.zeroValue(common_ty);
    const cond_name = try ctx.nextTemp();
    if (isIntegerType(common_ty)) {
        try builder.compare(cond_name, "icmp", "slt", common_ty, sign, zero);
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
        try builder.binary(tmp, "srem", common_ty, left, right);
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

/// `IBSET(I, POS)` / `IBCLR(I, POS)`: set or clear one bit.
pub fn emitIntrinsicBitSetClear(ctx: *Context, builder: anytype, args: []*Expr, set: bool) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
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
    return .{ .name = result, .ty = value.ty, .is_ptr = false };
}

/// `IBITS(I, POS, LEN)`: the LEN bits of I starting at POS.
pub fn emitIntrinsicIbits(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const pos = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[1]), value.ty);
    const len = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[2]), value.ty);
    const one = ValueRef{ .name = "1", .ty = value.ty, .is_ptr = false };
    const shifted_len = try ctx.nextTemp();
    try builder.binary(shifted_len, "shl", value.ty, one, len);
    const mask_full = try ctx.nextTemp();
    try builder.binary(mask_full, "sub", value.ty, .{ .name = shifted_len, .ty = value.ty, .is_ptr = false }, one);
    const source = try ctx.nextTemp();
    try builder.binary(source, "lshr", value.ty, value, pos);
    const result = try ctx.nextTemp();
    try builder.binary(result, "and", value.ty, .{ .name = source, .ty = value.ty, .is_ptr = false }, .{ .name = mask_full, .ty = value.ty, .is_ptr = false });
    return .{ .name = result, .ty = value.ty, .is_ptr = false };
}

/// `ISHFTC(I, SHIFT, SIZE)`: rotate the low SIZE bits of I.
pub fn emitIntrinsicIshftc(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len < 2 or args.len > 3) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (!isIntegerType(value.ty)) return error.UnsupportedIntrinsicType;
    const shift = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[1]), value.ty);
    const width_text = if (value.ty == .i8) "8" else if (value.ty == .i32) "32" else "64";
    const size = if (args.len == 3)
        try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[2]), value.ty)
    else
        ValueRef{ .name = width_text, .ty = value.ty, .is_ptr = false };
    const effective = try ctx.nextTemp();
    try builder.binary(effective, "urem", value.ty, shift, size);
    const left = try ctx.nextTemp();
    try builder.binary(left, "shl", value.ty, value, .{ .name = effective, .ty = value.ty, .is_ptr = false });
    const opposite = try ctx.nextTemp();
    try builder.binary(opposite, "sub", value.ty, size, .{ .name = effective, .ty = value.ty, .is_ptr = false });
    const right = try ctx.nextTemp();
    try builder.binary(right, "lshr", value.ty, value, .{ .name = opposite, .ty = value.ty, .is_ptr = false });
    const result = try ctx.nextTemp();
    try builder.binary(result, "or", value.ty, .{ .name = left, .ty = value.ty, .is_ptr = false }, .{ .name = right, .ty = value.ty, .is_ptr = false });
    return .{ .name = result, .ty = value.ty, .is_ptr = false };
}

/// `MERGE_BITS(I, J, MASK)`: the bits of I where MASK is set, the bits of J where
/// it is clear.
pub fn emitIntrinsicMergeBits(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    var left = try dispatch.emitExpr(ctx, builder, args[0]);
    var right = try dispatch.emitExpr(ctx, builder, args[1]);
    var mask = try dispatch.emitExpr(ctx, builder, args[2]);
    const common_ty = ir.commonType(ir.commonType(left.ty, right.ty), mask.ty);
    if (!isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);
    mask = try casting.coerce(ctx, builder, mask, common_ty);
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

/// `DSHIFTL(I, J, SHIFT)` / `DSHIFTR`: the double-width shift, taking the low
/// half from J for DSHIFTL (and the high half from I for DSHIFTR).
pub fn emitIntrinsicDoubleShift(ctx: *Context, builder: anytype, args: []*Expr, left_form: bool) EmitError!ValueRef {
    if (args.len != 3) return error.InvalidIntrinsicCall;
    var left = try dispatch.emitExpr(ctx, builder, args[0]);
    var right = try dispatch.emitExpr(ctx, builder, args[1]);
    const common_ty = ir.commonType(left.ty, right.ty);
    if (!isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);
    const shift = try casting.coerce(ctx, builder, try dispatch.emitExpr(ctx, builder, args[2]), common_ty);
    const width_text = if (common_ty == .i8) "8" else if (common_ty == .i32) "32" else "64";
    const width = ValueRef{ .name = width_text, .ty = common_ty, .is_ptr = false };
    const complement = try ctx.nextTemp();
    try builder.binary(complement, "sub", common_ty, width, shift);
    const result = try ctx.nextTemp();
    if (left_form) {
        const high = try ctx.nextTemp();
        try builder.binary(high, "shl", common_ty, left, shift);
        const low = try ctx.nextTemp();
        try builder.binary(low, "lshr", common_ty, right, .{ .name = complement, .ty = common_ty, .is_ptr = false });
        try builder.binary(result, "or", common_ty, .{ .name = high, .ty = common_ty, .is_ptr = false }, .{ .name = low, .ty = common_ty, .is_ptr = false });
    } else {
        const high = try ctx.nextTemp();
        try builder.binary(high, "lshr", common_ty, left, shift);
        const low = try ctx.nextTemp();
        try builder.binary(low, "shl", common_ty, right, .{ .name = complement, .ty = common_ty, .is_ptr = false });
        try builder.binary(result, "or", common_ty, .{ .name = high, .ty = common_ty, .is_ptr = false }, .{ .name = low, .ty = common_ty, .is_ptr = false });
    }
    return .{ .name = result, .ty = common_ty, .is_ptr = false };
}
