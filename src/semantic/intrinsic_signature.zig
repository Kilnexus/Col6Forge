const std = @import("std");
const ast = @import("../ast/nodes.zig");
const symbols = @import("symbol/mod.zig");

const IntrinsicReturnTypeMap = std.StaticStringMap(ast.TypeKind).initComptime(.{
    .{ "CMPLX", .complex },
    .{ "COMPLEX", .complex },
    .{ "CONJG", .complex },
    .{ "CSIN", .complex },
    .{ "CCOS", .complex },
    .{ "CEXP", .complex },
    .{ "CLOG", .complex },
    .{ "CSQRT", .complex },
    .{ "ZCOS", .complex_double },
    .{ "ZSIN", .complex_double },
    .{ "ZEXP", .complex_double },
    .{ "ZLOG", .complex_double },
    .{ "ZSQRT", .complex_double },
    .{ "DCMPLX", .complex_double },
    .{ "DCONJG", .complex_double },
    .{ "ANY", .logical },
    .{ "ALL", .logical },
    .{ "ALLOCATED", .logical },
    .{ "ASSOCIATED", .logical },
    .{ "EXTENDS_TYPE_OF", .logical },
    .{ "IS_CONTIGUOUS", .logical },
    .{ "LOGICAL", .logical },
    .{ "PRESENT", .logical },
    .{ "SAME_TYPE_AS", .logical },
    .{ "C_ASSOCIATED", .logical },
    .{ "KIND", .integer },
    .{ "CEILING", .integer },
    .{ "FLOOR", .integer },
    .{ "INT", .integer },
    .{ "INT2", .integer },
    .{ "INT8", .integer },
    .{ "ACCESS", .integer },
    .{ "CHDIR", .integer },
    .{ "CHMOD", .integer },
    .{ "FGET", .integer },
    .{ "FGETC", .integer },
    .{ "FPUT", .integer },
    .{ "FPUTC", .integer },
    .{ "GETCWD", .integer },
    .{ "HOSTNM", .integer },
    .{ "IFIX", .integer },
    .{ "IDINT", .integer },
    .{ "NINT", .integer },
    .{ "IDNINT", .integer },
    .{ "IABS", .integer },
    .{ "MOD", .integer },
    .{ "LOC", .integer },
    .{ "ISIGN", .integer },
    .{ "IDIM", .integer },
    .{ "MIN0", .integer },
    .{ "MIN1", .integer },
    .{ "MAX0", .integer },
    .{ "MAX1", .integer },
    .{ "ICHAR", .integer },
    .{ "IACHAR", .integer },
    .{ "IBCLR", .integer },
    .{ "IBITS", .integer },
    .{ "IBSET", .integer },
    .{ "IAND", .integer },
    .{ "IEOR", .integer },
    .{ "IOR", .integer },
    .{ "NOT", .integer },
    .{ "SHIFTA", .integer },
    .{ "SHIFTL", .integer },
    .{ "SHIFTR", .integer },
    .{ "LSHIFT", .integer },
    .{ "RSHIFT", .integer },
    .{ "FRACTION", .real },
    .{ "SCALE", .real },
    .{ "EXPONENT", .integer },
    .{ "IALL", .integer },
    .{ "IANY", .integer },
    .{ "IPARITY", .integer },
    .{ "UMASKL", .integer },
    .{ "UMASKR", .integer },
    .{ "UINT", .integer },
    .{ "ISHFT", .integer },
    .{ "ISHFTC", .integer },
    .{ "COUNT", .integer },
    .{ "MINLOC", .integer },
    .{ "MAXLOC", .integer },
    .{ "SIGNAL", .integer },
    .{ "INDEX", .integer },
    .{ "LINK", .integer },
    .{ "LEN", .integer },
    .{ "LEN_TRIM", .integer },
    .{ "ADJUSTL", .character },
    .{ "ADJUSTR", .character },
    .{ "LBOUND", .integer },
    .{ "RANK", .integer },
    .{ "LSTAT", .integer },
    .{ "FSTAT", .integer },
    .{ "RENAME", .integer },
    .{ "STAT", .integer },
    .{ "SYMLNK", .integer },
    .{ "SYSTEM", .integer },
    .{ "UBOUND", .integer },
    .{ "UNLINK", .integer },
    .{ "SHAPE", .integer },
    .{ "SCAN", .integer },
    .{ "SIZE", .integer },
    .{ "SIZEOF", .integer },
    .{ "C_SIZEOF", .integer },
    .{ "STORAGE_SIZE", .integer },
    .{ "BIT_SIZE", .integer },
    .{ "PRECISION", .integer },
    .{ "RANGE", .integer },
    .{ "RADIX", .integer },
    .{ "MAXEXPONENT", .integer },
    .{ "MINEXPONENT", .integer },
    .{ "DIGITS", .integer },
    .{ "DSHIFTL", .integer },
    .{ "DSHIFTR", .integer },
    .{ "MASKL", .integer },
    .{ "MASKR", .integer },
    .{ "MERGE_BITS", .integer },
    .{ "AND", .integer },
    .{ "OR", .integer },
    .{ "XOR", .integer },
    .{ "COMMAND_ARGUMENT_COUNT", .integer },
    .{ "VERIFY", .integer },
    .{ "ACHAR", .character },
    .{ "CHAR", .character },
    .{ "REPEAT", .character },
    .{ "TRIM", .character },
    .{ "DBLE", .double_precision },
    .{ "DFLOAT", .double_precision },
    .{ "DINT", .double_precision },
    .{ "DNINT", .double_precision },
    .{ "DMOD", .double_precision },
    .{ "DSIGN", .double_precision },
    .{ "DDIM", .double_precision },
    .{ "DMIN1", .double_precision },
    .{ "DMAX1", .double_precision },
    .{ "DABS", .double_precision },
    .{ "DSQRT", .double_precision },
    .{ "DEXP", .double_precision },
    .{ "DLOG", .double_precision },
    .{ "DLOG10", .double_precision },
    .{ "ETIME", .real },
    .{ "DSIN", .double_precision },
    .{ "DCOS", .double_precision },
    .{ "DTAN", .double_precision },
    .{ "DASIN", .double_precision },
    .{ "DACOS", .double_precision },
    .{ "DATAN", .double_precision },
    .{ "DATAN2", .double_precision },
    .{ "DSINH", .double_precision },
    .{ "DCOSH", .double_precision },
    .{ "DTANH", .double_precision },
    .{ "DASINH", .double_precision },
    .{ "DACOSH", .double_precision },
    .{ "DATANH", .double_precision },
    .{ "DIMAG", .double_precision },
    .{ "DPROD", .double_precision },
    .{ "DOT_PRODUCT", .real },
    .{ "FLOAT", .real },
    .{ "REAL", .real },
    .{ "DPMPAR", .real },
    .{ "SNGL", .real },
    .{ "RAND", .real },
    .{ "AINT", .real },
    .{ "ANINT", .real },
    .{ "AMOD", .real },
    .{ "AMIN0", .real },
    .{ "AMIN1", .real },
    .{ "AMAX0", .real },
    .{ "AMAX1", .real },
    .{ "AIMAG", .real },
    .{ "CABS", .real },
    .{ "ZABS", .real },
    .{ "EPSILON", .real },
    .{ "HUGE", .real },
    .{ "THIS_IMAGE", .integer },
    .{ "NUM_IMAGES", .integer },
    .{ "EXP", .real },
    .{ "ALOG", .real },
    .{ "ALOG10", .real },
    .{ "ATAN2", .real },
});

