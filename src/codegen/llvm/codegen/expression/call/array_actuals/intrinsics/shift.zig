//! CSHIFT/EOSHIFT materialization.
//!
//! Both intrinsics shift every rank-one section of ARRAY along DIM. They differ
//! only in what happens to the elements shifted out: CSHIFT wraps around, while
//! EOSHIFT fills the vacated end with BOUNDARY (or a zero default). This module
//! emits one segmentation loop for both and shares every piece of arithmetic
//! between them: the same coordinate decomposition, the same section index for
//! an array SHIFT/BOUNDARY, and the same result materialization.
//!
//! DIM may be a run-time value (the gfortran tests loop `dim = 1..rank`), so the
//! shifted axis is selected by comparing each dimension index against DIM rather
//! than by unrolling per dimension.

const std = @import("std");
const ast = @import("../../../../../../input.zig");
const ast_nodes = @import("../../../../../../../ast/nodes.zig");
const utils = @import("../../../../utils.zig");
const casting = @import("../../../casting.zig");
const dispatch = @import("../../../dispatch/mod.zig");
const presence_status = @import("../../../intrinsics/arrays/presence_status.zig");
const shared = @import("../../shared.zig");
const support = @import("../support/primitives.zig");
const loops = @import("../support/loops.zig");

const Context = shared.Context;
const IRType = shared.IRType;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;
const validatedArrayActual = shared.validatedArrayActual;

const Kind = enum { cshift, eoshift };

const BoundArgs = struct {
    array: ?*ast.Expr = null,
    shift: ?*ast.Expr = null,
    boundary: ?*ast.Expr = null,
    dim: ?*ast.Expr = null,
};

fn shiftKind(name: []const u8) ?Kind {
    if (std.ascii.eqlIgnoreCase(name, "cshift")) return .cshift;
    if (std.ascii.eqlIgnoreCase(name, "eoshift")) return .eoshift;
    return null;
}

/// The AST keeps actual arguments in source order and stores the keyword name
/// only in the source text, so bind by keyword here exactly as the semantic
/// layer does. CSHIFT has no BOUNDARY dummy.
fn bindShiftArgs(ctx: *Context, kind: Kind, args: []const *ast.Expr) BoundArgs {
    const formals: []const []const u8 = switch (kind) {
        .cshift => &.{ "array", "shift", "dim" },
        .eoshift => &.{ "array", "shift", "boundary", "dim" },
    };
    var slots = [_]?*ast.Expr{ null, null, null, null };
    var next_positional: usize = 0;
    for (args) |arg| {
        if (ast_nodes.assignmentKeywordBefore(ctx.sourceForExpr(arg) orelse .{})) |keyword| {
            for (formals, 0..) |formal, idx| {
                if (std.ascii.eqlIgnoreCase(formal, keyword)) slots[idx] = arg;
            }
            continue;
        }
        while (next_positional < formals.len and slots[next_positional] != null) next_positional += 1;
        if (next_positional >= formals.len) break;
        slots[next_positional] = arg;
        next_positional += 1;
    }
    return switch (kind) {
        .cshift => .{ .array = slots[0], .shift = slots[1], .dim = slots[2] },
        .eoshift => .{ .array = slots[0], .shift = slots[1], .boundary = slots[2], .dim = slots[3] },
    };
}

fn isSupportedElementType(ty: IRType) bool {
    if (ty == .i1 or ty == .i32 or ty == .i64) return true;
    return ty == .f32 or ty == .f64 or ty == .ptr;
}

pub fn analyzeIntrinsicShiftActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    comptime hooks: anytype,
) !?ArrayActualPlan {
    const kind = if (shiftKind(call.name)) |value| value else return null;
    const bound = bindShiftArgs(ctx, kind, call.args);
    const array_arg = bound.array;
    if (array_arg == null) return null;
    const source_actual = try hooks.resolveArrayActual(ctx, builder, array_arg.?);
    if (source_actual == null) return null;
    const source = source_actual.?;
    try source.validate();
    if (source.extents.len == 0) return null;
    const block_len = source.character_len orelse
        if (source.elem_ty == .i8) support.i64Const(ctx, 1) else null;
    if (block_len == null and !isSupportedElementType(source.elem_ty)) return null;

    const shift_arg = bound.shift;
    if (shift_arg == null) return null;
    const shift_plan = try hooks.resolveArrayActual(ctx, builder, shift_arg.?);
    var shift_scalar: ?ValueRef = null;
    if (shift_plan) |plan| {
        // An OPTIONAL array SHIFT forwarded from the caller may arrive as a
        // null descriptor; SHIFT is required, so leave that form unsupported
        // instead of reading through a null pointer.
        if (try optionalDummyPointerArg(ctx, shift_arg.?)) return null;
        if (!isSupportedElementType(plan.elem_ty)) return null;
    } else {
        shift_scalar = try emitShiftAmount(ctx, builder, shift_arg.?);
    }

    var boundary_plan: ?ArrayActualPlan = null;
    var boundary_scalar: ?ValueRef = null;
    var character_boundary: ?ValueRef = null;
    if (kind == .eoshift) {
        if (bound.boundary) |boundary_arg| {
            boundary_plan = try hooks.resolveArrayActual(ctx, builder, boundary_arg);
            if (boundary_plan) |plan| {
                if (try optionalDummyPointerArg(ctx, boundary_arg)) return null;
                if (boundaryIsUnsupported(plan)) return null;
            }
        }
        if (block_len) |len| {
            // Character elements are fixed-size byte blocks: the default is a
            // blank block, and a scalar BOUNDARY contributes its own block.
            if (boundary_plan == null) {
                const blank = try emitBlankBlock(ctx, builder, len);
                character_boundary = if (bound.boundary) |boundary_arg|
                    try emitOptionalScalarOrDefault(ctx, builder, boundary_arg, blank)
                else
                    blank;
            }
        } else if (boundary_plan == null) {
            if (bound.boundary) |boundary_arg| {
                boundary_scalar = try emitOptionalScalarOrDefault(ctx, builder, boundary_arg, utils.zeroValue(source.elem_ty));
            }
        }
    }

    const dim_index = try emitShiftDimIndex(ctx, builder, bound.dim);
    const extents = source.extents;
    const elem_count = try support.emitExtentProductI64(ctx, builder, extents);
    const result_ptr = if (block_len) |len|
        try support.emitHeapArrayTempPointerScaled(ctx, builder, .i8, elem_count, len)
    else
        try support.emitHeapArrayTempPointer(ctx, builder, source.elem_ty, elem_count);
    const multipliers = try support.emitContiguousMultipliers(ctx, builder, extents);

    try emitShiftLoop(ctx, builder, kind, source, shift_scalar, shift_plan, boundary_scalar, boundary_plan, character_boundary, block_len, dim_index, result_ptr, extents, multipliers, elem_count);

    try support.emitMaybeFreeOwnedArrayActual(ctx, builder, source);
    if (shift_plan) |plan| try support.emitMaybeFreeOwnedArrayActual(ctx, builder, plan);
    if (boundary_plan) |plan| try support.emitMaybeFreeOwnedArrayActual(ctx, builder, plan);

    return try validatedArrayActual(.{
        .base_ptr = result_ptr,
        .elem_ty = source.elem_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = if (block_len) |len| len else support.i64Const(ctx, 1),
        .character_len = block_len,
        .storage = .materialized_temp,
        .owned_heap_ptr = result_ptr,
        .contiguous = true,
    });
}

/// An OPTIONAL dummy designator whose value may be missing arrives as a null
/// data pointer (or null descriptor); the shift path only supports the present
/// form for array SHIFT/BOUNDARY arguments.
fn optionalDummyPointerArg(ctx: *Context, arg: *ast.Expr) !bool {
    const slot = (try presence_status.optionalDummySlotForExpr(ctx, arg)) orelse return false;
    return slot.ty == .ptr;
}

