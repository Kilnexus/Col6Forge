const std = @import("std");
const ast = @import("../../../input.zig");
const llvm_types = @import("../../types.zig");
const context = @import("../../codegen/context/mod.zig");
const common = @import("../../codegen/common.zig");
const pure_helpers = @import("../../codegen/context/support/pure_helpers.zig");
const const_eval = @import("../../codegen/context/support/const_eval.zig");
const expression = @import("../../codegen/expression/mod.zig");
const memory_intrinsics = @import("../../shared/memory_intrinsics.zig");
const execution = @import("../execution/mod.zig");
const utils = @import("../../codegen/utils.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

fn constI64(ctx: *Context, value: i64) ValueRef {
    return .{ .name = ctx.intLiteral(value) catch unreachable, .ty = .i64, .is_ptr = false };
}

pub const SaveInfo = struct {
    save_all: bool,
    names: std.StringHashMap(void),

    pub fn deinit(self: *SaveInfo) void {
        self.names.deinit();
    }
};

pub fn buildSaveInfo(ctx: *Context) !SaveInfo {
    var names = std.StringHashMap(void).init(ctx.allocator);
    var save_all = false;
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .save => |save_decl| {
                if (save_decl.save_all) {
                    save_all = true;
                    continue;
                }
                for (save_decl.items) |item| {
                    switch (item) {
                        .name => |name| try names.put(name, {}),
                        .common => {},
                    }
                }
            },
            .type_decl => |type_decl| {
                if (type_decl.parameter) continue;
                for (type_decl.items) |item| {
                    if (type_decl.save or item.init != null) {
                        try names.put(item.name, {});
                    }
                }
            },
            else => {},
        }
    }
    return .{ .save_all = save_all, .names = names };
}

pub fn isSaved(save_info: *const SaveInfo, name: []const u8) bool {
    if (save_info.save_all) return true;
    return save_info.names.contains(name);
}

pub fn emitDeclaratorInitializers(ctx: *Context, builder: anytype, save_info: *const SaveInfo) EmitError!void {
    try emitParameterArrayInitializers(ctx, builder);

    var has_saved_init = false;
    var has_local_init = false;

    for (ctx.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        if (decl.type_decl.parameter) continue;
        for (decl.type_decl.items) |item| {
            if (item.init == null) continue;
            if (!ctx.locals.contains(item.name)) continue;
            // Storage imported from a used module belongs to that module: its
            // own declarator initializer runs there, not in this unit.
            if (ctx.findSymbol(item.name)) |sym| {
                if (sym.is_host_associated) continue;
            }
            if (isSaved(save_info, item.name)) {
                has_saved_init = true;
            } else {
                has_local_init = true;
            }
        }
    }
    if (!has_saved_init and !has_local_init) return;

    if (has_saved_init) {
        const guard_name = try savedInitGuardName(ctx);
        const guard_ptr_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{guard_name});
        const guard_ptr = ValueRef{ .name = guard_ptr_name, .ty = .ptr, .is_ptr = true };
        const guard_tmp = try ctx.nextTemp();
        try builder.load(guard_tmp, .i8, guard_ptr);
        const guard_is_zero_tmp = try ctx.nextTemp();
        try builder.compare(
            guard_is_zero_tmp,
            "icmp",
            "eq",
            .i8,
            .{ .name = guard_tmp, .ty = .i8, .is_ptr = false },
            .{ .name = "0", .ty = .i8, .is_ptr = false },
        );
        const saved_init_then = try ctx.nextLabel("decl_init_saved_then");
        const saved_init_done = try ctx.nextLabel("decl_init_saved_done");
        try builder.brCond(
            .{ .name = guard_is_zero_tmp, .ty = .i1, .is_ptr = false },
            saved_init_then,
            saved_init_done,
        );
        try builder.label(saved_init_then);
        try emitDeclaratorInitializersByClass(ctx, builder, save_info, true);
        try builder.store(.{ .name = "1", .ty = .i8, .is_ptr = false }, guard_ptr);
        try builder.br(saved_init_done);
        try builder.label(saved_init_done);
    }

    if (has_local_init) {
        try emitDeclaratorInitializersByClass(ctx, builder, save_info, false);
    }
}

