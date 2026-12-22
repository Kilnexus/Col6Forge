const std = @import("std");
const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const utils = @import("../../utils.zig");
const common = @import("../../common.zig");
const casting = @import("../casting.zig");
const call = @import("../call/mod.zig");
const dispatch = @import("../dispatch/mod.zig");
const resolution = @import("../dispatch/resolution.zig");
const literal_utils = @import("../../../../../semantic/evaluator/literals.zig");
const shared = @import("shared.zig");

const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

/// Intrinsics that do not need a dispatch tag of their own. Keeping these
/// beside the tag dispatcher avoids growing its 1000-line switch while sharing
/// the same expression and character-plan lowering.
pub fn emitExtendedIntrinsic(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    args: []*Expr,
) EmitError!?ValueRef {
    if (std.ascii.eqlIgnoreCase(name, "isnan")) return try emitIntrinsicIsNan(ctx, builder, args);
    if (std.ascii.eqlIgnoreCase(name, "is_iostat_end")) return try emitIostatCompare(ctx, builder, args, -1);
    if (std.ascii.eqlIgnoreCase(name, "is_iostat_eor")) return try emitIostatCompare(ctx, builder, args, -2);
    if (std.ascii.eqlIgnoreCase(name, "new_line")) return try emitIntrinsicNewLine(ctx, builder, args);
    if (std.ascii.eqlIgnoreCase(name, "erfc_scaled")) return try emitIntrinsicErfcScaled(ctx, builder, args);
    if (std.ascii.eqlIgnoreCase(name, "bge")) return try emitIntrinsicBitCompare(ctx, builder, args, "uge");
    if (std.ascii.eqlIgnoreCase(name, "bgt")) return try emitIntrinsicBitCompare(ctx, builder, args, "ugt");
    if (std.ascii.eqlIgnoreCase(name, "ble")) return try emitIntrinsicBitCompare(ctx, builder, args, "ule");
    if (std.ascii.eqlIgnoreCase(name, "blt")) return try emitIntrinsicBitCompare(ctx, builder, args, "ult");
    if (std.ascii.eqlIgnoreCase(name, "lle")) return try emitIntrinsicStringCompare(ctx, builder, args, .le);
    if (std.ascii.eqlIgnoreCase(name, "llt")) return try emitIntrinsicStringCompare(ctx, builder, args, .lt);
    if (std.ascii.eqlIgnoreCase(name, "lge")) return try emitIntrinsicStringCompare(ctx, builder, args, .ge);
    if (std.ascii.eqlIgnoreCase(name, "lgt")) return try emitIntrinsicStringCompare(ctx, builder, args, .gt);
    return null;
}

fn emitIntrinsicIsNan(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .f32 and value.ty != .f64) return error.UnsupportedIntrinsicType;
    if (value.ty == .f32) value = try casting.coerce(ctx, builder, value, .f64);
    const tmp = try ctx.nextTemp();
    try builder.compare(tmp, "fcmp", "uno", .f64, value, value);
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}

fn emitIostatCompare(ctx: *Context, builder: anytype, args: []*Expr, expected: i64) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .i32 and value.ty != .i64) return error.UnsupportedIntrinsicType;
    const target = ValueRef{ .name = try ctx.intLiteral(expected), .ty = value.ty, .is_ptr = false };
    const tmp = try ctx.nextTemp();
    try builder.compare(tmp, "icmp", "eq", value.ty, value, target);
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}

fn emitIntrinsicNewLine(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const buf_name = try ctx.nextTemp();
    try builder.allocaArray(buf_name, .i8, 2);
    const buf = ValueRef{ .name = buf_name, .ty = .ptr, .is_ptr = true };
    const first = try ctx.nextTemp();
    try builder.gep(first, .i8, buf, try ctx.constI32(0));
    try builder.store(.{ .name = "10", .ty = .i8, .is_ptr = false }, .{ .name = first, .ty = .ptr, .is_ptr = true });
    const second = try ctx.nextTemp();
    try builder.gep(second, .i8, buf, try ctx.constI32(1));
    try builder.store(.{ .name = "0", .ty = .i8, .is_ptr = false }, .{ .name = second, .ty = .ptr, .is_ptr = true });
    return buf;
}

