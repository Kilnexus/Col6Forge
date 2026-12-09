const std = @import("std");
const ast = @import("../../../input.zig");
const context = @import("../../codegen/context/mod.zig");
const casting = @import("../../codegen/expression/casting.zig");
const expr_call = @import("../../codegen/expression/call/mod.zig");
const expr_dispatch = @import("../../codegen/expression/dispatch/mod.zig");
const managed_slots = @import("../../codegen/context/support/managed_slots.zig");
const ir = @import("../../../ir.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;
const Expr = ast.Expr;
const EmitError = anyerror;

fn nameIs(name: []const u8, candidate: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, candidate);
}

/// Intrinsic subroutines the front end accepts but that have no library body to
/// call. Answers whether the call was handled here.
pub fn emitIntrinsicSubroutineCall(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    args: []*Expr,
) EmitError!bool {
    if (nameIs(name, "abort")) return emitAbort(ctx, builder, args);
    if (nameIs(name, "mvbits")) return emitMvbits(ctx, builder, args);
    if (nameIs(name, "move_alloc")) return emitMoveAlloc(ctx, builder, args);
    return false;
}

/// `MOVE_ALLOC(FROM, TO)` transfers FROM's allocation to TO and leaves FROM
/// unallocated. Only named allocatables this unit owns can be rebound; an
/// allocatable dummy holds the caller's data pointer rather than a handle, so
/// such a call keeps the previous path.
fn emitMoveAlloc(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    if (args.len != 2) return false;
    const from_name = switch (args[0].*) {
        .identifier => |name| name,
        else => return false,
    };
    const to_name = switch (args[1].*) {
        .identifier => |name| name,
        else => return false,
    };
    const from_sym = ctx.findSymbol(from_name) orelse return false;
    const to_sym = ctx.findSymbol(to_name) orelse return false;
    if (!from_sym.is_allocatable or !to_sym.is_allocatable) return false;
    if (from_sym.isCharacter() or to_sym.isCharacter()) return false;
    if (from_sym.storage == .dummy or to_sym.storage == .dummy) return false;
    if (from_sym.dims.len != to_sym.dims.len) return false;
    const from_slot = managed_slots.get(ctx, from_name) orelse return false;
    const to_slot = managed_slots.get(ctx, to_name) orelse return false;

    const free_name = try ctx.ensureDeclRaw("free", .void, &.{.ptr}, false);
    const previous = try ctx.nextTemp();
    try builder.load(previous, .ptr, to_slot);
    try builder.callTyped(null, .void, free_name, &.{.{ .name = previous, .ty = .ptr, .is_ptr = false }});
    const transferred = try ctx.nextTemp();
    try builder.load(transferred, .ptr, from_slot);
    try builder.store(.{ .name = transferred, .ty = .ptr, .is_ptr = false }, to_slot);
    try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = false }, from_slot);

    // Move the shape with the storage, and leave FROM with no extent.
    if (ctx.runtimeArrayDescriptor(from_name)) |from_desc| {
        if (ctx.runtimeArrayDescriptor(to_name)) |to_desc| {
            if (from_desc.rank == to_desc.rank and from_desc.rank == from_sym.dims.len) {
                const zero = ValueRef{ .name = "0", .ty = .i64, .is_ptr = false };
                for (0..from_desc.rank) |idx| {
                    const lower = try ctx.nextTemp();
                    try builder.load(lower, .i64, from_desc.lower_slots[idx]);
                    try builder.store(.{ .name = lower, .ty = .i64, .is_ptr = false }, to_desc.lower_slots[idx]);
                    const extent = try ctx.nextTemp();
                    try builder.load(extent, .i64, from_desc.extent_slots[idx]);
                    try builder.store(.{ .name = extent, .ty = .i64, .is_ptr = false }, to_desc.extent_slots[idx]);
                    const multiplier = try ctx.nextTemp();
                    try builder.load(multiplier, .i64, from_desc.multiplier_slots[idx]);
                    try builder.store(.{ .name = multiplier, .ty = .i64, .is_ptr = false }, to_desc.multiplier_slots[idx]);
                    try builder.store(zero, from_desc.extent_slots[idx]);
                }
            }
        }
    }
    try ctx.locals.put(to_name, .{ .name = transferred, .ty = .ptr, .is_ptr = true });
    try ctx.locals.put(from_name, .{ .name = "null", .ty = .ptr, .is_ptr = true });
    return true;
}

/// `ABORT()` terminates the process through the C library.
fn emitAbort(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    if (args.len != 0) return error.InvalidIntrinsicCall;
    const abort_name = try ctx.ensureDeclRaw("abort", .void, &.{}, false);
    try builder.callTyped(null, .void, abort_name, &.{});
    return true;
}

