const std = @import("std");
const ast = @import("../../../../input.zig");
const context = @import("../../../codegen/context/mod.zig");
const expr = @import("../../../codegen/expression/mod.zig");
const dispatch = @import("../../../codegen/expression/dispatch/mod.zig");
const implied_helpers = @import("../implied_helpers.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;
const EmitError = anyerror;

const ImpliedDoFinalState = implied_helpers.ImpliedDoFinalState;

pub const ExpandedWriteValues = struct {
    values: std.array_list.Managed(ValueRef),
    char_lens: std.array_list.Managed(usize),
    /// Runtime character length for items whose length is only known at run
    /// time (deferred-length CHARACTER); null means `char_lens` is exact.
    char_len_refs: std.array_list.Managed(?ValueRef),
    source_ptrs: std.array_list.Managed(?ValueRef),
    implied_finals: []const ImpliedDoFinalState = &.{},
    owns_implied_finals: bool = false,

    pub fn init(allocator: std.mem.Allocator) ExpandedWriteValues {
        return .{
            .values = std.array_list.Managed(ValueRef).init(allocator),
            .char_lens = std.array_list.Managed(usize).init(allocator),
            .char_len_refs = std.array_list.Managed(?ValueRef).init(allocator),
            .source_ptrs = std.array_list.Managed(?ValueRef).init(allocator),
        };
    }

    pub fn deinit(self: *ExpandedWriteValues) void {
        self.values.deinit();
        self.char_lens.deinit();
        self.char_len_refs.deinit();
        self.source_ptrs.deinit();
        if (self.owns_implied_finals) self.values.allocator.free(self.implied_finals);
    }
};

pub fn appendWriteValue(expanded: *ExpandedWriteValues, value: ValueRef, char_len: usize, source_ptr: ?ValueRef) !void {
    try expanded.values.append(value);
    try expanded.char_lens.append(char_len);
    try expanded.char_len_refs.append(null);
    try expanded.source_ptrs.append(source_ptr);
}

/// Same as `appendWriteValue`, but the item's character length is a runtime
/// value (`char_len` is then only a compile-time placeholder).
pub fn appendWriteValueWithLenRef(
    expanded: *ExpandedWriteValues,
    value: ValueRef,
    char_len: usize,
    source_ptr: ?ValueRef,
    len_ref: ValueRef,
) !void {
    try expanded.values.append(value);
    try expanded.char_lens.append(char_len);
    try expanded.char_len_refs.append(len_ref);
    try expanded.source_ptrs.append(source_ptr);
}

/// A deferred-length CHARACTER variable carries its length at run time; reading
/// it from the symbol's declaration would truncate the item to one character.
pub fn deferredCharacterLenRef(ctx: *Context, builder: anytype, arg: *ast.Expr) EmitError!?ValueRef {
    const name = switch (arg.*) {
        .identifier => |n| n,
        else => return null,
    };
    const sym = ctx.findSymbol(name) orelse return null;
    if (!sym.isCharacter()) return null;
    if (sym.effectiveCharLenKind() != .deferred) return null;
    const len = try expr.emitCharacterSymbolLenValue(ctx, name, sym);
    if (len.ty == .i32) return len;
    return try expr.coerce(ctx, builder, len, .i32);
}

pub const TrimWriteValue = struct {
    ptr: ValueRef,
    len_ref: ValueRef,
};

/// TRIM is a value expression, so evaluate its character plan once to keep both
/// the data pointer and the runtime trimmed length. Computing the length from a
/// second emission would call an impure argument twice.
pub fn emitTrimWriteValue(ctx: *Context, builder: anytype, arg: *ast.Expr) EmitError!?TrimWriteValue {
    const call = switch (arg.*) {
        .call_or_subscript => |value| value,
        else => return null,
    };
    if (!std.ascii.eqlIgnoreCase(call.name, "trim") or call.args.len != 1) return null;
    const plan_opt = try dispatch.emitCharacterValuePlan(ctx, builder, arg);
    if (plan_opt == null) return null;
    const plan = plan_opt.?;
    const len = if (plan.logical_len.ty == .i32)
        plan.logical_len
    else
        try expr.coerce(ctx, builder, plan.logical_len, .i32);
    return .{ .ptr = plan.ptr, .len_ref = len };
}

pub fn emitImpliedDoFinalStores(
    ctx: *Context,
    builder: anytype,
    finals: []const ImpliedDoFinalState,
) EmitError!void {
    for (finals) |final_state| {
        const sym = ctx.findSymbol(final_state.var_name) orelse return error.UnknownSymbol;
        const ptr = try ctx.getPointer(final_state.var_name);
        const ty = ctx.typeFromKind(sym.loweredKind());
        var value = ValueRef{
            .name = try ctx.intLiteral(final_state.value),
            .ty = .i32,
            .is_ptr = false,
        };
        if (ty != .i32) {
            value = try expr.coerce(ctx, builder, value, ty);
        }
        try builder.store(value, ptr);
    }
}