fn emitIntrinsicErfcScaled(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .f32 and value.ty != .f64) return error.UnsupportedIntrinsicType;
    const source_ty = value.ty;
    const x = try casting.coerce(ctx, builder, value, .f64);
    const square = try ctx.nextTemp();
    try builder.binary(square, "fmul", .f64, x, x);
    const exp_fn = try ctx.ensureDeclRaw("exp", .f64, &[_]IRType{.f64}, false);
    const exp_tmp = try ctx.nextTemp();
    try builder.callTyped(exp_tmp, .f64, exp_fn, &.{.{ .name = square, .ty = .f64, .is_ptr = false }});
    const erfc_fn = try ctx.ensureDeclRaw("erfc", .f64, &[_]IRType{.f64}, false);
    const erfc_tmp = try ctx.nextTemp();
    try builder.callTyped(erfc_tmp, .f64, erfc_fn, &.{x});
    const result = try ctx.nextTemp();
    try builder.binary(result, "fmul", .f64, .{ .name = exp_tmp, .ty = .f64, .is_ptr = false }, .{ .name = erfc_tmp, .ty = .f64, .is_ptr = false });
    const wide = ValueRef{ .name = result, .ty = .f64, .is_ptr = false };
    return if (source_ty == .f64) wide else try casting.coerce(ctx, builder, wide, .f32);
}

fn emitIntrinsicBitCompare(ctx: *Context, builder: anytype, args: []*Expr, pred: []const u8) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    var left = try emitBitIntrinsicOperand(ctx, builder, args[0]);
    var right = try emitBitIntrinsicOperand(ctx, builder, args[1]);
    const common_ty = ir.commonType(left.ty, right.ty);
    if (!shared.isIntegerType(common_ty)) return error.UnsupportedIntrinsicType;
    left = try casting.coerce(ctx, builder, left, common_ty);
    right = try casting.coerce(ctx, builder, right, common_ty);
    const left_bits = bitCompareWidth(ctx, args[0]);
    const right_bits = bitCompareWidth(ctx, args[1]);
    const compare_bits: ?u7 = if (left_bits != null and right_bits != null)
        @max(left_bits.?, right_bits.?)
    else
        left_bits orelse right_bits;
    if (compare_bits) |bits| {
        left = try zeroExtendCompareOperand(ctx, builder, left, bits);
        right = try zeroExtendCompareOperand(ctx, builder, right, bits);
    }
    const tmp = try ctx.nextTemp();
    try builder.compare(tmp, "icmp", pred, common_ty, left, right);
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}

fn emitBitIntrinsicOperand(ctx: *Context, builder: anytype, arg: *Expr) EmitError!ValueRef {
    if (arg.* == .literal and arg.literal.kind == .string) {
        const parsed = try literal_utils.parseBozInt(arg.literal.text);
        if (parsed) |value| {
            return .{ .name = try ctx.intLiteral(value), .ty = ctx.defaultIntegerIRType(), .is_ptr = false };
        }
    }
    if (arg.* == .literal and arg.literal.kind == .integer) {
        if (literal_utils.literalKindSuffix(arg.literal.text)) |suffix| {
            const trimmed = trimTrailingUnderscores(suffix);
            const kind_value = std.fmt.parseInt(i64, trimmed, 10) catch 0;
            if (kind_value >= 8) {
                const cut = std.mem.indexOfScalar(u8, arg.literal.text, '_') orelse arg.literal.text.len;
                const bits = std.fmt.parseInt(u64, arg.literal.text[0..cut], 10) catch 0;
                const signed_value: i64 = @bitCast(bits);
                return .{ .name = try ctx.intLiteral(signed_value), .ty = .i64, .is_ptr = false };
            }
        }
    }
    if (arg.* == .call_or_subscript and arg.call_or_subscript.args.len == 1 and
        std.ascii.eqlIgnoreCase(arg.call_or_subscript.name, "huge"))
    {
        if (bitCompareWidth(ctx, arg.call_or_subscript.args[0])) |bits| {
            if (bits >= 64) {
                return .{ .name = try ctx.intLiteral(std.math.maxInt(i64)), .ty = .i64, .is_ptr = false };
            }
            if (bits == 16) {
                return .{ .name = try ctx.intLiteral(std.math.maxInt(i16)), .ty = .i32, .is_ptr = false };
            }
            if (bits == 8) {
                return .{ .name = try ctx.intLiteral(std.math.maxInt(i8)), .ty = .i32, .is_ptr = false };
            }
        }
    }
    return try dispatch.emitExpr(ctx, builder, arg);
}

