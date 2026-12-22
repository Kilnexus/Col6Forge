const std = @import("std");
const ast = @import("../../../../../../input.zig");
const common = @import("../../../../common.zig");
const memory = @import("../../../memory.zig");
const dispatch = @import("../../../dispatch/mod.zig");
const casting = @import("../../../casting.zig");
const flatten_core = @import("../../../../../stmts/execution/assignment/flatten/core.zig");
const flatten_metadata = @import("../../../../../stmts/execution/assignment/flatten/metadata.zig");
const reshape_order = @import("reshape_order.zig");
const shared = @import("../../shared.zig");
const support = @import("../../array_actuals_support.zig");
const bounds_support = @import("../../../array_bounds_support.zig");
const pure_helpers = @import("../../../../context/support/pure_helpers.zig");
const array_actuals = @import("../../array_actuals.zig");

const Context = shared.Context;
const Expr = shared.Expr;
const IRType = shared.IRType;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;

const BoundsSubject = union(enum) {
    symbol: ast.sema.Symbol,
    component: ast.ComponentExpr,
};

pub fn analyzeIntrinsicBoundsActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    hooks: anytype,
) !?ArrayActualPlan {
    const BoundsMode = enum {
        lbound,
        ubound,
        shape,
    };
    const mode = if (std.ascii.eqlIgnoreCase(call.name, "lbound"))
        BoundsMode.lbound
    else if (std.ascii.eqlIgnoreCase(call.name, "ubound"))
        BoundsMode.ubound
    else if (std.ascii.eqlIgnoreCase(call.name, "shape"))
        BoundsMode.shape
    else
        return null;
    if (call.args.len == 0 or call.args.len > 2) return null;

    const resolved_extents = if (bounds_support.shouldUseExtentBounds(ctx, call.args[0]) or call.args[0].* == .component)
        try shapeSubjectExtents(ctx, builder, call.args[0], hooks)
    else
        null;
    const subject = if (resolved_extents == null) arrayBoundsSubject(ctx, call.args[0]) else null;
    const scalar_shape = blk: {
        if (mode != .shape or resolved_extents != null or subject != null) break :blk false;
        const arg = call.args[0];
        if (pure_helpers.staticExprRank(ctx, arg) != 0) break :blk false;
        switch (arg.*) {
            .identifier => |name| {
                if (ctx.findDerivedTypeLayout(name) != null) break :blk false;
                for (ctx.unit.decls) |decl| {
                    if (decl == .derived_type_def and std.ascii.eqlIgnoreCase(decl.derived_type_def.name, name)) break :blk false;
                }
                const sym = ctx.findSymbol(name) orelse break :blk false;
                break :blk sym.loweredKind() != .derived;
            },
            .call_or_subscript => |callee| {
                if (callee.args.len == 0) {
                    if (ctx.findDerivedTypeLayout(callee.name) != null) break :blk false;
                    for (ctx.unit.decls) |decl| {
                        if (decl == .derived_type_def and std.ascii.eqlIgnoreCase(decl.derived_type_def.name, callee.name)) break :blk false;
                    }
                }
                break :blk true;
            },
            else => break :blk true,
        }
    };
    const rank: usize = if (resolved_extents) |extents|
        extents.len
    else if (scalar_shape)
        0
    else switch (subject orelse return null) {
        .symbol => |sym| sym.dims.len,
        .component => |comp| blk: {
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return error.UnknownSymbol;
            break :blk component.dims.len;
        },
    };
    if (mode != .shape and call.args.len == 2) {
        const second = hooks.evalConstIntArg(ctx, call.args[1]) orelse return null;
        if (second >= 1 and second <= rank) return null;
    }

    const result_ty: IRType = if (call.args.len == 2) blk: {
        const kind_value = hooks.evalConstIntArg(ctx, call.args[1]) orelse return null;
        break :blk if (kind_value >= 8) .i64 else .i32;
    } else ctx.defaultIntegerIRType();
    const extents = try ctx.allocator.alloc(ValueRef, 1);
    extents[0] = support.i64Const(ctx, @intCast(rank));
    const multipliers = try ctx.allocator.alloc(ValueRef, 1);
    multipliers[0] = support.i64Const(ctx, 1);
    const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, result_ty, extents[0]);
    switch (mode) {
        .lbound => {
            if (resolved_extents) |subject_extents| {
                try emitExtentBoundsVectorLoop(ctx, builder, subject_extents, true, dst_ptr, result_ty);
            } else {
                try emitBoundsVectorLoop(ctx, builder, subject.?, true, rank, dst_ptr, result_ty);
            }
        },
        .ubound => {
            if (resolved_extents) |subject_extents| {
                try emitExtentBoundsVectorLoop(ctx, builder, subject_extents, false, dst_ptr, result_ty);
            } else {
                try emitBoundsVectorLoop(ctx, builder, subject.?, false, rank, dst_ptr, result_ty);
            }
        },
        .shape => {
            if (!scalar_shape) {
                const subject_extents = resolved_extents orelse try shapeSubjectExtents(ctx, builder, call.args[0], hooks) orelse return null;
                for (subject_extents, 0..) |extent, idx| {
                    const coerced = if (extent.ty == result_ty) extent else try casting.coerce(ctx, builder, extent, result_ty);
                    const elem_ptr_name = try ctx.nextTemp();
                    try builder.gep(elem_ptr_name, result_ty, dst_ptr, support.i64Const(ctx, @intCast(idx)));
                    try builder.store(coerced, .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true });
                }
            }
        },
    }

    return .{
        .base_ptr = dst_ptr,
        .elem_ty = result_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = support.i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = dst_ptr,
        .contiguous = true,
    };
}

pub fn analyzeIntrinsicTransposeActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    hooks: anytype,
) !?ArrayActualPlan {
    if (!std.ascii.eqlIgnoreCase(call.name, "transpose")) return null;
    if (call.args.len != 1) return error.InvalidIntrinsicCall;

    const source_actual = (try hooks.resolveArrayActual(ctx, builder, call.args[0])) orelse return null;
    try source_actual.validate();
    if (source_actual.extents.len != 2 or source_actual.multipliers.len != 2) return error.InvalidIntrinsicCall;

    const extents = try ctx.allocator.alloc(ValueRef, 2);
    extents[0] = source_actual.extents[1];
    extents[1] = source_actual.extents[0];

    const multipliers = try ctx.allocator.alloc(ValueRef, 2);
    multipliers[0] = source_actual.multipliers[1];
    multipliers[1] = source_actual.multipliers[0];

    return .{
        .base_ptr = source_actual.base_ptr,
        .elem_ty = source_actual.elem_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = source_actual.address_scale,
        .storage = source_actual.storage,
        .owned_heap_ptr = source_actual.owned_heap_ptr,
        .contiguous = false,
    };
}

pub fn analyzeIntrinsicReshapeActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
    hooks: anytype,
) !?ArrayActualPlan {
    if (!std.ascii.eqlIgnoreCase(call.name, "reshape")) return null;
    if (call.args.len < 2 or call.args.len > 4) return null;

    const extents = try reshapeResultExtents(ctx, builder, call.args[1], hooks) orelse return null;
    // A non-default ORDER permutes the result, so it needs its own scatter copy:
    // the flatten and linear paths below only implement the identity order.
    switch (try reshape_order.resolve(ctx, call, extents.len, hooks)) {
        .unknown => return null,
        .none, .identity => {},
        .permute => |dims| {
            const source_actual = (try hooks.resolveArrayActual(ctx, builder, call.args[0])) orelse return null;
            try source_actual.validate();
            if (!support.isMaterializableArrayElementType(source_actual.elem_ty)) return null;
            return try reshape_order.emitPermutedActual(ctx, builder, source_actual, extents, dims);
        },
    }
    if (flatten_metadata.reshapeShapeProduct(ctx, call.args[1])) |expected_count| {
        if (try flatten_core.flattenArrayValuedExprItems(ctx, call.args[0])) |flat_items| {
            if (expected_count == 0 and flat_items.len != 0) {
                const elem_ty = try casting.exprType(ctx, flat_items[0]);
                if (!support.isMaterializableArrayElementType(elem_ty)) return null;
                const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, elem_ty, support.i64Const(ctx, 0));
                return .{
                    .base_ptr = dst_ptr,
                    .elem_ty = elem_ty,
                    .extents = extents,
                    .multipliers = try support.emitContiguousMultipliers(ctx, builder, extents),
                    .address_scale = support.i64Const(ctx, 1),
                    .storage = .materialized_temp,
                    .owned_heap_ptr = dst_ptr,
                    .contiguous = true,
                };
            }
            if (expected_count != 0 and flat_items.len >= expected_count) {
                const elem_ty = try casting.exprType(ctx, flat_items[0]);
                if (support.isMaterializableArrayElementType(elem_ty)) {
                    const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, elem_ty, support.i64Const(ctx, @intCast(expected_count)));
                    for (flat_items[0..expected_count], 0..) |item, idx| {
                        const value = try dispatch.emitExpr(ctx, builder, item);
                        const coerced = if (value.ty == elem_ty) value else try casting.coerce(ctx, builder, value, elem_ty);
                        const elem_ptr_name = try ctx.nextTemp();
                        try builder.gep(elem_ptr_name, elem_ty, dst_ptr, support.i64Const(ctx, @intCast(idx)));
                        try builder.store(coerced, .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true });
                    }

                    return .{
                        .base_ptr = dst_ptr,
                        .elem_ty = elem_ty,
                        .extents = extents,
                        .multipliers = try support.emitContiguousMultipliers(ctx, builder, extents),
                        .address_scale = support.i64Const(ctx, 1),
                        .storage = .materialized_temp,
                        .owned_heap_ptr = dst_ptr,
                        .contiguous = true,
                    };
                }
            }
        }
    }

    const source_actual = (try hooks.resolveArrayActual(ctx, builder, call.args[0])) orelse return null;
    try source_actual.validate();
    const source_count = try support.emitExtentProductI64(ctx, builder, source_actual.extents);
    const result_count = try support.emitExtentProductI64(ctx, builder, extents);
    try support.emitRequireAtLeastI64(ctx, builder, source_count, result_count, "reshape_count");

    if (!source_actual.contiguous) {
        if (!support.isMaterializableArrayElementType(source_actual.elem_ty)) return null;
        if (!support.valueRefEquals(source_actual.address_scale, support.i64Const(ctx, 1))) return null;

        const dst_ptr = try support.emitHeapArrayTempPointer(ctx, builder, source_actual.elem_ty, result_count);
        try support.emitIntrinsicArrayConversionLoop(
            ctx,
            builder,
            source_actual.base_ptr,
            source_actual.elem_ty,
            source_actual.extents,
            source_actual.multipliers,
            source_actual.address_scale,
            source_actual.contiguous,
            dst_ptr,
            source_actual.elem_ty,
            result_count,
        );
        try support.emitMaybeFreeOwnedArrayActual(ctx, builder, source_actual);

        return .{
            .base_ptr = dst_ptr,
            .elem_ty = source_actual.elem_ty,
            .extents = extents,
            .multipliers = try support.emitContiguousMultipliers(ctx, builder, extents),
            .address_scale = support.i64Const(ctx, 1),
            .storage = .materialized_temp,
            .owned_heap_ptr = dst_ptr,
            .contiguous = true,
        };
    }

    return .{
        .base_ptr = source_actual.base_ptr,
        .elem_ty = source_actual.elem_ty,
        .extents = extents,
        .multipliers = try support.emitContiguousMultipliers(ctx, builder, extents),
        .address_scale = source_actual.address_scale,
        .storage = source_actual.storage,
        .owned_heap_ptr = source_actual.owned_heap_ptr,
        .contiguous = true,
    };
}

