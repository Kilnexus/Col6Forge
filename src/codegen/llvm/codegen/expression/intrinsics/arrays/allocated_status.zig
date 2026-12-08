const shared = @import("../shared.zig");
const managed_slots = @import("../../../context/support/managed_slots.zig");
const memory = @import("../../memory.zig");

const Context = shared.Context;
const Expr = shared.Expr;
const EmitError = shared.EmitError;
const ValueRef = shared.ValueRef;

/// ALLOCATED reports the allocation status of its argument; an allocatable that
/// never got allocated holds a null data pointer. Arguments this cannot be
/// decided for (and PRESENT, which shares the lowering) keep the old answer.
pub fn emitIntrinsicAllocatedValue(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    const data_ptr = (try allocatedDataPointer(ctx, builder, args)) orelse
        return .{ .name = "1", .ty = .i1, .is_ptr = false };
    const cmp = try ctx.nextTemp();
    try builder.compare(cmp, "icmp", "ne", .ptr, data_ptr, .{ .name = "null", .ty = .ptr, .is_ptr = false });
    return .{ .name = cmp, .ty = .i1, .is_ptr = false };
}

fn allocatedDataPointer(ctx: *Context, builder: anytype, args: []*Expr) EmitError!?ValueRef {
    if (args.len != 1) return null;
    switch (args[0].*) {
        .identifier => |name| {
            const sym = ctx.findSymbol(name) orelse return null;
            if (!sym.is_allocatable) return null;
            const slot = managed_slots.get(ctx, name) orelse return null;
            const tmp = try ctx.nextTemp();
            try builder.load(tmp, .ptr, slot);
            return .{ .name = tmp, .ty = .ptr, .is_ptr = false };
        },
        .component => |comp| {
            if (comp.has_parens and comp.args.len != 0) return null;
            const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return null;
            const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return null;
            if (!component.allocatable) return null;
            return try memory.emitLoadedComponentDataPtr(ctx, builder, comp);
        },
        else => return null,
    }
}
