// Structure-constructor and procedure-component emission helpers for the
// expression dispatch core. Extracted from core.zig to keep that file inside
// the architecture line budget; the function bodies are unchanged.
const std = @import("std");
const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const llvm_types = @import("../../../types.zig");
const common = @import("../../common.zig");
const context = @import("../../context/mod.zig");
const declarator_initializers = @import("../../context/support/declarator_initializers.zig");
const procedure_pass = @import("../../../../../common/procedure_pass.zig");

const binary = @import("../binary.zig");
const call = @import("../call/mod.zig");
const casting = @import("../casting.zig");
const memory = @import("../memory.zig");
const character_buffers = @import("../../../shared/character_buffers.zig");

const character = @import("character.zig");
const component_defaults = @import("component_defaults.zig");
const int_eval = @import("int_eval.zig");
const shared = @import("shared.zig");

const core = @import("core.zig");
const emitExpr = core.emitExpr;

const Expr = shared.Expr;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

pub fn emitProcedureComponentCall(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
) !ValueRef {
    const proc_sig = component.procedure_sig orelse return error.UnknownSymbol;
    if (proc_sig.kind != .function) return error.InvalidExpression;

    const actuals = try buildProcedureComponentActuals(ctx, comp, component, proc_sig);
    defer ctx.allocator.free(actuals);

    const slot_ptr = try memory.emitComponentStoragePtr(ctx, builder, .{
        .base = comp.base,
        .name = comp.name,
        .args = &.{},
        .has_parens = false,
    });
    const fn_ptr_name = try ctx.nextTemp();
    try builder.load(fn_ptr_name, .ptr, slot_ptr);
    const fn_ptr = ValueRef{ .name = fn_ptr_name, .ty = .ptr, .is_ptr = false };

    const result_spec = component.procedure_sig.?.result_type_spec orelse component.type_spec;
    if (result_spec.lowered_kind == .character) {
        const result_len = result_spec.char_len orelse return error.NonConstantCharacterLength;
        const ptr = try call.emitIndirectCharacterCall(ctx, builder, fn_ptr, result_len, actuals);
        return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
    }

    const ret_ty: ir.IRType = if (proc_sig.is_pointer or proc_sig.result_rank != 0 or proc_sig.result_allocatable)
        .ptr
    else if (result_spec.lowered_kind == .derived)
        .ptr
    else
        ctx.typeFromKind(result_spec.lowered_kind);
    return call.emitIndirectCall(ctx, builder, fn_ptr, ret_ty, actuals, false);
}

fn buildProcedureComponentActuals(
    ctx: *Context,
    comp: ast.ComponentExpr,
    component: context.DerivedComponentLayout,
    proc_sig: ast.sema.KnownProcedureSig,
) ![]*Expr {
    const extra: usize = if (component.procedure_nopass) 0 else 1;
    const actuals = try ctx.allocator.alloc(*Expr, comp.args.len + extra);
    const pass_idx = if (component.procedure_nopass) null else procedure_pass.procedurePassArgIndex(proc_sig.args, component.procedure_pass_name);
    var actual_idx: usize = 0;
    var comp_idx: usize = 0;
    while (actual_idx < actuals.len) : (actual_idx += 1) {
        if (pass_idx != null and actual_idx == pass_idx.?) {
            actuals[actual_idx] = comp.base;
            continue;
        }
        actuals[actual_idx] = comp.args[comp_idx];
        comp_idx += 1;
    }
    return actuals;
}

pub fn isStructureConstructorCall(ctx: *Context, sym: ast.sema.Symbol, ctor_call: ast.CallOrSubscript) bool {
    if (sym.is_intrinsic or sym.is_external) return false;
    if (sym.loweredKind() != .derived) return false;
    const type_name = sym.type_spec.derived_type_name orelse return false;
    if (!std.ascii.eqlIgnoreCase(type_name, ctor_call.name)) return false;
    if (ctx.lookupKnownProcedureSig(ctor_call.name) != null) return false;
    return ctx.findDerivedTypeLayout(type_name) != null;
}