fn trimTrailingUnderscores(text: []const u8) []const u8 {
    var end = text.len;
    while (end > 0 and text[end - 1] == '_') : (end -= 1) {}
    return text[0..end];
}

fn bitCompareWidth(ctx: *Context, expr: *Expr) ?u7 {
    switch (expr.*) {
        .literal => |lit| {
            if (lit.kind != .integer) return null;
            const suffix_opt = literal_utils.literalKindSuffix(lit.text);
            if (suffix_opt == null) return null;
            const suffix = suffix_opt.?;
            var digits = suffix;
            while (digits.len > 0 and digits[digits.len - 1] == '_') {
                digits = digits[0 .. digits.len - 1];
            }
            const kind_value = std.fmt.parseInt(i64, digits, 10) catch return null;
            if (kind_value == 1) return 8;
            if (kind_value == 2) return 16;
            if (kind_value == 4) return 32;
            if (kind_value >= 8) return 64;
            return null;
        },
        .unary => |un| return bitCompareWidth(ctx, un.expr),
        .binary => |bin| {
            const l = bitCompareWidth(ctx, bin.left);
            const r = bitCompareWidth(ctx, bin.right);
            if (l == null) return r;
            if (r == null) return l;
            return @max(l.?, r.?);
        },
        .identifier => |name| {
            const sym_opt = ctx.findSymbol(name);
            if (sym_opt == null) return null;
            const sym = sym_opt.?;
            if (!shared.isIntegerType(ctx.typeForSymbol(sym))) return null;
            const kind_value = sym.type_spec.kind_value orelse return 32;
            if (kind_value == 1) return 8;
            if (kind_value == 2) return 16;
            if (kind_value == 4) return 32;
            if (kind_value >= 8) return 64;
            return null;
        },
        .call_or_subscript => |call_expr| {
            if (call_expr.args.len == 1 and (std.ascii.eqlIgnoreCase(call_expr.name, "huge") or
                std.ascii.eqlIgnoreCase(call_expr.name, "bit_size") or
                std.ascii.eqlIgnoreCase(call_expr.name, "kind")))
            {
                return bitCompareWidth(ctx, call_expr.args[0]);
            }
            return null;
        },
        else => return null,
    }
}

fn zeroExtendCompareOperand(ctx: *Context, builder: anytype, value: ValueRef, bits: u7) EmitError!ValueRef {
    const width: u7 = if (value.ty == .i64) 64 else if (value.ty == .i32) 32 else return value;
    if (bits >= width) return value;
    const shift_text = try ctx.intLiteral(width - bits);
    const shift_value = ValueRef{ .name = shift_text, .ty = value.ty, .is_ptr = false };
    const shifted_name = try ctx.nextTemp();
    try builder.binary(shifted_name, "shl", value.ty, value, shift_value);
    const result_name = try ctx.nextTemp();
    try builder.binary(result_name, "lshr", value.ty, .{ .name = shifted_name, .ty = value.ty, .is_ptr = false }, shift_value);
    return .{ .name = result_name, .ty = value.ty, .is_ptr = false };
}

fn emitIntrinsicStringCompare(ctx: *Context, builder: anytype, args: []*Expr, op: ast.BinaryOp) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const lhs_opt = try dispatch.emitCharacterValuePlan(ctx, builder, args[0]);
    if (lhs_opt == null) return error.UnsupportedIntrinsicType;
    const rhs_opt = try dispatch.emitCharacterValuePlan(ctx, builder, args[1]);
    if (rhs_opt == null) return error.UnsupportedIntrinsicType;
    return try dispatch.emitCharCompare(ctx, builder, op, lhs_opt.?, rhs_opt.?);
}

pub fn emitImageIndex(ctx: *Context, builder: anytype) EmitError!ValueRef {
    _ = builder;
    _ = ctx;
    return .{ .name = "1", .ty = .i32, .is_ptr = false };
}

