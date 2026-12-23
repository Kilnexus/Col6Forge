const std = @import("std");
const ast = @import("../../../../input.zig");
const context = @import("../../context/mod.zig");
const common = @import("../../common.zig");
const memory = @import("../memory.zig");
const dispatch = @import("../dispatch/mod.zig");
const resolution = @import("../dispatch/resolution.zig");
const binary = @import("../binary.zig");
const utils = @import("../../utils.zig");
const casting = @import("../casting.zig");
const procedure_pass = @import("../../../../../common/procedure_pass.zig");
const flatten_core = @import("../../../stmts/execution/assignment/flatten/core.zig");
const character_buffers = @import("../../../shared/character_buffers.zig");
const array_shape_checks = @import("../../../shared/array_shape_checks.zig");
const elemental_char_intrinsics = @import("elemental_char_intrinsics.zig");
const elemental_search_intrinsics = @import("elemental_search_intrinsics.zig");
const shared = @import("shared.zig");
const array_actuals_support = @import("array_actuals_support.zig");
const analysis_dispatch = @import("array_actuals/analysis_dispatch.zig");
const runtime_utils = @import("array_actuals/runtime_utils.zig");
const constructors = @import("array_actuals/constructors.zig");
const components = @import("array_actuals/components.zig");
const substrings = @import("array_actuals/substrings.zig");
const known_functions = @import("array_actuals/known_functions.zig");
const descriptors = @import("array_actuals/descriptors.zig");
const materialization = @import("array_actuals/materialization.zig");
const reductions_intrinsics = @import("array_actuals/intrinsics/reductions.zig");
const minmax_intrinsics = @import("array_actuals/intrinsics/minmax.zig");
const shape_intrinsics = @import("array_actuals/intrinsics/shape_ops.zig");
const transfer_intrinsics = @import("array_actuals/intrinsics/transfer.zig");
const numeric_unary_intrinsics = @import("array_actuals/intrinsics/numeric_unary.zig");
const matmul_intrinsics = @import("array_actuals/intrinsics/matmul.zig");
const shift_intrinsics = @import("array_actuals/intrinsics/shift.zig");
const bitwise_intrinsics = @import("array_actuals/intrinsics/bitwise.zig");
const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const ArgPointerResult = shared.ArgPointerResult;
const MaterializedDescriptor = shared.MaterializedDescriptor;
const ArrayActualPlan = shared.ArrayActualPlan;
const validatedArrayActual = shared.validatedArrayActual;
pub fn materializeActualDescriptor(
    ctx: *Context,
    builder: anytype,
    expr: *Expr,
    arg_sig: ast.sema.KnownProcedureSig.ArgSig,
) !MaterializedDescriptor {
    if (arg_sig.rank == 0) return error.InvalidAbiState;
    const actual = (try resolveArrayActual(ctx, builder, expr)) orelse return error.NonArrayDescriptorActualArgument;
    return materializeKnownActualDescriptor(ctx, builder, actual, arg_sig);
}

pub fn materializeKnownActualDescriptor(ctx: *Context, builder: anytype, actual: ArrayActualPlan, arg_sig: ast.sema.KnownProcedureSig.ArgSig) !MaterializedDescriptor {
    return descriptors.materializeKnownActualDescriptor(ctx, builder, actual, arg_sig, i64Const);
}

pub fn emitMaterializedArrayExprActual(ctx: *Context, builder: anytype, expr: *Expr) !?ArgPointerResult {
    return materialization.emitMaterializedArrayExprActual(ctx, builder, expr, .{
        .resolveArrayActual = resolveArrayActual,
        .emitRequireSameArrayShape = emitRequireSameArrayShape,
    });
}

fn emitRequireSameArrayShape(
    ctx: *Context,
    builder: anytype,
    lhs_extents: []const ValueRef,
    rhs_extents: []const ValueRef,
) !void {
    return array_shape_checks.emitRequireEqualExtents(
        ctx,
        builder,
        lhs_extents,
        rhs_extents,
        error.InvalidAbiState,
        "array_shape_ok",
        "array_shape_fail",
    );
}

