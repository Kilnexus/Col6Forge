const std = @import("std");
const input = @import("../../../../input.zig");
const use_association = @import("../../../../../common/use_association.zig");

pub fn lookup(ctx: anytype, name: []const u8) ?input.sema.KnownProcedureSig {
    if (ctx.unit.is_module_procedure and std.ascii.eqlIgnoreCase(name, ctx.unit.name)) {
        if (ctx.known_procedure_sigs.get(name)) |sig| return sig;
    }
    if (lookupInOwner(ctx, ctx.unit.name, name)) |sig| return sig;
    if (ctx.unit.owner_name) |owner_name| {
        if (lookupInOwner(ctx, owner_name, name)) |sig| return sig;
    }
    if (lookupUseAssociated(ctx, name)) |sig| return sig;
    return ctx.known_procedure_sigs.get(name);
}

fn lookupUseAssociated(ctx: anytype, local_name: []const u8) ?input.sema.KnownProcedureSig {
    var match: ?input.sema.KnownProcedureSig = null;
    var targets = use_association.targetIterator(ctx.unit.use_imports, local_name);
    while (targets.next()) |target| {
        const sig = lookupInOwner(ctx, target.module_name, target.remote_name) orelse continue;
        if (match != null) return null;
        match = sig;
    }
    return match;
}

fn lookupInOwner(ctx: anytype, owner_name: []const u8, name: []const u8) ?input.sema.KnownProcedureSig {
    var key_buf: [256]u8 = undefined;
    const qualified = std.fmt.bufPrint(&key_buf, "{s}::{s}", .{ owner_name, name }) catch return null;
    return ctx.known_procedure_sigs.get(qualified);
}