const IntrinsicSameArgMap = std.StaticStringMap(void).initComptime(.{
    .{ "SQRT", {} },
    .{ "EXP", {} },
    .{ "ALOG", {} },
    .{ "ALOG10", {} },
    .{ "LOG", {} },
    .{ "LOG10", {} },
    .{ "SIN", {} },
    .{ "COS", {} },
    .{ "TAN", {} },
    .{ "ASIN", {} },
    .{ "ACOS", {} },
    .{ "ATAN", {} },
    .{ "SINH", {} },
    .{ "COSH", {} },
    .{ "TANH", {} },
    .{ "ASINH", {} },
    .{ "ACOSH", {} },
    .{ "ATANH", {} },
    .{ "AINT", {} },
    .{ "ANINT", {} },
    .{ "TINY", {} },
    .{ "NEAREST", {} },
});

const IntrinsicHomogeneousArgsMap = std.StaticStringMap(void).initComptime(.{
    .{ "MAX", {} },
    .{ "MIN", {} },
    .{ "MOD", {} },
    .{ "MODULO", {} },
    .{ "SIGN", {} },
    .{ "DIM", {} },
});

pub fn resultDependsOnArgs(name: []const u8) bool {
    var upper_buf: [64]u8 = undefined;
    if (name.len > upper_buf.len) return false;
    for (name, 0..) |ch, i| upper_buf[i] = std.ascii.toUpper(ch);
    const upper = upper_buf[0..name.len];
    if (std.mem.eql(u8, upper, "ABS")) return true;
    if (std.mem.eql(u8, upper, "PACK")) return true;
    if (std.mem.eql(u8, upper, "TRANSPOSE")) return true;
    if (std.mem.eql(u8, upper, "CSHIFT")) return true;
    if (std.mem.eql(u8, upper, "EOSHIFT")) return true;
    if (std.mem.eql(u8, upper, "MERGE")) return true;
    if (std.mem.eql(u8, upper, "AND") or std.mem.eql(u8, upper, "OR") or std.mem.eql(u8, upper, "XOR")) return true;
    if (std.mem.eql(u8, upper, "REPEAT")) return true;
    if (std.mem.eql(u8, upper, "TRANSFER")) return true;
    if (std.mem.eql(u8, upper, "HUGE")) return true;
    if (std.mem.eql(u8, upper, "UINT") or
        std.mem.eql(u8, upper, "NOT") or
        std.mem.eql(u8, upper, "SHIFTA") or
        std.mem.eql(u8, upper, "SHIFTL") or
        std.mem.eql(u8, upper, "SHIFTR") or
        std.mem.eql(u8, upper, "LSHIFT") or
        std.mem.eql(u8, upper, "RSHIFT") or
        std.mem.eql(u8, upper, "FRACTION") or
        std.mem.eql(u8, upper, "SCALE") or
        std.mem.eql(u8, upper, "IALL") or
        std.mem.eql(u8, upper, "IANY") or
        std.mem.eql(u8, upper, "IPARITY") or
        std.mem.eql(u8, upper, "UMASKL") or
        std.mem.eql(u8, upper, "UMASKR"))
    {
        return true;
    }
    if (std.mem.eql(u8, upper, "MINVAL") or std.mem.eql(u8, upper, "MAXVAL")) return true;
    if (std.mem.eql(u8, upper, "MINLOC") or std.mem.eql(u8, upper, "MAXLOC")) return true;
    if (IntrinsicSameArgMap.has(upper)) return true;
    if (IntrinsicHomogeneousArgsMap.has(upper)) return true;
    return false;
}