pub fn analyzeAddressableArrayActual(ctx: *Context, builder: anytype, expr: *Expr) anyerror!?ArrayActualPlan {
    return switch (expr.*) {
        .unary => |un| switch (un.op) {
            .plus => analyzeAddressableArrayActual(ctx, builder, un.expr),
            else => null,
        },
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse break :blk null;
            if (sym.dims.len == 0) break :blk null;
            const extents = try emitSymbolDimExtents(ctx, builder, sym);
            const multipliers = try emitSymbolDimMultipliers(ctx, builder, sym);
            const address_scale = try actualAddressScaleForSymbol(ctx, builder, name, sym);
            const elem_ty = common.symbolElementIRType(sym, ctx.options.target_layout);
            break :blk try validatedArrayActual(.{
                .base_ptr = try memory.emitSymbolDataPtr(ctx, builder, name, sym),
                .elem_ty = elem_ty,
                .extents = extents,
                .multipliers = multipliers,
                .address_scale = address_scale,
                .character_len = if (sym.isCharacter() and elem_ty == .i8) address_scale else null,
                .storage = .direct,
                .contiguous = true,
            });
        },
        .call_or_subscript => |call| blk: {
            var kind = ctx.ref_kinds.get(@as(usize, @intFromPtr(expr))) orelse .unknown;
            const sym_opt = ctx.findSymbol(call.name);
            if (kind == .unknown) {
                if (sym_opt) |sym| {
                    if (sym.dims.len > 0) {
                        kind = .subscript;
                    } else if (sym.is_external or sym.is_intrinsic or sym.kind == .function) {
                        kind = .call;
                    }
                } else if (ctx.lookupKnownProcedureSig(call.name) != null) {
                    kind = .call;
                }
            }
            if (kind == .call) {
                if (try shape_intrinsics.analyzeIntrinsicBoundsActual(ctx, builder, call, .{
                    .resolveArrayActual = resolveArrayActual,
                    .evalConstIntArg = evalConstIntArg,
                    .analyzeAddressableArrayActual = analyzeAddressableArrayActual,
                    .analyzeKnownArrayProcedureComponentActual = analyzeKnownArrayProcedureComponentActual,
                    .staticIntExprValue = constructors.staticIntExprValue,
                })) |actual| break :blk actual;
                if (try analyzeElementalArrayFunctionActual(ctx, builder, call)) |actual| break :blk actual;
                if (try analyzeKnownArrayFunctionActual(ctx, builder, call)) |actual| break :blk actual;
                break :blk null;
            }
            const sym = sym_opt orelse break :blk null;
            if (sym.dims.len == 0 or call.args.len != sym.dims.len) break :blk null;
            if (try analyzeVectorSubscriptActual(ctx, builder, sym, call)) |actual| break :blk actual;

            var section_rank: usize = 0;
            for (call.args) |arg| {
                if (arg.* == .dim_range) section_rank += 1;
            }
            if (section_rank == 0) break :blk null;

            const extents = try ctx.allocator.alloc(ValueRef, section_rank);
            const multipliers = try ctx.allocator.alloc(ValueRef, section_rank);
            var out_idx: usize = 0;
            for (call.args, 0..) |arg, idx| {
                if (arg.* != .dim_range) continue;
                const range = arg.dim_range;
                const lower = if (range.lower) |lower_expr|
                    try emitIndexI64(ctx, builder, lower_expr)
                else
                    try memory.emitSymbolDimLower(ctx, builder, sym, idx);
                const upper = if (range.stride == null and isFullSectionUpper(range))
                    (try staticSymbolDimExtentI64(ctx, sym, idx)) orelse try emitSectionUpperI64(ctx, builder, sym, idx, range)
                else
                    try emitSectionUpperI64(ctx, builder, sym, idx, range);
                const step = if (range.stride) |step_expr|
                    try emitIndexI64(ctx, builder, step_expr)
                else
                    i64Const(ctx, 1);

                extents[out_idx] = foldSectionCountI64(ctx, lower, upper, step) orelse
                    try emitTripletCountI64(ctx, builder, lower, upper, step);
                const sym_multiplier = try memory.emitSymbolDimMultiplier(ctx, builder, sym, idx);
                multipliers[out_idx] = try emitMulI64(ctx, builder, sym_multiplier, step);
                out_idx += 1;
            }
            const address_scale = try actualAddressScaleForSymbol(ctx, builder, call.name, sym);
            const elem_ty = common.symbolElementIRType(sym, ctx.options.target_layout);
            break :blk try validatedArrayActual(.{
                .base_ptr = try emitSectionBasePtr(ctx, builder, sym, call),
                .elem_ty = elem_ty,
                .extents = extents,
                .multipliers = multipliers,
                .address_scale = address_scale,
                .character_len = if (sym.isCharacter() and elem_ty == .i8) address_scale else null,
                .storage = .direct,
                .contiguous = false,
            });
        },
        .component => |comp| blk: {
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse break :blk null;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse break :blk null;
            if (component.procedure) {
                if (!comp.has_parens) break :blk null;
                if (try analyzeKnownArrayProcedureComponentActual(ctx, builder, comp, component)) |actual| break :blk actual;
                break :blk null;
            }
            if (try analyzeAddressableDataComponentArrayActual(ctx, builder, comp, component)) |actual| break :blk actual;
            break :blk null;
        },
        .substring => |sub| blk: {
            if (try substrings.lowerSubstringArraySectionToCall(ctx, sub)) |lowered_call| {
                var call_expr = ast.Expr{ .call_or_subscript = lowered_call };
                try ctx.ref_kinds.put(@as(usize, @intFromPtr(&call_expr)), .subscript);
                break :blk try analyzeAddressableArrayActual(ctx, builder, &call_expr);
            }
            if (try substrings.materializeCharacterSubstringSectionActual(ctx, builder, sub, .{
                .analyzeAddressableArrayActual = analyzeAddressableArrayActual,
                .emitIndexI64 = emitIndexI64,
                .emitSubI64 = emitSubI64,
                .emitExtentProductI64 = emitExtentProductI64,
                .emitHeapArrayTempPointerScaled = emitHeapArrayTempPointerScaled,
                .emitContiguousMultipliers = emitContiguousMultipliers,
                .emitArrayActualElementPtr = emitArrayActualElementPtr,
                .emitAddI64 = emitAddI64,
                .emitMaybeFreeOwnedArrayActual = emitMaybeFreeOwnedArrayActual,
                .i64Const = i64Const,
            })) |actual| break :blk actual;
            break :blk null;
        },
        else => null,
    };
}

