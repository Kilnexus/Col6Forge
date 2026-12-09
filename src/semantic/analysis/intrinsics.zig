const std = @import("std");

pub const Arity = struct {
    min: usize,
    max: ?usize,
};

pub const ArrayActualMode = enum {
    elemental,
    transformational,
};

const ArrayActualIntrinsicMap = std.StaticStringMap(ArrayActualMode).initComptime(.{
    .{ "BESJ0", .elemental },
    .{ "BESJ1", .elemental },
    .{ "BESJN", .elemental },
    .{ "BESSEL_J0", .elemental },
    .{ "BESSEL_J1", .elemental },
    .{ "BESSEL_Y0", .elemental },
    .{ "BESSEL_Y1", .elemental },
    .{ "BESY0", .elemental },
    .{ "BESY1", .elemental },
    .{ "BESYN", .elemental },
    .{ "DBESJ0", .elemental },
    .{ "DBESJ1", .elemental },
    .{ "DBESJN", .elemental },
    .{ "DBESY0", .elemental },
    .{ "DBESY1", .elemental },
    .{ "DBESYN", .elemental },
    .{ "DERF", .elemental },
    .{ "DERFC", .elemental },
    .{ "ERF", .elemental },
    .{ "ERFC", .elemental },
    .{ "ERFC_SCALED", .elemental },
    .{ "MATMUL", .transformational },
    .{ "SPREAD", .transformational },
});