pub fn emitStructureConstructor(
    ctx: *Context,
    builder: anytype,
    call_or_sub: ast.CallOrSubscript,
    sym: ast.sema.Symbol,
) EmitError!ValueRef {
    const type_name = sym.type_spec.derived_type_name orelse return error.UnknownSymbol;
    return emitStructureConstructorByTypeName(ctx, builder, call_or_sub, type_name);
}

pub fn emitStructureConstructorByTypeName(
    ctx: *Context,
    builder: anytype,
    call_or_sub: ast.CallOrSubscript,
    type_name: []const u8,
) EmitError!ValueRef {
    const layout = ctx.findDerivedTypeLayout(type_name) orelse return error.UnknownSymbol;
    const object_name = try ctx.nextTemp();
    if (layout.size <= 1) {
        try builder.alloca(object_name, .i8);
    } else {
        try builder.allocaArray(object_name, .i8, layout.size);
    }
    const object_ptr = ValueRef{ .name = object_name, .ty = .ptr, .is_ptr = true };
    if (call_or_sub.args.len > layout.components.len) return error.InvalidArgumentCount;

    var arg_idx: usize = 0;
    for (layout.components) |component| {
        var component_ptr = object_ptr;
        if (component.offset != 0) {
            const gep_name = try ctx.nextTemp();
            try builder.gep(gep_name, .i8, object_ptr, try ctx.constI64(@intCast(component.offset)));
            component_ptr = .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
        }
        if (arg_idx < call_or_sub.args.len) {
            try emitStructureConstructorComponentStore(ctx, builder, component_ptr, component, call_or_sub.args[arg_idx]);
            arg_idx += 1;
        } else {
            try component_defaults.emitStructureConstructorMissingComponentInit(ctx, builder, component_ptr, component);
        }
    }
    return .{ .name = object_ptr.name, .ty = .ptr, .is_ptr = false };
}

pub fn emitStructureConstructorComponentStore(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    component: context.DerivedComponentLayout,
    value_expr: *Expr,
) EmitError!void {
    if (component.procedure) {
        const proc_ptr = try call.emitArgPointer(ctx, builder, value_expr);
        try builder.store(proc_ptr, component_ptr);
        return;
    }

    if ((component.pointer or component.allocatable) and
        value_expr.* == .call_or_subscript and
        std.ascii.eqlIgnoreCase(value_expr.call_or_subscript.name, "null"))
    {
        try component_defaults.emitStructureConstructorMissingComponentInit(ctx, builder, component_ptr, component);
        return;
    }

    if (component.dims.len != 0 and !component.pointer and !component.allocatable) {
        const expected_count = common.arrayElementCount(ctx.sem, component.dims) catch return error.UnsupportedArrayConstructor;
        var expanded_items: ?[]*Expr = null;
        defer if (expanded_items) |items| ctx.allocator.free(items);
        const items = (try flattenStructureConstructorArrayItems(ctx, value_expr)) orelse blk: {
            if (!isKnownScalarExpr(ctx, value_expr)) return error.UnsupportedArrayConstructor;
            const repeated = try ctx.allocator.alloc(*Expr, expected_count);
            @memset(repeated, value_expr);
            expanded_items = repeated;
            break :blk repeated;
        };
        if (items.len != expected_count) return error.InvalidArgumentCount;

        const scalar_component = context.DerivedComponentLayout{
            .name = component.name,
            .type_spec = component.type_spec,
            .dims = &.{},
            .pointer = false,
            .allocatable = false,
            .offset = 0,
            .elem_size = component.elem_size,
            .size = component.elem_size,
            .alignment = component.alignment,
        };

        for (items, 0..) |item, idx| {
            var elem_ptr = component_ptr;
            if (idx != 0) {
                const gep_name = try ctx.nextTemp();
                try builder.gep(gep_name, .i8, component_ptr, try ctx.constI64(@intCast(idx * component.elem_size)));
                elem_ptr = .{ .name = gep_name, .ty = .ptr, .is_ptr = true };
            }
            try emitStructureConstructorComponentStore(ctx, builder, elem_ptr, scalar_component, item);
        }
        return;
    }

    if (component.allocatable and component.dims.len != 0 and component.type_spec.lowered_kind != .character and component.type_spec.lowered_kind != .derived) {
        try emitStructureConstructorAllocatableArrayComponentStore(ctx, builder, component_ptr, component, value_expr);
        return;
    }

    if (component.allocatable and component.dims.len == 1 and component.type_spec.lowered_kind == .derived) {
        try emitStructureConstructorDerivedArrayComponentStore(ctx, builder, component_ptr, component, value_expr);
        return;
    }

    if (component.type_spec.lowered_kind == .character) {
        if (component.allocatable and component.dims.len != 0 and component.type_spec.char_len != null) {
            try emitStructureConstructorCharacterArrayComponentStore(ctx, builder, component_ptr, component, value_expr);
            return;
        }
        if (component.allocatable and component.type_spec.char_len == null) {
            if (component.dims.len != 0) return error.UnsupportedCharacterArgumentLength;
            try emitStructureConstructorDeferredCharacterAllocatableStore(ctx, builder, component_ptr, value_expr);
            return;
        }
        const plan = (try character.emitCharacterValuePlan(ctx, builder, value_expr)) orelse return error.UnsupportedCharacterArgumentLength;
        try character_buffers.emitCopyCharacterBytesPadded(
            ctx,
            builder,
            component_ptr,
            constI64(ctx, @intCast(component.elem_size)),
            plan.ptr,
            plan.logical_len,
        );
        return;
    }

    const value = try emitExpr(ctx, builder, value_expr);
    if (component.type_spec.lowered_kind == .derived or component.pointer) {
        try builder.store(value, component_ptr);
        return;
    }
    const target_ty = llvm_types.typeFromKindWithLayout(component.type_spec.lowered_kind, ctx.options.target_layout);
    const coerced = if (value.ty == target_ty) value else try casting.coerce(ctx, builder, value, target_ty);
    try builder.store(coerced, component_ptr);
}