fn emitShiftAmount(ctx: *Context, builder: anytype, arg: *ast.Expr) !ValueRef {
    const value = try dispatch.emitExpr(ctx, builder, arg);
    return if (value.ty == .i64) value else try casting.coerce(ctx, builder, value, .i64);
}

/// A character array moves fixed-size byte blocks; the shift amount stays
/// scalar, and an array BOUNDARY is addressed like any other array actual.
fn boundaryIsUnsupported(plan: ArrayActualPlan) bool {
    if (plan.character_len != null) return false;
    return !isSupportedElementType(plan.elem_ty);
}

fn emitBlankBlock(ctx: *Context, builder: anytype, len: ValueRef) !ValueRef {
    const name = try ctx.nextTemp();
    try builder.allocaArrayValue(name, .i8, len);
    const base = ValueRef{ .name = name, .ty = .ptr, .is_ptr = true };
    const memset_name = try ctx.ensureDeclRaw("llvm.memset.p0.i64", .void, &[_]IRType{ .ptr, .i8, .i64, .i1 }, false);
    try builder.callTyped(null, .void, memset_name, &.{
        base,
        .{ .name = "32", .ty = .i8, .is_ptr = false },
        len,
        .{ .name = "false", .ty = .i1, .is_ptr = false },
    });
    return base;
}

fn emitBlockCopy(ctx: *Context, builder: anytype, dst: ValueRef, src: ValueRef, len: ValueRef) !void {
    const memcpy_name = try ctx.ensureDeclRaw("llvm.memcpy.p0.p0.i64", .void, &[_]IRType{ .ptr, .ptr, .i64, .i1 }, false);
    try builder.callTyped(null, .void, memcpy_name, &.{
        dst,
        src,
        len,
        .{ .name = "false", .ty = .i1, .is_ptr = false },
    });
}

/// DIM is 1-based; absence means DIM = 1. A forwarded OPTIONAL DIM may be
/// absent at run time, in which case the default applies.
fn emitShiftDimIndex(ctx: *Context, builder: anytype, dim_arg: ?*ast.Expr) !ValueRef {
    const arg = dim_arg orelse return support.i64Const(ctx, 0);
    var value = try emitOptionalScalarOrDefault(ctx, builder, arg, support.i64Const(ctx, 1));
    if (value.ty != .i64) value = try casting.coerce(ctx, builder, value, .i64);
    return support.emitSubI64(ctx, builder, value, support.i64Const(ctx, 1));
}

/// Evaluate `arg`, or `fallback` when it is an OPTIONAL dummy that the caller
/// omitted. The value is computed only on the present path, so an absent dummy
/// is never read through its null slot.
fn emitOptionalScalarOrDefault(ctx: *Context, builder: anytype, arg: *ast.Expr, fallback: ValueRef) !ValueRef {
    const slot = (try presence_status.optionalDummySlotForExpr(ctx, arg)) orelse
        return try dispatch.emitExpr(ctx, builder, arg);
    const present = try ctx.nextTemp();
    try builder.compare(present, "icmp", "ne", .ptr, slot, .{ .name = "null", .ty = .ptr, .is_ptr = false });
    const present_label = try ctx.nextLabel("shift_arg_present");
    const absent_label = try ctx.nextLabel("shift_arg_absent");
    const merge_label = try ctx.nextLabel("shift_arg_merge");
    try builder.brCond(.{ .name = present, .ty = .i1, .is_ptr = false }, present_label, absent_label);
    try builder.label(present_label);
    const present_value = try dispatch.emitExpr(ctx, builder, arg);
    const present_ref = if (present_value.ty == fallback.ty)
        present_value
    else
        try casting.coerce(ctx, builder, present_value, fallback.ty);
    try builder.br(merge_label);
    try builder.label(absent_label);
    try builder.br(merge_label);
    try builder.label(merge_label);
    const merged = try ctx.nextTemp();
    try builder.phi(merged, fallback.ty, &.{
        .{ .value = present_ref, .label = present_label },
        .{ .value = fallback, .label = absent_label },
    });
    return .{ .name = merged, .ty = fallback.ty, .is_ptr = false };
}

