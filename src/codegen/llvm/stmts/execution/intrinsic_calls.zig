const std = @import("std");
const ast = @import("../../../input.zig");
const context = @import("../../codegen/context/mod.zig");
const casting = @import("../../codegen/expression/casting.zig");
const array_actuals = @import("../../codegen/expression/call/array_actuals.zig");
const expr_call = @import("../../codegen/expression/call/mod.zig");
const expr_dispatch = @import("../../codegen/expression/dispatch/mod.zig");
const managed_slots = @import("../../codegen/context/support/managed_slots.zig");
const ir = @import("../../../ir.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;
const Expr = ast.Expr;
const call_shared = @import("../../codegen/expression/call/shared.zig");
const ArrayActualPlan = call_shared.ArrayActualPlan;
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
    if (nameIs(name, "random_number")) return emitRandomNumber(ctx, builder, args);
    if (nameIs(name, "random_seed")) return emitRandomSeed(ctx, builder, args);
    if (nameIs(name, "date_and_time")) return emitDateAndTime(ctx, builder, args);
    if (nameIs(name, "itime")) return emitTimeVector(ctx, builder, args, "col6forge_itime_values");
    if (nameIs(name, "idate")) return emitTimeVector(ctx, builder, args, "col6forge_idate_values");
    if (nameIs(name, "c_f_pointer")) return emitCFPointer(ctx, builder, args);
    return false;
}

/// `C_F_POINTER(CPTR, FPTR [, SHAPE])` associates a Fortran pointer with a C
/// address. The pointer variable keeps its target in the slot that
/// `memory.emitSymbolDataPtr` loads for subscript access, so storing the address
/// there is what makes the pointer usable; an array pointer also takes its
/// extents from the shape actual (lower bounds are 1).
fn emitCFPointer(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    if (args.len < 2 or args.len > 3) return false;
    const fptr_name = switch (args[1].*) {
        .identifier => |name| name,
        else => return false,
    };
    const sym = ctx.findSymbol(fptr_name) orelse return false;
    if (!sym.is_pointer) return false;
    // A dummy pointer already holds the caller's handle and a CHARACTER pointer
    // carries a separate length, so neither is written through this slot.
    if (sym.storage == .dummy or sym.isCharacter()) return false;
    // A C_PTR variable evaluates to the address of its storage, so the value has
    // to be loaded; an expression such as C_LOC(x) already yields the address.
    const raw = try expr_dispatch.emitExpr(ctx, builder, args[0]);
    if (raw.ty != .ptr) return false;
    const address = if (raw.is_ptr) loaded: {
        const target = try ctx.nextTemp();
        try builder.load(target, .ptr, raw);
        break :loaded ValueRef{ .name = target, .ty = .ptr, .is_ptr = false };
    } else raw;
    const slot = ctx.getPointer(fptr_name) catch return false;
    try builder.store(.{ .name = address.name, .ty = .ptr, .is_ptr = false }, slot);
    if (sym.dims.len == 0) return true;
    if (args.len != 3) return false;
    const descriptor = ctx.runtimeArrayDescriptor(fptr_name) orelse return false;
    if (descriptor.rank != sym.dims.len) return false;
    const plan = (try array_actuals.resolveArrayActual(ctx, builder, args[2])) orelse return false;
    if (plan.elem_ty != .i32 and plan.elem_ty != .i64) return false;

    const one = try ctx.constI64(1);
    for (0..descriptor.rank) |idx| {
        const index = try ctx.constI64(@intCast(idx));
        const element_ptr = try array_actuals.emitArrayActualElementPtr(
            ctx,
            builder,
            plan.base_ptr,
            plan.elem_ty,
            plan.extents,
            plan.multipliers,
            plan.address_scale,
            plan.contiguous,
            index,
        );
        const loaded_extent = try ctx.nextTemp();
        try builder.load(loaded_extent, plan.elem_ty, element_ptr);
        const extent_value = if (plan.elem_ty == .i64)
            ValueRef{ .name = loaded_extent, .ty = .i64, .is_ptr = false }
        else widened: {
            const widened = try ctx.nextTemp();
            try builder.cast(widened, "sext", .i32, .{ .name = loaded_extent, .ty = .i32, .is_ptr = false }, .i64);
            break :widened ValueRef{ .name = widened, .ty = .i64, .is_ptr = false };
        };
        try builder.store(extent_value, descriptor.extent_slots[idx]);
        try builder.store(one, descriptor.lower_slots[idx]);
    }
    try builder.store(one, descriptor.multiplier_slots[descriptor.rank - 1]);
    var dim = descriptor.rank - 1;
    while (dim > 0) : (dim -= 1) {
        const inner_extent = try ctx.nextTemp();
        try builder.load(inner_extent, .i64, descriptor.extent_slots[dim]);
        const inner_multiplier = try ctx.nextTemp();
        try builder.load(inner_multiplier, .i64, descriptor.multiplier_slots[dim]);
        const product = try ctx.nextTemp();
        try builder.binary(product, "mul", .i64, .{ .name = inner_extent, .ty = .i64, .is_ptr = false }, .{ .name = inner_multiplier, .ty = .i64, .is_ptr = false });
        try builder.store(.{ .name = product, .ty = .i64, .is_ptr = false }, descriptor.multiplier_slots[dim - 1]);
    }
    return true;
}

