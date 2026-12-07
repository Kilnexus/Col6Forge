const std = @import("std");
const context = @import("../../codegen/context/mod.zig");
const common = @import("../../codegen/common.zig");
const pure_helpers = @import("../../codegen/context/support/pure_helpers.zig");
const utils = @import("../../codegen/utils.zig");
const sema = @import("../../../../semantic/mod.zig");
const locals_mod = @import("locals.zig");
const saved_state = @import("saved_state.zig");

const Context = context.Context;

const EmitError = anyerror;

pub fn installHostAssocGlobals(
    ctx: *Context,
    builder: anytype,
    return_symbol_name: []const u8,
    unit_has_contains: bool,
) EmitError!void {
    for (ctx.sem.symbols) |sym| {
        const owner_name = hostAssocOwnerName(ctx, sym, unit_has_contains) orelse continue;
        if (!shouldUseHostAssocGlobal(ctx, sym, return_symbol_name, unit_has_contains)) continue;
        if (ctx.locals.contains(sym.name)) continue;
        const has_deferred_dims = locals_mod.symbolHasDeferredDims(sym);
        if (has_deferred_dims and (sym.storage != .dummy or !supportsHostAssocDeferredDummy(sym))) continue;

        var total_size: usize = 1;
        var alignment: usize = 1;
        if (has_deferred_dims or sym.is_pointer or sym.is_allocatable) {
            const sa = pure_helpers.sizeAlignForIRType(.ptr);
            total_size = sa.size;
            alignment = sa.alignment;
            if (sym.isCharacter() and sym.effectiveCharLenKind() == .deferred) {
                try ctx.char_arg_lens.put(sym.name, .{ .name = try ctx.intLiteral(0), .ty = .i32, .is_ptr = false });
            }
        } else if (sym.isCharacter()) {
            const char_len = try common.requireConstantCharacterLen(sym);
            const elem_count = ctx.arrayElemCountForSymbol(sym) catch continue;
            total_size = elem_count * char_len;
            alignment = 1;
        } else {
            const ty = common.symbolStorageIRType(sym, ctx.options.target_layout);
            const sa = pure_helpers.sizeAlignForIRType(ty);
            const elem_count = ctx.arrayElemCountForSymbol(sym) catch continue;
            total_size = sa.size * elem_count;
            alignment = sa.alignment;
        }
        if (total_size == 0) total_size = 1;

        const global_name = try utils.hostAssocGlobalName(ctx.allocator, owner_name, sym.name);
        const marker = try std.fmt.allocPrint(ctx.allocator, "__host_global__{s}", .{global_name});
        if (!ctx.defined.contains(marker)) {
            try builder.commonGlobal(global_name, total_size, alignment);
            try ctx.defined.put(marker, {});
        }
        const base_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{global_name});
        if (has_deferred_dims) {
            if (sym.is_host_associated) {
                try saved_state.installGlobalArrayDescriptor(ctx, builder, sym, global_name);
            } else {
                try saved_state.declareGlobalArrayDescriptor(ctx, builder, sym, global_name);
            }
            continue;
        }
        try ctx.locals.put(sym.name, .{ .name = base_name, .ty = .ptr, .is_ptr = true });
    }
}

pub fn bindHostAssocDeferredDummies(
    ctx: *Context,
    builder: anytype,
    return_symbol_name: []const u8,
    unit_has_contains: bool,
) EmitError!void {
    for (ctx.sem.symbols) |sym| {
        if (sym.storage != .dummy or !locals_mod.symbolHasDeferredDims(sym) or !supportsHostAssocDeferredDummy(sym)) continue;
        const owner_name = hostAssocOwnerName(ctx, sym, unit_has_contains) orelse continue;
        if (!shouldUseHostAssocGlobal(ctx, sym, return_symbol_name, unit_has_contains)) continue;

        const global_name = try utils.hostAssocGlobalName(ctx.allocator, owner_name, sym.name);
        const global_ptr = context.ValueRef{
            .name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{global_name}),
            .ty = .ptr,
            .is_ptr = true,
        };
        if (sym.is_host_associated) {
            if (ctx.locals.contains(sym.name)) continue;
            const base_name = try ctx.nextTemp();
            try builder.load(base_name, .ptr, global_ptr);
            try ctx.locals.put(sym.name, .{ .name = base_name, .ty = .ptr, .is_ptr = true });
            continue;
        }

        const base_ptr = ctx.locals.get(sym.name) orelse return error.UnknownSymbol;
        try builder.store(.{ .name = base_ptr.name, .ty = .ptr, .is_ptr = false }, global_ptr);
        try saved_state.publishRuntimeArrayDescriptorToGlobals(ctx, builder, sym, global_name);
    }
}

fn shouldUseHostAssocGlobal(
    ctx: *Context,
    sym: sema.Symbol,
    return_symbol_name: []const u8,
    unit_has_contains: bool,
) bool {
    if (sym.is_external and !sym.is_pointer) return false;
    if (sym.kind == .parameter or sym.kind == .subroutine) return false;

    const is_function_name_symbol = ctx.unit.kind == .function and
        sym.kind == .function and
        std.ascii.eqlIgnoreCase(sym.name, ctx.unit.name);
    const is_return_symbol = ctx.unit.kind == .function and
        std.ascii.eqlIgnoreCase(sym.name, return_symbol_name);
    if (is_function_name_symbol or is_return_symbol) return false;
    if (sym.kind == .function and ctx.unit.kind != .function) return false;

    if (!sym.is_host_associated and sym.storage != .local and !isCapturedDeferredDummy(sym, unit_has_contains)) return false;
    return true;
}

fn hostAssocOwnerName(
    ctx: *Context,
    sym: sema.Symbol,
    unit_has_contains: bool,
) ?[]const u8 {
    if (sym.is_host_associated) return sym.host_owner_name;
    // A module's intrinsic data mirrored into a USE'ing program names the module
    // on its declaration; both units must reach the same global slot. Derived
    // mirrors keep their per-unit copy until module objects have their own
    // storage representation.
    if (sym.loweredKind() != .derived and sym.storage == .local) {
        if (ctx.foreignDeclarationOwner(sym)) |owner| return owner;
    }
    if (unit_has_contains and sym.storage == .local) return ctx.unit.name;
    if (isCapturedDeferredDummy(sym, unit_has_contains)) return ctx.unit.name;
    return null;
}

fn isCapturedDeferredDummy(sym: sema.Symbol, unit_has_contains: bool) bool {
    return unit_has_contains and
        sym.storage == .dummy and
        locals_mod.symbolHasDeferredDims(sym) and
        supportsHostAssocDeferredDummy(sym);
}

fn supportsHostAssocDeferredDummy(sym: sema.Symbol) bool {
    return !sym.isCharacter() or sym.effectiveCharLenKind() == .constant or sym.effectiveCharLenKind() == .none;
}
