const std = @import("std");
const context = @import("context.zig");
const resolve_symbols = @import("resolve_symbols.zig");

pub fn genericSpecificAmbiguous(a: context.Context.ProcedureSig, b: context.Context.ProcedureSig) bool {
    return genericSpecificAmbiguousSkipping(null, a, b, null, null);
}

pub fn typeBoundGenericSpecificAmbiguousInInterface(
    self: *const context.Context,
    interface_name: ?[]const u8,
    a: context.Context.ProcedureSig,
    b: context.Context.ProcedureSig,
    a_pass_idx: ?usize,
    b_pass_idx: ?usize,
) bool {
    if (interface_name) |name| {
        if (std.ascii.startsWithIgnoreCase(name, "assignment(") and
            pointerOrAllocatableDistinguishes(a, b)) return false;
        if (std.ascii.startsWithIgnoreCase(name, "assignment(") or
            std.ascii.startsWithIgnoreCase(name, "operator("))
        {
            return genericSpecificAmbiguousSkipping(self, a, b, null, null);
        }
    }
    return genericSpecificAmbiguousSkipping(self, a, b, a_pass_idx, b_pass_idx);
}

fn genericSpecificAmbiguousSkipping(
    self: ?*const context.Context,
    a: context.Context.ProcedureSig,
    b: context.Context.ProcedureSig,
    a_skip_idx: ?usize,
    b_skip_idx: ?usize,
) bool {
    if (a.kind != b.kind) return false;
    if (genericSpecificRequiredArgCount(a, a_skip_idx) != genericSpecificRequiredArgCount(b, b_skip_idx)) return false;

    var a_idx: usize = 0;
    var b_idx: usize = 0;
    while (true) {
        while (genericSpecificShouldSkipArg(a, a_idx, a_skip_idx)) : (a_idx += 1) {}
        while (genericSpecificShouldSkipArg(b, b_idx, b_skip_idx)) : (b_idx += 1) {}
        if (a_idx >= a.args.len or b_idx >= b.args.len) return a_idx >= a.args.len and b_idx >= b.args.len;

        if (!genericSpecificArgEquivalent(self, a.args[a_idx], b.args[b_idx])) return false;
        a_idx += 1;
        b_idx += 1;
    }
}

pub fn genericSpecificAmbiguousInInterface(
    interface_name: ?[]const u8,
    a: context.Context.ProcedureSig,
    b: context.Context.ProcedureSig,
) bool {
    if (interface_name) |name| {
        if (std.ascii.startsWithIgnoreCase(name, "assignment(") and
            pointerOrAllocatableDistinguishes(a, b)) return false;
    }
    return genericSpecificAmbiguous(a, b);
}

fn pointerOrAllocatableDistinguishes(a: context.Context.ProcedureSig, b: context.Context.ProcedureSig) bool {
    const count = @min(a.args.len, b.args.len);
    var idx: usize = 0;
    while (idx < count) : (idx += 1) {
        if (a.args[idx].optional or b.args[idx].optional) continue;
        if (a.args[idx].pointer != b.args[idx].pointer or
            a.args[idx].allocatable != b.args[idx].allocatable) return true;
    }
    return false;
}

fn genericSpecificRequiredArgCount(sig: context.Context.ProcedureSig, skip_idx: ?usize) usize {
    var count: usize = 0;
    for (sig.args, 0..) |arg, idx| {
        if (skip_idx != null and idx == skip_idx.?) continue;
        if (!arg.optional) count += 1;
    }
    return count;
}

fn genericSpecificShouldSkipArg(sig: context.Context.ProcedureSig, idx: usize, skip_idx: ?usize) bool {
    if (idx >= sig.args.len) return false;
    if (skip_idx != null and idx == skip_idx.?) return true;
    return sig.args[idx].optional;
}

fn genericSpecificArgEquivalent(
    self: ?*const context.Context,
    a: context.Context.ProcedureSig.ArgSig,
    b: context.Context.ProcedureSig.ArgSig,
) bool {
    if (a.is_procedure or b.is_procedure) return a.is_procedure and b.is_procedure;
    if (a.rank != b.rank) return false;
    if (a.type_spec.polymorphic and b.type_spec.polymorphic and
        (a.pointer != b.pointer or a.allocatable != b.allocatable)) return false;
    if (a.type_spec.assumed_type or b.type_spec.assumed_type) return true;
    if (a.type_spec.lowered_kind != b.type_spec.lowered_kind) return false;
    if (a.type_spec.lowered_kind == .derived) {
        if (a.type_spec.derived_type_name == null or b.type_spec.derived_type_name == null) return true;
        const a_name = a.type_spec.derived_type_name.?;
        const b_name = b.type_spec.derived_type_name.?;
        if (std.ascii.eqlIgnoreCase(a_name, b_name)) return true;
        const ctx = self orelse return false;
        if (!a.type_spec.polymorphic or !b.type_spec.polymorphic) return false;
        return resolve_symbols.isSameOrExtension(ctx, a_name, b_name) or
            resolve_symbols.isSameOrExtension(ctx, b_name, a_name);
    }
    return true;
}