const random_state_global = "col6forge_random_state";
const random_state_marker = "__global__col6forge_random_state";

/// One shared generator state. A common global is zero-initialised, which is a
/// fine seed for the LCG below and keeps successive calls advancing.
fn randomStatePointer(ctx: *Context, builder: anytype) !ValueRef {
    if (!ctx.defined.contains(random_state_marker)) {
        try builder.commonGlobal(random_state_global, @sizeOf(u64), @sizeOf(u64));
        try ctx.defined.put(random_state_marker, {});
    }
    return .{ .name = "@" ++ random_state_global, .ty = .ptr, .is_ptr = true };
}

/// ITIME / IDATE store three calendar fields in their array argument.
fn emitTimeVector(ctx: *Context, builder: anytype, args: []*Expr, runtime_name: []const u8) EmitError!bool {
    if (args.len != 1) return false;
    const plan = (try array_actuals.resolveArrayActual(ctx, builder, args[0])) orelse return false;
    if (plan.extents.len == 0 or !isIntegerIR(plan.elem_ty)) return false;
    var count = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
    for (plan.extents) |extent| {
        const next = try ctx.nextTemp();
        try builder.binary(next, "mul", .i64, count, extent);
        count = .{ .name = next, .ty = .i64, .is_ptr = false };
    }
    const fn_name = try ctx.ensureDeclRaw(runtime_name, .void, &.{ .ptr, .i64 }, false);
    try builder.callTyped(null, .void, fn_name, &.{ plan.base_ptr, count });
    return true;
}
/// `DATE_AND_TIME([DATE, TIME, ZONE, VALUES])`. Character actuals are filled in
/// the order DATE, TIME, ZONE and an integer array takes VALUES; the runtime
/// formats them (see col6forge_date_and_time_*).
fn emitDateAndTime(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    var character_index: usize = 0;
    for (args) |arg| {
        const arg_ty = casting.exprType(ctx, arg) catch return false;
        if (isIntegerIR(arg_ty)) {
            const plan = (try array_actuals.resolveArrayActual(ctx, builder, arg)) orelse return false;
            if (plan.extents.len == 0) return false;
            var count = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
            for (plan.extents) |extent| {
                const next = try ctx.nextTemp();
                try builder.binary(next, "mul", .i64, count, extent);
                count = .{ .name = next, .ty = .i64, .is_ptr = false };
            }
            const values_name = try ctx.ensureDeclRaw("col6forge_date_and_time_values", .void, &.{ .ptr, .i64 }, false);
            if (plan.elem_ty == .i64) {
                const scratch_name = try ctx.nextTemp();
                try builder.allocaArrayValue(scratch_name, .i32, count);
                const scratch = ValueRef{ .name = scratch_name, .ty = .ptr, .is_ptr = true };
                try builder.callTyped(null, .void, values_name, &.{ scratch, count });
                const idx_name = try ctx.nextTemp();
                try builder.alloca(idx_name, .i64);
                const idx_ptr = ValueRef{ .name = idx_name, .ty = .ptr, .is_ptr = true };
                try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, idx_ptr);
                const head_label = try ctx.nextLabel("datetime_widen_head");
                const body_label = try ctx.nextLabel("datetime_widen_body");
                const exit_label = try ctx.nextLabel("datetime_widen_exit");
                try builder.br(head_label);
                try builder.label(head_label);
                const idx_tmp = try ctx.nextTemp();
                try builder.load(idx_tmp, .i64, idx_ptr);
                const idx = ValueRef{ .name = idx_tmp, .ty = .i64, .is_ptr = false };
                const more_tmp = try ctx.nextTemp();
                try builder.compare(more_tmp, "icmp", "slt", .i64, idx, count);
                try builder.brCond(.{ .name = more_tmp, .ty = .i1, .is_ptr = false }, body_label, exit_label);
                try builder.label(body_label);
                const src_ptr_name = try ctx.nextTemp();
                try builder.gep(src_ptr_name, .i32, scratch, idx);
                const value_tmp = try ctx.nextTemp();
                try builder.load(value_tmp, .i32, .{ .name = src_ptr_name, .ty = .ptr, .is_ptr = true });
                const widened = try casting.coerce(ctx, builder, .{ .name = value_tmp, .ty = .i32, .is_ptr = false }, .i64);
                const dst_ptr_name = try ctx.nextTemp();
                try builder.gep(dst_ptr_name, .i64, plan.base_ptr, idx);
                try builder.store(widened, .{ .name = dst_ptr_name, .ty = .ptr, .is_ptr = true });
                const next_idx_tmp = try ctx.nextTemp();
                try builder.binary(next_idx_tmp, "add", .i64, idx, .{ .name = "1", .ty = .i64, .is_ptr = false });
                try builder.store(.{ .name = next_idx_tmp, .ty = .i64, .is_ptr = false }, idx_ptr);
                try builder.br(head_label);
                try builder.label(exit_label);
            } else {
                try builder.callTyped(null, .void, values_name, &.{ plan.base_ptr, count });
            }
            continue;
        }
        if (arg_ty != .ptr) return false;
        const symbol_name = switch (arg.*) {
            .identifier => |name| name,
            else => return false,
        };
        const sym = ctx.findSymbol(symbol_name) orelse return false;
        if (!sym.isCharacter()) return false;
        const data_ptr = try expr_call.emitArgPointer(ctx, builder, arg);
        const len = try expr_dispatch.emitCharacterSymbolLenValueI64(ctx, builder, symbol_name, sym);
        // The keyword is not preserved, so the argument length selects the field:
        // DATE is eight characters, TIME ten and ZONE five, as the standard says.
        const runtime_name = if (std.mem.eql(u8, len.name, "8"))
            "col6forge_date_and_time_date"
        else if (std.mem.eql(u8, len.name, "10"))
            "col6forge_date_and_time_time"
        else if (std.mem.eql(u8, len.name, "5"))
            "col6forge_date_and_time_zone"
        else switch (character_index) {
            0 => "col6forge_date_and_time_date",
            1 => "col6forge_date_and_time_time",
            else => "col6forge_date_and_time_zone",
        };
        const fn_name = try ctx.ensureDeclRaw(runtime_name, .void, &.{ .ptr, .i64 }, false);
        try builder.callTyped(null, .void, fn_name, &.{ data_ptr, len });
        character_index += 1;
    }
    return true;
}
/// `RANDOM_SEED` configures the generator that `RANDOM_NUMBER` draws from. That
/// generator lives in the runtime and exposes no state, so the call is accepted
/// and otherwise ignored; the alternative is an undefined library symbol.
fn emitRandomSeed(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    _ = ctx;
    _ = builder;
    _ = args;
    return true;
}
/// `RANDOM_NUMBER(HARVEST)` fills a real scalar or array with values in [0,1).
fn emitRandomNumber(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    if (args.len != 1) return false;
    if (try array_actuals.resolveArrayActual(ctx, builder, args[0])) |plan| {
        if (plan.extents.len != 0 and (plan.elem_ty == .f32 or plan.elem_ty == .f64)) {
            return emitRandomNumberLoop(ctx, builder, plan);
        }
    }
    const element_ty = casting.exprType(ctx, args[0]) catch return false;
    if (element_ty != .f32 and element_ty != .f64) return false;
    const element_ptr = try expr_call.emitArgPointer(ctx, builder, args[0]);
    try emitRandomElement(ctx, builder, element_ty, element_ptr);
    return true;
}

