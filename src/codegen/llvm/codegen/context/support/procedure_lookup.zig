const std = @import("std");
const input = @import("../../../../input.zig");
const use_association = @import("../../../../../common/use_association.zig");

pub fn lookup(ctx: anytype, name: []const u8) ?input.sema.KnownProcedureSig {
    if (lookupExact(ctx, name)) |sig| return sig;
    const source_name = demangleProcedureName(name) orelse return null;
    if (std.mem.eql(u8, source_name, name)) return null;
    return lookupExact(ctx, source_name);
}

fn lookupExact(ctx: anytype, name: []const u8) ?input.sema.KnownProcedureSig {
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

/// IR names carry the emitting unit as a prefix and a trailing underscore
/// (`proc_main__f1_`, `mod_m__do_it6_`, `double_`) while the ABI metadata is
/// keyed by the Fortran name. Callers ask with the IR name, so the trailing
/// procedure name is the last resort before reporting "no signature".
fn demangleProcedureName(name: []const u8) ?[]const u8 {
    if (!std.mem.endsWith(u8, name, "_")) return null;
    var tail = name;
    if (std.mem.lastIndexOf(u8, name, "__")) |idx| {
        if (idx + 2 < name.len) tail = name[idx + 2 ..];
    }
    tail = std.mem.trimEnd(u8, tail, "_");
    if (tail.len == 0 or std.mem.eql(u8, tail, name)) return null;
    return tail;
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

test "demangleProcedureName recovers the Fortran name from IR names" {
    const testing = std.testing;
    try testing.expectEqualStrings("f1", demangleProcedureName("proc_main__f1_").?);
    try testing.expectEqualStrings("do_it6", demangleProcedureName("mod_m__do_it6_").?);
    try testing.expectEqualStrings("double", demangleProcedureName("double_").?);
    try testing.expect(demangleProcedureName("plain") == null);
    try testing.expect(demangleProcedureName("_") == null);
}