const IntrinsicArityMap = std.StaticStringMap(Arity).initComptime(.{
    .{ "ABS", Arity{ .min = 1, .max = 1 } },
    .{ "ACOS", Arity{ .min = 1, .max = 1 } },
    .{ "ACOSH", Arity{ .min = 1, .max = 1 } },
    .{ "ACHAR", Arity{ .min = 1, .max = 2 } },
    .{ "AIMAG", Arity{ .min = 1, .max = 1 } },
    .{ "AINT", Arity{ .min = 1, .max = 2 } },
    .{ "ALL", Arity{ .min = 1, .max = 2 } },
    .{ "ALLOCATED", Arity{ .min = 1, .max = 1 } },
    .{ "ALOG", Arity{ .min = 1, .max = 1 } },
    .{ "ALOG10", Arity{ .min = 1, .max = 1 } },
    .{ "AMAX0", Arity{ .min = 2, .max = null } },
    .{ "AMAX1", Arity{ .min = 2, .max = null } },
    .{ "AMIN0", Arity{ .min = 2, .max = null } },
    .{ "AMIN1", Arity{ .min = 2, .max = null } },
    .{ "AMOD", Arity{ .min = 2, .max = 2 } },
    .{ "ANINT", Arity{ .min = 1, .max = 2 } },
    .{ "ANY", Arity{ .min = 1, .max = 2 } },
    .{ "AND", Arity{ .min = 2, .max = 2 } },
    .{ "ADJUSTL", Arity{ .min = 1, .max = 1 } },
    .{ "ADJUSTR", Arity{ .min = 1, .max = 1 } },
    .{ "ASSOCIATED", Arity{ .min = 1, .max = 2 } },
    .{ "PRESENT", Arity{ .min = 1, .max = 1 } },
    .{ "RANK", Arity{ .min = 1, .max = 1 } },
    .{ "ASIN", Arity{ .min = 1, .max = 1 } },
    .{ "ASINH", Arity{ .min = 1, .max = 1 } },
    .{ "ATAN", Arity{ .min = 1, .max = 1 } },
    .{ "ATAN2", Arity{ .min = 2, .max = 2 } },
    .{ "ATANH", Arity{ .min = 1, .max = 1 } },
    .{ "BIT_SIZE", Arity{ .min = 1, .max = 1 } },
    .{ "CHAR", Arity{ .min = 1, .max = 2 } },
    .{ "CEILING", Arity{ .min = 1, .max = 2 } },
    .{ "CABS", Arity{ .min = 1, .max = 1 } },
    .{ "C_ASSOCIATED", Arity{ .min = 1, .max = 2 } },
    .{ "CCOS", Arity{ .min = 1, .max = 1 } },
    .{ "CEXP", Arity{ .min = 1, .max = 1 } },
    .{ "C_F_POINTER", Arity{ .min = 2, .max = 3 } },
    .{ "C_F_PROCPOINTER", Arity{ .min = 2, .max = 2 } },
    .{ "C_FUNLOC", Arity{ .min = 1, .max = 1 } },
    .{ "FAILED_IMAGES", Arity{ .min = 0, .max = 2 } },
    .{ "IMAGE_STATUS", Arity{ .min = 1, .max = 2 } },
    .{ "STOPPED_IMAGES", Arity{ .min = 0, .max = 2 } },
    .{ "CLOG", Arity{ .min = 1, .max = 1 } },
    .{ "COUNT", Arity{ .min = 1, .max = 3 } },
    .{ "CSHIFT", Arity{ .min = 2, .max = 3 } },
    .{ "C_LOC", Arity{ .min = 1, .max = 1 } },
    .{ "CMPLX", Arity{ .min = 1, .max = 3 } },
    .{ "COMPLEX", Arity{ .min = 1, .max = 3 } },
    .{ "CONJG", Arity{ .min = 1, .max = 1 } },
    .{ "COS", Arity{ .min = 1, .max = 1 } },
    .{ "COSH", Arity{ .min = 1, .max = 1 } },
    .{ "CSIN", Arity{ .min = 1, .max = 1 } },
    .{ "CSQRT", Arity{ .min = 1, .max = 1 } },
    .{ "DACOS", Arity{ .min = 1, .max = 1 } },
    .{ "DACOSH", Arity{ .min = 1, .max = 1 } },
    .{ "DABS", Arity{ .min = 1, .max = 1 } },
    .{ "DASIN", Arity{ .min = 1, .max = 1 } },
    .{ "DASINH", Arity{ .min = 1, .max = 1 } },
    .{ "DATAN", Arity{ .min = 1, .max = 1 } },
    .{ "DATAN2", Arity{ .min = 2, .max = 2 } },
    .{ "DATANH", Arity{ .min = 1, .max = 1 } },
    .{ "DBLE", Arity{ .min = 1, .max = 1 } },
    .{ "DCONJG", Arity{ .min = 1, .max = 1 } },
    .{ "DCOS", Arity{ .min = 1, .max = 1 } },
    .{ "DCOSH", Arity{ .min = 1, .max = 1 } },
    .{ "DCMPLX", Arity{ .min = 1, .max = 2 } },
    .{ "DDIM", Arity{ .min = 2, .max = 2 } },
    .{ "DEXP", Arity{ .min = 1, .max = 1 } },
    .{ "DIM", Arity{ .min = 2, .max = 2 } },
    .{ "DGAMMA", Arity{ .min = 1, .max = 1 } },
    .{ "ALGAMA", Arity{ .min = 1, .max = 1 } },
    .{ "DLGAMA", Arity{ .min = 1, .max = 1 } },
    .{ "GAMMA", Arity{ .min = 1, .max = 1 } },
    .{ "LGAMMA", Arity{ .min = 1, .max = 1 } },
    .{ "DIMAG", Arity{ .min = 1, .max = 1 } },
    .{ "DINT", Arity{ .min = 1, .max = 1 } },
    .{ "DLOG", Arity{ .min = 1, .max = 1 } },
    .{ "DLOG10", Arity{ .min = 1, .max = 1 } },
    .{ "DMAX1", Arity{ .min = 2, .max = null } },
    .{ "DMIN1", Arity{ .min = 2, .max = null } },
    .{ "DMOD", Arity{ .min = 2, .max = 2 } },
    .{ "DNINT", Arity{ .min = 1, .max = 1 } },
    .{ "DPMPAR", Arity{ .min = 1, .max = 1 } },
    .{ "DPROD", Arity{ .min = 2, .max = 2 } },
    .{ "DREAL", Arity{ .min = 1, .max = 1 } },
    .{ "DOT_PRODUCT", Arity{ .min = 2, .max = 2 } },
    .{ "DSIGN", Arity{ .min = 2, .max = 2 } },
    .{ "DSHIFTL", Arity{ .min = 3, .max = 3 } },
    .{ "DSHIFTR", Arity{ .min = 3, .max = 3 } },
    .{ "DSIN", Arity{ .min = 1, .max = 1 } },
    .{ "DSINH", Arity{ .min = 1, .max = 1 } },
    .{ "DSQRT", Arity{ .min = 1, .max = 1 } },
    .{ "DTAN", Arity{ .min = 1, .max = 1 } },
    .{ "DTANH", Arity{ .min = 1, .max = 1 } },
    .{ "EPSILON", Arity{ .min = 1, .max = 1 } },
    .{ "EOSHIFT", Arity{ .min = 2, .max = 4 } },
    .{ "ERFC_SCALED", Arity{ .min = 1, .max = 1 } },
    .{ "EXECUTE_COMMAND_LINE", Arity{ .min = 1, .max = 5 } },
    .{ "EXP", Arity{ .min = 1, .max = 1 } },
    .{ "EXTENDS_TYPE_OF", Arity{ .min = 2, .max = 2 } },
    .{ "ETIME", Arity{ .min = 1, .max = 2 } },
    .{ "FINDLOC", Arity{ .min = 2, .max = 5 } },
    .{ "FLOAT", Arity{ .min = 1, .max = 1 } },
    .{ "FLOOR", Arity{ .min = 1, .max = 2 } },
    .{ "HUGE", Arity{ .min = 1, .max = 1 } },
    .{ "IABS", Arity{ .min = 1, .max = 1 } },
    .{ "IACHAR", Arity{ .min = 1, .max = 2 } },
    .{ "ICHAR", Arity{ .min = 1, .max = 2 } },
    .{ "__COL6FORGE_SUBSTRING", Arity{ .min = 3, .max = 3 } },
    .{ "IDIM", Arity{ .min = 2, .max = 2 } },
    .{ "IDINT", Arity{ .min = 1, .max = 1 } },
    .{ "IDNINT", Arity{ .min = 1, .max = 1 } },
    .{ "IFIX", Arity{ .min = 1, .max = 1 } },
    .{ "IBCLR", Arity{ .min = 2, .max = 2 } },
    .{ "IBITS", Arity{ .min = 3, .max = 3 } },
    .{ "IBSET", Arity{ .min = 2, .max = 2 } },
    .{ "IAND", Arity{ .min = 2, .max = 2 } },
    .{ "IEOR", Arity{ .min = 2, .max = 2 } },
    .{ "IOR", Arity{ .min = 2, .max = 2 } },
    .{ "INT", Arity{ .min = 1, .max = 2 } },
    .{ "INT2", Arity{ .min = 1, .max = 1 } },
    .{ "INT8", Arity{ .min = 1, .max = 1 } },
    .{ "IS_CONTIGUOUS", Arity{ .min = 1, .max = 1 } },
    .{ "ISHFT", Arity{ .min = 2, .max = 2 } },
    .{ "ISHFTC", Arity{ .min = 2, .max = 3 } },
    .{ "ISIGN", Arity{ .min = 2, .max = 2 } },
    .{ "KIND", Arity{ .min = 1, .max = 1 } },
    .{ "INDEX", Arity{ .min = 2, .max = 4 } },
    .{ "LEN", Arity{ .min = 1, .max = 2 } },
    .{ "LEN_TRIM", Arity{ .min = 1, .max = 2 } },
    .{ "LBOUND", Arity{ .min = 1, .max = 3 } },
    .{ "LOGICAL", Arity{ .min = 1, .max = 2 } },
    .{ "TRIM", Arity{ .min = 1, .max = 1 } },
    .{ "LOG", Arity{ .min = 1, .max = 1 } },
    .{ "LOG10", Arity{ .min = 1, .max = 1 } },
    .{ "MASKL", Arity{ .min = 1, .max = 2 } },
    .{ "MASKR", Arity{ .min = 1, .max = 2 } },
    .{ "MATMUL", Arity{ .min = 2, .max = 2 } },
    .{ "MOVE_ALLOC", Arity{ .min = 2, .max = 4 } },
    .{ "MVBITS", Arity{ .min = 5, .max = 5 } },
    .{ "MAX", Arity{ .min = 2, .max = null } },
    .{ "MAXLOC", Arity{ .min = 1, .max = 5 } },
    .{ "MAXVAL", Arity{ .min = 1, .max = 3 } },
    .{ "MAX0", Arity{ .min = 2, .max = null } },
    .{ "MAX1", Arity{ .min = 2, .max = null } },
    .{ "MERGE", Arity{ .min = 3, .max = 3 } },
    .{ "MERGE_BITS", Arity{ .min = 3, .max = 3 } },
    .{ "MIN", Arity{ .min = 2, .max = null } },
    .{ "MINLOC", Arity{ .min = 1, .max = 5 } },
    .{ "MINVAL", Arity{ .min = 1, .max = 3 } },
    .{ "MIN0", Arity{ .min = 2, .max = null } },
    .{ "MIN1", Arity{ .min = 2, .max = null } },
    .{ "MOD", Arity{ .min = 2, .max = 2 } },
    .{ "NINT", Arity{ .min = 1, .max = 2 } },
    .{ "NULL", Arity{ .min = 0, .max = 1 } },
    .{ "OR", Arity{ .min = 2, .max = 2 } },
    .{ "PACK", Arity{ .min = 2, .max = 3 } },
    .{ "RAND", Arity{ .min = 0, .max = 1 } },
    .{ "REAL", Arity{ .min = 1, .max = 2 } },
    .{ "REPEAT", Arity{ .min = 2, .max = 2 } },
    .{ "RESHAPE", Arity{ .min = 2, .max = 4 } },
    .{ "SCAN", Arity{ .min = 2, .max = 4 } },
    .{ "SELECTED_CHAR_KIND", Arity{ .min = 1, .max = 1 } },
    .{ "SELECTED_INT_KIND", Arity{ .min = 1, .max = 1 } },
    .{ "SELECTED_REAL_KIND", Arity{ .min = 1, .max = 2 } },
    .{ "SELECTED_UNSIGNED_KIND", Arity{ .min = 1, .max = 1 } },
    .{ "SHAPE", Arity{ .min = 1, .max = 2 } },
    .{ "SIZE", Arity{ .min = 1, .max = 3 } },
    .{ "SIZEOF", Arity{ .min = 1, .max = 1 } },
    .{ "C_SIZEOF", Arity{ .min = 1, .max = 1 } },
    .{ "STORAGE_SIZE", Arity{ .min = 1, .max = 2 } },
    .{ "SAME_TYPE_AS", Arity{ .min = 2, .max = 2 } },
    .{ "MODULO", Arity{ .min = 2, .max = 2 } },
    .{ "TINY", Arity{ .min = 1, .max = 1 } },
    .{ "LOC", Arity{ .min = 1, .max = 1 } },
    .{ "SIGN", Arity{ .min = 2, .max = 2 } },
    .{ "SIN", Arity{ .min = 1, .max = 1 } },
    .{ "SINH", Arity{ .min = 1, .max = 1 } },
    .{ "SIGNAL", Arity{ .min = 2, .max = 3 } },
    .{ "SNGL", Arity{ .min = 1, .max = 1 } },
    .{ "SQRT", Arity{ .min = 1, .max = 1 } },
    .{ "SUM", Arity{ .min = 1, .max = 3 } },
    .{ "TAN", Arity{ .min = 1, .max = 1 } },
    .{ "TANH", Arity{ .min = 1, .max = 1 } },
    .{ "TRANSFER", Arity{ .min = 2, .max = 3 } },
    .{ "TRANSPOSE", Arity{ .min = 1, .max = 1 } },
    .{ "UBOUND", Arity{ .min = 1, .max = 3 } },
    .{ "UNPACK", Arity{ .min = 3, .max = 3 } },
    .{ "VERIFY", Arity{ .min = 2, .max = 4 } },
    .{ "XOR", Arity{ .min = 2, .max = 2 } },
    .{ "ZABS", Arity{ .min = 1, .max = 1 } },
    .{ "ZCOS", Arity{ .min = 1, .max = 1 } },
    .{ "ZEXP", Arity{ .min = 1, .max = 1 } },
    .{ "ZLOG", Arity{ .min = 1, .max = 1 } },
    .{ "ZSIN", Arity{ .min = 1, .max = 1 } },
    .{ "ZSQRT", Arity{ .min = 1, .max = 1 } },
    .{ "ACCESS", Arity{ .min = 2, .max = 2 } },
    .{ "CHDIR", Arity{ .min = 1, .max = 2 } },
    .{ "CHMOD", Arity{ .min = 2, .max = 3 } },
    .{ "CTIME", Arity{ .min = 2, .max = 2 } },
    .{ "DATE_AND_TIME", Arity{ .min = 0, .max = 4 } },
    .{ "FDATE", Arity{ .min = 1, .max = 1 } },
    .{ "FGET", Arity{ .min = 1, .max = 2 } },
    .{ "FGETC", Arity{ .min = 2, .max = 3 } },
    .{ "FPUT", Arity{ .min = 1, .max = 2 } },
    .{ "FPUTC", Arity{ .min = 2, .max = 3 } },
    .{ "GERROR", Arity{ .min = 1, .max = 1 } },
    .{ "GET_COMMAND", Arity{ .min = 0, .max = 3 } },
    .{ "GET_COMMAND_ARGUMENT", Arity{ .min = 1, .max = 4 } },
    .{ "COMMAND_ARGUMENT_COUNT", Arity{ .min = 0, .max = 0 } },
    .{ "GET_ENVIRONMENT_VARIABLE", Arity{ .min = 1, .max = 5 } },
    .{ "GETARG", Arity{ .min = 2, .max = 2 } },
    .{ "GETCWD", Arity{ .min = 1, .max = 2 } },
    .{ "GETENV", Arity{ .min = 2, .max = 2 } },
    .{ "GETLOG", Arity{ .min = 1, .max = 1 } },
    .{ "HOSTNM", Arity{ .min = 1, .max = 2 } },
    .{ "LINK", Arity{ .min = 2, .max = 3 } },
    .{ "LSTAT", Arity{ .min = 2, .max = 3 } },
    .{ "FSTAT", Arity{ .min = 2, .max = 3 } },
    .{ "PERROR", Arity{ .min = 1, .max = 1 } },
    .{ "RENAME", Arity{ .min = 2, .max = 3 } },
    .{ "STAT", Arity{ .min = 2, .max = 3 } },
    .{ "SYMLNK", Arity{ .min = 2, .max = 3 } },
    .{ "SYSTEM", Arity{ .min = 1, .max = 2 } },
    .{ "UNLINK", Arity{ .min = 1, .max = 1 } },
});

