const call_emit = @import("../../call/emit.zig");
const dispatch = @import("../../dispatch/mod.zig");
const identifier = @import("../../dispatch/identifier.zig");
const memory = @import("../../memory.zig");
const shared = @import("../shared.zig");

const Expr = shared.Expr;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

pub fn emitIntrinsicAssociated(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len == 0 or args.len > 2) return error.InvalidIntrinsicCall;
    const pointer = (try pointerIdentity(ctx, builder, args[0])) orelse try dispatch.emitExpr(ctx, builder, args[0]);
    if (pointer.ty != .ptr) return error.UnsupportedIntrinsicType;
    const target = if (args.len == 2)
        (try pointerIdentity(ctx, builder, args[1])) orelse try call_emit.emitArgPointer(ctx, builder, args[1])
    else
        ValueRef{ .name = "null", .ty = .ptr, .is_ptr = false };
    const tmp = try ctx.nextTemp();
    try builder.compare(tmp, "icmp", if (args.len == 2) "eq" else "ne", .ptr, pointer, target);
    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
}

fn pointerIdentity(ctx: *Context, builder: anytype, expr: *Expr) EmitError!?ValueRef {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse break :blk null;
            if (!sym.is_pointer) break :blk null;
            break :blk try identifier.emitPointerValue(ctx, builder, name);
        },
        .component => |component_expr| blk: {
            const type_name = ctx.derivedTypeNameForExpr(component_expr.base) orelse break :blk null;
            const component = ctx.lookupDerivedComponentLayout(type_name, component_expr.name) orelse break :blk null;
            if (!component.pointer) break :blk null;
            break :blk try memory.emitLoadedComponentDataPtr(ctx, builder, component_expr);
        },
        else => null,
    };
}
