const std = @import("std");

pub const IntegerConstant = struct {
    name: []const u8,
    value: i64,
};

pub const KindArray = struct {
    name: []const u8,
    values: []const i64,
};

/// The KIND arrays published by ISO_FORTRAN_ENV. They list the kinds this
/// implementation actually supports, so REAL_KINDS is ordered ascending and
/// MAXVAL(REAL_KINDS) selects the widest supported REAL kind.
pub const kind_arrays = [_]KindArray{
    .{ .name = "integer_kinds", .values = &.{ 1, 2, 4, 8, 16 } },
    .{ .name = "real_kinds", .values = &.{ 4, 8 } },
    .{ .name = "character_kinds", .values = &.{1} },
    .{ .name = "logical_kinds", .values = &.{ 1, 2, 4, 8 } },
};

pub fn kindArray(name: []const u8) ?[]const i64 {
    for (kind_arrays) |entry| {
        if (std.ascii.eqlIgnoreCase(entry.name, name)) return entry.values;
    }
    return null;
}

pub const integer_constants = [_]IntegerConstant{
    .{ .name = "output_unit", .value = 6 },
    .{ .name = "input_unit", .value = 5 },
    .{ .name = "error_unit", .value = 0 },
    .{ .name = "iostat_end", .value = -1 },
    .{ .name = "iostat_eor", .value = -2 },
    .{ .name = "iostat_inquire_internal_unit", .value = 10 },
    .{ .name = "character_storage_size", .value = 8 },
    .{ .name = "file_storage_size", .value = 8 },
    .{ .name = "numeric_storage_size", .value = 32 },
    .{ .name = "atomic_int_kind", .value = 4 },
    .{ .name = "atomic_logical_kind", .value = 4 },
    .{ .name = "int8", .value = 1 },
    .{ .name = "int16", .value = 2 },
    .{ .name = "int32", .value = 4 },
    .{ .name = "int64", .value = 8 },
    .{ .name = "uint8", .value = 1 },
    .{ .name = "uint16", .value = 2 },
    .{ .name = "uint32", .value = 4 },
    .{ .name = "uint64", .value = 8 },
    .{ .name = "real32", .value = 4 },
    .{ .name = "real64", .value = 8 },
    .{ .name = "real128", .value = 16 },
    .{ .name = "stat_unlocked", .value = 0 },
    .{ .name = "stat_locked", .value = 1 },
    .{ .name = "stat_locked_other_image", .value = 2 },
    .{ .name = "stat_stopped_image", .value = 3 },
    .{ .name = "stat_failed_image", .value = 4 },
};
