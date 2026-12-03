const ast = @import("../../../../../input.zig");
const context = @import("../../../context/mod.zig");
const memory = @import("../../memory.zig");
const casting = @import("../../casting.zig");
const llvm_types = @import("../../../../types.zig");
const shared = @import("../shared.zig");
const support = @import("../array_actuals_support.zig");

const Context = shared.Context;
const ValueRef = shared.ValueRef;
const ArrayActualPlan = shared.ArrayActualPlan;
const validatedArrayActual = shared.validatedArrayActual;

pub fn analyzeAddressableDataComponentArrayActual(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
    comptime hooks: anytype,
) !?ArrayActualPlan {
    if (component.dims.len == 0) {
        if (component.pointer or component.allocatable or component.type_spec.lowered_kind == .derived) return null;
        if (comp.has_parens or comp.args.len != 0) return null;

        const projected_view = try memory.emitProjectedComponentArrayView(ctx, builder, comp) orelse return null;
        const base_actual = (try hooks.resolveArrayActual(ctx, builder, comp.base)) orelse return null;
        if (!support.valueRefEquals(base_actual.address_scale, support.i64Const(ctx, 1))) return null;

        const elem_size = support.byteSizeForIRType(projected_view.elem_ty);
        if (elem_size == 0 or projected_view.stride_bytes == 0 or projected_view.stride_bytes % elem_size != 0) return null;
        const projected_scale: i64 = @intCast(projected_view.stride_bytes / elem_size);
        const character_len = try componentCharacterLenI64(ctx, builder, comp, component);
        if (component.type_spec.lowered_kind == .character and character_len == null) return null;
        // ponytail: admit padded projected CHARACTER records after every array consumer uses character_len instead of address_scale.
        if (character_len) |len| {
            if (!support.valueRefEquals(len, support.i64Const(ctx, projected_scale))) return null;
        }
        const contiguous_scale = if (character_len) |len|
            support.valueRefEquals(len, support.i64Const(ctx, projected_scale))
        else
            projected_scale == 1;

        return try validatedArrayActual(.{
            .base_ptr = projected_view.base_ptr,
            .elem_ty = projected_view.elem_ty,
            .extents = base_actual.extents,
            .multipliers = base_actual.multipliers,
            .address_scale = support.i64Const(ctx, projected_scale),
            .character_len = character_len,
            .storage = base_actual.storage,
            .owned_heap_ptr = base_actual.owned_heap_ptr,
            .contiguous = base_actual.contiguous and contiguous_scale,
        });
    }

    const elem_ty = if (component.type_spec.lowered_kind == .character)
        shared.IRType.i8
    else
        llvm_types.typeFromKindWithLayout(component.type_spec.lowered_kind, ctx.options.target_layout);
    const character_len = try componentCharacterLenI64(ctx, builder, comp, component);
    if (component.type_spec.lowered_kind == .character and character_len == null) return null;
    const address_scale = character_len orelse support.i64Const(ctx, 1);

    if (!(component.pointer or component.allocatable)) {
        if (comp.args.len == 0) {
            if (support.isArrayValuedExpr(ctx, comp.base)) return null;
            const extents = try ctx.allocator.alloc(ValueRef, component.dims.len);
            const multipliers = try ctx.allocator.alloc(ValueRef, component.dims.len);
            for (component.dims, 0..) |dim, idx| {
                extents[idx] = try emitStaticComponentDimExtent(ctx, builder, dim);
                multipliers[idx] = try emitStaticComponentDimMultiplier(ctx, builder, component.dims, idx);
            }
            return .{
                .base_ptr = try emitStaticComponentSectionBasePtr(ctx, builder, comp, component),
                .elem_ty = elem_ty,
                .extents = extents,
                .multipliers = multipliers,
                .address_scale = address_scale,
                .character_len = character_len,
                .storage = .direct,
                .contiguous = true,
            };
        }
        if (comp.args.len != component.dims.len) return null;

        var section_rank: usize = 0;
        for (comp.args) |arg| {
            if (arg.* == .dim_range) section_rank += 1;
        }
        if (section_rank == 0) return null;

        const extents = try ctx.allocator.alloc(ValueRef, section_rank);
        const multipliers = try ctx.allocator.alloc(ValueRef, section_rank);
        var out_idx: usize = 0;
        for (comp.args, 0..) |arg, idx| {
            if (arg.* != .dim_range) continue;
            const range = arg.dim_range;
            const lower = if (range.lower) |lower_expr|
                try support.emitIndexI64(ctx, builder, lower_expr)
            else
                try memory.emitDimLower(ctx, builder, component.dims[idx]);
            const upper = try emitStaticComponentSectionUpperI64(ctx, builder, component, idx, range);
            const step = if (range.stride) |step_expr|
                try support.emitIndexI64(ctx, builder, step_expr)
            else
                support.i64Const(ctx, 1);
            extents[out_idx] = try support.emitTripletCountI64(ctx, builder, lower, upper, step);
            const multiplier = try emitStaticComponentDimMultiplier(ctx, builder, component.dims, idx);
            multipliers[out_idx] = try support.emitMulI64(ctx, builder, multiplier, step);
            out_idx += 1;
        }

        return .{
            .base_ptr = try emitStaticComponentSectionBasePtr(ctx, builder, comp, component),
            .elem_ty = elem_ty,
            .extents = extents,
            .multipliers = multipliers,
            .address_scale = address_scale,
            .character_len = character_len,
            .storage = .direct,
            .contiguous = false,
        };
    }

    if (comp.args.len == 0) {
        return .{
            .base_ptr = try memory.emitLoadedComponentDataPtr(ctx, builder, comp),
            .elem_ty = elem_ty,
            .extents = try support.emitComponentDimExtents(ctx, builder, comp, component.dims.len),
            .multipliers = try support.emitComponentDimMultipliers(ctx, builder, comp, component.dims.len),
            .address_scale = address_scale,
            .character_len = character_len,
            .storage = .direct,
            .contiguous = true,
        };
    }
    if (comp.args.len != component.dims.len) return null;

    var section_rank: usize = 0;
    for (comp.args) |arg| {
        if (arg.* == .dim_range) section_rank += 1;
    }
    if (section_rank == 0) return null;

    const extents = try ctx.allocator.alloc(ValueRef, section_rank);
    const multipliers = try ctx.allocator.alloc(ValueRef, section_rank);
    var out_idx: usize = 0;
    for (comp.args, 0..) |arg, idx| {
        if (arg.* != .dim_range) continue;
        const range = arg.dim_range;
        const lower = if (range.lower) |lower_expr|
            try support.emitIndexI64(ctx, builder, lower_expr)
        else
            try memory.emitComponentDimLower(ctx, builder, comp, idx);
        const upper = try support.emitComponentSectionUpperI64(ctx, builder, comp, idx, range);
        const step = if (range.stride) |step_expr|
            try support.emitIndexI64(ctx, builder, step_expr)
        else
            support.i64Const(ctx, 1);
        extents[out_idx] = try support.emitTripletCountI64(ctx, builder, lower, upper, step);
        const multiplier = try memory.emitComponentDimMultiplier(ctx, builder, comp, idx);
        multipliers[out_idx] = try support.emitMulI64(ctx, builder, multiplier, step);
        out_idx += 1;
    }

    return .{
        .base_ptr = if (character_len) |len|
            try emitCharacterComponentSectionBasePtr(ctx, builder, comp, len)
        else
            try support.emitComponentSectionBasePtr(ctx, builder, comp),
        .elem_ty = elem_ty,
        .extents = extents,
        .multipliers = multipliers,
        .address_scale = address_scale,
        .character_len = character_len,
        .storage = .direct,
        .contiguous = false,
    };
}