pub fn emitIntrinsicNearest(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const x = try dispatch.emitExpr(ctx, builder, args[0]);
    const start_ty = x.ty;
    if (start_ty != .f32 and start_ty != .f64) return error.UnsupportedIntrinsicType;
    const direction = try dispatch.emitExpr(ctx, builder, args[1]);
    const positive = try ctx.nextTemp();
    if (shared.isRealType(direction.ty)) {
        const zero = utils.zeroValue(direction.ty);
        try builder.compare(positive, "fcmp", "ogt", direction.ty, direction, zero);
    } else {
        try builder.compare(positive, "icmp", "sgt", direction.ty, direction, utils.zeroValue(direction.ty));
    }
    const limit_text = utils.formatFloatValue(ctx.allocator, std.math.floatMax(f64), start_ty);
    const limit = ValueRef{ .name = limit_text, .ty = start_ty, .is_ptr = false };
    const pos_inf_name = try ctx.nextTemp();
    try builder.binary(pos_inf_name, "fadd", start_ty, limit, limit);
    const pos_inf = ValueRef{ .name = pos_inf_name, .ty = start_ty, .is_ptr = false };
    const neg_inf_name = try ctx.nextTemp();
    try builder.binary(neg_inf_name, "fsub", start_ty, utils.zeroValue(start_ty), pos_inf);
    const neg_inf = ValueRef{ .name = neg_inf_name, .ty = start_ty, .is_ptr = false };
    const towards = try ctx.nextTemp();
    try builder.select(towards, start_ty, .{ .name = positive, .ty = .i1, .is_ptr = false }, pos_inf, neg_inf);
    const fn_name = try ctx.ensureDeclRaw(if (start_ty == .f64) "nextafter" else "nextafterf", start_ty, &.{ start_ty, start_ty }, false);
    const next = try ctx.nextTemp();
    try builder.callTyped(next, start_ty, fn_name, &.{ x, .{ .name = towards, .ty = start_ty, .is_ptr = false } });
    const pos_x_inf_tmp = try ctx.nextTemp();
    try builder.compare(pos_x_inf_tmp, "fcmp", "oeq", start_ty, x, pos_inf);
    const neg_x_inf_tmp = try ctx.nextTemp();
    try builder.compare(neg_x_inf_tmp, "fcmp", "oeq", start_ty, x, neg_inf);
    const unordered_tmp = try ctx.nextTemp();
    try builder.compare(unordered_tmp, "fcmp", "uno", start_ty, x, x);
    const first_or_name = try ctx.nextTemp();
    try builder.binary(first_or_name, "or", .i1, .{ .name = pos_x_inf_tmp, .ty = .i1, .is_ptr = false }, .{ .name = neg_x_inf_tmp, .ty = .i1, .is_ptr = false });
    const special_name = try ctx.nextTemp();
    try builder.binary(special_name, "or", .i1, .{ .name = first_or_name, .ty = .i1, .is_ptr = false }, .{ .name = unordered_tmp, .ty = .i1, .is_ptr = false });
    const result = try ctx.nextTemp();
    try builder.select(result, start_ty, .{ .name = special_name, .ty = .i1, .is_ptr = false }, x, .{ .name = next, .ty = start_ty, .is_ptr = false });
    return .{ .name = result, .ty = start_ty, .is_ptr = false };
}

pub fn emitIntrinsicKind(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    if (dispatch.isCharacterExpr(ctx, args[0])) return ctx.constDefaultInteger(1);

    const arg_ty = try casting.exprType(ctx, args[0]);
    const default_int_kind: i64 = switch (ctx.defaultIntegerIRType()) {
        .i64 => 8,
        else => 4,
    };
    const kind_value: i64 = switch (arg_ty) {
        .i1, .i32 => default_int_kind,
        .i64 => 8,
        .f32 => 4,
        .f64 => 8,
        .complex_f32 => 4,
        .complex_f64 => 8,
        else => return error.UnsupportedIntrinsicType,
    };
    return ctx.constDefaultInteger(kind_value);
}

pub fn emitIntrinsicSizeStub(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len < 1 or args.len > 2) return error.InvalidIntrinsicCall;
    return ctx.constDefaultInteger(0);
}

pub fn emitIntrinsicCommandArgumentCount(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len != 0) return error.InvalidIntrinsicCall;
    return ctx.constDefaultInteger(0);
}

pub fn emitIntrinsicEtime(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    _ = ctx;
    if (args.len < 1 or args.len > 2) return error.InvalidIntrinsicCall;
    return .{ .name = "0.000000e+00", .ty = .f32, .is_ptr = false };
}

pub fn emitIntrinsicSignal(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len < 2 or args.len > 3) return error.InvalidIntrinsicCall;
    return ctx.constDefaultInteger(0);
}