pub fn inferResultType(
    name: []const u8,
    current: symbols.TypeSpec,
    args: []const symbols.TypeSpec,
) !symbols.TypeSpec {
    var upper_buf: [64]u8 = undefined;
    if (name.len > upper_buf.len) return current;
    for (name, 0..) |ch, i| upper_buf[i] = std.ascii.toUpper(ch);
    const upper = upper_buf[0..name.len];

    if (std.mem.eql(u8, upper, "__COL6FORGE_SUBSTRING")) {
        return symbols.TypeSpec.fromResolvedKind(.character, .character, null).withCharacterLength(.deferred, null);
    }

    if (std.mem.eql(u8, upper, "RESHAPE")) {
        if (args.len == 0) return current;
        return args[0];
    }

    if (std.mem.eql(u8, upper, "PACK") or
        std.mem.eql(u8, upper, "TRANSPOSE") or
        std.mem.eql(u8, upper, "CSHIFT") or
        std.mem.eql(u8, upper, "EOSHIFT"))
    {
        if (args.len == 0) return current;
        return args[0];
    }

    if (std.mem.eql(u8, upper, "SUM") or
        std.mem.eql(u8, upper, "MINVAL") or
        std.mem.eql(u8, upper, "MAXVAL"))
    {
        if (args.len == 0) return current;
        return args[0];
    }

    if (std.mem.eql(u8, upper, "MERGE")) {
        if (args.len == 0) return current;
        return args[0];
    }

    if (std.mem.eql(u8, upper, "DOT_PRODUCT")) {
        if (args.len != 0 and args[0].lowered_kind == .logical) {
            return symbols.TypeSpec.fromResolvedKind(.logical, .logical, args[0].kind_value);
        }
    }

    if (std.mem.eql(u8, upper, "NORM2")) {
        if (args.len == 0) return current;
        return args[0];
    }

    if (std.mem.eql(u8, upper, "HUGE")) {
        if (args.len == 0) return current;
        return hugeReturnType(args[0], current);
    }

    if (std.mem.eql(u8, upper, "AND") or std.mem.eql(u8, upper, "OR") or std.mem.eql(u8, upper, "XOR")) {
        if (args.len != 0 and args[0].lowered_kind == .logical) {
            return symbols.TypeSpec.fromResolvedKind(.logical, .logical, args[0].kind_value);
        }
    }

    if (std.mem.eql(u8, upper, "PARITY") or
        std.mem.eql(u8, upper, "ISNAN") or
        std.mem.eql(u8, upper, "IS_IOSTAT_END") or
        std.mem.eql(u8, upper, "IS_IOSTAT_EOR") or
        std.mem.eql(u8, upper, "BGE") or
        std.mem.eql(u8, upper, "BTEST") or
        std.mem.eql(u8, upper, "BGT") or
        std.mem.eql(u8, upper, "BLE") or
        std.mem.eql(u8, upper, "BLT") or
        std.mem.eql(u8, upper, "LGE") or
        std.mem.eql(u8, upper, "LGT") or
        std.mem.eql(u8, upper, "LLE") or
        std.mem.eql(u8, upper, "LLT"))
    {
        return fixedTypeSpec(.logical);
    }

    if (std.mem.eql(u8, upper, "NEW_LINE")) {
        return fixedTypeSpec(.character);
    }

    if (IntrinsicReturnTypeMap.get(upper)) |kind| {
        return fixedTypeSpec(kind);
    }

    if (std.mem.eql(u8, upper, "ABS")) {
        if (args.len == 0) return current;
        return absReturnType(args[0]);
    }

    if (std.mem.eql(u8, upper, "REPEAT")) {
        if (args.len == 0) return current;
        return repeatReturnType(args[0], current);
    }

    if (std.mem.eql(u8, upper, "TRANSFER")) {
        if (args.len < 2) return current;
        return transferReturnType(args[1], current);
    }

    if (IntrinsicSameArgMap.has(upper)) {
        if (args.len == 0) return current;
        return sameArgReturnType(args[0], current);
    }

    if (IntrinsicHomogeneousArgsMap.has(upper)) {
        if (args.len < 2) return error.InvalidArgumentCount;
        return homogeneousArgsReturnType(args);
    }

    return current;
}