fn isKnownScalarExpr(ctx: *Context, expr: *Expr) bool {
    return switch (expr.*) {
        .literal, .complex_literal, .substring => true,
        .identifier => |name| if (ctx.findSymbol(name)) |sym| sym.dims.len == 0 else true,
        .unary => |un| isKnownScalarExpr(ctx, un.expr),
        .binary => |bin| isKnownScalarExpr(ctx, bin.left) and isKnownScalarExpr(ctx, bin.right),
        .call_or_subscript => |call_expr| if (ctx.findSymbol(call_expr.name)) |sym|
            sym.dims.len == 0 or (call_expr.args.len == sym.dims.len and argsAreScalarSubscripts(call_expr.args))
        else
            true,
        .component => |comp| blk: {
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse break :blk false;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse break :blk false;
            break :blk component.dims.len == 0 or (comp.args.len == component.dims.len and argsAreScalarSubscripts(comp.args));
        },
        .array_constructor, .dim_range, .implied_do => false,
    };
}

fn argsAreScalarSubscripts(args: []*Expr) bool {
    for (args) |arg| if (arg.* == .dim_range) return false;
    return true;
}

/// `class/type(T), allocatable :: c(:)` initialized from an array constructor:
/// allocate one element per item and copy the constructed object into it.
fn emitStructureConstructorDerivedArrayComponentStore(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    component: context.DerivedComponentLayout,
    value_expr: *Expr,
) EmitError!void {
    const items = try flattenStructureConstructorArrayItems(ctx, value_expr) orelse return error.UnsupportedArrayConstructor;
    const elem_size = component.elem_size;
    const count = constI64(ctx, @intCast(items.len));
    const alloc_count = if (items.len == 0) constI64(ctx, 1) else count;
    const total_bytes = try binary.emitMul(ctx, builder, alloc_count, constI64(ctx, @intCast(elem_size)));

    const malloc_name = try ctx.ensureDeclRaw("malloc", .ptr, &.{.i64}, false);
    const data_ptr_name = try ctx.nextTemp();
    try builder.callTyped(data_ptr_name, .ptr, malloc_name, &.{total_bytes});
    const data_ptr = ValueRef{ .name = data_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(data_ptr, component_ptr);

    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .lower, 0, constI64(ctx, 1));
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .extent, 0, count);
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .multiplier, 0, constI64(ctx, 1));

    const memcpy_name = try ctx.ensureDeclRaw(
        "llvm.memcpy.p0.p0.i64",
        .void,
        &[_]ir.IRType{ .ptr, .ptr, .i64, .i1 },
        false,
    );
    for (items, 0..) |item, idx| {
        const value = try emitExpr(ctx, builder, item);
        if (value.ty != .ptr) return error.UnsupportedArrayConstructor;
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, .i8, data_ptr, try ctx.constI64(@intCast(idx * elem_size)));
        try builder.callTyped(null, .void, memcpy_name, &.{
            .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true },
            value,
            try ctx.constI64(@intCast(elem_size)),
            .{ .name = "false", .ty = .i1, .is_ptr = false },
        });
    }
}