pub fn emitIntrinsicStatLike(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len < 2 or args.len > 3) return error.InvalidIntrinsicCall;
    return ctx.constDefaultInteger(0);
}

pub fn emitIntrinsicSameTypeAs(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    _ = builder;
    if (args.len != 2) return error.InvalidIntrinsicCall;
    const lhs_ty = try casting.exprType(ctx, args[0]);
    const rhs_ty = try casting.exprType(ctx, args[1]);
    var same = lhs_ty == rhs_ty;
    if (same and lhs_ty == .ptr) {
        const lhs_name = ctx.derivedTypeNameForExpr(args[0]);
        const rhs_name = ctx.derivedTypeNameForExpr(args[1]);
        if (lhs_name != null and rhs_name != null) {
            same = std.ascii.eqlIgnoreCase(lhs_name.?, rhs_name.?);
        }
    }
    return .{ .name = if (same) "true" else "false", .ty = .i1, .is_ptr = false };
}

pub fn emitDeclaredLogicalIntrinsicCall(ctx: *Context, builder: anytype, name: []const u8, args: []*Expr) EmitError!ValueRef {
    const fn_name = try resolution.ensureExternalDeclForCall(ctx, name, .i1, args, false);
    return call.emitCall(ctx, builder, fn_name, .i1, args, false);
}

pub fn emitIntrinsicCLoc(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const ptr = try call.emitArgPointer(ctx, builder, args[0]);
    return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
}

pub fn emitIntrinsicLoc(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const ptr = try call.emitArgPointer(ctx, builder, args[0]);
    const int_ty = ctx.defaultIntegerIRType();
    const tmp = try ctx.nextTemp();
    try builder.cast(tmp, "ptrtoint", .ptr, ptr, int_ty);
    return .{ .name = tmp, .ty = int_ty, .is_ptr = false };
}

pub fn emitIntrinsicCAssociated(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const lhs = try emitCInteropPointerValue(ctx, builder, args[0]);
    const tmp = try ctx.nextTemp();
    if (args.len == 1) {
        try builder.compare(tmp, "icmp", "ne", .ptr, .{ .name = lhs.name, .ty = .ptr, .is_ptr = false }, .{ .name = "null", .ty = .ptr, .is_ptr = false });
    } else {
        const rhs = try emitCInteropPointerValue(ctx, builder, args[1]);
        try builder.compare(tmp, "icmp", "eq", .ptr, .{ .name = lhs.name, .ty = .ptr, .is_ptr = false }, .{ .name = rhs.name, .ty = .ptr, .is_ptr = false });
    }
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}

fn emitCInteropPointerValue(ctx: *Context, builder: anytype, expr_node: *Expr) EmitError!ValueRef {
    switch (expr_node.*) {
        .identifier => |name| {
            if (common.isIsoCNullPointerName(name) or common.isIsoCNullFunPointerName(name)) {
                return .{ .name = "null", .ty = .ptr, .is_ptr = false };
            }
        },
        else => {},
    }
    const value = try dispatch.emitExpr(ctx, builder, expr_node);
    if (value.ty != .ptr) return error.UnsupportedIntrinsicType;
    return .{ .name = value.name, .ty = .ptr, .is_ptr = false };
}

pub fn emitIntrinsicTiny(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    _ = builder;
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const arg_ty = try casting.exprType(ctx, args[0]);
    return switch (arg_ty) {
        .f32 => shared.constFloat(ctx, .f32, @as(f64, std.math.floatMin(f32))),
        .f64 => shared.constFloat(ctx, .f64, @as(f64, std.math.floatMin(f64))),
        else => error.UnsupportedIntrinsicType,
    };
}

pub fn emitIntrinsicBitSize(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const arg_ty = try casting.exprType(ctx, args[0]);
    const bits: i64 = switch (arg_ty) {
        .i1, .i8, .i32 => if (bitCompareWidth(ctx, args[0])) |width| @as(i64, width) else 32,
        .i64 => if (bitCompareWidth(ctx, args[0])) |width| @as(i64, width) else 64,
        .f32 => 32,
        .f64 => 64,
        .complex_f32 => 64,
        .complex_f64 => 128,
        else => return error.UnsupportedIntrinsicType,
    };
    return ctx.constDefaultInteger(bits);
}