fn emitRandomNumberLoop(ctx: *Context, builder: anytype, plan: ArrayActualPlan) EmitError!bool {
    var count = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
    for (plan.extents) |extent| {
        const next = try ctx.nextTemp();
        try builder.binary(next, "mul", .i64, count, extent);
        count = .{ .name = next, .ty = .i64, .is_ptr = false };
    }
    const index_slot_name = try ctx.nextTemp();
    try builder.alloca(index_slot_name, .i64);
    const index_slot = ValueRef{ .name = index_slot_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, index_slot);
    const cond_label = try ctx.nextLabel("random_number_cond");
    const body_label = try ctx.nextLabel("random_number_body");
    const exit_label = try ctx.nextLabel("random_number_exit");
    try builder.br(cond_label);
    try builder.label(cond_label);
    const index = try ctx.nextTemp();
    try builder.load(index, .i64, index_slot);
    const index_value = ValueRef{ .name = index, .ty = .i64, .is_ptr = false };
    const more = try ctx.nextTemp();
    try builder.compare(more, "icmp", "slt", .i64, index_value, count);
    try builder.brCond(.{ .name = more, .ty = .i1, .is_ptr = false }, body_label, exit_label);
    try builder.label(body_label);
    const element_ptr = try array_actuals.emitArrayActualElementPtr(
        ctx,
        builder,
        plan.base_ptr,
        plan.elem_ty,
        plan.extents,
        plan.multipliers,
        plan.address_scale,
        plan.contiguous,
        index_value,
    );
    try emitRandomElement(ctx, builder, plan.elem_ty, element_ptr);
    const next_index = try ctx.nextTemp();
    try builder.binary(next_index, "add", .i64, index_value, .{ .name = "1", .ty = .i64, .is_ptr = false });
    try builder.store(.{ .name = next_index, .ty = .i64, .is_ptr = false }, index_slot);
    try builder.br(cond_label);
    try builder.label(exit_label);
    return true;
}