pub fn arity(name: []const u8) ?Arity {
    var upper_buf: [64]u8 = undefined;
    if (name.len > upper_buf.len) return null;
    for (name, 0..) |ch, i| {
        upper_buf[i] = std.ascii.toUpper(ch);
    }
    return IntrinsicArityMap.get(upper_buf[0..name.len]);
}

pub fn isIntrinsicName(name: []const u8) bool {
    return arity(name) != null or
        std.ascii.eqlIgnoreCase(name, "random_init") or
        std.ascii.eqlIgnoreCase(name, "random_number") or
        std.ascii.eqlIgnoreCase(name, "random_seed");
}

pub fn arrayActualMode(name: []const u8, arg_count: usize) ?ArrayActualMode {
    var upper_buf: [64]u8 = undefined;
    if (name.len > upper_buf.len) return null;
    for (name, 0..) |ch, i| upper_buf[i] = std.ascii.toUpper(ch);
    const upper = upper_buf[0..name.len];
    if (std.mem.eql(u8, upper, "BESSEL_JN") or std.mem.eql(u8, upper, "BESSEL_YN")) {
        return if (arg_count == 3) .transformational else .elemental;
    }
    return ArrayActualIntrinsicMap.get(upper);
}

test "intrinsic lookup is case-insensitive" {
    const testing = std.testing;
    try testing.expect(isIntrinsicName("atan2"));
    try testing.expect(isIntrinsicName("DaTaN2"));
    try testing.expect(isIntrinsicName("all"));
    try testing.expect(isIntrinsicName("shape"));
    try testing.expectEqual(@as(?Arity, .{ .min = 2, .max = 2 }), arity("atan2"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 2 }), arity("all"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 2 }), arity("shape"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 2 }), arity("real"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 3 }), arity("sum"));
    try testing.expectEqual(@as(?Arity, .{ .min = 2, .max = 2 }), arity("same_type_as"));
    try testing.expectEqual(@as(?Arity, .{ .min = 2, .max = 2 }), arity("extends_type_of"));
    try testing.expectEqual(@as(?Arity, .{ .min = 0, .max = 1 }), arity("rand"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 2 }), arity("nint"));
    try testing.expectEqual(@as(?Arity, .{ .min = 2, .max = 4 }), arity("eoshift"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 5 }), arity("execute_command_line"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 5 }), arity("maxloc"));
    try testing.expectEqual(@as(?Arity, .{ .min = 1, .max = 3 }), arity("minval"));
    try testing.expectEqual(@as(?Arity, null), arity("not_an_intrinsic"));
}