fn emitStructureConstructorAllocatableArrayComponentStore(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    component: context.DerivedComponentLayout,
    value_expr: *Expr,
) EmitError!void {
    if (component.dims.len != 1) return error.UnsupportedArrayConstructor;

    const items = try flattenStructureConstructorArrayItems(ctx, value_expr) orelse return error.UnsupportedArrayConstructor;
    const elem_ty = llvm_types.typeFromKindWithLayout(component.type_spec.lowered_kind, ctx.options.target_layout);
    const count = constI64(ctx, @intCast(items.len));
    const alloc_count = if (items.len == 0) constI64(ctx, 1) else count;
    const total_bytes = try binary.emitMul(ctx, builder, alloc_count, constI64(ctx, @intCast(component.elem_size)));

    const malloc_name = try ctx.ensureDeclRaw("malloc", .ptr, &.{.i64}, false);
    const data_ptr_name = try ctx.nextTemp();
    try builder.callTyped(data_ptr_name, .ptr, malloc_name, &.{total_bytes});
    const data_ptr = ValueRef{ .name = data_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(data_ptr, component_ptr);

    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .lower, 0, constI64(ctx, 1));
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .extent, 0, count);
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .multiplier, 0, constI64(ctx, 1));

    for (items, 0..) |item, idx| {
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, elem_ty, data_ptr, constI64(ctx, @intCast(idx)));
        const value = try emitExpr(ctx, builder, item);
        const coerced = if (value.ty == elem_ty) value else try casting.coerce(ctx, builder, value, elem_ty);
        try builder.store(coerced, .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true });
    }
}

pub fn storeStructureConstructorDescriptorSlot(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    component: context.DerivedComponentLayout,
    comptime kind: memory.DescriptorSlotKind,
    dim_index: usize,
    value: ValueRef,
) EmitError!void {
    const ptr_size = @sizeOf(usize);
    const char_len_slot_size: usize = if (component.type_spec.lowered_kind == .character and component.type_spec.char_len == null)
        @sizeOf(i64)
    else
        0;
    const dim_span = component.dims.len * @sizeOf(i64);
    const base_offset: usize = switch (kind) {
        .lower => ptr_size + char_len_slot_size + dim_index * @sizeOf(i64),
        .extent => ptr_size + char_len_slot_size + dim_span + dim_index * @sizeOf(i64),
        .multiplier => ptr_size + char_len_slot_size + dim_span * 2 + dim_index * @sizeOf(i64),
    };
    const slot_name = try ctx.nextTemp();
    try builder.gep(slot_name, .i8, component_ptr, constI64(ctx, @intCast(base_offset)));
    try builder.store(value, .{ .name = slot_name, .ty = .ptr, .is_ptr = true });
}

