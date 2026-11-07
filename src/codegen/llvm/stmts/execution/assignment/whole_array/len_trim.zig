//! Elemental LEN_TRIM over a character array, assigned to an integer array.
//!
//! `len_trim(char_array)` returns an INTEGER array with one element per input
//! element. Only contiguous character arrays are handled; other shapes keep
//! the previous behavior (an unsupported-intrinsic diagnostic).
const std = @import("std");
const ast = @import("../../../../../input.zig");
const context = @import("../../../../codegen/context/mod.zig");
const array_actuals = @import("../../../../codegen/expression/call/array_actuals.zig");
const casting = @import("../../../../codegen/expression/casting.zig");
const dispatch = @import("../../../../codegen/expression/dispatch/mod.zig");
const llvm_types = @import("../../../../types.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

pub fn emitElementalLenTrimArrayAssignment(
    ctx: *Context,
    builder: anytype,
    assign: ast.Assignment,
) !bool {
    const call = switch (assign.value.*) {
        .call_or_subscript => |c| c,
        else => return false,
    };
    if (!std.ascii.eqlIgnoreCase(call.name, "len_trim")) return false;
    if (call.args.len == 0 or call.args.len > 2) return false;

    var target = (try array_actuals.resolveArrayActual(ctx, builder, assign.target)) orelse return false;
    try target.validate();
    if (target.extents.len == 0) return false;
    if (!isIntegerTy(target.elem_ty)) return false;

    if (call.args[0].* == .array_constructor) {
        return emitLenTrimConstructorAssignment(ctx, builder, target, call.args[0].array_constructor);
    }

    var source = (try array_actuals.resolveArrayActual(ctx, builder, call.args[0])) orelse return false;
    try source.validate();
    if (source.extents.len != target.extents.len) return false;
    if (source.character_len == null or source.elem_ty != .i8) return false;
    if (!source.contiguous) return false;

    const elem_count = try extentProduct(ctx, builder, target.extents);
    const char_len_i64 = source.character_len.?;
    if (char_len_i64.ty != .i64) return false;

    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(i64Const(ctx, 0), idx_ptr);

    const preheader = try ctx.nextLabel("len_trim_array_preheader");
    const body = try ctx.nextLabel("len_trim_array_body");
    const exit = try ctx.nextLabel("len_trim_array_exit");
    try builder.br(preheader);

    try builder.label(preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, elem_count);
    try builder.brCond(
        .{ .name = cond_name, .ty = .i1, .is_ptr = false },
        body,
        exit,
    );

    try builder.label(body);
    const offset_name = try ctx.nextTemp();
    try builder.binary(offset_name, "mul", .i64, idx_val, char_len_i64);
    const offset = ValueRef{ .name = offset_name, .ty = .i64, .is_ptr = false };
    const elem_ptr_name = try ctx.nextTemp();
    try builder.gep(elem_ptr_name, .i8, source.base_ptr, offset);
    const elem_ptr = ValueRef{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true };

    const len_i32 = try casting.coerce(ctx, builder, char_len_i64, .i32);
    const len_fn = try ctx.ensureDeclRaw("col6forge_len_trim", .i32, &[_]llvm_types.IRType{ .ptr, .i32 }, false);
    const result_i32_name = try ctx.nextTemp();
    try builder.callTyped(result_i32_name, .i32, len_fn, &.{ elem_ptr, len_i32 });
    const result_i32 = ValueRef{ .name = result_i32_name, .ty = .i32, .is_ptr = false };
    const stored = if (result_i32.ty == target.elem_ty)
        result_i32
    else
        try casting.coerce(ctx, builder, result_i32, target.elem_ty);

    const dst_elem_ptr_name = try ctx.nextTemp();
    try builder.gep(dst_elem_ptr_name, target.elem_ty, target.base_ptr, idx_val);
    try builder.store(stored, .{ .name = dst_elem_ptr_name, .ty = .ptr, .is_ptr = true });

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, i64Const(ctx, 1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(preheader);

    try builder.label(exit);
    if (source.owned_heap_ptr) |owned| {
        const free_name = try ctx.ensureDeclRaw("free", .void, &[_]llvm_types.IRType{.ptr}, false);
        try builder.callTyped(null, .void, free_name, &.{owned});
    }
    return true;
}

fn emitLenTrimConstructorAssignment(
    ctx: *Context,
    builder: anytype,
    target: anytype,
    ctor: ast.ArrayConstructor,
) !bool {
    if (ctor.items.len == 0) return false;
    const len_fn = try ctx.ensureDeclRaw("col6forge_len_trim", .i32, &[_]llvm_types.IRType{ .ptr, .i32 }, false);
    for (ctor.items, 0..) |item, idx| {
        const plan = (try dispatch.emitCharacterValuePlan(ctx, builder, item)) orelse return false;
        const len_i32 = try casting.coerce(ctx, builder, plan.logical_len, .i32);
        const result_name = try ctx.nextTemp();
        try builder.callTyped(result_name, .i32, len_fn, &.{ plan.ptr, len_i32 });
        const result_i32 = ValueRef{ .name = result_name, .ty = .i32, .is_ptr = false };
        const stored = if (result_i32.ty == target.elem_ty)
            result_i32
        else
            try casting.coerce(ctx, builder, result_i32, target.elem_ty);
        const dst_name = try ctx.nextTemp();
        try builder.gep(dst_name, target.elem_ty, target.base_ptr, i64Const(ctx, @intCast(idx)));
        try builder.store(stored, .{ .name = dst_name, .ty = .ptr, .is_ptr = true });
    }
    return true;
}

fn isIntegerTy(ty: anytype) bool {
    return ty == .i32 or ty == .i64;
}

fn i64Const(ctx: *Context, value: i64) ValueRef {
    return .{ .name = ctx.intLiteral(value) catch unreachable, .ty = .i64, .is_ptr = false };
}

fn extentProduct(ctx: *Context, builder: anytype, extents: []const ValueRef) !ValueRef {
    var total = i64Const(ctx, 1);
    for (extents) |extent| {
        const tmp = try ctx.nextTemp();
        try builder.binary(tmp, "mul", .i64, total, extent);
        total = .{ .name = tmp, .ty = .i64, .is_ptr = false };
    }
    return total;
}
