//! Runtime tracking for managed allocatable data pointers.
//!
//! The pointer value lives in an entry-block slot so a free site in another
//! control-flow path can load it instead of reusing an SSA value that does not
//! dominate the site.
const types = @import("../types.zig");

pub fn register(ctx: anytype, name: []const u8, slot: types.ValueRef) !void {
    try ctx.managed_ptr_slots.put(name, slot);
}

pub fn get(ctx: anytype, name: []const u8) ?types.ValueRef {
    return ctx.managed_ptr_slots.get(name);
}