/// Advances the generator once and stores one value in [0,1). The top 23 bits are
/// scaled by 2^-23 in double precision and narrowed for a single-precision
/// harvest, which keeps the value strictly below 1.
fn emitRandomElement(ctx: *Context, builder: anytype, element_ty: ir.IRType, element_ptr: ValueRef) EmitError!void {
    const unit_name = try ctx.ensureDeclRaw("col6forge_random_unit", .f64, &.{}, false);
    const unit = try ctx.nextTemp();
    try builder.callTyped(unit, .f64, unit_name, &.{});
    if (element_ty == .f64) {
        try builder.store(.{ .name = unit, .ty = .f64, .is_ptr = false }, element_ptr);
        return;
    }
    const narrowed = try ctx.nextTemp();
    try builder.cast(narrowed, "fptrunc", .f64, .{ .name = unit, .ty = .f64, .is_ptr = false }, .f32);
    try builder.store(.{ .name = narrowed, .ty = .f32, .is_ptr = false }, element_ptr);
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
/// then truncated back to TO's type. The intrinsic is elemental, so an array TO
/// walks its elements and a scalar FROM is reused for each of them.
fn emitMvbits(ctx: *Context, builder: anytype, args: []*Expr) EmitError!bool {
    if (args.len != 5) return false;
    const to_ty = casting.exprType(ctx, args[3]) catch return false;
    const from_ty = casting.exprType(ctx, args[0]) catch return false;
    if (!isIntegerIR(to_ty) or !isIntegerIR(from_ty)) return false;
    // Only a plain array variable is walked; a component or section referent keeps
    // the previous call path because its element base is resolved elsewhere.
    const to_array = switch (args[3].*) {
        .identifier => |n| blk: {
            const s = ctx.findSymbol(n) orelse break :blk false;
            break :blk s.dims.len != 0;
        },
        // A section is walked element-wise as well; a derived-type component keeps
        // the previous call path because its base is resolved elsewhere.
        .call_or_subscript => true,
        else => false,
    };
    if (to_array) if (try array_actuals.resolveArrayActual(ctx, builder, args[3])) |to_plan| {
        if (to_plan.extents.len != 0 and isIntegerIR(to_plan.elem_ty)) {
            return emitMvbitsArray(ctx, builder, args, to_plan);
        }
    };
    if (!isPlainScalarDesignator(ctx, args[3])) return false;
    const to_ptr = try expr_call.emitArgPointer(ctx, builder, args[3]);
    const to_value = try expr_dispatch.emitExpr(ctx, builder, args[3]);
    if (!isIntegerIR(to_value.ty)) return false;
    const from_value = try expr_dispatch.emitExpr(ctx, builder, args[0]);
    if (!isIntegerIR(from_value.ty)) return false;
    const positions = try mvbitsPositions(ctx, builder, args);
    const merged = try mvbitsMergedValue(ctx, builder, from_value, positions, to_value);
    const narrowed = if (to_value.ty == .i64) merged.name else blk: {
        const temp = try ctx.nextTemp();
        try builder.cast(temp, "trunc", .i64, merged, to_value.ty);
        break :blk temp;
    };
    try builder.store(.{ .name = narrowed, .ty = to_value.ty, .is_ptr = false }, to_ptr);
    return true;
}

const MvbitsPositions = struct {
    from_pos: ValueRef,
    len_value: ValueRef,
    to_pos: ValueRef,
};

fn mvbitsPositions(ctx: *Context, builder: anytype, args: []*Expr) EmitError!MvbitsPositions {
    return .{
        .from_pos = try coerceToI64(ctx, builder, try expr_dispatch.emitExpr(ctx, builder, args[1])),
        .len_value = try coerceToI64(ctx, builder, try expr_dispatch.emitExpr(ctx, builder, args[2])),
        .to_pos = try coerceToI64(ctx, builder, try expr_dispatch.emitExpr(ctx, builder, args[4])),
    };
}

/// Answers the merged 64-bit TO value with the field written in place.
fn mvbitsMergedValue(
    ctx: *Context,
    builder: anytype,
    from_value: ValueRef,
    positions: MvbitsPositions,
    to_value: ValueRef,
) EmitError!ValueRef {
    const wide_from = try coerceToI64(ctx, builder, from_value);
    const wide_to = try coerceToI64(ctx, builder, to_value);
    const one = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
    const len_is_full_name = try ctx.nextTemp();
    try builder.compare(len_is_full_name, "icmp", "sge", .i64, positions.len_value, .{ .name = "64", .ty = .i64, .is_ptr = false });
    const safe_len_name = try ctx.nextTemp();
    try builder.binary(safe_len_name, "and", .i64, positions.len_value, .{ .name = "63", .ty = .i64, .is_ptr = false });
    const shifted_len = try ctx.nextTemp();
    try builder.binary(shifted_len, "shl", .i64, one, .{ .name = safe_len_name, .ty = .i64, .is_ptr = false });
    const partial_mask = try ctx.nextTemp();
    try builder.binary(partial_mask, "sub", .i64, .{ .name = shifted_len, .ty = .i64, .is_ptr = false }, one);
    const mask = try ctx.nextTemp();
    try builder.select(mask, .i64, .{ .name = len_is_full_name, .ty = .i1, .is_ptr = false }, .{ .name = "-1", .ty = .i64, .is_ptr = false }, .{ .name = partial_mask, .ty = .i64, .is_ptr = false });
    const source_shifted = try ctx.nextTemp();
    try builder.binary(source_shifted, "lshr", .i64, wide_from, positions.from_pos);
    const field = try ctx.nextTemp();
    try builder.binary(field, "and", .i64, .{ .name = source_shifted, .ty = .i64, .is_ptr = false }, .{ .name = mask, .ty = .i64, .is_ptr = false });
    const field_shifted = try ctx.nextTemp();
    try builder.binary(field_shifted, "shl", .i64, .{ .name = field, .ty = .i64, .is_ptr = false }, positions.to_pos);
    const target_mask_shifted = try ctx.nextTemp();
    try builder.binary(target_mask_shifted, "shl", .i64, .{ .name = mask, .ty = .i64, .is_ptr = false }, positions.to_pos);
    const target_mask = try ctx.nextTemp();
    try builder.binary(target_mask, "xor", .i64, .{ .name = target_mask_shifted, .ty = .i64, .is_ptr = false }, .{ .name = "-1", .ty = .i64, .is_ptr = false });
    const kept = try ctx.nextTemp();
    try builder.binary(kept, "and", .i64, wide_to, .{ .name = target_mask, .ty = .i64, .is_ptr = false });
    const merged = try ctx.nextTemp();
    try builder.binary(merged, "or", .i64, .{ .name = kept, .ty = .i64, .is_ptr = false }, .{ .name = field_shifted, .ty = .i64, .is_ptr = false });
    return .{ .name = merged, .ty = .i64, .is_ptr = false };
}

fn emitMvbitsArray(ctx: *Context, builder: anytype, args: []*Expr, to_plan: ArrayActualPlan) EmitError!bool {
    const from_plan = try array_actuals.resolveArrayActual(ctx, builder, args[0]);
    const scalar_from = if (from_plan) |plan| blk: {
        if (plan.extents.len != 0) break :blk null;
        const value = try expr_dispatch.emitExpr(ctx, builder, args[0]);
        if (!isIntegerIR(value.ty)) return false;
        break :blk value;
    } else from_value: {
        const value = try expr_dispatch.emitExpr(ctx, builder, args[0]);
        if (!isIntegerIR(value.ty)) return false;
        break :from_value value;
    };
    const positions = try mvbitsPositions(ctx, builder, args);

    var count = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
    for (to_plan.extents) |extent| {
        const next = try ctx.nextTemp();
        try builder.binary(next, "mul", .i64, count, extent);
        count = .{ .name = next, .ty = .i64, .is_ptr = false };
    }
    const index_slot_name = try ctx.nextTemp();
    try builder.alloca(index_slot_name, .i64);
    const index_slot = ValueRef{ .name = index_slot_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, index_slot);
    const cond_label = try ctx.nextLabel("mvbits_cond");
    const body_label = try ctx.nextLabel("mvbits_body");
    const exit_label = try ctx.nextLabel("mvbits_exit");
    try builder.br(cond_label);
    try builder.label(cond_label);
    const index = try ctx.nextTemp();
    try builder.load(index, .i64, index_slot);
    const index_value = ValueRef{ .name = index, .ty = .i64, .is_ptr = false };
    const more = try ctx.nextTemp();
    try builder.compare(more, "icmp", "slt", .i64, index_value, count);
    try builder.brCond(.{ .name = more, .ty = .i1, .is_ptr = false }, body_label, exit_label);
    try builder.label(body_label);
    const to_element_ptr = try array_actuals.emitArrayActualElementPtr(
        ctx,
        builder,
        to_plan.base_ptr,
        to_plan.elem_ty,
        to_plan.extents,
        to_plan.multipliers,
        to_plan.address_scale,
        to_plan.contiguous,
        index_value,
    );
    const current = try ctx.nextTemp();
    try builder.load(current, to_plan.elem_ty, to_element_ptr);
    const current_value = ValueRef{ .name = current, .ty = to_plan.elem_ty, .is_ptr = false };
    const from_value = if (from_plan) |plan| from_element: {
        const from_ptr = try array_actuals.emitArrayActualElementPtr(
            ctx,
            builder,
            plan.base_ptr,
            plan.elem_ty,
            plan.extents,
            plan.multipliers,
            plan.address_scale,
            plan.contiguous,
            index_value,
        );
        const loaded = try ctx.nextTemp();
        try builder.load(loaded, plan.elem_ty, from_ptr);
        break :from_element ValueRef{ .name = loaded, .ty = plan.elem_ty, .is_ptr = false };
    } else if (scalar_from) |value| value else return false;
    const merged = try mvbitsMergedValue(ctx, builder, from_value, positions, current_value);
    const narrowed = if (to_plan.elem_ty == .i64) merged.name else blk: {
        const temp = try ctx.nextTemp();
        try builder.cast(temp, "trunc", .i64, merged, to_plan.elem_ty);
        break :blk temp;
    };
    try builder.store(.{ .name = narrowed, .ty = to_plan.elem_ty, .is_ptr = false }, to_element_ptr);
    const next_index = try ctx.nextTemp();
    try builder.binary(next_index, "add", .i64, index_value, .{ .name = "1", .ty = .i64, .is_ptr = false });
    try builder.store(.{ .name = next_index, .ty = .i64, .is_ptr = false }, index_slot);
    try builder.br(cond_label);
    try builder.label(exit_label);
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