pub fn installSavedInitGuardGlobal(ctx: *Context, builder: anytype, save_info: *const SaveInfo) EmitError!void {
    if (!unitHasSavedDeclaratorInit(ctx, save_info)) return;
    const guard_name = try savedInitGuardName(ctx);
    const marker = try std.fmt.allocPrint(ctx.allocator, "__save_init_guard__{s}", .{guard_name});
    if (ctx.defined.contains(marker)) return;
    try builder.commonGlobal(guard_name, 1, 1);
    try ctx.defined.put(marker, {});
}

pub fn installSavedGlobals(
    ctx: *Context,
    builder: anytype,
    save_info: *const SaveInfo,
    return_symbol_name: []const u8,
) EmitError!void {
    for (ctx.sem.symbols) |sym| {
        if (sym.storage != .local) continue;
        if (!isSaved(save_info, sym.name)) continue;
        if (sym.is_external) continue;
        const is_return_symbol = ctx.unit.kind == .function and
            std.ascii.eqlIgnoreCase(sym.name, return_symbol_name);
        if (sym.kind == .parameter or sym.kind == .subroutine or is_return_symbol) continue;
        if (ctx.locals.contains(sym.name)) continue;

        const global_name = try utils.savedGlobalName(ctx.allocator, ctx.unit, sym.name);
        const base_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{global_name});

        var total_size: usize = 1;
        var alignment: usize = 1;
        if (sym.is_pointer or sym.is_allocatable) {
            const sa = pure_helpers.sizeAlignForIRType(.ptr);
            total_size = sa.size;
            alignment = sa.alignment;
        } else if (sym.isCharacter()) {
            const char_len = try common.requireConstantCharacterLen(sym);
            const elem_count = try ctx.arrayElemCountForSymbol(sym);
            total_size = elem_count * char_len;
            alignment = 1;
        } else {
            const ty = common.symbolStorageIRType(sym, ctx.options.target_layout);
            const sa = pure_helpers.sizeAlignForIRType(ty);
            const elem_count = try ctx.arrayElemCountForSymbol(sym);
            total_size = sa.size * elem_count;
            alignment = sa.alignment;
        }

        if (total_size == 0) total_size = 1;
        try builder.commonGlobal(global_name, total_size, alignment);
        try ctx.locals.put(sym.name, .{ .name = base_name, .ty = .ptr, .is_ptr = true });
        if (savedSymbolNeedsRuntimeArrayDescriptor(sym)) {
            try installGlobalArrayDescriptor(ctx, builder, sym, global_name);
        }
    }
}

fn savedSymbolNeedsRuntimeArrayDescriptor(sym: ast.sema.Symbol) bool {
    if (sym.dims.len == 0) return false;
    if (sym.is_pointer or sym.is_allocatable) return true;
    for (sym.dims) |dim| {
        switch (dim.*) {
            .dim_range => |range| if (range.assumed_shape) return true,
            else => {},
        }
    }
    return false;
}

const GlobalArrayDescriptorField = enum {
    lower,
    extent,
    multiplier,
};

pub fn installGlobalArrayDescriptor(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    global_name: []const u8,
) EmitError!void {
    if (sym.dims.len == 0) return;

    var lower_slots = try ctx.allocator.alloc(ValueRef, sym.dims.len);
    errdefer ctx.allocator.free(lower_slots);
    var extent_slots = try ctx.allocator.alloc(ValueRef, sym.dims.len);
    errdefer ctx.allocator.free(extent_slots);
    var multiplier_slots = try ctx.allocator.alloc(ValueRef, sym.dims.len);
    errdefer ctx.allocator.free(multiplier_slots);

    for (sym.dims, 0..) |_, idx| {
        lower_slots[idx] = try globalArrayDescriptorSlot(ctx, builder, global_name, .lower, idx);
        extent_slots[idx] = try globalArrayDescriptorSlot(ctx, builder, global_name, .extent, idx);
        multiplier_slots[idx] = try globalArrayDescriptorSlot(ctx, builder, global_name, .multiplier, idx);
    }

    try ctx.setRuntimeArrayDescriptor(sym.name, lower_slots, extent_slots, multiplier_slots);
}