pub fn shapeSubjectExtents(
    ctx: *Context,
    builder: anytype,
    expr_node: *Expr,
    hooks: anytype,
) !?[]ValueRef {
    const actual = switch (expr_node.*) {
        .component => |comp| blk: {
            if (!comp.has_parens) {
                if (try hooks.resolveArrayActual(ctx, builder, expr_node)) |actual| break :blk actual;
                break :blk (try hooks.analyzeAddressableArrayActual(ctx, builder, expr_node)) orelse return null;
            }
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return null;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return null;
            break :blk (try hooks.analyzeKnownArrayProcedureComponentActual(ctx, builder, comp, component)) orelse return null;
        },
        else => blk: {
            if (try hooks.resolveArrayActual(ctx, builder, expr_node)) |actual| break :blk actual;
            break :blk (try hooks.analyzeAddressableArrayActual(ctx, builder, expr_node)) orelse return null;
        },
    };
    try actual.validate();
    return actual.extents;
}

fn arrayBoundsSubject(ctx: *Context, expr: *Expr) ?BoundsSubject {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse break :blk null;
            if (sym.dims.len == 0) break :blk null;
            break :blk .{ .symbol = sym };
        },
        .call_or_subscript => |call| blk: {
            const sym = ctx.findSymbol(call.name) orelse break :blk null;
            if (sym.dims.len == 0) break :blk null;
            break :blk .{ .symbol = sym };
        },
        .component => |comp| blk: {
            if (comp.has_parens or comp.args.len != 0) break :blk null;
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse break :blk null;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse break :blk null;
            if (component.dims.len == 0) break :blk null;
            break :blk .{ .component = comp };
        },
        else => null,
    };
}