fn analyzeAddressableDataComponentArrayActual(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
) !?ArrayActualPlan {
    return components.analyzeAddressableDataComponentArrayActual(ctx, builder, comp, component, .{
        .resolveArrayActual = resolveArrayActual,
    });
}

const VectorSubscriptArg = union(enum) {
    scalar: *Expr,
    vector: ArrayActualPlan,
};

fn analyzeVectorSubscriptActual(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    call: ast.CallOrSubscript,
) !?ArrayActualPlan {
    var vector_rank: usize = 0;
    for (call.args) |arg| {
        if (arg.* == .dim_range) return null;
        if (isArrayValuedExpr(ctx, arg)) vector_rank += 1;
    }
    if (vector_rank == 0) return null;

    const args = try ctx.allocator.alloc(VectorSubscriptArg, call.args.len);
    const extents = try ctx.allocator.alloc(ValueRef, vector_rank);
    var out_idx: usize = 0;
    for (call.args, 0..) |arg, idx| {
        if (!isArrayValuedExpr(ctx, arg)) {
            args[idx] = .{ .scalar = arg };
            continue;
        }
        const vector_actual = (try resolveVectorSubscriptArgActual(ctx, builder, arg)) orelse return null;
        try vector_actual.validate();
        if (vector_actual.extents.len != 1) return null;
        extents[out_idx] = vector_actual.extents[0];
        out_idx += 1;
        args[idx] = .{ .vector = vector_actual };
    }

    const elem_ty = common.symbolElementIRType(sym, ctx.options.target_layout);
    const elem_count = try emitExtentProductI64(ctx, builder, extents);
    const dst_ptr = try emitHeapArrayTempPointer(ctx, builder, elem_ty, elem_count);
    const multipliers = try emitContiguousMultipliers(ctx, builder, extents);
    try emitVectorSubscriptMaterializationLoop(ctx, builder, sym, args, extents, dst_ptr, elem_ty, elem_count);

    for (args) |arg| {
        switch (arg) {
            .vector => |actual| try emitMaybeFreeOwnedArrayActual(ctx, builder, actual),
            .scalar => {},
        }
    }

    return .{
        .base_ptr = dst_ptr,
        .elem_ty = elem_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = try actualAddressScaleForSymbol(ctx, builder, call.name, sym),
        .storage = .materialized_temp,
        .owned_heap_ptr = dst_ptr,
        .contiguous = true,
    };
}

