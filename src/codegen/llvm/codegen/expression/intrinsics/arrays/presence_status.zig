const shared = @import("../shared.zig");

const Context = shared.Context;
const Expr = shared.Expr;
const EmitError = shared.EmitError;
const ValueRef = shared.ValueRef;

/// PRESENT reports whether an OPTIONAL dummy argument was supplied. An absent
/// actual reaches the callee as a null placeholder (see appendAbiActualArgs),
/// so the dummy's incoming pointer is the presence flag. Anything this cannot
/// be decided for keeps the previous answer: a non-dummy designator is never an
/// optional dummy, hence present.
pub fn emitIntrinsicPresentValue(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    const slot = (try optionalDummySlot(ctx, args)) orelse
        return .{ .name = "1", .ty = .i1, .is_ptr = false };
    const cmp = try ctx.nextTemp();
    try builder.compare(cmp, "icmp", "ne", .ptr, slot, .{ .name = "null", .ty = .ptr, .is_ptr = false });
    return .{ .name = cmp, .ty = .i1, .is_ptr = false };
}

fn optionalDummySlot(ctx: *Context, args: []*Expr) EmitError!?ValueRef {
    if (args.len != 1) return null;
    return optionalDummySlotForExpr(ctx, args[0]);
}

/// The incoming pointer slot of an OPTIONAL dummy designator: a null slot means
/// the caller omitted the argument. Anything this cannot decide for keeps the
/// previous answer: a non-dummy designator is never an optional dummy.
pub fn optionalDummySlotForExpr(ctx: *Context, arg: *Expr) EmitError!?ValueRef {
    const name = switch (arg.*) {
        .identifier => |ident| ident,
        else => return null,
    };
    const sym = ctx.findSymbol(name) orelse return null;
    if (sym.storage != .dummy) return null;
    // A required dummy is always present; the placeholder question only arises
    // for OPTIONAL ones. An unknown interface keeps the runtime answer, which
    // is right for an OPTIONAL dummy and harmless for a required one.
    if (shared.optionalFormalOfUnit(ctx, name) == false) return null;
    const slot = ctx.locals.get(name) orelse return null;
    // Dummy parameters are bound to the caller's pointer; locals of other
    // storage classes hold an address this must not reinterpret.
    if (slot.ty != .ptr) return null;
    return slot;
}