fn emitShiftLoop(
    ctx: *Context,
    builder: anytype,
    kind: Kind,
    source: ArrayActualPlan,
    shift_scalar: ?ValueRef,
    shift_plan: ?ArrayActualPlan,
    boundary_scalar: ?ValueRef,
    boundary_plan: ?ArrayActualPlan,
    character_boundary: ?ValueRef,
    block_len: ?ValueRef,
    dim_index: ValueRef,
    result_ptr: ValueRef,
    extents: []const ValueRef,
    multipliers: []const ValueRef,
    elem_count: ValueRef,
) !void {
    const rank = extents.len;
    const preheader = try ctx.nextLabel("shift_preheader");
    const head = try ctx.nextLabel("shift_head");
    const body = try ctx.nextLabel("shift_body");
    const body_end = try ctx.nextLabel("shift_body_end");
    const exit = try ctx.nextLabel("shift_exit");
    const next_index_name = try ctx.nextTemp();

    try builder.br(preheader);
    try builder.label(preheader);
    try builder.br(head);

    try builder.label(head);
    const index_name = try ctx.nextTemp();
    try builder.phi(index_name, .i64, &.{
        .{ .value = support.i64Const(ctx, 0), .label = preheader },
        .{ .value = .{ .name = next_index_name, .ty = .i64, .is_ptr = false }, .label = body_end },
    });
    const index = ValueRef{ .name = index_name, .ty = .i64, .is_ptr = false };
    const more = try ctx.nextTemp();
    try builder.compare(more, "icmp", "slt", .i64, index, elem_count);
    try builder.brCond(.{ .name = more, .ty = .i1, .is_ptr = false }, body, exit);

    try builder.label(body);
    const coords = try ctx.allocator.alloc(ValueRef, rank);
    defer ctx.allocator.free(coords);
    const active = try ctx.allocator.alloc(ValueRef, rank);
    defer ctx.allocator.free(active);

    var remaining = index;
    for (extents, 0..) |extent, dim| {
        if (dim + 1 == rank) {
            coords[dim] = remaining;
            continue;
        }
        const coord_name = try ctx.nextTemp();
        try builder.binary(coord_name, "srem", .i64, remaining, extent);
        const rest_name = try ctx.nextTemp();
        try builder.binary(rest_name, "sdiv", .i64, remaining, extent);
        coords[dim] = .{ .name = coord_name, .ty = .i64, .is_ptr = false };
        remaining = .{ .name = rest_name, .ty = .i64, .is_ptr = false };
    }

    // Linear index of the ARRAY-minus-DIM section, used for a SHIFT/BOUNDARY
    // array; DIM is a run-time value, so factors skip the active axis.
    var section = support.i64Const(ctx, 0);
    var factor = support.i64Const(ctx, 1);
    for (extents, 0..) |extent, dim| {
        active[dim] = try emitDimIs(ctx, builder, dim_index, dim);
        const contribution = try support.emitMulI64(ctx, builder, coords[dim], factor);
        const gated_name = try ctx.nextTemp();
        try builder.select(gated_name, .i64, active[dim], support.i64Const(ctx, 0), contribution);
        section = try support.emitAddI64(ctx, builder, section, .{ .name = gated_name, .ty = .i64, .is_ptr = false });
        const extended = try support.emitMulI64(ctx, builder, factor, extent);
        const next_factor_name = try ctx.nextTemp();
        try builder.select(next_factor_name, .i64, active[dim], factor, extended);
        factor = .{ .name = next_factor_name, .ty = .i64, .is_ptr = false };
    }

    const shift_value: ValueRef = if (shift_scalar) |scalar| scalar else blk: {
        const raw = try loops.emitArrayActualElement(ctx, builder, section, shift_plan.?);
        break :blk try casting.coerce(ctx, builder, raw, .i64);
    };

    var source_linear = support.i64Const(ctx, 0);
    var in_range = support.i1Const(true);
    for (extents, 0..) |extent, dim| {
        var source_coord: ValueRef = undefined;
        switch (kind) {
            .cshift => {
                const shifted = try support.emitAddI64(ctx, builder, coords[dim], shift_value);
                const wrapped = try emitPositiveModulo(ctx, builder, shifted, extent);
                const chosen_name = try ctx.nextTemp();
                try builder.select(chosen_name, .i64, active[dim], wrapped, coords[dim]);
                source_coord = .{ .name = chosen_name, .ty = .i64, .is_ptr = false };
            },
            .eoshift => {
                const delta_name = try ctx.nextTemp();
                try builder.select(delta_name, .i64, active[dim], shift_value, support.i64Const(ctx, 0));
                source_coord = try support.emitAddI64(ctx, builder, coords[dim], .{ .name = delta_name, .ty = .i64, .is_ptr = false });
                const above = try ctx.nextTemp();
                try builder.compare(above, "icmp", "sge", .i64, source_coord, support.i64Const(ctx, 0));
                const below = try ctx.nextTemp();
                try builder.compare(below, "icmp", "slt", .i64, source_coord, extent);
                const inside = try ctx.nextTemp();
                try builder.binary(inside, "and", .i1, .{ .name = above, .ty = .i1, .is_ptr = false }, .{ .name = below, .ty = .i1, .is_ptr = false });
                // A dimension that DIM does not select is never out of range;
                // the selected dimension must keep its shifted index in bounds.
                const other_axis = try ctx.nextTemp();
                try builder.binary(other_axis, "xor", .i1, active[dim], .{ .name = "true", .ty = .i1, .is_ptr = false });
                const keep = try ctx.nextTemp();
                try builder.binary(keep, "or", .i1, .{ .name = other_axis, .ty = .i1, .is_ptr = false }, .{ .name = inside, .ty = .i1, .is_ptr = false });
                const gated = try ctx.nextTemp();
                try builder.binary(gated, "and", .i1, in_range, .{ .name = keep, .ty = .i1, .is_ptr = false });
                in_range = .{ .name = gated, .ty = .i1, .is_ptr = false };
            },
        }
        const term = try support.emitMulI64(ctx, builder, source_coord, multipliers[dim]);
        source_linear = try support.emitAddI64(ctx, builder, source_linear, term);
    }

    // Clamp the read index on the out-of-range path so the load itself stays in
    // bounds; the SELECT below discards the value in that case.
    const safe_linear_name = try ctx.nextTemp();
    try builder.select(safe_linear_name, .i64, in_range, source_linear, support.i64Const(ctx, 0));
    const safe_linear = ValueRef{ .name = safe_linear_name, .ty = .i64, .is_ptr = false };

    if (block_len) |len| {
        try emitBlockElementShift(ctx, builder, kind, source, boundary_plan, character_boundary, len, index, result_ptr, safe_linear, in_range, section);
    } else {
        const loaded = try loops.emitArrayActualElement(ctx, builder, safe_linear, source);
        var value = loaded;
        if (kind == .eoshift) {
            const boundary_value: ValueRef = if (boundary_scalar) |scalar|
                scalar
            else if (boundary_plan) |plan| blk: {
                const raw = try loops.emitArrayActualElement(ctx, builder, section, plan);
                break :blk if (raw.ty == source.elem_ty) raw else try casting.coerce(ctx, builder, raw, source.elem_ty);
            } else utils.zeroValue(source.elem_ty);
            const chosen_name = try ctx.nextTemp();
            try builder.select(chosen_name, source.elem_ty, in_range, loaded, boundary_value);
            value = .{ .name = chosen_name, .ty = source.elem_ty, .is_ptr = false };
        }

        const dst_ptr_name = try ctx.nextTemp();
        try builder.gep(dst_ptr_name, source.elem_ty, result_ptr, index);
        try builder.store(value, .{ .name = dst_ptr_name, .ty = .ptr, .is_ptr = true });
    }
    // The block-element path ends in a branch of its own, so the back edge is
    // anchored in its own block: the head phi must list the block that really
    // branches back to it.
    try builder.br(body_end);
    try builder.label(body_end);
    try builder.binary(next_index_name, "add", .i64, index, support.i64Const(ctx, 1));
    try builder.br(head);

    try builder.label(exit);
}