fn resolveVectorSubscriptArgActual(ctx: *Context, builder: anytype, expr: *Expr) !?ArrayActualPlan {
    if (try resolveArrayActual(ctx, builder, expr)) |actual| return actual;
    const flat_items = try flatten_core.flattenArrayValuedExprItems(ctx, expr) orelse return null;
    if (flat_items.len == 0) return null;

    const elem_ty = try casting.exprType(ctx, flat_items[0]);
    if (!isMaterializableArrayElementType(elem_ty)) return null;
    const base_ptr = try emitHeapArrayTempPointer(ctx, builder, elem_ty, i64Const(ctx, @intCast(flat_items.len)));
    for (flat_items, 0..) |item, idx| {
        const value = try dispatch.emitExpr(ctx, builder, item);
        const coerced = if (value.ty == elem_ty) value else try casting.coerce(ctx, builder, value, elem_ty);
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, elem_ty, base_ptr, i64Const(ctx, @intCast(idx)));
        try builder.store(coerced, .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true });
    }

    const extents = try ctx.allocator.alloc(ValueRef, 1);
    extents[0] = i64Const(ctx, @intCast(flat_items.len));
    const multipliers = try ctx.allocator.alloc(ValueRef, 1);
    multipliers[0] = i64Const(ctx, 1);
    return .{
        .base_ptr = base_ptr,
        .elem_ty = elem_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = i64Const(ctx, 1),
        .storage = .materialized_temp,
        .owned_heap_ptr = base_ptr,
        .contiguous = true,
    };
}