fn fixedTypeSpec(kind: ast.TypeKind) symbols.TypeSpec {
    return switch (kind) {
        .character => symbols.TypeSpec.fromResolvedKind(.character, .character, null).withCharacterLength(.constant, 1),
        else => symbols.TypeSpec.fromResolvedKind(symbols.TypeSpec.baseKind(kind), kind, null),
    };
}

fn absReturnType(arg: symbols.TypeSpec) symbols.TypeSpec {
    return switch (arg.lowered_kind) {
        .integer => symbols.TypeSpec.fromResolvedKind(.integer, .integer, arg.kind_value),
        .real => arg,
        .double_precision => arg,
        .complex => symbols.TypeSpec.fromResolvedKind(.real, .real, complexToRealKindValue(arg.kind_value)),
        .complex_double => symbols.TypeSpec.fromResolvedKind(.real, .double_precision, complexToRealKindValue(arg.kind_value)),
        else => fixedTypeSpec(.real),
    };
}

fn sameArgReturnType(arg: symbols.TypeSpec, current: symbols.TypeSpec) symbols.TypeSpec {
    return switch (arg.lowered_kind) {
        .integer => fixedTypeSpec(.real),
        .real => arg,
        .double_precision => arg,
        .complex => arg,
        .complex_double => arg,
        else => current,
    };
}