fn componentCharacterLenI64(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
) !?ValueRef {
    if (component.type_spec.lowered_kind != .character) return null;
    if (component.type_spec.char_len) |char_len| return support.i64Const(ctx, @intCast(char_len));
    if (!(component.pointer or component.allocatable)) return null;

    const len_ptr = try memory.emitComponentCharacterLenPtr(ctx, builder, comp);
    const len_name = try ctx.nextTemp();
    try builder.load(len_name, .i64, len_ptr);
    return .{ .name = len_name, .ty = .i64, .is_ptr = false };
}

fn emitCharacterComponentSectionBasePtr(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    character_len: ValueRef,
) !ValueRef {
    var offset = support.i64Const(ctx, 0);
    for (comp.args, 0..) |arg, idx| {
        const idx_val = if (arg.* == .dim_range)
            if (arg.dim_range.lower) |lower_expr|
                try support.emitIndexI64(ctx, builder, lower_expr)
            else
                try memory.emitComponentDimLower(ctx, builder, comp, idx)
        else
            try support.emitIndexI64(ctx, builder, arg);
        const lower = try memory.emitComponentDimLower(ctx, builder, comp, idx);
        const idx_adj = try support.emitSubI64(ctx, builder, idx_val, lower);
        const stride = try memory.emitComponentDimMultiplier(ctx, builder, comp, idx);
        offset = try support.emitAddI64(ctx, builder, offset, try support.emitMulI64(ctx, builder, idx_adj, stride));
    }
    offset = try support.emitMulI64(ctx, builder, offset, character_len);
    const base_ptr = try memory.emitLoadedComponentDataPtr(ctx, builder, comp);
    const gep_name = try ctx.nextTemp();
    try builder.gep(gep_name, .i8, base_ptr, offset);
    return .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
}