fn emitVectorSubscriptMaterializationLoop(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    args: []const VectorSubscriptArg,
    result_extents: []const ValueRef,
    dst_ptr: ValueRef,
    elem_ty: IRType,
    elem_count: ValueRef,
) !void {
    var base_ptr = try ctx.getPointer(sym.name);
    if (sym.is_pointer) {
        const loaded_name = try ctx.nextTemp();
        try builder.load(loaded_name, .ptr, base_ptr);
        base_ptr = .{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
    }

    const loop_preheader = try ctx.nextLabel("vector_subscript_preheader");
    const loop_body = try ctx.nextLabel("vector_subscript_body");
    const loop_exit = try ctx.nextLabel("vector_subscript_exit");
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(i64Const(ctx, 0), idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, elem_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    const src_elem_ptr = try emitVectorSubscriptSourcePtr(ctx, builder, sym, base_ptr, elem_ty, args, result_extents, idx_val);
    const src_val_name = try ctx.nextTemp();
    try builder.load(src_val_name, elem_ty, src_elem_ptr);
    const dst_elem_ptr_name = try ctx.nextTemp();
    try builder.gep(dst_elem_ptr_name, elem_ty, dst_ptr, idx_val);
    try builder.store(.{ .name = src_val_name, .ty = elem_ty, .is_ptr = false }, .{ .name = dst_elem_ptr_name, .ty = .ptr, .is_ptr = true });

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, i64Const(ctx, 1));
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
}

fn emitVectorSubscriptSourcePtr(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    base_ptr: ValueRef,
    elem_ty: IRType,
    args: []const VectorSubscriptArg,
    result_extents: []const ValueRef,
    linear_idx: ValueRef,
) !ValueRef {
    var remaining = linear_idx;
    var vector_dim_idx: usize = 0;
    var offset = i64Const(ctx, 0);

    for (args, 0..) |arg, src_dim_idx| {
        const subscript = switch (arg) {
            .scalar => |expr| try emitIndexI64(ctx, builder, expr),
            .vector => |actual| blk: {
                const coord = if (vector_dim_idx + 1 == result_extents.len)
                    remaining
                else blk2: {
                    const coord_tmp = try ctx.nextTemp();
                    try builder.binary(coord_tmp, "srem", .i64, remaining, result_extents[vector_dim_idx]);
                    const next_remaining_tmp = try ctx.nextTemp();
                    try builder.binary(next_remaining_tmp, "sdiv", .i64, remaining, result_extents[vector_dim_idx]);
                    remaining = .{ .name = next_remaining_tmp, .ty = .i64, .is_ptr = false };
                    break :blk2 ValueRef{ .name = coord_tmp, .ty = .i64, .is_ptr = false };
                };
                vector_dim_idx += 1;
                var value = try emitArrayActualElement(ctx, builder, coord, actual);
                if (value.ty != .i64) value = try casting.coerce(ctx, builder, value, .i64);
                break :blk value;
            },
        };
        const lb = try memory.emitSymbolDimLower(ctx, builder, sym, src_dim_idx);
        const idx_adj = try emitSubI64(ctx, builder, subscript, lb);
        const stride = try memory.emitSymbolDimMultiplier(ctx, builder, sym, src_dim_idx);
        const term = try emitMulI64(ctx, builder, idx_adj, stride);
        offset = try emitAddI64(ctx, builder, offset, term);
    }

    if (sym.isCharacter()) {
        offset = try emitMulI64(ctx, builder, offset, try actualAddressScaleForSymbol(ctx, builder, sym.name, sym));
    }
    const ptr_name = try ctx.nextTemp();
    try builder.gep(ptr_name, elem_ty, base_ptr, offset);
    return .{ .name = ptr_name, .ty = .ptr, .is_ptr = true };
}

fn analyzeKnownArrayFunctionActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
) !?ArrayActualPlan {
    return analysis_dispatch.analyzeKnownArrayFunctionActual(ctx, builder, call, .{
        .resolveArrayActual = resolveArrayActual,
        .emitRequireSameArrayShape = emitRequireSameArrayShape,
        .emitExtentProductI64 = emitExtentProductI64,
        .emitHeapArrayTempPointer = emitHeapArrayTempPointer,
        .emitHeapArrayTempPointerScaled = emitHeapArrayTempPointerScaled,
        .emitContiguousMultipliers = emitContiguousMultipliers,
        .emitOwnedHeapArgFrees = emitOwnedHeapArgFrees,
        .emitMaybeFreeOwnedArrayActual = emitMaybeFreeOwnedArrayActual,
        .emitArrayActualElement = emitArrayActualElement,
        .materializeKnownActualDescriptor = materializeKnownActualDescriptor,
        .materializeActualDescriptor = materializeActualDescriptor,
        .emitCharacterLengthArg = emitCharacterLengthArg,
        .emitMulI64 = emitMulI64,
        .emitAddI64 = emitAddI64,
        .emitSubI64 = emitSubI64,
        .i64Const = i64Const,
    });
}

fn analyzeElementalArrayFunctionActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
) !?ArrayActualPlan {
    return analysis_dispatch.analyzeElementalArrayFunctionActual(ctx, builder, call, .{
        .resolveArrayActual = resolveArrayActual,
        .emitRequireSameArrayShape = emitRequireSameArrayShape,
        .emitExtentProductI64 = emitExtentProductI64,
        .emitHeapArrayTempPointer = emitHeapArrayTempPointer,
        .emitContiguousMultipliers = emitContiguousMultipliers,
        .emitMaybeFreeOwnedArrayActual = emitMaybeFreeOwnedArrayActual,
        .emitArrayActualElement = emitArrayActualElement,
        .emitMulI64 = emitMulI64,
        .emitAddI64 = emitAddI64,
        .emitSubI64 = emitSubI64,
        .i64Const = i64Const,
    });
}