/// `MVBITS(FROM, FROMPOS, LEN, TO, TOPOS)` copies a bit field into TO. The value
/// is computed in i64 so a LEN equal to the element width stays well defined,
/// then truncated back to TO's type.
fn emitMvbits(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    if (args.len != 5) return false;
    // Anything this lowering cannot express keeps the previous behaviour of
    // calling the library routine.
    const to_ty = casting.exprType(ctx, args[3]) catch return false;
    const from_ty = casting.exprType(ctx, args[0]) catch return false;
    if (!isIntegerIR(to_ty) or !isIntegerIR(from_ty)) return false;
    // MVBITS is elemental: an array or section actual needs an element-wise
    // loop, which this lowering does not provide.
    if (!isPlainScalarDesignator(ctx, args[3])) return false;
    const to_ptr = try expr_call.emitArgPointer(ctx, builder, args[3]);
    const to_value = try expr_dispatch.emitExpr(ctx, builder, args[3]);
    if (!isIntegerIR(to_value.ty)) return false;
    const from_value = try expr_dispatch.emitExpr(ctx, builder, args[0]);
    if (!isIntegerIR(from_value.ty)) return false;
    const from_pos = try coerceToI64(ctx, builder, try expr_dispatch.emitExpr(ctx, builder, args[1]));
    const len_value = try coerceToI64(ctx, builder, try expr_dispatch.emitExpr(ctx, builder, args[2]));
    const to_pos = try coerceToI64(ctx, builder, try expr_dispatch.emitExpr(ctx, builder, args[4]));
    const wide_from = try coerceToI64(ctx, builder, from_value);
    const wide_to = try coerceToI64(ctx, builder, to_value);

    const one = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
    const shifted_len = try ctx.nextTemp();
    try builder.binary(shifted_len, "shl", .i64, one, len_value);
    const mask = try ctx.nextTemp();
    try builder.binary(mask, "sub", .i64, .{ .name = shifted_len, .ty = .i64, .is_ptr = false }, one);
    const source_shifted = try ctx.nextTemp();
    try builder.binary(source_shifted, "lshr", .i64, wide_from, from_pos);
    const field = try ctx.nextTemp();
    try builder.binary(field, "and", .i64, .{ .name = source_shifted, .ty = .i64, .is_ptr = false }, .{ .name = mask, .ty = .i64, .is_ptr = false });
    const field_shifted = try ctx.nextTemp();
    try builder.binary(field_shifted, "shl", .i64, .{ .name = field, .ty = .i64, .is_ptr = false }, to_pos);
    const target_mask_shifted = try ctx.nextTemp();
    try builder.binary(target_mask_shifted, "shl", .i64, .{ .name = mask, .ty = .i64, .is_ptr = false }, to_pos);
    const target_mask = try ctx.nextTemp();
    try builder.binary(target_mask, "xor", .i64, .{ .name = target_mask_shifted, .ty = .i64, .is_ptr = false }, .{ .name = "-1", .ty = .i64, .is_ptr = false });
    const kept = try ctx.nextTemp();
    try builder.binary(kept, "and", .i64, wide_to, .{ .name = target_mask, .ty = .i64, .is_ptr = false });
    const merged = try ctx.nextTemp();
    try builder.binary(merged, "or", .i64, .{ .name = kept, .ty = .i64, .is_ptr = false }, .{ .name = field_shifted, .ty = .i64, .is_ptr = false });
    const narrowed = try ctx.nextTemp();
    try builder.cast(narrowed, "trunc", .i64, .{ .name = merged, .ty = .i64, .is_ptr = false }, to_value.ty);
    try builder.store(.{ .name = narrowed, .ty = to_value.ty, .is_ptr = false }, to_ptr);
    return true;
}

/// Only a plain scalar variable can be written in place by this lowering; an
/// array, a section or a component referent keeps the previous call path.
fn isPlainScalarDesignator(ctx: *Context, expr_node: *Expr) bool {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse break :blk false;
            break :blk sym.dims.len == 0;
        },
        else => false,
    };
}
fn isIntegerIR(ty: ir.IRType) bool {
    return ty == .i8 or ty == .i32 or ty == .i64;
}

fn coerceToI64(ctx: *Context, builder: anytype, value: ValueRef) EmitError!ValueRef {
    if (value.ty == .i64) return .{ .name = value.name, .ty = .i64, .is_ptr = false };
    if (!isIntegerIR(value.ty)) return value;
    const tmp = try ctx.nextTemp();
    try builder.cast(tmp, "sext", value.ty, value, .i64);
    return .{ .name = tmp, .ty = .i64, .is_ptr = false };
}