pub fn declareGlobalArrayDescriptor(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    global_name: []const u8,
) EmitError!void {
    for (0..sym.dims.len) |idx| {
        _ = try globalArrayDescriptorSlot(ctx, builder, global_name, .lower, idx);
        _ = try globalArrayDescriptorSlot(ctx, builder, global_name, .extent, idx);
        _ = try globalArrayDescriptorSlot(ctx, builder, global_name, .multiplier, idx);
    }
}

pub fn publishRuntimeArrayDescriptorToGlobals(
    ctx: *Context,
    builder: anytype,
    sym: ast.sema.Symbol,
    global_name: []const u8,
) EmitError!void {
    const desc = ctx.runtimeArrayDescriptor(sym.name) orelse return error.InvalidAbiState;
    if (desc.rank != sym.dims.len) return error.InvalidArrayDim;

    for (0..desc.rank) |idx| {
        try publishRuntimeArrayDescriptorSlot(ctx, builder, global_name, .lower, idx, desc.lower_slots[idx]);
        try publishRuntimeArrayDescriptorSlot(ctx, builder, global_name, .extent, idx, desc.extent_slots[idx]);
        try publishRuntimeArrayDescriptorSlot(ctx, builder, global_name, .multiplier, idx, desc.multiplier_slots[idx]);
    }
}

fn publishRuntimeArrayDescriptorSlot(
    ctx: *Context,
    builder: anytype,
    global_name: []const u8,
    field: GlobalArrayDescriptorField,
    idx: usize,
    source_slot: ValueRef,
) EmitError!void {
    const value_name = try ctx.nextTemp();
    try builder.load(value_name, .i64, source_slot);
    try builder.store(
        .{ .name = value_name, .ty = .i64, .is_ptr = false },
        try globalArrayDescriptorSlot(ctx, builder, global_name, field, idx),
    );
}

fn globalArrayDescriptorSlot(
    ctx: *Context,
    builder: anytype,
    global_name: []const u8,
    field: GlobalArrayDescriptorField,
    idx: usize,
) EmitError!ValueRef {
    const suffix = switch (field) {
        .lower => "lower",
        .extent => "extent",
        .multiplier => "mult",
    };
    const slot_name = try std.fmt.allocPrint(ctx.allocator, "{s}__{s}_{d}", .{ global_name, suffix, idx });
    const marker = try std.fmt.allocPrint(ctx.allocator, "__array_descriptor_global__{s}", .{slot_name});
    if (!ctx.defined.contains(marker)) {
        try builder.commonGlobal(slot_name, @sizeOf(i64), @alignOf(i64));
        try ctx.defined.put(marker, {});
    }
    return .{ .name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{slot_name}), .ty = .ptr, .is_ptr = true };
}

fn emitParameterArrayInitializers(ctx: *Context, builder: anytype) EmitError!void {
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .parameter => |param_decl| {
                for (param_decl.assigns) |assign| {
                    if (!ctx.locals.contains(assign.name)) continue;
                    try emitNamedInitializerAssign(ctx, builder, assign.name, assign.value);
                }
            },
            .type_decl => |type_decl| {
                if (!type_decl.parameter) continue;
                for (type_decl.items) |item| {
                    const init_expr = item.init orelse continue;
                    if (!ctx.locals.contains(item.name)) continue;
                    if (try emitDerivedParameterInitializer(ctx, builder, item.name)) continue;
                    if (try emitComputedParameterArrayInit(ctx, builder, item.name, init_expr)) continue;
                    try emitNamedInitializerAssign(ctx, builder, item.name, init_expr);
                }
            },
            else => {},
        }
    }
}

/// Emit a parameter integer array whose initializer is a per-element constant
/// expression over array extents (SHAPE / MASKL / MASKR). Returns false when
/// the initializer needs the generic assignment path.
fn emitComputedParameterArrayInit(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    init_expr: *ast.Expr,
) EmitError!bool {
    const sym = ctx.findSymbol(name) orelse return false;
    if (sym.kind != .parameter or sym.dims.len == 0 or sym.loweredKind() != .integer) return false;
    const count = ctx.arrayElemCountForSymbol(sym) catch return false;
    if (count == 0) return true;
    const storage = ctx.locals.get(name) orelse return false;
    for (0..count) |idx| {
        const value = (try evalComputedIntegerElement(ctx, init_expr, idx)) orelse return false;
        const gep_name = try ctx.nextTemp();
        const idx_name = try ctx.intLiteral(@intCast(idx));
        try builder.gep(gep_name, .i32, storage, .{ .name = idx_name, .ty = .i32, .is_ptr = false });
        try builder.store(
            .{ .name = try ctx.intLiteral(value), .ty = .i32, .is_ptr = false },
            .{ .name = gep_name, .ty = .ptr, .is_ptr = true },
        );
    }
    return true;
}