fn analyzeKnownArrayProcedureComponentActual(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
) !?ArrayActualPlan {
    return analysis_dispatch.analyzeKnownArrayProcedureComponentActual(ctx, builder, comp, component, .{
        .resolveArrayActual = resolveArrayActual,
        .emitExtentProductI64 = emitExtentProductI64,
        .emitHeapArrayTempPointer = emitHeapArrayTempPointer,
        .emitHeapArrayTempPointerScaled = emitHeapArrayTempPointerScaled,
        .emitContiguousMultipliers = emitContiguousMultipliers,
        .emitOwnedHeapArgFrees = emitOwnedHeapArgFrees,
        .materializeKnownActualDescriptor = materializeKnownActualDescriptor,
        .materializeActualDescriptor = materializeActualDescriptor,
        .emitCharacterLengthArg = emitCharacterLengthArg,
        .emitMulI64 = emitMulI64,
        .emitAddI64 = emitAddI64,
        .emitSubI64 = emitSubI64,
        .i64Const = i64Const,
    });
}

pub fn resolveArrayActual(ctx: *Context, builder: anytype, expr: *Expr) anyerror!?ArrayActualPlan {
    if (expr.* == .call_or_subscript and
        (std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "lbound") or std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "ubound")))
    {
        if (try shape_intrinsics.analyzeIntrinsicBoundsActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .evalConstIntArg = evalConstIntArg,
            .analyzeAddressableArrayActual = analyzeAddressableArrayActual,
            .analyzeKnownArrayProcedureComponentActual = analyzeKnownArrayProcedureComponentActual,
            .staticIntExprValue = constructors.staticIntExprValue,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "matmul")) {
        if (try matmul_intrinsics.analyzeIntrinsicMatmulActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
        })) |actual| return try validatedArrayActual(actual);
    }
    if (expr.* == .call_or_subscript) {
        if (try bitwise_intrinsics.analyzeElementalBitBinaryActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .emitRequireSameArrayShape = emitRequireSameArrayShape,
        })) |actual| return try validatedArrayActual(actual);
    }
    if (try analyzeAddressableArrayActual(ctx, builder, expr)) |actual| return try validatedArrayActual(actual);
    if (expr.* == .array_constructor) {
        if (try analysis_dispatch.analyzeSingleItemArrayConstructorActual(ctx, builder, expr.array_constructor, .{
            .resolveArrayActual = resolveArrayActual,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
        if (try constructors.analyzeStaticZeroSizedArrayConstructorActual(ctx, builder, expr.array_constructor)) |actual| {
            return try validatedArrayActual(actual);
        }
        if (try constructors.analyzeStaticMaterializedArrayConstructorActual(ctx, builder, expr.array_constructor)) |actual| {
            return try validatedArrayActual(actual);
        }
        if (try constructors.analyzeRuntimeGeneratedArrayConstructorActual(ctx, builder, expr.array_constructor)) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "merge")) {
        if (try reductions_intrinsics.analyzeIntrinsicMergeActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .emitRequireSameArrayShape = emitRequireSameArrayShape,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and
        (std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "sum") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "product") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "maxval") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "minval") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "any") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "all") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "norm2") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "parity") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "iall") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "iany") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "iparity")))
    {
        if (try reductions_intrinsics.analyzeIntrinsicDimReductionActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .evalConstIntArg = evalConstIntArg,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "count")) {
        if (try reductions_intrinsics.analyzeIntrinsicCountDimActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .evalConstIntArg = evalConstIntArg,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and
        (std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "minloc") or std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "maxloc")))
    {
        if (try minmax_intrinsics.analyzeIntrinsicMinMaxLocActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .evalConstIntArg = evalConstIntArg,
            .emitRequireSameArrayShape = emitRequireSameArrayShape,
        })) |actual| return try validatedArrayActual(actual);
    }
    if (expr.* == .call_or_subscript and
        (std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "cshift") or
            std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "eoshift")))
    {
        // CSHIFT/EOSHIFT are materialized: the result is a shifted copy, not a
        // view of ARRAY. An unsupported element type stays unsupported instead
        // of silently handing ARRAY back (that produced false passes).
        const actual = (try shift_intrinsics.analyzeIntrinsicShiftActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
        })) orelse return null;
        return try validatedArrayActual(actual);
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "pack")) {
        const call_expr = expr.call_or_subscript;
        if (call_expr.args.len >= 2 and call_expr.args.len <= 3) {
            if (try resolveArrayActual(ctx, builder, call_expr.args[0])) |actual| {
                return try validatedArrayActual(actual);
            }
        }
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "reshape")) {
        if (try shape_intrinsics.analyzeIntrinsicReshapeActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .analyzeAddressableArrayActual = analyzeAddressableArrayActual,
            .analyzeKnownArrayProcedureComponentActual = analyzeKnownArrayProcedureComponentActual,
            .staticIntExprValue = constructors.staticIntExprValue,
            .evalConstIntArg = evalConstIntArg,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "transpose")) {
        if (try shape_intrinsics.analyzeIntrinsicTransposeActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and std.ascii.eqlIgnoreCase(expr.call_or_subscript.name, "transfer")) {
        if (try transfer_intrinsics.analyzeIntrinsicTransferActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
        return null;
    }
    if (expr.* == .call_or_subscript) {
        if (try elemental_search_intrinsics.analyzeElementalSearchArrayActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .emitRequireSameArrayShape = emitRequireSameArrayShape,
            .emitOwnedHeapActualFree = emitOwnedHeapActualFree,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
        if (try elemental_char_intrinsics.analyzeElementalCharCodeArrayActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .emitArrayActualElement = emitArrayActualElement,
            .emitOwnedHeapActualFree = emitOwnedHeapActualFree,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
        if (try numeric_unary_intrinsics.analyzeElementalUnaryFloatIntrinsicActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
            .emitArrayActualElement = emitArrayActualElement,
            .emitOwnedHeapActualFree = emitOwnedHeapActualFree,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
    }
    if (expr.* == .call_or_subscript and isIntrinsicArrayConversionArg(ctx, expr.call_or_subscript)) {
        if (try transfer_intrinsics.analyzeIntrinsicConversionActual(ctx, builder, expr.call_or_subscript, .{
            .resolveArrayActual = resolveArrayActual,
        })) |actual| {
            return try validatedArrayActual(actual);
        }
        return null;
    }
    if (try emitMaterializedArrayExprActual(ctx, builder, expr)) |materialized| {
        const actual = materialized.descriptor_actual orelse return null;
        return try validatedArrayActual(actual);
    }
    return null;
}

pub const emitCharacterArrayElementPlan = array_actuals_support.emitCharacterArrayElementPlan;

// Array constructor and symbol-dimension helpers now live in array_actuals/constructors.zig.
pub fn shapeSubjectExtents(ctx: *Context, builder: anytype, expr_node: *Expr) !?[]ValueRef {
    return runtime_utils.shapeSubjectExtents(ctx, builder, expr_node, .{
        .resolveArrayActual = resolveArrayActual,
        .analyzeAddressableArrayActual = analyzeAddressableArrayActual,
        .analyzeKnownArrayProcedureComponentActual = analyzeKnownArrayProcedureComponentActual,
    });
}
pub const emitOwnedHeapArgFrees = runtime_utils.emitOwnedHeapArgFrees;
pub const isCharacterActualArg = runtime_utils.isCharacterActualArg;
pub const emitCharacterLengthArg = runtime_utils.emitCharacterLengthArg;
pub const allocaCharBuffer = runtime_utils.allocaCharBuffer;
pub fn emitIntrinsicArrayConversionArgPointer(ctx: *Context, builder: anytype, call: ast.CallOrSubscript) !ArgPointerResult {
    return runtime_utils.emitIntrinsicArrayConversionArgPointer(ctx, builder, call, .{
        .resolveArrayActual = resolveArrayActual,
    });
}

pub const emitMulI64 = array_actuals_support.emitMulI64;
const emitAddI64 = array_actuals_support.emitAddI64;
const emitSubI64 = array_actuals_support.emitSubI64;
pub const emitSectionBasePtr = array_actuals_support.emitSectionBasePtr;
const emitSectionUpperI64 = array_actuals_support.emitSectionUpperI64;
const emitTripletCountI64 = array_actuals_support.emitTripletCountI64;
pub const emitRequireEqualI64 = array_actuals_support.emitRequireEqualI64;
pub const emitExtentProductI64 = array_actuals_support.emitExtentProductI64;
const emitContiguousMultipliers = array_actuals_support.emitContiguousMultipliers;
const emitSymbolDimExtents = constructors.emitSymbolDimExtents;
const emitSymbolDimMultipliers = constructors.emitSymbolDimMultipliers;
const emitIntrinsicArrayConversionLoop = array_actuals_support.emitIntrinsicArrayConversionLoop;
const emitMemcpyBytes = array_actuals_support.emitMemcpyBytes;
const emitMemsetByte = array_actuals_support.emitMemsetByte;
const emitMinI64 = array_actuals_support.emitMinI64;
const isNegatableArrayElementType = array_actuals_support.isNegatableArrayElementType;
const isMaterializableArrayElementType = array_actuals_support.isMaterializableArrayElementType;
const emitBinaryArrayActualLoop = array_actuals_support.emitBinaryArrayActualLoop;
pub const emitArrayActualElement = array_actuals_support.emitArrayActualElement;
pub const emitArrayActualElementPtr = array_actuals_support.emitArrayActualElementPtr;
const emitNegatedArrayActualLoop = array_actuals_support.emitNegatedArrayActualLoop;
const actualAddressScaleForSymbol = array_actuals_support.actualAddressScaleForSymbol;
pub const isIntrinsicArrayConversionArg = array_actuals_support.isIntrinsicArrayConversionArg;
pub const unpackComplexF32Return = array_actuals_support.unpackComplexF32Return;
const evalConstIntArg = analysis_dispatch.evalConstIntArg;
const emitIndexI64 = array_actuals_support.emitIndexI64;
const isArrayValuedExpr = array_actuals_support.isArrayValuedExpr;
const i64Const = array_actuals_support.i64Const;
const i1Const = array_actuals_support.i1Const;
pub const valueRefEquals = array_actuals_support.valueRefEquals;
const emitHeapArrayTempPointer = array_actuals_support.emitHeapArrayTempPointer;
const emitHeapArrayTempPointerScaled = array_actuals_support.emitHeapArrayTempPointerScaled;
const emitHeapAllocBytes = array_actuals_support.emitHeapAllocBytes;
const emitMaybeFreeOwnedArrayActual = array_actuals_support.emitMaybeFreeOwnedArrayActual;
pub const emitOwnedHeapActualFree = array_actuals_support.emitOwnedHeapActualFree;

fn staticSymbolDimExtentI64(ctx: *Context, sym: anytype, dim_index: usize) !?ValueRef {
    if (sym.is_allocatable or sym.is_pointer) return null;
    if (sym.dims.len <= dim_index) return null;
    const dim_expr = sym.dims[dim_index];
    if (dim_expr.* != .literal) return null;
    if (dim_expr.literal.kind != .integer) return null;
    const value = std.fmt.parseInt(i64, dim_expr.literal.text, 10) catch return null;
    if (value <= 0) return null;
    return i64Const(ctx, value);
}

fn foldSectionCountI64(ctx: *Context, lower: ValueRef, upper: ValueRef, step: ValueRef) ?ValueRef {
    if (lower.is_ptr or upper.is_ptr or step.is_ptr) return null;
    const lower_value = std.fmt.parseInt(i64, lower.name, 10) catch return null;
    const upper_value = std.fmt.parseInt(i64, upper.name, 10) catch return null;
    const step_value = std.fmt.parseInt(i64, step.name, 10) catch return null;
    if (step_value <= 0) return null;
    if (upper_value < lower_value) return i64Const(ctx, 0);
    return i64Const(ctx, @divFloor(upper_value - lower_value, step_value) + 1);
}
fn isFullSectionUpper(range: ast.DimRange) bool {
    if (range.assumed_shape) return true;
    return range.upper.* == .literal and range.upper.literal.kind == .assumed_size;
}