fn emitStaticComponentSectionUpperI64(
    ctx: *Context,
    builder: anytype,
    component: context.DerivedComponentLayout,
    dim_index: usize,
    range: ast.DimRange,
) !ValueRef {
    if (range.assumed_shape or (range.upper.* == .literal and range.upper.literal.kind == .assumed_size)) {
        const lower = try memory.emitDimLower(ctx, builder, component.dims[dim_index]);
        const extent = try emitStaticComponentDimExtent(ctx, builder, component.dims[dim_index]);
        return try support.emitAddI64(ctx, builder, lower, try support.emitSubI64(ctx, builder, extent, support.i64Const(ctx, 1)));
    }
    return support.emitIndexI64(ctx, builder, range.upper);
}

fn emitStaticComponentDimExtent(ctx: *Context, builder: anytype, dim: *ast.Expr) !ValueRef {
    var extent = try memory.emitDimValue(ctx, builder, dim);
    if (extent.ty != .i64) extent = try casting.coerce(ctx, builder, extent, .i64);
    return extent;
}

fn emitStaticComponentDimMultiplier(
    ctx: *Context,
    builder: anytype,
    dims: []*ast.Expr,
    dim_index: usize,
) !ValueRef {
    var stride = support.i64Const(ctx, 1);
    var idx: usize = 0;
    while (idx < dim_index) : (idx += 1) {
        stride = try support.emitMulI64(ctx, builder, stride, try emitStaticComponentDimExtent(ctx, builder, dims[idx]));
    }
    return stride;
}

fn emitStaticComponentSectionBasePtr(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
) !ValueRef {
    var offset = support.i64Const(ctx, 0);
    for (comp.args, 0..) |arg, idx| {
        const idx_val = if (arg.* == .dim_range)
            if (arg.dim_range.lower) |lower_expr|
                try support.emitIndexI64(ctx, builder, lower_expr)
            else
                try memory.emitDimLower(ctx, builder, component.dims[idx])
        else
            try support.emitIndexI64(ctx, builder, arg);
        const lower = try memory.emitDimLower(ctx, builder, component.dims[idx]);
        const idx_adj = try support.emitSubI64(ctx, builder, idx_val, lower);
        const stride = try emitStaticComponentDimMultiplier(ctx, builder, component.dims, idx);
        offset = try support.emitAddI64(ctx, builder, offset, try support.emitMulI64(ctx, builder, idx_adj, stride));
    }
    if (component.elem_size != 1) {
        offset = try support.emitMulI64(ctx, builder, offset, support.i64Const(ctx, @intCast(component.elem_size)));
    }
    const base_ptr = try memory.emitComponentStoragePtr(ctx, builder, comp);
    const gep_name = try ctx.nextTemp();
    try builder.gep(gep_name, .i8, base_ptr, offset);
    return .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
}