fn evalComputedIntegerElement(ctx: *Context, expr: *ast.Expr, idx: usize) EmitError!?i64 {
    switch (expr.*) {
        .literal => |lit| {
            if (lit.kind != .integer) return null;
            return std.fmt.parseInt(i64, lit.text, 10) catch null;
        },
        .call_or_subscript => |call| {
            if (std.ascii.eqlIgnoreCase(call.name, "shape") and call.args.len == 1) {
                const arg = call.args[0];
                const arg_name = switch (arg.*) {
                    .identifier => |n| n,
                    else => return null,
                };
                const arg_sym = ctx.findSymbol(arg_name) orelse return null;
                if (idx >= arg_sym.dims.len) return null;
                return @intCast(parameterArrayDimExtent(ctx, arg_sym.dims[idx]) catch return null);
            }
            const mask_left: ?bool = if (std.ascii.eqlIgnoreCase(call.name, "maskl"))
                true
            else if (std.ascii.eqlIgnoreCase(call.name, "maskr"))
                false
            else
                null;
            if (mask_left) |is_left| {
                if (call.args.len != 1) return null;
                const inner = (try evalComputedIntegerElement(ctx, call.args[0], idx)) orelse return null;
                return parameterIntegerMask(inner, is_left);
            }
            return null;
        },
        else => return null,
    }
}

fn parameterArrayDimExtent(ctx: *Context, dim_expr: *ast.Expr) EmitError!usize {
    var lower: i64 = 1;
    const upper_expr: *ast.Expr = switch (dim_expr.*) {
        .dim_range => |range| blk: {
            if (range.assumed_shape) return error.NonConstantInteger;
            if (range.lower) |l| lower = evalDimInt(ctx, l) orelse return error.NonConstantInteger;
            break :blk range.upper;
        },
        else => dim_expr,
    };
    const upper = evalDimInt(ctx, upper_expr) orelse return error.NonConstantInteger;
    if (upper < lower) return 0;
    return @intCast(upper - lower + 1);
}

fn evalDimInt(ctx: *Context, expr: *ast.Expr) ?i64 {
    if (const_eval.evalConstInt(ctx, expr)) |value| return value;
    switch (expr.*) {
        .unary => |un| {
            if (un.op == .minus) {
                if (evalDimInt(ctx, un.expr)) |value| return -value;
            }
            return null;
        },
        .literal => |lit| {
            if (lit.kind != .integer) return null;
            return std.fmt.parseInt(i64, lit.text, 10) catch null;
        },
        else => return null,
    }
}

fn parameterIntegerMask(count: i64, left: bool) i64 {
    const bits: i64 = 32;
    if (count <= 0) return 0;
    if (count >= bits) return -1;
    const shift: u5 = @intCast(bits - count);
    const all: u32 = 0xFFFFFFFF;
    const shifted: u32 = if (left) all << shift else all >> shift;
    return @as(i32, @bitCast(shifted));
}