/// Extents taken from an integer array variable whose size is known at compile
/// time (the common `INTEGER :: s(2)` shape argument).
fn shapeArrayExtents(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    sym: ast.sema.Symbol,
    hooks: anytype,
) !?[]ValueRef {
    var count: usize = 1;
    for (sym.dims) |dim_expr| {
        const value = hooks.evalConstIntArg(ctx, dim_expr) orelse hooks.staticIntExprValue(dim_expr) orelse return null;
        if (value < 0) return null;
        count *= @intCast(value);
    }
    if (count == 0) return null;
    const plan = (try hooks.resolveArrayActual(ctx, builder, expr)) orelse return null;
    if (plan.elem_ty != .i32 and plan.elem_ty != .i64) return null;
    const extents = try ctx.allocator.alloc(ValueRef, count);
    for (0..count) |index| {
        const element_ptr = try array_actuals.emitArrayActualElementPtr(
            ctx,
            builder,
            plan.base_ptr,
            plan.elem_ty,
            plan.extents,
            plan.multipliers,
            plan.address_scale,
            plan.contiguous,
            support.i64Const(ctx, @intCast(index)),
        );
        const loaded = try ctx.nextTemp();
        try builder.load(loaded, plan.elem_ty, element_ptr);
        if (plan.elem_ty == .i64) {
            extents[index] = .{ .name = loaded, .ty = .i64, .is_ptr = false };
        } else {
            const widened = try ctx.nextTemp();
            try builder.cast(widened, "sext", .i32, .{ .name = loaded, .ty = .i32, .is_ptr = false }, .i64);
            extents[index] = .{ .name = widened, .ty = .i64, .is_ptr = false };
        }
    }
    return extents;
}
fn reshapeResultExtents(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    hooks: anytype,
) !?[]ValueRef {
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "shape") and expr.call_or_subscript.args.len == 1) {
        return shapeSubjectExtents(ctx, builder, expr.call_or_subscript.args[0], hooks);
    }
    if (expr.* == .identifier) {
        // A plain integer array variable used as SHAPE: its element count is the
        // result rank, and each element is read as one extent.
        const name = expr.identifier;
        if (ctx.findSymbol(name)) |sym| {
            if (sym.dims.len != 0) {
                if (try shapeArrayExtents(ctx, builder, expr, sym, hooks)) |extents| return extents;
            }
        }
        // A named constant array used as the SHAPE argument.
        const items = try flatten_core.flattenArrayValuedExprItems(ctx, expr) orelse return null;
        const extents = try ctx.allocator.alloc(ValueRef, items.len);
        for (items, 0..) |item, idx| {
            const value = hooks.evalConstIntArg(ctx, item) orelse hooks.staticIntExprValue(item) orelse return null;
            extents[idx] = support.i64Const(ctx, value);
        }
        return extents;
    }
    if (expr.* != .array_constructor) return null;

    const ctor = expr.array_constructor;
    var rank: usize = 0;
    for (ctor.items) |item| {
        rank = std.math.add(usize, rank, reshapeShapeItemExtent(ctx, item) orelse return null) catch return null;
    }
    if (rank == 0) return null;
    const extents = try ctx.allocator.alloc(ValueRef, rank);
    var extent_idx: usize = 0;
    for (ctor.items) |item| {
        if (reshapeShapeItemExtent(ctx, item).? == 1) {
            const value = hooks.evalConstIntArg(ctx, item) orelse hooks.staticIntExprValue(item) orelse return null;
            extents[extent_idx] = support.i64Const(ctx, value);
            extent_idx += 1;
            continue;
        }
        const item_extents = try emitReshapeShapeArrayItemExtents(ctx, builder, item) orelse return null;
        if (item_extents.len + extent_idx > rank) return null;
        for (item_extents) |value| {
            extents[extent_idx] = value;
            extent_idx += 1;
        }
    }
    if (extent_idx != rank) return null;
    return extents;
}

/// Number of shape entries contributed by one `RESHAPE` shape item: a scalar
/// contributes one dimension, an array item contributes one per element.
fn reshapeShapeItemExtent(ctx: *Context, item: *Expr) ?usize {
    return switch (item.*) {
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse break :blk null;
            if (sym.dims.len == 0) break :blk 1;
            break :blk common.arrayElementCount(ctx.sem, sym.dims) catch null;
        },
        else => 1,
    };
}

