const std = @import("std");
const iso_c_binding = @import("../../common/iso_c_binding.zig");
const context = @import("context.zig");
const symbols = @import("../symbol/mod.zig");

pub fn builtinConstant(remote_name: []const u8) ?context.Context.BuiltinConstant {
    const integer_spec = symbols.TypeSpec.fromResolvedKind(.integer, .integer, null);
    const c_char_spec = symbols.TypeSpec.fromResolvedKind(.integer, .integer, null);
    const c_null_char_spec = symbols.TypeSpec.fromResolvedKind(.character, .character, 1).withCharacterLength(.constant, 1);

    if (integerKindValue(remote_name)) |kind_value| {
        return .{ .module_name = "iso_c_binding", .type_spec = integer_spec, .value = .{ .integer = kind_value } };
    }
    if (std.ascii.eqlIgnoreCase(remote_name, "c_char")) {
        return .{ .module_name = "iso_c_binding", .type_spec = c_char_spec, .value = .{ .integer = 1 } };
    }
    for (iso_c_binding.character_constants) |entry| {
        if (std.ascii.eqlIgnoreCase(remote_name, entry.name)) {
            return .{ .module_name = "iso_c_binding", .type_spec = c_null_char_spec, .value = .{ .string = entry.bytes } };
        }
    }
    return null;
}

fn integerKindValue(remote_name: []const u8) ?i64 {
    for (iso_c_binding.integer_kind_values) |entry| {
        if (std.ascii.eqlIgnoreCase(remote_name, entry.name)) return entry.value;
    }
    return null;
}

pub const constant_names = iso_c_binding.constant_names;