fn hugeReturnType(arg: symbols.TypeSpec, current: symbols.TypeSpec) symbols.TypeSpec {
    return switch (arg.lowered_kind) {
        .integer => symbols.TypeSpec.fromResolvedKind(.integer, .integer, arg.kind_value),
        .real, .double_precision => arg,
        else => current,
    };
}

fn repeatReturnType(arg: symbols.TypeSpec, current: symbols.TypeSpec) symbols.TypeSpec {
    if (arg.lowered_kind != .character) return current;
    return symbols.TypeSpec.fromResolvedKind(.character, .character, arg.kind_value).withCharacterLength(.deferred, null);
}

fn transferReturnType(mold: symbols.TypeSpec, current: symbols.TypeSpec) symbols.TypeSpec {
    _ = current;
    return mold;
}

fn homogeneousArgsReturnType(args: []const symbols.TypeSpec) !symbols.TypeSpec {
    const first = args[0];
    if (!isNumericType(first.lowered_kind) or first.lowered_kind == .complex or first.lowered_kind == .complex_double) {
        return error.InvalidArithmeticOperands;
    }

    var result = first;
    for (args[1..]) |next| {
        if (!isNumericType(next.lowered_kind)) return error.InvalidArithmeticOperands;
        if (numericCategory(next.lowered_kind) != numericCategory(first.lowered_kind)) {
            return error.InvalidArithmeticOperands;
        }
        result = widerNumericKind(result, next);
    }
    return result;
}

fn numericCategory(kind: ast.TypeKind) ast.TypeKind {
    return switch (kind) {
        .real, .double_precision => .real,
        else => kind,
    };
}

fn widerNumericKind(a: symbols.TypeSpec, b: symbols.TypeSpec) symbols.TypeSpec {
    if (a.lowered_kind == .double_precision and b.lowered_kind == .real) return a;
    if (b.lowered_kind == .double_precision and a.lowered_kind == .real) return b;
    const a_kind = a.kind_value orelse return a;
    const b_kind = b.kind_value orelse return a;
    return if (b_kind > a_kind) b else a;
}

fn isNumericType(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision, .complex, .complex_double => true,
        else => false,
    };
}

fn complexToRealKindValue(kind_value: ?i64) ?i64 {
    const value = kind_value orelse return null;
    if (value >= 16) return @divTrunc(value, 2);
    return value;
}

test "inferResultType keeps generic MAX typed per call signature" {
    const testing = std.testing;

    const real_spec = symbols.TypeSpec.fromResolvedKind(.real, .real, 4);
    const int_spec = symbols.TypeSpec.fromResolvedKind(.integer, .integer, 4);
    try testing.expectEqual(
        int_spec.lowered_kind,
        (try inferResultType("max", fixedTypeSpec(.real), &.{ int_spec, int_spec })).lowered_kind,
    );
    try testing.expectError(
        error.InvalidArithmeticOperands,
        inferResultType("max", fixedTypeSpec(.real), &.{ int_spec, real_spec }),
    );
}

test "inferResultType accepts generic SIGN when default double mixes with DBLE result" {
    const testing = std.testing;

    const default_double = symbols.TypeSpec.fromResolvedKind(.double_precision, .double_precision, null);
    const dble_result = symbols.TypeSpec.fromResolvedKind(.real, .double_precision, 8);

    const inferred = try inferResultType("SIGN", fixedTypeSpec(.real), &.{ default_double, dble_result });
    try testing.expectEqual(ast.TypeKind.double_precision, inferred.lowered_kind);
}

