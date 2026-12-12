const std = @import("std");
const internal_expr_names = @import("../../../../../common/internal_expr_names.zig");
const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const context = @import("../../context/mod.zig");
const utils = @import("../../utils.zig");
const casting = @import("../casting.zig");
const dispatch = @import("../dispatch/mod.zig");
const source_keywords = @import("../../context/support/source_keywords.zig");
pub const Expr = ast.Expr;
pub const IRType = ir.IRType;
pub const Context = context.Context;
pub const ValueRef = context.ValueRef;
pub const EmitError = anyerror;

fn isTrimIntrinsicName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "trim");
}

// The kind inquiries answer from the runtime so the values live in exactly one
// place (col6forge_rt/kind_queries.zig): a constant argument becomes a constant
// operand and a character name is passed by pointer and length. Parameter
// declarations still fold through the semantic evaluator, not through here.

pub fn emitSelectedIntKind(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const arg = try coerceToI32(ctx, builder, try dispatch.emitExpr(ctx, builder, args[0]));
    return try emitKindQuery(ctx, builder, "col6forge_selected_int_kind", &.{.i32}, &.{arg});
}

pub fn emitSelectedRealKind(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len > 3) return error.InvalidIntrinsicCall;
    var operands: [3]ValueRef = .{
        try constI32(ctx, 0),
        try constI32(ctx, 0),
        try constI32(ctx, 0),
    };
    var next_positional: usize = 0;
    for (args) |arg| {
        const slot: usize = if (source_keywords.exprHasOwnKeyword(ctx, arg, "radix"))
            2
        else if (source_keywords.exprHasOwnKeyword(ctx, arg, "r"))
            1
        else if (source_keywords.exprHasOwnKeyword(ctx, arg, "p"))
            0
        else blk: {
            const index = next_positional;
            next_positional += 1;
            break :blk index;
        };
        operands[slot] = try coerceToI32(ctx, builder, try dispatch.emitExpr(ctx, builder, arg));
    }
    return try emitKindQuery(ctx, builder, "col6forge_selected_real_kind", &.{ .i32, .i32, .i32 }, operands[0..]);
}

pub fn emitSelectedCharKind(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const plan = (try dispatch.emitCharacterValuePlan(ctx, builder, args[0])) orelse return error.UnsupportedIntrinsicType;
    const length = try coerceToI32(ctx, builder, plan.logical_len);
    return try emitKindQuery(ctx, builder, "col6forge_selected_char_kind", &.{ .ptr, .i32 }, &.{ plan.ptr, length });
}

fn emitKindQuery(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    param_types: []const IRType,
    args: []const ValueRef,
) EmitError!ValueRef {
    const fn_name = try ctx.ensureDeclRaw(name, .i32, param_types, false);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, .i32, fn_name, args);
    return .{ .name = tmp, .ty = .i32, .is_ptr = false };
}

fn isInternalLiteralSubstringName(name: []const u8) bool {
    return internal_expr_names.isLiteralSubstring(name);
}

pub fn isIntegerType(ty: IRType) bool {
    return ty == .i32 or ty == .i64;
}

/// Answers whether `name` is an OPTIONAL dummy of the unit being emitted:
/// `true`/`false` when the unit's own signature knows the name, `null` when the
/// signature is unavailable and the name is not a formal. Codegen symbols carry
/// no OPTIONAL attribute, so operand lowering consults the signature to keep
/// present-only code paths free of absence guards.
pub fn optionalFormalOfUnit(ctx: *Context, name: []const u8) ?bool {
    const sig = ctx.lookupKnownProcedureSig(ctx.unit.name) orelse return null;
    for (sig.args) |arg| {
        if (std.ascii.eqlIgnoreCase(arg.name, name)) return arg.optional;
    }
    return null;
}

pub fn isRealType(ty: IRType) bool {
    return ty == .f32 or ty == .f64;
}

pub fn constI32(ctx: *Context, value: i64) EmitError!ValueRef {
    return try ctx.constI32(value);
}

fn coerceToI32(ctx: *Context, builder: anytype, value: ValueRef) EmitError!ValueRef {
    return casting.coerceCheckedI32(ctx, builder, value);
}

pub fn emitIntrinsicLen(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    var value = try dispatch.emitCharacterLenValue(ctx, builder, args[0]) orelse return error.UnsupportedIntrinsicType;
    if (args[0].* == .substring) {
        const zero = utils.zeroValue(value.ty);
        const neg_tmp = try ctx.nextTemp();
        try builder.compare(neg_tmp, "icmp", "slt", value.ty, value, zero);
        const clamped_tmp = try ctx.nextTemp();
        try builder.select(clamped_tmp, value.ty, .{ .name = neg_tmp, .ty = .i1, .is_ptr = false }, zero, value);
        value = .{ .name = clamped_tmp, .ty = value.ty, .is_ptr = false };
    }
    const result_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    return if (value.ty == result_ty)
        value
    else
        casting.coerce(ctx, builder, value, result_ty);
}