fn emitReshapeShapeArrayItemExtents(
    ctx: *Context,
    builder: anytype,
    item: *Expr,
) !?[]ValueRef {
    const name = switch (item.*) {
        .identifier => |name| name,
        else => return null,
    };
    const sym = ctx.findSymbol(name) orelse return null;
    if (sym.dims.len == 0) return null;
    const elem_count = common.arrayElementCount(ctx.sem, sym.dims) catch return null;
    const elem_ty = ctx.typeForSymbol(sym);
    const base_ptr = try ctx.getPointer(name);
    const values = try ctx.allocator.alloc(ValueRef, elem_count);
    for (values, 0..) |*value, idx| {
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, elem_ty, base_ptr, support.i64Const(ctx, @intCast(idx)));
        const loaded_name = try ctx.nextTemp();
        try builder.load(loaded_name, elem_ty, .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true });
        const loaded = ValueRef{ .name = loaded_name, .ty = elem_ty, .is_ptr = false };
        value.* = if (elem_ty == .i64) loaded else try casting.coerce(ctx, builder, loaded, .i64);
    }
    return values;
}

fn emitMaskedSelectValue(
    ctx: *Context,
    builder: anytype,
    ty: IRType,
    cond: ValueRef,
    when_true: ValueRef,
    when_false: ValueRef,
) !ValueRef {
    const select_name = try ctx.nextTemp();
    try builder.select(select_name, ty, cond, when_true, when_false);
    return .{ .name = select_name, .ty = ty, .is_ptr = false };
}

fn emitBoundsVectorLoop(
    ctx: *Context,
    builder: anytype,
    subject: BoundsSubject,
    use_lower: bool,
    rank: usize,
    dst_ptr: ValueRef,
    result_ty: IRType,
) !void {
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(support.i64Const(ctx, 0), idx_ptr);
    const loop_preheader = try ctx.nextLabel("bounds_vector_preheader");
    const loop_body = try ctx.nextLabel("bounds_vector_body");
    const loop_exit = try ctx.nextLabel("bounds_vector_exit");
    try builder.br(loop_preheader);

    try builder.label(loop_preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, support.i64Const(ctx, @intCast(rank)));
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    var dim_idx: usize = 0;
    while (dim_idx < rank) : (dim_idx += 1) {
        const cmp_name = try ctx.nextTemp();
        try builder.compare(cmp_name, "icmp", "eq", .i64, idx_val, support.i64Const(ctx, @intCast(dim_idx)));
        const is_match = ValueRef{ .name = cmp_name, .ty = .i1, .is_ptr = false };
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, result_ty, dst_ptr, idx_val);
        const elem_ptr = ValueRef{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true };
        const current_name = try ctx.nextTemp();
        try builder.load(current_name, result_ty, elem_ptr);
        const current = ValueRef{ .name = current_name, .ty = result_ty, .is_ptr = false };
        var bound = switch (subject) {
            .symbol => |sym| blk: {
                if (use_lower) break :blk try memory.emitSymbolDimLower(ctx, builder, sym, dim_idx);
                const lower = try memory.emitSymbolDimLower(ctx, builder, sym, dim_idx);
                const extent = try memory.emitSymbolDimExtent(ctx, builder, sym, dim_idx);
                break :blk try support.emitAddI64(ctx, builder, lower, try support.emitSubI64(ctx, builder, extent, support.i64Const(ctx, 1)));
            },
            .component => |comp| blk: {
                if (use_lower) break :blk try bounds_support.emitComponentDimLowerValue(ctx, builder, comp, dim_idx);
                const lower = try bounds_support.emitComponentDimLowerValue(ctx, builder, comp, dim_idx);
                const extent = try bounds_support.emitComponentDimExtentValue(ctx, builder, comp, dim_idx);
                break :blk try support.emitAddI64(ctx, builder, lower, try support.emitSubI64(ctx, builder, extent, support.i64Const(ctx, 1)));
            },
        };
        if (bound.ty != result_ty) bound = try casting.coerce(ctx, builder, bound, result_ty);
        const store_val = try emitMaskedSelectValue(ctx, builder, result_ty, is_match, bound, current);
        try builder.store(store_val, elem_ptr);
    }

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, support.i64Const(ctx, 1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
}

fn emitExtentBoundsVectorLoop(
    ctx: *Context,
    builder: anytype,
    extents: []const ValueRef,
    use_lower: bool,
    dst_ptr: ValueRef,
    result_ty: IRType,
) !void {
    for (extents, 0..) |extent, idx| {
        var bound = if (use_lower)
            support.i64Const(ctx, 1)
        else
            extent;
        if (bound.ty != result_ty) bound = try casting.coerce(ctx, builder, bound, result_ty);
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, result_ty, dst_ptr, support.i64Const(ctx, @intCast(idx)));
        try builder.store(bound, .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true });
    }
}