test "inferResultType widens mixed MAX/MIN kinds like gfortran" {
    const testing = std.testing;

    const int4 = symbols.TypeSpec.fromResolvedKind(.integer, .integer, 4);
    const int8 = symbols.TypeSpec.fromResolvedKind(.integer, .integer, 8);
    const mixed_int = try inferResultType("MAX", fixedTypeSpec(.integer), &.{ int4, int8 });
    try testing.expectEqual(@as(?i64, 8), mixed_int.kind_value);

    const real4 = symbols.TypeSpec.fromResolvedKind(.real, .real, 4);
    const real8 = symbols.TypeSpec.fromResolvedKind(.double_precision, .double_precision, 8);
    const mixed_real = try inferResultType("MIN", fixedTypeSpec(.real), &.{ real8, real4 });
    try testing.expectEqual(ast.TypeKind.double_precision, mixed_real.lowered_kind);

    try testing.expectError(
        error.InvalidArithmeticOperands,
        inferResultType("MAX", fixedTypeSpec(.real), &.{ int4, real4 }),
    );
}

test "inferResultType recognizes ALL and SHAPE intrinsic result kinds" {
    const testing = std.testing;

    const logical_arg = symbols.TypeSpec.fromResolvedKind(.logical, .logical, null);
    const real_arg = symbols.TypeSpec.fromResolvedKind(.real, .real, 4);

    const all_result = try inferResultType("ALL", fixedTypeSpec(.real), &.{logical_arg});
    try testing.expectEqual(ast.TypeKind.logical, all_result.lowered_kind);

    const shape_result = try inferResultType("SHAPE", fixedTypeSpec(.real), &.{real_arg});
    try testing.expectEqual(ast.TypeKind.integer, shape_result.lowered_kind);
}

test "inferResultType uses mold argument type for TRANSFER" {
    const testing = std.testing;

    const int_arg = symbols.TypeSpec.fromResolvedKind(.integer, .integer, 4);
    const c_ptr_mold = symbols.TypeSpec.fromDerived("c_ptr");
    const inferred = try inferResultType("TRANSFER", fixedTypeSpec(.integer), &.{ int_arg, c_ptr_mold });

    try testing.expectEqual(ast.TypeKind.derived, inferred.lowered_kind);
    try testing.expectEqualStrings("c_ptr", inferred.derived_type_name.?);
}

test "inferResultType keeps SUM element type and type inquiry intrinsics return LOGICAL" {
    const testing = std.testing;

    const int_arg = symbols.TypeSpec.fromResolvedKind(.integer, .integer, 4);
    const derived_arg = symbols.TypeSpec.fromDerived("t");

    const sum_result = try inferResultType("SUM", fixedTypeSpec(.real), &.{int_arg});
    try testing.expectEqual(ast.TypeKind.integer, sum_result.lowered_kind);
    try testing.expectEqual(@as(?i64, 4), sum_result.kind_value);

    const same_result = try inferResultType("SAME_TYPE_AS", fixedTypeSpec(.real), &.{ derived_arg, derived_arg });
    try testing.expectEqual(ast.TypeKind.logical, same_result.lowered_kind);

    const extends_result = try inferResultType("EXTENDS_TYPE_OF", fixedTypeSpec(.real), &.{ derived_arg, derived_arg });
    try testing.expectEqual(ast.TypeKind.logical, extends_result.lowered_kind);
}

test "inferResultType uses first argument type for MERGE" {
    const testing = std.testing;

    const char_arg = symbols.TypeSpec.fromResolvedKind(.character, .character, null).withCharacterLength(.constant, 2);
    const logical_arg = symbols.TypeSpec.fromResolvedKind(.logical, .logical, null);

    const inferred = try inferResultType("MERGE", fixedTypeSpec(.real), &.{ char_arg, char_arg, logical_arg });
    try testing.expectEqual(ast.TypeKind.character, inferred.lowered_kind);
    try testing.expectEqual(@as(?usize, 2), inferred.char_len);
}