pub fn emitIntrinsicTrim(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    if (value.ty != .ptr) return error.UnsupportedIntrinsicType;
    return value;
}

pub fn emitIntrinsicAdjustl(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicAdjust(ctx, builder, args, "col6forge_adjustl");
}

pub fn emitIntrinsicAdjustr(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    return emitIntrinsicAdjust(ctx, builder, args, "col6forge_adjustr");
}

fn emitIntrinsicAdjust(
    ctx: *Context,
    builder: anytype,
    args: []*Expr,
    helper_name: []const u8,
) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const plan = (try dispatch.emitCharacterValuePlan(ctx, builder, args[0])) orelse return error.UnsupportedIntrinsicType;
    const len_i32 = try coerceToI32(ctx, builder, plan.logical_len);
    const len_i64 = if (len_i32.ty == .i64) len_i32 else try casting.coerce(ctx, builder, len_i32, .i64);
    const buf_name = try ctx.nextTemp();
    try builder.allocaArrayValue(buf_name, .i8, len_i64);
    const buf = ValueRef{ .name = buf_name, .ty = .ptr, .is_ptr = true };
    const fn_name = try ctx.ensureDeclRaw(helper_name, .void, &[_]IRType{ .ptr, .ptr, .i32 }, false);
    try builder.callTyped(null, .void, fn_name, &.{ buf, plan.ptr, len_i32 });
    return buf;
}

pub const CharacterSearchKind = enum {
    index,
    scan,
    verify,
};

pub fn emitIntrinsicLenTrim(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const plan = (try dispatch.emitCharacterValuePlan(ctx, builder, args[0])) orelse return error.UnsupportedIntrinsicType;
    const result_ty = if (args.len == 2)
        (integerKindToIRType(evalConstIntArg(ctx, args[1]) orelse return error.UnsupportedIntrinsicType) orelse return error.UnsupportedIntrinsicType)
    else
        ctx.defaultIntegerIRType();
    const fn_name = try ctx.ensureDeclRaw("col6forge_len_trim", .i32, &[_]IRType{ .ptr, .i32 }, false);
    const len_i32 = try coerceToI32(ctx, builder, plan.logical_len);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, .i32, fn_name, &.{ plan.ptr, len_i32 });
    const value = ValueRef{ .name = tmp, .ty = .i32, .is_ptr = false };
    return if (value.ty == result_ty) value else casting.coerce(ctx, builder, value, result_ty);
}

pub fn emitIntrinsicIndex(
    ctx: *Context,
    builder: anytype,
    args: []*Expr,
    comptime kind: CharacterSearchKind,
) EmitError!ValueRef {
    if (args.len < 2 or args.len > 4) return error.InvalidIntrinsicCall;
    const str_plan = (try dispatch.emitCharacterValuePlan(ctx, builder, args[0])) orelse return error.UnsupportedIntrinsicType;
    const pattern_plan = (try dispatch.emitCharacterValuePlan(ctx, builder, args[1])) orelse return error.UnsupportedIntrinsicType;
    var back_i1: ?ValueRef = null;
    var result_ty = ctx.defaultIntegerIRType();
    var idx: usize = 2;
    while (idx < args.len) : (idx += 1) {
        if (evalConstIntArg(ctx, args[idx])) |kind_value| {
            result_ty = integerKindToIRType(kind_value) orelse return error.UnsupportedIntrinsicType;
            continue;
        }
        back_i1 = try emitLogicalLikeI1(ctx, builder, try dispatch.emitExpr(ctx, builder, args[idx]));
    }
    const back_i32 = if (back_i1) |value| try emitI1ToI32(ctx, builder, value) else try constI32(ctx, 0);
    const helper_name = switch (kind) {
        .index => "col6forge_index",
        .scan => "col6forge_scan",
        .verify => "col6forge_verify",
    };
    const fn_name = try ctx.ensureDeclRaw(helper_name, .i32, &[_]IRType{ .ptr, .i32, .ptr, .i32, .i32 }, false);
    const str_len = try coerceToI32(ctx, builder, str_plan.logical_len);
    const pattern_len = try coerceToI32(ctx, builder, pattern_plan.logical_len);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, .i32, fn_name, &.{ str_plan.ptr, str_len, pattern_plan.ptr, pattern_len, back_i32 });
    const value = ValueRef{ .name = tmp, .ty = .i32, .is_ptr = false };
    return if (value.ty == result_ty) value else casting.coerce(ctx, builder, value, result_ty);
}

