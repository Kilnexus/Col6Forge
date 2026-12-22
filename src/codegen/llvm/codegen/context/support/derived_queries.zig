const std = @import("std");
const input = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const llvm_types = @import("../../../types.zig");
const types = @import("../types.zig");

pub fn lookupDerivedBinding(self: anytype, type_name: []const u8, binding_name: []const u8) ?types.DerivedBindingInfo {
    var current_name: ?[]const u8 = type_name;
    while (current_name) |name| {
        const derived = findDerivedTypeDef(self, name) orelse return null;
        for (derived.bindings) |binding| {
            if (std.ascii.eqlIgnoreCase(binding.name, binding_name)) {
                return .{
                    .name = binding.name,
                    .owner_name = binding.owner_name,
                    .owner_kind = binding.owner_kind,
                    .interface_name = binding.interface_name,
                    .implementation_name = binding.implementation_name,
                    .deferred = binding.deferred,
                    .nopass = binding.nopass,
                    .pass_name = binding.pass_name,
                    .non_overridable = binding.non_overridable,
                };
            }
        }
        current_name = derived.parent_name;
    }
    return null;
}

/// A type-bound generic is recorded as one entry per specific binding, so a
/// plain name lookup returns whichever specific was declared first. A call has
/// to pick the specific whose signature accepts the actual argument count
/// (the passed object counts as one argument unless the binding is NOPASS).
pub fn lookupDerivedBindingForCall(
    self: anytype,
    type_name: []const u8,
    binding_name: []const u8,
    extra_actuals: usize,
) ?types.DerivedBindingInfo {
    var current_name: ?[]const u8 = type_name;
    var first_match: ?types.DerivedBindingInfo = null;
    while (current_name) |name| {
        const derived = findDerivedTypeDef(self, name) orelse return first_match;
        for (derived.bindings) |binding| {
            if (!std.ascii.eqlIgnoreCase(binding.name, binding_name)) continue;
            const info = types.DerivedBindingInfo{
                .name = binding.name,
                .owner_name = binding.owner_name,
                .owner_kind = binding.owner_kind,
                .interface_name = binding.interface_name,
                .implementation_name = binding.implementation_name,
                .deferred = binding.deferred,
                .nopass = binding.nopass,
                .pass_name = binding.pass_name,
                .non_overridable = binding.non_overridable,
            };
            if (first_match == null) first_match = info;
            if (boundCallArityMatches(self, info, extra_actuals)) return info;
        }
        current_name = derived.parent_name;
    }
    return first_match;
}

fn boundCallArityMatches(self: anytype, binding: types.DerivedBindingInfo, extra_actuals: usize) bool {
    const proc_name = binding.implementation_name orelse binding.interface_name orelse binding.name;
    const lookup_name = if (binding.owner_name) |owner_name|
        std.fmt.allocPrint(self.allocator, "{s}::{s}", .{ owner_name, proc_name }) catch proc_name
    else
        proc_name;
    const sig = self.lookupKnownProcedureSig(lookup_name) orelse
        self.lookupKnownProcedureSig(proc_name) orelse return false;
    const passed: usize = if (binding.nopass) 0 else 1;
    const total = extra_actuals + passed;
    if (total > sig.arg_count) return false;
    if (sig.args.len == 0) return total == sig.arg_count;
    var required: usize = 0;
    for (sig.args) |arg| {
        if (!arg.optional) required += 1;
    }
    return total >= required;
}

pub fn derivedTypeNameForExpr(self: anytype, expr: *const input.Expr) ?[]const u8 {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const sym = self.findSymbol(name) orelse break :blk null;
            if (sym.loweredKind() != .derived) break :blk null;
            break :blk sym.type_spec.derived_type_name;
        },
        .call_or_subscript => |call| blk: {
            const sym = self.findSymbol(call.name) orelse break :blk null;
            if (sym.loweredKind() != .derived) break :blk null;
            break :blk sym.type_spec.derived_type_name;
        },
        .substring => |sub| blk: {
            const sym = self.findSymbol(sub.name) orelse break :blk null;
            if (sym.loweredKind() != .derived) break :blk null;
            break :blk sym.type_spec.derived_type_name;
        },
        .component => |comp| blk: {
            const base_name = derivedTypeNameForExpr(self, comp.base) orelse break :blk null;
            const component = self.lookupDerivedComponentLayout(base_name, comp.name) orelse break :blk null;
            if (component.type_spec.lowered_kind != .derived) break :blk null;
            break :blk component.type_spec.derived_type_name;
        },
        else => null,
    };
}

pub fn componentIRType(self: anytype, comp: input.ComponentExpr) !ir.IRType {
    const base_name = derivedTypeNameForExpr(self, comp.base) orelse return error.UnknownSymbol;
    const component = self.lookupDerivedComponentLayout(base_name, comp.name) orelse return error.UnknownSymbol;
    return if (component.procedure or component.pointer or component.type_spec.lowered_kind == .character or component.type_spec.lowered_kind == .derived)
        .ptr
    else
        self.typeForTypeSpec(component.type_spec);
}

/// Resolve a component access to its layout when the component holds CHARACTER data.
pub fn characterComponentLayout(self: anytype, comp: input.ComponentExpr) ?types.DerivedComponentLayout {
    const base_name = derivedTypeNameForExpr(self, comp.base) orelse return null;
    const component = self.lookupDerivedComponentLayout(base_name, comp.name) orelse return null;
    if (component.procedure) return null;
    if (component.type_spec.lowered_kind != .character) return null;
    return component;
}

fn findDerivedTypeDef(self: anytype, name: []const u8) ?input.DerivedTypeDef {
    for (self.unit.decls) |decl| {
        if (decl != .derived_type_def) continue;
        if (std.ascii.eqlIgnoreCase(decl.derived_type_def.name, name)) return decl.derived_type_def;
    }
    return null;
}