test "inferResultType uses array argument type for PACK and EOSHIFT" {
    const testing = std.testing;

    const char_arg = symbols.TypeSpec.fromResolvedKind(.character, .character, null).withCharacterLength(.constant, 3);

    const pack_inferred = try inferResultType("PACK", fixedTypeSpec(.real), &.{ char_arg, fixedTypeSpec(.logical) });
    try testing.expectEqual(ast.TypeKind.character, pack_inferred.lowered_kind);
    try testing.expectEqual(@as(?usize, 3), pack_inferred.char_len);

    const eoshift_inferred = try inferResultType("EOSHIFT", fixedTypeSpec(.real), &.{ char_arg, fixedTypeSpec(.integer) });
    try testing.expectEqual(ast.TypeKind.character, eoshift_inferred.lowered_kind);
    try testing.expectEqual(@as(?usize, 3), eoshift_inferred.char_len);
}

const IntrinsicSubroutineNames = std.StaticStringMap(void).initComptime(.{
    .{ "CPU_TIME", {} },             .{ "SYSTEM_CLOCK", {} },
    .{ "DATE_AND_TIME", {} },        .{ "RANDOM_NUMBER", {} },
    .{ "RANDOM_SEED", {} },          .{ "RANDOM_INIT", {} },
    .{ "MOVE_ALLOC", {} },           .{ "GET_COMMAND", {} },
    .{ "GET_COMMAND_ARGUMENT", {} }, .{ "GET_ENVIRONMENT_VARIABLE", {} },
    .{ "EXECUTE_COMMAND_LINE", {} }, .{ "FAIL_IMAGE", {} },
    .{ "EVENT_POST", {} },           .{ "EVENT_QUERY", {} },
    .{ "EVENT_WAIT", {} },           .{ "ATOMIC_DEFINE", {} },
    .{ "ATOMIC_REF", {} },           .{ "CO_BROADCAST", {} },
    .{ "CO_MAX", {} },               .{ "CO_MIN", {} },
    .{ "CO_SUM", {} },               .{ "CO_REDUCE", {} },
    .{ "SLEEP", {} },                .{ "GERROR", {} },
    .{ "GETGID", {} },               .{ "GETLOG", {} },
    .{ "GETPID", {} },               .{ "GETUID", {} },
    .{ "UMASK", {} },                .{ "SECNDS", {} },
    .{ "ITIME", {} },                .{ "IDATE", {} },
    .{ "FDATE", {} },                .{ "MVBITS", {} },
    .{ "SECOND", {} },
});

const intrinsic_subroutine_names = "|CPU_TIME|SYSTEM_CLOCK|DATE_AND_TIME|RANDOM_NUMBER|RANDOM_SEED|RANDOM_INIT|MOVE_ALLOC|GET_COMMAND|GET_COMMAND_ARGUMENT|GET_ENVIRONMENT_VARIABLE|EXECUTE_COMMAND_LINE|FAIL_IMAGE|EVENT_POST|EVENT_QUERY|EVENT_WAIT|ATOMIC_DEFINE|ATOMIC_REF|CO_BROADCAST|CO_MAX|CO_MIN|CO_SUM|CO_REDUCE|SLEEP|GERROR|GETGID|GETLOG|GETPID|GETUID|UMASK|SECNDS|ITIME|IDATE|FDATE|MVBITS|SECOND|";

pub fn isIntrinsicSubroutine(name: []const u8) bool {
    if (name.len == 0 or name.len > 96) return false;
    var needle: [98]u8 = undefined;
    needle[0] = '|';
    for (name, 0..) |ch, idx| needle[idx + 1] = std.ascii.toUpper(ch);
    needle[name.len + 1] = '|';
    return std.mem.indexOf(u8, intrinsic_subroutine_names, needle[0 .. name.len + 2]) != null;
}