/// Character elements are fixed-size byte blocks: move the block from the
/// shifted position, or copy the BOUNDARY block into the vacated end.
fn emitBlockElementShift(
    ctx: *Context,
    builder: anytype,
    kind: Kind,
    source: ArrayActualPlan,
    boundary_plan: ?ArrayActualPlan,
    character_boundary: ?ValueRef,
    len: ValueRef,
    index: ValueRef,
    result_ptr: ValueRef,
    safe_linear: ValueRef,
    in_range: ValueRef,
    section: ValueRef,
) !void {
    const offset = try support.emitMulI64(ctx, builder, index, len);
    const dst_name = try ctx.nextTemp();
    try builder.gep(dst_name, .i8, result_ptr, offset);
    const dst_ptr = ValueRef{ .name = dst_name, .ty = .ptr, .is_ptr = true };
    const src_ptr = try loops.emitArrayActualElementPtr(ctx, builder, source.base_ptr, source.elem_ty, source.extents, source.multipliers, source.address_scale, source.contiguous, safe_linear);
    if (kind == .cshift) {
        try emitBlockCopy(ctx, builder, dst_ptr, src_ptr, len);
        return;
    }

    const present_label = try ctx.nextLabel("shift_block_present");
    const absent_label = try ctx.nextLabel("shift_block_absent");
    const merge_label = try ctx.nextLabel("shift_block_merge");
    try builder.brCond(in_range, present_label, absent_label);
    try builder.label(present_label);
    try emitBlockCopy(ctx, builder, dst_ptr, src_ptr, len);
    try builder.br(merge_label);
    try builder.label(absent_label);
    const boundary_ptr = if (boundary_plan) |plan|
        try loops.emitArrayActualElementPtr(ctx, builder, plan.base_ptr, plan.elem_ty, plan.extents, plan.multipliers, plan.address_scale, plan.contiguous, section)
    else
        character_boundary orelse return error.UnsupportedIntrinsicType;
    try emitBlockCopy(ctx, builder, dst_ptr, boundary_ptr, len);
    try builder.br(merge_label);
    try builder.label(merge_label);
}

fn emitDimIs(ctx: *Context, builder: anytype, dim_index: ValueRef, dim: usize) !ValueRef {
    const is_dim = try ctx.nextTemp();
    try builder.compare(is_dim, "icmp", "eq", .i64, dim_index, support.i64Const(ctx, @intCast(dim)));
    return .{ .name = is_dim, .ty = .i1, .is_ptr = false };
}

fn emitPositiveModulo(ctx: *Context, builder: anytype, value: ValueRef, extent: ValueRef) !ValueRef {
    const remainder_name = try ctx.nextTemp();
    try builder.binary(remainder_name, "srem", .i64, value, extent);
    const shifted_name = try ctx.nextTemp();
    try builder.binary(shifted_name, "add", .i64, .{ .name = remainder_name, .ty = .i64, .is_ptr = false }, extent);
    const wrapped_name = try ctx.nextTemp();
    try builder.binary(wrapped_name, "srem", .i64, .{ .name = shifted_name, .ty = .i64, .is_ptr = false }, extent);
    return .{ .name = wrapped_name, .ty = .i64, .is_ptr = false };
}