pub fn llvmIntrinsicName(allocator: std.mem.Allocator, base: []const u8, ty: IRType) EmitError![]const u8 {
    const suffix = switch (ty) {
        .f32 => "f32",
        .f64 => "f64",
        else => return error.UnsupportedIntrinsicType,
    };
    return std.fmt.allocPrint(allocator, "llvm.{s}.{s}", .{ base, suffix });
}

pub fn emitIntrinsicUnaryFloatValue(ctx: *Context, builder: anytype, base: []const u8, value: ValueRef) EmitError!ValueRef {
    if (value.ty != .f32 and value.ty != .f64) return error.UnsupportedIntrinsicType;
    const name = try llvmIntrinsicName(ctx.allocator, base, value.ty);
    _ = try ctx.ensureDeclRaw(name, value.ty, &[_]IRType{value.ty}, false);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, value.ty, name, &.{value});
    return .{ .name = tmp, .ty = value.ty, .is_ptr = false };
}

pub fn emitIntrinsicBinaryFloatValue(ctx: *Context, builder: anytype, base: []const u8, left: ValueRef, right: ValueRef) EmitError!ValueRef {
    if (left.ty != .f32 and left.ty != .f64) return error.UnsupportedIntrinsicType;
    if (right.ty != .f32 and right.ty != .f64) return error.UnsupportedIntrinsicType;
    if (left.ty != right.ty) return error.UnsupportedIntrinsicType;
    const name = try llvmIntrinsicName(ctx.allocator, base, left.ty);
    _ = try ctx.ensureDeclRaw(name, left.ty, &[_]IRType{ left.ty, right.ty }, false);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, left.ty, name, &.{ left, right });
    return .{ .name = tmp, .ty = left.ty, .is_ptr = false };
}

pub fn emitIntrinsicPowiFloatIntValue(ctx: *Context, builder: anytype, base: ValueRef, exp_i32: ValueRef) EmitError!ValueRef {
    if (base.ty != .f32 and base.ty != .f64) return error.UnsupportedIntrinsicType;
    if (exp_i32.ty != .i32) return error.UnsupportedIntrinsicType;
    const name = try llvmIntrinsicName(ctx.allocator, "powi", base.ty);
    _ = try ctx.ensureDeclRaw(name, base.ty, &[_]IRType{ base.ty, .i32 }, false);
    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, base.ty, name, &.{ base, exp_i32 });
    return .{ .name = tmp, .ty = base.ty, .is_ptr = false };
}

pub fn emitIntrinsicUnaryFloat(ctx: *Context, builder: anytype, base: []const u8, args: []*Expr) EmitError!ValueRef {
    if (args.len != 1) return error.InvalidIntrinsicCall;
    const value = try dispatch.emitExpr(ctx, builder, args[0]);
    return emitIntrinsicUnaryFloatValue(ctx, builder, base, value);
}

fn evalConstIntArg(ctx: *Context, arg: *Expr) ?i64 {
    switch (arg.*) {
        .literal => |lit| {
            if (lit.kind != .integer) return null;
            return std.fmt.parseInt(i64, lit.text, 10) catch null;
        },
        .identifier => |name| {
            const sym = ctx.findSymbol(name) orelse return null;
            const cv = sym.const_value orelse return null;
            return if (cv == .integer) cv.integer else null;
        },
        else => return null,
    }
}

fn integerKindToIRType(kind_value: i64) ?IRType {
    if (kind_value <= 0) return null;
    if (kind_value >= 8) return .i64;
    return .i32;
}

pub fn emitLogicalLikeI1(ctx: *Context, builder: anytype, value: ValueRef) EmitError!ValueRef {
    return switch (value.ty) {
        .i1 => value,
        .i32, .i64 => blk: {
            const cmp_name = try ctx.nextTemp();
            try builder.compare(cmp_name, "icmp", "ne", value.ty, value, .{ .name = "0", .ty = value.ty, .is_ptr = false });
            break :blk .{ .name = cmp_name, .ty = .i1, .is_ptr = false };
        },
        .f32, .f64 => blk: {
            const cmp_name = try ctx.nextTemp();
            try builder.compare(cmp_name, "fcmp", "une", value.ty, value, .{ .name = "0.0", .ty = value.ty, .is_ptr = false });
            break :blk .{ .name = cmp_name, .ty = .i1, .is_ptr = false };
        },
        else => error.UnsupportedIntrinsicType,
    };
}

pub fn emitI1ToI32(ctx: *Context, builder: anytype, value: ValueRef) EmitError!ValueRef {
    if (value.ty != .i1) return error.UnsupportedIntrinsicType;
    const tmp = try ctx.nextTemp();
    try builder.cast(tmp, "zext", .i1, value, .i32);
    return .{ .name = tmp, .ty = .i32, .is_ptr = false };
}

pub fn constFloat(ctx: *Context, ty: IRType, value: f64) ValueRef {
    return .{ .name = utils.formatFloatValue(ctx.allocator, value, ty), .ty = ty, .is_ptr = false };
}
