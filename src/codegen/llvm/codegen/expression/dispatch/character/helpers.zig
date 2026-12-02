const std = @import("std");
const internal_expr_names = @import("../../../../../../common/internal_expr_names.zig");
const ast = @import("../../../../../input.zig");
const common = @import("../../../common.zig");
const utils = @import("../../../utils.zig");

const int_eval = @import("../int_eval.zig");
const shared = @import("../shared.zig");
const evaluator = @import("../../../../../../semantic/evaluator.zig");

const Context = shared.Context;
const EmitError = shared.EmitError;
const Expr = shared.Expr;
const ValueRef = shared.ValueRef;

pub fn isInternalLiteralSubstringName(name: []const u8) bool {
    return internal_expr_names.isLiteralSubstring(name);
}

pub fn isRepeatIntrinsicName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "repeat");
}

pub fn internalLiteralSubstringArgOmitted(expr_node: *Expr) bool {
    return int_eval.intLiteralValue(expr_node) == 0;
}

pub fn validateConstantSubstringBounds(ctx: *Context, sub: ast.SubstringExpr) EmitError!void {
    if (ctx.options.bounds_check) return;
    const sym = ctx.findSymbol(sub.name) orelse return;
    if (!sym.isCharacter()) return;
    const base_len_usize = common.constantCharacterLen(sym) orelse return;
    const base_len = std.math.cast(i64, base_len_usize) orelse return;

    // A substring whose upper bound precedes its lower bound is empty and
    // initializes nothing; gfortran tolerates it (it only warns for DATA).
    const start_value = if (sub.start) |start_expr| try constantSubstringBound(start_expr) else 1;
    const end_value = if (sub.end) |end_expr| try constantSubstringBound(end_expr) else base_len;
    if (start_value != null and end_value != null and end_value.? < start_value.?) return;

    if (sub.start) |start_expr| {
        if (try int_eval.integerExprExceedsBound(start_expr, base_len)) {
            return error.SubstringExceedsStringLength;
        }
    }
    if (sub.end) |end_expr| {
        if (try int_eval.integerExprExceedsBound(end_expr, base_len)) {
            return error.SubstringExceedsStringLength;
        }
    }
}

fn constantSubstringBound(expr: *Expr) EmitError!?i64 {
    if (int_eval.intLiteralValue(expr)) |value| return value;
    const value = evaluator.evalConst(expr, null) catch return null;
    return switch (value orelse return null) {
        .integer => |int_value| int_value,
        else => null,
    };
}

pub fn copyCharacterBytesConst(
    ctx: *Context,
    builder: anytype,
    dst_ptr: ValueRef,
    bytes: []const u8,
    dst_offset: usize,
) EmitError!void {
    var idx: usize = 0;
    while (idx < bytes.len) : (idx += 1) {
        const dst_idx = dst_offset + idx;
        const dst_off = try ctx.constI32(@intCast(dst_idx));
        const dst_gep = try ctx.nextTemp();
        try builder.gep(dst_gep, .i8, dst_ptr, dst_off);
        try builder.store(.{ .name = try ctx.intLiteral(bytes[idx]), .ty = .i8, .is_ptr = false }, .{ .name = dst_gep, .ty = .ptr, .is_ptr = true });
    }
}

pub fn emitCharacterParameterPlan(
    ctx: *Context,
    builder: anytype,
    sym: anytype,
) EmitError!?shared.CharacterValuePlan {
    if (sym.kind != .parameter) return null;
    const value = sym.const_value orelse return null;
    const bytes = switch (value) {
        .string => |string| string,
        else => return null,
    };
    const buf_name = try ctx.nextTemp();
    if (bytes.len <= 1) {
        try builder.alloca(buf_name, .i8);
    } else {
        try builder.allocaArray(buf_name, .i8, bytes.len);
    }
    const buf_ptr = ValueRef{ .name = buf_name, .ty = .ptr, .is_ptr = true };
    try copyCharacterBytesConst(ctx, builder, buf_ptr, bytes, 0);
    const len_val = try ctx.constI32(@intCast(bytes.len));
    return try shared.validatedCharacterValuePlan(.{
        .ptr = buf_ptr,
        .logical_len = len_val,
        .storage_len = len_val,
        .logical_len_const = bytes.len,
        .storage_len_const = bytes.len,
        .kind = .literal_temp,
    });
}

pub fn literalBytes(allocator: std.mem.Allocator, lit: ast.Literal) ![]const u8 {
    return switch (lit.kind) {
        .string => try utils.decodeStringLiteral(allocator, lit.text),
        .hollerith => utils.hollerithBytes(lit.text) orelse return error.InvalidHollerith,
        else => return error.UnsupportedLiteral,
    };
}

pub fn isTrimIntrinsicName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "trim");
}