fn emitStructureConstructorDeferredCharacterAllocatableStore(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    value_expr: *Expr,
) EmitError!void {
    const plan = (try character.emitCharacterValuePlan(ctx, builder, value_expr)) orelse return error.UnsupportedCharacterArgumentLength;
    var len_i64 = plan.logical_len;
    if (len_i64.ty != .i64) len_i64 = try casting.coerce(ctx, builder, len_i64, .i64);

    const is_zero_name = try ctx.nextTemp();
    try builder.compare(is_zero_name, "icmp", "eq", .i64, len_i64, .{ .name = "0", .ty = .i64, .is_ptr = false });
    const alloc_bytes_name = try ctx.nextTemp();
    try builder.select(
        alloc_bytes_name,
        .i64,
        .{ .name = is_zero_name, .ty = .i1, .is_ptr = false },
        .{ .name = "1", .ty = .i64, .is_ptr = false },
        len_i64,
    );
    const alloc_bytes = ValueRef{ .name = alloc_bytes_name, .ty = .i64, .is_ptr = false };

    const malloc_name = try ctx.ensureDeclRaw("malloc", .ptr, &[_]ir.IRType{.i64}, false);
    const data_ptr_name = try ctx.nextTemp();
    try builder.callTyped(data_ptr_name, .ptr, malloc_name, &.{alloc_bytes});
    const data_ptr = ValueRef{ .name = data_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(data_ptr, component_ptr);

    const memcpy_name = try ctx.ensureDeclRaw("llvm.memcpy.p0.p0.i64", .void, &[_]ir.IRType{ .ptr, .ptr, .i64, .i1 }, false);
    try builder.callTyped(null, .void, memcpy_name, &.{ data_ptr, plan.ptr, len_i64, .{ .name = "false", .ty = .i1, .is_ptr = false } });

    const len_slot_name = try ctx.nextTemp();
    try builder.gep(len_slot_name, .i8, component_ptr, try ctx.constI64(@intCast(@sizeOf(usize))));
    try builder.store(len_i64, .{ .name = len_slot_name, .ty = .ptr, .is_ptr = true });
}

pub fn constI64(ctx: *Context, value: i64) ValueRef {
    return .{ .name = ctx.intLiteral(value) catch unreachable, .ty = .i64, .is_ptr = false };
}

pub fn flattenStructureConstructorArrayItems(ctx: *Context, expr_node: *Expr) EmitError!?[]const *Expr {
    var items = std.array_list.Managed(*Expr).init(ctx.allocator);
    if (!(try appendFlattenedStructureConstructorArrayExpr(ctx, &items, expr_node))) return null;
    return try items.toOwnedSlice();
}

fn appendFlattenedStructureConstructorArrayExpr(
    ctx: *Context,
    out: *std.array_list.Managed(*Expr),
    expr_node: *Expr,
) EmitError!bool {
    switch (expr_node.*) {
        .array_constructor => |ctor| {
            for (ctor.items) |item| {
                if (try appendFlattenedStructureConstructorArrayExpr(ctx, out, item)) continue;
                try out.append(item);
            }
            return true;
        },
        .implied_do => |implied| {
            const items = try expandStaticStructureConstructorImpliedDo(ctx, implied) orelse return false;
            for (items) |item| {
                if (try appendFlattenedStructureConstructorArrayExpr(ctx, out, item)) continue;
                try out.append(item);
            }
            return true;
        },
        .identifier => |name| {
            const sym = ctx.findSymbol(name) orelse return false;
            if (sym.kind != .parameter or sym.dims.len == 0) return false;
            const initializer = declarator_initializers.find(ctx.unit, name) orelse return false;
            return appendFlattenedStructureConstructorArrayExpr(ctx, out, initializer);
        },
        .call_or_subscript => |call_expr| {
            if (!std.ascii.eqlIgnoreCase(call_expr.name, "reshape") or call_expr.args.len != 2) return false;
            const source_items = try flattenStructureConstructorArrayItems(ctx, call_expr.args[0]) orelse return false;
            const expected_count = structureConstructorShapeProduct(call_expr.args[1]) orelse return false;
            if (source_items.len != expected_count) return false;
            for (source_items) |item| {
                try out.append(item);
            }
            return true;
        },
        else => return false,
    }
}

fn expandStaticStructureConstructorImpliedDo(ctx: *Context, implied: ast.ImpliedDo) EmitError!?[]const *Expr {
    const start_val = int_eval.intLiteralValue(implied.start) orelse return null;
    const end_val = int_eval.intLiteralValue(implied.end) orelse return null;
    const step_val = if (implied.step) |step_expr|
        int_eval.intLiteralValue(step_expr) orelse return null
    else
        1;
    if (step_val == 0) return null;

    var result = std.array_list.Managed(*Expr).init(ctx.allocator);
    errdefer result.deinit();

    var idx = start_val;
    if (step_val > 0) {
        while (idx <= end_val) : (idx += step_val) {
            const iter_expr = try makeStructureConstructorIntLiteral(ctx, idx);
            for (implied.items) |item| {
                try result.append(try cloneStructureConstructorExprWithSubst(ctx, item, implied.var_name, iter_expr));
            }
        }
    } else {
        while (idx >= end_val) : (idx += step_val) {
            const iter_expr = try makeStructureConstructorIntLiteral(ctx, idx);
            for (implied.items) |item| {
                try result.append(try cloneStructureConstructorExprWithSubst(ctx, item, implied.var_name, iter_expr));
            }
        }
    }
    return try result.toOwnedSlice();
}

fn makeStructureConstructorIntLiteral(ctx: *Context, value: i64) EmitError!*Expr {
    const node = try ctx.allocator.create(Expr);
    node.* = .{ .literal = .{
        .kind = .integer,
        .text = try ctx.intLiteral(value),
    } };
    return node;
}

fn cloneStructureConstructorExprWithSubst(
    ctx: *Context,
    node: *Expr,
    name: []const u8,
    replacement: *Expr,
) EmitError!*Expr {
    const cloned = try ctx.allocator.create(Expr);
    switch (node.*) {
        .identifier => |ident| {
            if (std.ascii.eqlIgnoreCase(ident, name)) {
                cloned.* = replacement.*;
                return cloned;
            }
            cloned.* = .{ .identifier = ident };
        },
        .array_constructor => |ctor| {
            const items = try ctx.allocator.alloc(*Expr, ctor.items.len);
            for (ctor.items, 0..) |item, idx| {
                items[idx] = try cloneStructureConstructorExprWithSubst(ctx, item, name, replacement);
            }
            cloned.* = .{ .array_constructor = .{ .type_spec = ctor.type_spec, .items = items } };
        },
        .literal => |lit| cloned.* = .{ .literal = lit },
        .unary => |un| {
            cloned.* = .{ .unary = .{
                .op = un.op,
                .expr = try cloneStructureConstructorExprWithSubst(ctx, un.expr, name, replacement),
            } };
        },
        .binary => |bin| {
            cloned.* = .{ .binary = .{
                .op = bin.op,
                .left = try cloneStructureConstructorExprWithSubst(ctx, bin.left, name, replacement),
                .right = try cloneStructureConstructorExprWithSubst(ctx, bin.right, name, replacement),
            } };
        },
        .complex_literal => |lit| {
            cloned.* = .{ .complex_literal = .{
                .real = try cloneStructureConstructorExprWithSubst(ctx, lit.real, name, replacement),
                .imag = try cloneStructureConstructorExprWithSubst(ctx, lit.imag, name, replacement),
            } };
        },
        .call_or_subscript => |call_or_sub| {
            const args = try ctx.allocator.alloc(*Expr, call_or_sub.args.len);
            for (call_or_sub.args, 0..) |arg, idx| {
                args[idx] = try cloneStructureConstructorExprWithSubst(ctx, arg, name, replacement);
            }
            cloned.* = .{ .call_or_subscript = .{
                .name = call_or_sub.name,
                .args = args,
            } };
            if (ctx.ref_kinds.get(@as(usize, @intFromPtr(node)))) |kind| {
                try ctx.ref_kinds.put(@as(usize, @intFromPtr(cloned)), kind);
            }
        },
        .substring => |sub| {
            const args = try ctx.allocator.alloc(*Expr, sub.args.len);
            for (sub.args, 0..) |arg, idx| {
                args[idx] = try cloneStructureConstructorExprWithSubst(ctx, arg, name, replacement);
            }
            cloned.* = .{ .substring = .{
                .name = sub.name,
                .args = args,
                .start = if (sub.start) |start_expr| try cloneStructureConstructorExprWithSubst(ctx, start_expr, name, replacement) else null,
                .end = if (sub.end) |end_expr| try cloneStructureConstructorExprWithSubst(ctx, end_expr, name, replacement) else null,
            } };
        },
        .component => |comp| {
            const args = try ctx.allocator.alloc(*Expr, comp.args.len);
            for (comp.args, 0..) |arg, idx| {
                args[idx] = try cloneStructureConstructorExprWithSubst(ctx, arg, name, replacement);
            }
            cloned.* = .{ .component = .{
                .base = try cloneStructureConstructorExprWithSubst(ctx, comp.base, name, replacement),
                .name = comp.name,
                .args = args,
                .has_parens = comp.has_parens,
            } };
        },
        .dim_range => |range| {
            cloned.* = .{ .dim_range = .{
                .lower = if (range.lower) |lower| try cloneStructureConstructorExprWithSubst(ctx, lower, name, replacement) else null,
                .upper = try cloneStructureConstructorExprWithSubst(ctx, range.upper, name, replacement),
                .stride = if (range.stride) |stride_expr| try cloneStructureConstructorExprWithSubst(ctx, stride_expr, name, replacement) else null,
                .assumed_shape = range.assumed_shape,
            } };
        },
        .implied_do => |implied| {
            if (std.ascii.eqlIgnoreCase(implied.var_name, name)) {
                cloned.* = .{ .implied_do = implied };
            } else {
                const items = try ctx.allocator.alloc(*Expr, implied.items.len);
                for (implied.items, 0..) |item, idx| {
                    items[idx] = try cloneStructureConstructorExprWithSubst(ctx, item, name, replacement);
                }
                cloned.* = .{ .implied_do = .{
                    .items = items,
                    .var_name = implied.var_name,
                    .start = try cloneStructureConstructorExprWithSubst(ctx, implied.start, name, replacement),
                    .end = try cloneStructureConstructorExprWithSubst(ctx, implied.end, name, replacement),
                    .step = if (implied.step) |step_expr| try cloneStructureConstructorExprWithSubst(ctx, step_expr, name, replacement) else null,
                } };
            }
        },
    }
    return cloned;
}

fn structureConstructorShapeProduct(expr_node: *Expr) ?usize {
    return switch (expr_node.*) {
        .array_constructor => |ctor| blk: {
            if (ctor.items.len == 0) break :blk 0;
            var total: usize = 1;
            for (ctor.items) |item| {
                const value = switch (item.*) {
                    .literal => |lit| blk_lit: {
                        if (lit.kind != .integer) break :blk_lit null;
                        break :blk_lit std.fmt.parseInt(i64, lit.text, 10) catch null;
                    },
                    else => null,
                } orelse return null;
                if (value < 0) return null;
                const usize_value = std.math.cast(usize, value) orelse return null;
                total = std.math.mul(usize, total, usize_value) catch return null;
            }
            break :blk total;
        },
        else => null,
    };
}

fn emitStructureConstructorCharacterArrayComponentStore(
    ctx: *Context,
    builder: anytype,
    component_ptr: ValueRef,
    component: context.DerivedComponentLayout,
    value_expr: *Expr,
) EmitError!void {
    if (component.dims.len != 1) return error.UnsupportedArrayConstructor;
    const items = try flattenStructureConstructorArrayItems(ctx, value_expr) orelse return error.UnsupportedArrayConstructor;
    const count = constI64(ctx, @intCast(items.len));
    const alloc_count = if (items.len == 0) constI64(ctx, 1) else count;
    const total_bytes = try binary.emitMul(ctx, builder, alloc_count, constI64(ctx, @intCast(component.elem_size)));
    const malloc_name = try ctx.ensureDeclRaw("malloc", .ptr, &.{.i64}, false);
    const data_ptr_name = try ctx.nextTemp();
    try builder.callTyped(data_ptr_name, .ptr, malloc_name, &.{total_bytes});
    const data_ptr = ValueRef{ .name = data_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(data_ptr, component_ptr);
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .lower, 0, constI64(ctx, 1));
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .extent, 0, count);
    try storeStructureConstructorDescriptorSlot(ctx, builder, component_ptr, component, .multiplier, 0, constI64(ctx, 1));
    for (items, 0..) |item, idx| {
        const elem_ptr_name = try ctx.nextTemp();
        try builder.gep(elem_ptr_name, .i8, data_ptr, try ctx.constI64(@intCast(idx * component.elem_size)));
        const plan = (try character.emitCharacterValuePlan(ctx, builder, item)) orelse return error.UnsupportedCharacterArgumentLength;
        try character_buffers.emitCopyCharacterBytesPadded(
            ctx,
            builder,
            .{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true },
            constI64(ctx, @intCast(component.elem_size)),
            plan.ptr,
            plan.logical_len,
        );
    }
}
