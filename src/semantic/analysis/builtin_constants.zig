//! Intrinsic-module builtin constant registry.
//!
//! Split out of `resolve_symbols.zig`; behavior is unchanged.
const std = @import("std");
const case_insensitive = @import("../../common/case_insensitive.zig");
const iso_fortran_env = @import("../../common/iso_fortran_env.zig");
const iso_c_binding_constants = @import("iso_c_binding_constants.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");

const TypeSpec = symbols.TypeSpec;
pub const MAX_IDENT_LEN: usize = 64;

pub fn installBuiltinConstants(self: *context.Context) !void {
    if (self.builtin_constants.count() != 0) return;
    const integer_spec = TypeSpec.fromResolvedKind(.integer, .integer, null);
    for (iso_fortran_env.integer_constants) |entry| {
        try putBuiltinConstant(self, "iso_fortran_env", entry.name, integer_spec, .{ .integer = entry.value });
    }
    for (iso_c_binding_constants.constant_names) |name| {
        const builtin = iso_c_binding_constants.builtinConstant(name) orelse continue;
        try putBuiltinConstant(self, "iso_c_binding", name, builtin.type_spec, builtin.value);
    }
}

fn putBuiltinConstant(
    self: *context.Context,
    module_name: []const u8,
    name: []const u8,
    type_spec: TypeSpec,
    value: symbols.ConstValue,
) !void {
    const key = try case_insensitive.lowerDup(self.arena, name);
    try self.builtin_constants.put(key, .{
        .module_name = module_name,
        .type_spec = type_spec,
        .value = value,
    });
}

pub fn findBuiltinConstant(self: *context.Context, name: []const u8) ?context.Context.BuiltinConstant {
    return getLowercaseMapValue(context.Context.BuiltinConstant, &self.builtin_constants, name);
}

pub fn findBuiltinModuleConstant(
    self: *context.Context,
    module_name: []const u8,
    name: []const u8,
) ?context.Context.BuiltinConstant {
    const constant = findBuiltinConstant(self, name) orelse return null;
    if (!moduleNameMatches(module_name, constant.module_name)) return null;
    return constant;
}

/// Resolve a renamed intrinsic-module constant, e.g.
/// `use iso_fortran_env, only: bits_kind => int32`, which is not a symbol in
/// the current scope when the USE import binding is skipped.
pub fn lookupUseAssociatedBuiltinConstant(
    self: *context.Context,
    name: []const u8,
) ?context.Context.BuiltinConstant {
    for (self.unit.use_imports) |use_stmt| {
        if (use_stmt.module_nature == .non_intrinsic) continue;
        if (!use_stmt.has_only) continue;
        for (use_stmt.only_items) |item| {
            if (item.generic_spec) continue;
            if (!std.ascii.eqlIgnoreCase(item.local_name, name)) continue;
            if (findBuiltinModuleConstant(self, use_stmt.module_name, item.remote_name)) |builtin| return builtin;
            if (findBuiltinConstant(self, item.remote_name)) |builtin| return builtin;
        }
    }
    return null;
}

pub fn moduleNameMatches(module_name: []const u8, normalized: []const u8) bool {
    if (module_name.len != normalized.len) return false;
    var key_buf: [MAX_IDENT_LEN]u8 = undefined;
    if (module_name.len <= key_buf.len) {
        const lowered = toLowerInBuffer(module_name, &key_buf);
        return std.mem.eql(u8, lowered, normalized);
    }
    return std.ascii.eqlIgnoreCase(module_name, normalized);
}

pub fn toLowerInBuffer(text: []const u8, buf: *[MAX_IDENT_LEN]u8) []const u8 {
    std.debug.assert(text.len <= buf.len);
    for (text, 0..) |ch, i| buf[i] = std.ascii.toLower(ch);
    return buf[0..text.len];
}

pub fn getLowercaseMapValue(
    comptime T: type,
    map: *const std.StringHashMap(T),
    name: []const u8,
) ?T {
    var key_buf: [MAX_IDENT_LEN]u8 = undefined;
    if (name.len <= key_buf.len) {
        const key = toLowerInBuffer(name, &key_buf);
        return map.get(key);
    }

    // Long identifiers are rare; avoid arena allocation by scanning map keys.
    var it = map.iterator();
    while (it.next()) |entry| {
        const key = entry.key_ptr.*;
        if (key.len != name.len) continue;
        if (std.ascii.eqlIgnoreCase(key, name)) return entry.value_ptr.*;
    }
    return null;
}