fn emitDerivedParameterInitializer(ctx: *Context, builder: anytype, name: []const u8) EmitError!bool {
    const sym = ctx.findSymbol(name) orelse return false;
    if (sym.kind != .parameter or sym.loweredKind() != .derived) return false;
    const value = sym.const_value orelse return false;
    if (value != .string) return false;
    const type_name = sym.type_spec.derived_type_name orelse return false;
    const layout = ctx.findDerivedTypeLayout(type_name) orelse return false;
    if (value.string.len != layout.size or layout.size == 0) return false;
    const count = if (sym.dims.len == 0) 1 else ctx.arrayElemCountForSymbol(sym) catch return false;
    var base_ptr = try ctx.getPointer(name);
    if (sym.dims.len == 0) {
        const loaded_name = try ctx.nextTemp();
        try builder.load(loaded_name, .ptr, base_ptr);
        base_ptr = .{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
    }
    const source_ptr = expression.emitConstTyped(ctx, builder, value, .derived);
    const copy_size = constI64(ctx, @intCast(layout.size));
    for (0..count) |idx| {
        const offset = idx * layout.size;
        const target_ptr = if (offset == 0)
            base_ptr
        else blk: {
            const gep_name = try ctx.nextTemp();
            try builder.gep(gep_name, .i8, base_ptr, constI64(ctx, @intCast(offset)));
            break :blk ValueRef{ .name = gep_name, .ty = .ptr, .is_ptr = true };
        };
        try memory_intrinsics.emitMemcpyBytes(ctx, builder, target_ptr, source_ptr, copy_size);
    }
    return true;
}

fn emitDeclaratorInitializersByClass(
    ctx: *Context,
    builder: anytype,
    save_info: *const SaveInfo,
    saved_only: bool,
) EmitError!void {
    for (ctx.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        if (decl.type_decl.parameter) continue;
        for (decl.type_decl.items) |item| {
            const init_expr = item.init orelse continue;
            if (!ctx.locals.contains(item.name)) continue;
            const is_saved_item = isSaved(save_info, item.name);
            if (saved_only != is_saved_item) continue;
            try emitNamedInitializerAssign(ctx, builder, item.name, init_expr);
        }
    }
}

fn emitNamedInitializerAssign(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    init_expr: *ast.Expr,
) EmitError!void {
    if (ctx.findSymbol(name)) |sym| {
        if (sym.is_pointer) {
            var target_expr = ast.Expr{ .identifier = name };
            const assign = ast.PointerAssignment{
                .target = &target_expr,
                .value = init_expr,
            };
            return execution.emitPointerAssignment(ctx, builder, assign);
        }
        if (sym.dims.len != 0 and init_expr.* == .array_constructor) {
            return emitArrayConstructorDeclaratorInitializer(ctx, builder, name, sym, init_expr.array_constructor);
        }
    }
    var target_expr = ast.Expr{ .identifier = name };
    const assign = ast.Assignment{
        .target = &target_expr,
        .value = init_expr,
    };
    try execution.emitAssignment(ctx, builder, assign);
}

fn emitArrayConstructorDeclaratorInitializer(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    sym: ast.sema.Symbol,
    ctor: ast.ArrayConstructor,
) EmitError!void {
    if (sym.dims.len != 1) return error.UnsupportedArrayConstructor;
    const elem_count = ctx.arrayElemCountForSymbol(sym) catch return error.UnsupportedArrayConstructor;
    const ctor_expr = try ctx.allocator.create(ast.Expr);
    ctor_expr.* = .{ .array_constructor = ctor };
    const flat_items = try execution.flattenArrayValuedExprItems(ctx, ctor_expr) orelse return error.UnsupportedArrayConstructor;
    if (flat_items.len != elem_count) return error.UnsupportedArrayConstructor;

    for (flat_items, 0..) |item, idx| {
        const index_text = try std.fmt.allocPrint(ctx.allocator, "{d}", .{idx + 1});
        var index_expr = ast.Expr{ .literal = .{
            .kind = .integer,
            .text = index_text,
        } };
        var args = [_]*ast.Expr{&index_expr};
        var target_expr = ast.Expr{ .call_or_subscript = .{
            .name = name,
            .args = args[0..],
        } };
        const assign = ast.Assignment{
            .target = &target_expr,
            .value = item,
        };
        try execution.emitAssignment(ctx, builder, assign);
    }
    try ctx.static_array_values.put(name, flat_items);
}

fn savedInitGuardName(ctx: *Context) ![]const u8 {
    const unit_mangled = try utils.mangleProcedureUnitName(ctx.allocator, ctx.unit);
    return std.fmt.allocPrint(ctx.allocator, "save_init_guard_{s}", .{unit_mangled});
}

fn unitHasSavedDeclaratorInit(ctx: *Context, save_info: *const SaveInfo) bool {
    for (ctx.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        for (decl.type_decl.items) |item| {
            if (item.init == null) continue;
            if (isSaved(save_info, item.name)) return true;
        }
    }
    return false;
}
