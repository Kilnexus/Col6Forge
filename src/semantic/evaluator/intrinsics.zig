const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const symbols = @import("../symbol/mod.zig");
const literals = @import("literals.zig");
const evaluator = @import("../evaluator.zig");
const eval_mod = @import("mod.zig");
const array_reductions = @import("intrinsics/array_reductions.zig");
const transfer = @import("intrinsics/transfer.zig");

const ConstValue = symbols.ConstValue;
const ExprMeasureKind = evaluator.ExprMeasureKind;

const ConstCallKind = enum {
    len,
    transfer,
    achar,
    acos,
    bessel_j0,
    erfc_scaled,
    sqrt,
    log10,
    atan,
    atan2,
    abs,
    epsilon,
    tiny,
    huge,
    dpmpar,
    min,
    max,
    minval,
    maxval,
    minloc,
    maxloc,
    sum,
    selected_real_kind,
    selected_int_kind,
    selected_unsigned_kind,
    selected_char_kind,
    same_type_as,
    kind,
    digits,
    precision,
    range,
    radix,
    bit_size,
    storage_size,
    sizeof,
    c_sizeof,
    cmplx,
    real,
    exp,
    log,
    anint,
    nint,
    ceiling,
    floor,
    int,
    size,
    lbound,
    ubound,
    index,
    extends_type_of,
    is_iostat_end,
    is_iostat_eor,
    merge,
};

const ConstCallMap = std.StaticStringMap(ConstCallKind).initComptime(.{
    .{ "LEN", .len },
    .{ "TRANSFER", .transfer },
    .{ "IS_IOSTAT_END", .is_iostat_end },
    .{ "IS_IOSTAT_EOR", .is_iostat_eor },
    .{ "MERGE", .merge },
    .{ "ACHAR", .achar },
    .{ "CHAR", .achar },
    .{ "ACOS", .acos },
    .{ "DACOS", .acos },
    .{ "BESJ0", .bessel_j0 },
    .{ "BESSEL_J0", .bessel_j0 },
    .{ "DBESJ0", .bessel_j0 },
    .{ "ERFC_SCALED", .erfc_scaled },
    .{ "SQRT", .sqrt },
    .{ "LOG10", .log10 },
    .{ "ATAN", .atan },
    .{ "DATAN", .atan },
    .{ "ATAN2", .atan2 },
    .{ "DATAN2", .atan2 },
    .{ "ABS", .abs },
    .{ "EPSILON", .epsilon },
    .{ "TINY", .tiny },
    .{ "HUGE", .huge },
    .{ "DPMPAR", .dpmpar },
    .{ "MIN", .min },
    .{ "MAX", .max },
    .{ "MINVAL", .minval },
    .{ "MAXVAL", .maxval },
    .{ "MINLOC", .minloc },
    .{ "MAXLOC", .maxloc },
    .{ "SUM", .sum },
    .{ "SELECTED_REAL_KIND", .selected_real_kind },
    .{ "SELECTED_INT_KIND", .selected_int_kind },
    .{ "SELECTED_UNSIGNED_KIND", .selected_unsigned_kind },
    .{ "SELECTED_CHAR_KIND", .selected_char_kind },
    .{ "SAME_TYPE_AS", .same_type_as },
    .{ "KIND", .kind },
    .{ "DIGITS", .digits },
    .{ "PRECISION", .precision },
    .{ "RANGE", .range },
    .{ "RADIX", .radix },
    .{ "BIT_SIZE", .bit_size },
    .{ "STORAGE_SIZE", .storage_size },
    .{ "SIZEOF", .sizeof },
    .{ "C_SIZEOF", .c_sizeof },
    .{ "CMPLX", .cmplx },
    .{ "DCMPLX", .cmplx },
    .{ "REAL", .real },
    .{ "DREAL", .real },
    .{ "REALPART", .real },
    .{ "EXP", .exp },
    .{ "DEXP", .exp },
    .{ "LOG", .log },
    .{ "DLOG", .log },
    .{ "ANINT", .anint },
    .{ "DNINT", .anint },
    .{ "NINT", .nint },
    .{ "IDNINT", .nint },
    .{ "CEILING", .ceiling },
    .{ "FLOOR", .floor },
    .{ "INT", .int },
    .{ "SIZE", .size },
    .{ "LBOUND", .lbound },
    .{ "UBOUND", .ubound },
    .{ "INDEX", .index },
    .{ "EXTENDS_TYPE_OF", .extends_type_of },
});

pub fn evalConstCall(
    call: ast.CallOrSubscript,
    resolver: anytype,
    eval_const_fn: anytype,
    to_real_fn: anytype,
) anyerror!?ConstValue {
    const kind = constCallKind(call.name) orelse return null;
    switch (kind) {
        .len => {
            if (call.args.len != 1) return null;
            const len = eval_mod.exprConstantCharacterLen(call.args[0], resolver orelse return null) orelse
                ((try literals.evalConstCharLen(call.args[0], resolver, eval_const_fn)) orelse return null);
            return .{ .integer = std.math.cast(i64, len) orelse return error.NumberTooLong };
        },
        .transfer => return transfer.evalConstTransfer(call.args, resolver, eval_const_fn),
        .merge => {
            if (call.args.len != 3) return null;
            const mask = (try eval_const_fn(call.args[2], resolver)) orelse return null;
            const choose_true = switch (mask) {
                .logical => |value| value,
                else => return null,
            };
            return try eval_const_fn(call.args[if (choose_true) 0 else 1], resolver);
        },
        .is_iostat_end, .is_iostat_eor => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const value = switch (arg) {
                .integer => |integer| integer,
                else => return null,
            };
            const target: i64 = if (kind == .is_iostat_end) -1 else -2;
            return .{ .logical = value == target };
        },
        .achar => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            const first = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const scalar = switch (first) {
                .integer => |value| value,
                else => return null,
            };
            if (call.args.len == 2) {
                const kind_arg = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                if (kind_arg != .integer) return null;
            }
            if (scalar < 0 or scalar > std.math.maxInt(u21)) return null;
            const res = resolver orelse return null;
            var buf: [4]u8 = undefined;
            const len = std.unicode.utf8Encode(@intCast(scalar), &buf) catch return null;
            return .{ .string = try res.internString(buf[0..len]) };
        },
        .acos => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const is_double = constValuePrefersDouble(arg);
            return .{ .real = .{
                .value = std.math.acos(to_real_fn(arg)),
                .is_double = is_double,
            } };
        },
        .bessel_j0 => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const value = besselJ0(to_real_fn(arg)) orelse return null;
            return .{ .real = .{
                .value = value,
                .is_double = std.ascii.eqlIgnoreCase(call.name, "dbesj0") or constValuePrefersDouble(arg),
            } };
        },
        .erfc_scaled => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return .{ .real = .{
                .value = erfcScaled(to_real_fn(arg)) orelse return null,
                .is_double = constValuePrefersDouble(arg),
            } };
        },
        .sqrt => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return .{ .real = .{ .value = std.math.sqrt(to_real_fn(arg)), .is_double = true } };
        },
        .log10 => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return .{ .real = .{ .value = std.math.log10(to_real_fn(arg)), .is_double = true } };
        },
        .atan => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return .{ .real = .{ .value = std.math.atan(to_real_fn(arg)), .is_double = true } };
        },
        .atan2 => {
            if (call.args.len != 2) return null;
            const y = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const x = (try eval_const_fn(call.args[1], resolver)) orelse return null;
            return .{ .real = .{ .value = std.math.atan2(to_real_fn(y), to_real_fn(x)), .is_double = true } };
        },
        .abs => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return switch (arg) {
                .integer => |v| .{ .integer = if (v < 0) -v else v },
                .real => |v| .{ .real = .{ .value = @abs(v.value), .is_double = v.is_double } },
                else => null,
            };
        },
        .epsilon => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const is_double = constValuePrefersDouble(arg);
            return .{ .real = .{
                .value = if (is_double) std.math.floatEps(f64) else @as(f64, std.math.floatEps(f32)),
                .is_double = is_double,
            } };
        },
        .tiny => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return switch (arg) {
                .integer, .logical => blk: {
                    const bits = (try evalConstBitSize(call.args[0], resolver, eval_const_fn)) orelse 32;
                    if (bits <= 0 or bits > 64) return null;
                    break :blk .{ .integer = signedIntegerMinForBits(@intCast(bits)) };
                },
                else => .{ .real = .{ .value = std.math.floatMin(f64), .is_double = true } },
            };
        },
        .huge => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return switch (arg) {
                .integer, .logical => blk: {
                    const bits = (try evalConstBitSize(call.args[0], resolver, eval_const_fn)) orelse 32;
                    if (bits <= 0 or bits > 64) return null;
                    break :blk .{ .integer = signedIntegerMaxForBits(@intCast(bits)) };
                },
                else => .{ .real = .{ .value = std.math.floatMax(f64), .is_double = true } },
            };
        },
        .dpmpar => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            if (arg != .integer) return null;
            return switch (arg.integer) {
                1 => .{ .real = .{ .value = std.math.floatEps(f64), .is_double = true } },
                2 => .{ .real = .{ .value = std.math.floatMin(f64), .is_double = true } },
                3 => .{ .real = .{ .value = std.math.floatMax(f64), .is_double = true } },
                else => null,
            };
        },
        .min => return evalConstMinMax(call.args, resolver, eval_const_fn, true),
        .max => return evalConstMinMax(call.args, resolver, eval_const_fn, false),
        .minval => return array_reductions.evalConstMinMaxVal(call.args, resolver, eval_const_fn, true),
        .maxval => return array_reductions.evalConstMinMaxVal(call.args, resolver, eval_const_fn, false),
        .minloc => return array_reductions.evalConstMinMaxLoc(call.args, resolver, eval_const_fn, true),
        .maxloc => return array_reductions.evalConstMinMaxLoc(call.args, resolver, eval_const_fn, false),
        .sum => return array_reductions.evalConstSum(call.args, resolver, eval_const_fn),
        .selected_real_kind => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            const precision = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const p = switch (precision) {
                .integer => |v| v,
                else => return null,
            };
            if (call.args.len == 2) {
                const range = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                if (range != .integer) return null;
            }
            return .{ .integer = selectedRealKindForPrecision(p) };
        },
        .selected_int_kind => {
            if (call.args.len != 1) return null;
            const precision = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const p = switch (precision) {
                .integer => |v| v,
                else => return null,
            };
            return .{ .integer = selectedIntKindForDigits(p) };
        },
        .selected_unsigned_kind => {
            if (call.args.len != 1) return null;
            const precision = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const p = switch (precision) {
                .integer => |v| v,
                else => return null,
            };
            return .{ .integer = selectedUnsignedKindForDigits(p) };
        },
        .selected_char_kind => {
            if (call.args.len != 1) return null;
            const selector = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const text = switch (selector) {
                .string => |v| v,
                else => return null,
            };
            return .{ .integer = selectedCharKind(text) };
        },
        .same_type_as => {
            if (call.args.len != 2) return null;
            const res = resolver orelse return null;
            const lhs = res.exprTypeSpec(call.args[0]) orelse return null;
            const rhs = res.exprTypeSpec(call.args[1]) orelse return null;
            return .{ .logical = evalConstSameTypeAs(call.args[0], lhs, call.args[1], rhs, res) orelse return null };
        },
        .kind => {
            if (call.args.len != 1) return null;
            return .{ .integer = (try evalConstKind(call.args[0], resolver, eval_const_fn)) orelse return null };
        },
        .digits => return evalConstModelInquiry(.digits, call.args, resolver, eval_const_fn),
        .precision => return evalConstModelInquiry(.precision, call.args, resolver, eval_const_fn),
        .range => return evalConstModelInquiry(.range, call.args, resolver, eval_const_fn),
        .radix => return evalConstModelInquiry(.radix, call.args, resolver, eval_const_fn),
        .bit_size => {
            if (call.args.len != 1) return null;
            const bits = (try evalConstBitSize(call.args[0], resolver, eval_const_fn)) orelse return null;
            return .{ .integer = bits };
        },
        .storage_size => return evalConstExprMeasure(call.args, resolver, eval_const_fn, .storage_size_bits),
        .sizeof => return evalConstExprMeasure(call.args, resolver, eval_const_fn, .sizeof_bytes),
        .c_sizeof => return evalConstExprMeasure(call.args, resolver, eval_const_fn, .c_sizeof_bytes),
        .cmplx => {
            if (call.args.len == 0 or call.args.len > 3) return null;
            const first = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            var result = constValueToComplex(first) orelse return null;
            if (call.args.len >= 2) {
                const second = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                const second_complex = constValueToComplex(second) orelse return null;
                if (result.imag != 0.0 or second_complex.imag != 0.0) return null;
                result.imag = second_complex.real;
            }
            if (call.args.len == 3) {
                const kind_arg = (try eval_const_fn(call.args[2], resolver)) orelse return null;
                result.is_double = switch (kind_arg) {
                    .integer => |v| v >= 8,
                    else => return null,
                };
            }
            if (std.ascii.eqlIgnoreCase(call.name, "dcmplx")) result.is_double = true;
            return .{ .complex = result };
        },
        .real => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            if (try evalConstBozReal(call.args, resolver, eval_const_fn)) |value| return value;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const requested_double = if (call.args.len == 2) blk: {
                const kind_arg = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                break :blk switch (kind_arg) {
                    .integer => |value| value >= 8,
                    else => return null,
                };
            } else false;
            const force_double = std.ascii.eqlIgnoreCase(call.name, "dreal") or requested_double;
            return switch (arg) {
                .integer => |v| .{ .real = .{ .value = @floatFromInt(v), .is_double = force_double } },
                .real => |v| .{ .real = .{ .value = v.value, .is_double = force_double or (call.args.len == 1 and v.is_double) } },
                .complex => |v| .{ .real = .{ .value = v.real, .is_double = force_double or (call.args.len == 1 and v.is_double) } },
                else => null,
            };
        },
        .exp => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const is_double = std.ascii.eqlIgnoreCase(call.name, "dexp") or constValuePrefersDouble(arg);
            return .{ .real = .{ .value = @exp(to_real_fn(arg)), .is_double = is_double } };
        },
        .log => {
            if (call.args.len != 1) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return .{ .real = .{ .value = @log(to_real_fn(arg)), .is_double = true } };
        },
        .anint => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            if (call.args.len == 2) {
                const kind_arg = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                if (kind_arg != .integer) return null;
            }
            const value = roundedNearestAwayFromZero(to_real_fn(arg)) orelse return null;
            return .{ .real = .{ .value = value, .is_double = std.ascii.eqlIgnoreCase(call.name, "dnint") or constValuePrefersDouble(arg) } };
        },
        .nint => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            if (call.args.len == 2) {
                const kind_arg = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                if (kind_arg != .integer) return null;
            }
            const value = roundedNearestAwayFromZero(to_real_fn(arg)) orelse return null;
            if (value < @as(f64, @floatFromInt(std.math.minInt(i64))) or value > @as(f64, @floatFromInt(std.math.maxInt(i64)))) return null;
            return .{ .integer = @intFromFloat(value) };
        },
        .ceiling, .floor => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            if (call.args.len == 2) {
                const kind_arg = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                if (kind_arg != .integer) return null;
            }
            const real = to_real_fn(arg);
            const value = if (std.ascii.eqlIgnoreCase(call.name, "ceiling")) @ceil(real) else @floor(real);
            if (value < @as(f64, @floatFromInt(std.math.minInt(i64))) or value > @as(f64, @floatFromInt(std.math.maxInt(i64)))) return null;
            return .{ .integer = @intFromFloat(value) };
        },
        .int => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            if (call.args[0].* == .literal and call.args[0].literal.kind == .string) {
                if (try literals.parseBozInt(call.args[0].literal.text)) |boz| {
                    return .{ .integer = boz };
                }
            }
            const arg = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            return switch (arg) {
                .integer => arg,
                .real => |v| .{ .integer = @intFromFloat(@trunc(v.value)) },
                .complex => |v| .{ .integer = @intFromFloat(@trunc(v.real)) },
                else => null,
            };
        },
        .size => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            const res = resolver orelse return null;
            const dim = if (call.args.len == 2) blk: {
                const dim_val = (try eval_const_fn(call.args[1], resolver)) orelse return null;
                break :blk switch (dim_val) {
                    .integer => |v| std.math.cast(usize, v) orelse return null,
                    else => return null,
                };
            } else null;
            var extent = switch (call.args[0].*) {
                .identifier => |ident| res.arrayExtent(ident, dim),
                .array_constructor => |ctor| blk: {
                    if (dim != null and dim.? != 1) break :blk null;
                    break :blk std.math.cast(i64, ctor.items.len);
                },
                .call_or_subscript => |inner| blk: {
                    if (!std.ascii.eqlIgnoreCase(inner.name, "transfer")) break :blk null;
                    if (inner.args.len < 3) break :blk null;
                    const size_value = (try eval_const_fn(inner.args[2], resolver)) orelse break :blk null;
                    const elem_count = switch (size_value) {
                        .integer => |v| v,
                        else => break :blk null,
                    };
                    if (dim != null and dim.? != 1) break :blk null;
                    break :blk elem_count;
                },
                else => null,
            };
            if (extent == null and dim == null) {
                const total_bytes = res.exprMeasure(call.args[0], .sizeof_bytes);
                const element_bits = res.exprMeasure(call.args[0], .storage_size_bits);
                if (total_bytes != null and element_bits != null and element_bits.? > 0 and @rem(element_bits.?, 8) == 0) {
                    const element_bytes = @divExact(element_bits.?, 8);
                    if (@rem(total_bytes.?, element_bytes) == 0) {
                        extent = @divExact(total_bytes.?, element_bytes);
                    }
                }
            }
            return .{ .integer = extent orelse return null };
        },
        .lbound, .ubound => {
            if (call.args.len == 0 or call.args.len > 2) return null;
            if (call.args.len != 2) return null;
            const res = resolver orelse return null;
            const dim_value = (try eval_const_fn(call.args[1], resolver)) orelse return null;
            const dim = switch (dim_value) {
                .integer => |v| std.math.cast(usize, v) orelse return null,
                else => return null,
            };
            if (dim == 0) return null;
            const ident = switch (call.args[0].*) {
                .identifier => |name| name,
                else => return null,
            };
            const lower = res.arrayLowerBound(ident, dim) orelse return null;
            if (kind == .lbound) return .{ .integer = lower };
            const extent = res.arrayExtent(ident, dim) orelse return null;
            return .{ .integer = lower + extent - 1 };
        },
        .index => {
            if (call.args.len < 2 or call.args.len > 3) return null;
            const string_value = (try eval_const_fn(call.args[0], resolver)) orelse return null;
            const substring_value = (try eval_const_fn(call.args[1], resolver)) orelse return null;
            const string_bytes = switch (string_value) {
                .string => |bytes| bytes,
                else => return null,
            };
            const substring_bytes = switch (substring_value) {
                .string => |bytes| bytes,
                else => return null,
            };
            const back = if (call.args.len == 3) blk: {
                const back_value = (try eval_const_fn(call.args[2], resolver)) orelse return null;
                break :blk switch (back_value) {
                    .logical => |value| value,
                    else => return null,
                };
            } else false;
            return .{ .integer = evalConstIndex(string_bytes, substring_bytes, back) };
        },
        .extends_type_of => {
            if (call.args.len != 2) return null;
            const res = resolver orelse return null;
            const lhs = res.exprTypeSpec(call.args[0]) orelse return null;
            const rhs = res.exprTypeSpec(call.args[1]) orelse return null;
            return .{ .logical = evalConstExtendsTypeOf(call.args[0], lhs, call.args[1], rhs, res) orelse return null };
        },
    }
}

fn evalConstIndex(string_bytes: []const u8, substring_bytes: []const u8, back: bool) i64 {
    if (substring_bytes.len == 0) {
        return if (back)
            @intCast(string_bytes.len + 1)
        else
            1;
    }
    const idx = if (back)
        std.mem.lastIndexOf(u8, string_bytes, substring_bytes)
    else
        std.mem.indexOf(u8, string_bytes, substring_bytes);
    return if (idx) |value|
        @intCast(value + 1)
    else
        0;
}

fn constValuePrefersDouble(value: ConstValue) bool {
    return switch (value) {
        .real => |v| v.is_double,
        .complex => |v| v.is_double,
        else => false,
    };
}

fn constValueToComplex(value: ConstValue) ?symbols.ComplexConst {
    return switch (value) {
        .integer => |v| .{ .real = @floatFromInt(v), .imag = 0.0, .is_double = false },
        .real => |v| .{ .real = v.value, .imag = 0.0, .is_double = v.is_double },
        .complex => |v| v,
        else => null,
    };
}

fn constCallKind(name: []const u8) ?ConstCallKind {
    var upper_buf: [64]u8 = undefined;
    if (name.len > upper_buf.len) return null;
    for (name, 0..) |ch, i| upper_buf[i] = std.ascii.toUpper(ch);
    return ConstCallMap.get(upper_buf[0..name.len]);
}

fn roundedNearestAwayFromZero(value: f64) ?f64 {
    if (!std.math.isFinite(value)) return null;
    return if (value >= 0.0) @floor(value + 0.5) else @ceil(value - 0.5);
}

fn besselJ0(value: f64) ?f64 {
    if (!std.math.isFinite(value)) return null;
    const quarter_square = value * value / 4.0;
    var sum: f64 = 1.0;
    var term: f64 = 1.0;
    var k: usize = 1;
    while (k <= 128) : (k += 1) {
        const divisor = @as(f64, @floatFromInt(k));
        term *= -quarter_square / (divisor * divisor);
        sum += term;
        if (@abs(term) <= @abs(sum) * std.math.floatEps(f64)) return sum;
    }
    return if (std.math.isFinite(sum)) sum else null;
}

fn erfcScaled(value: f64) ?f64 {
    if (!std.math.isFinite(value)) return null;
    const x = @abs(value);
    const t = 1.0 / (1.0 + 0.5 * x);
    const polynomial = t * (1.00002368 + t * (0.37409196 + t * (0.09678418 + t * (-0.18628806 + t * (0.27886807 + t * (-1.13520398 + t * (1.48851587 + t * (-0.82215223 + t * 0.17087277))))))));
    const positive = t * @exp(-1.26551223 + polynomial);
    if (value >= 0.0) return positive;
    const exponential = @exp(value * value);
    if (!std.math.isFinite(exponential)) return null;
    return 2.0 * exponential - positive;
}

fn evalConstMinMax(args: []const *ast.Expr, resolver: anytype, eval_const_fn: anytype, is_min: bool) !?ConstValue {
    if (args.len < 2) return null;
    var any_real = false;
    var best_real: f64 = 0.0;
    var best_real_is_double = false;
    var best_int: i64 = 0;
    var initialized = false;
    for (args) |arg_expr| {
        const value = (try eval_const_fn(arg_expr, resolver)) orelse return null;
        switch (value) {
            .integer => |v| {
                if (!initialized) {
                    best_int = v;
                    best_real = @floatFromInt(v);
                    initialized = true;
                } else {
                    if (is_min) {
                        if (v < best_int) best_int = v;
                        if (@as(f64, @floatFromInt(v)) < best_real) best_real = @floatFromInt(v);
                    } else {
                        if (v > best_int) best_int = v;
                        if (@as(f64, @floatFromInt(v)) > best_real) best_real = @floatFromInt(v);
                    }
                }
            },
            .real => |v| {
                const rv = v.value;
                if (!initialized) {
                    best_real = rv;
                    best_int = @intFromFloat(rv);
                    best_real_is_double = v.is_double;
                    initialized = true;
                } else if (is_min) {
                    if (rv < best_real) {
                        best_real = rv;
                        best_real_is_double = v.is_double;
                    }
                } else {
                    if (rv > best_real) {
                        best_real = rv;
                        best_real_is_double = v.is_double;
                    }
                }
                any_real = true;
            },
            else => return null,
        }
    }
    if (!initialized) return null;
    return if (any_real)
        .{ .real = .{ .value = best_real, .is_double = best_real_is_double } }
    else
        .{ .integer = best_int };
}

fn selectedRealKindForPrecision(precision: i64) i64 {
    if (precision <= 6) return 4;
    if (precision <= 15) return 8;
    return -1;
}

fn selectedIntKindForDigits(precision: i64) i64 {
    if (precision <= 2) return 1;
    if (precision <= 4) return 2;
    if (precision <= 9) return 4;
    if (precision <= 18) return 8;
    return -1;
}

fn selectedUnsignedKindForDigits(precision: i64) i64 {
    if (precision <= 2) return 1;
    if (precision <= 4) return 2;
    if (precision <= 9) return 4;
    if (precision <= 19) return 8;
    if (precision <= 38) return 16;
    return -1;
}

fn selectedCharKind(selector: []const u8) i64 {
    const trimmed = std.mem.trim(u8, selector, &std.ascii.whitespace);
    if (trimmed.len == 0) return -1;
    if (std.ascii.eqlIgnoreCase(trimmed, "ascii")) return 1;
    if (std.ascii.eqlIgnoreCase(trimmed, "default")) return 1;
    if (std.ascii.eqlIgnoreCase(trimmed, "iso_10646")) return 4;
    return -1;
}

fn evalConstSameTypeAs(
    lhs_expr: *const ast.Expr,
    lhs: symbols.TypeSpec,
    rhs_expr: *const ast.Expr,
    rhs: symbols.TypeSpec,
    resolver: evaluator.ConstResolver,
) ?bool {
    _ = resolver;
    if (@intFromPtr(lhs_expr) == @intFromPtr(rhs_expr)) return true;
    if (lhs.lowered_kind != rhs.lowered_kind) return false;
    if (lhs.polymorphic or rhs.polymorphic) return null;
    return typeSpecsExactlyMatch(lhs, rhs);
}

fn evalConstExtendsTypeOf(
    lhs_expr: *const ast.Expr,
    lhs: symbols.TypeSpec,
    rhs_expr: *const ast.Expr,
    rhs: symbols.TypeSpec,
    resolver: evaluator.ConstResolver,
) ?bool {
    if (@intFromPtr(lhs_expr) == @intFromPtr(rhs_expr)) return true;
    if (lhs.lowered_kind != .derived or rhs.lowered_kind != .derived) {
        if (lhs.polymorphic or rhs.polymorphic) return null;
        return typeSpecsExactlyMatch(lhs, rhs);
    }

    const lhs_name = lhs.derived_type_name orelse return null;
    const rhs_name = rhs.derived_type_name orelse return null;

    if (!lhs.polymorphic and !rhs.polymorphic) {
        return resolver.derivedExtends(lhs_name, rhs_name);
    }

    if (lhs.polymorphic and rhs.polymorphic) {
        if (!resolver.derivedExtends(lhs_name, rhs_name) and !resolver.derivedExtends(rhs_name, lhs_name)) return false;
        return null;
    }

    if (lhs.polymorphic) {
        if (resolver.derivedExtends(lhs_name, rhs_name)) return true;
        if (!resolver.derivedExtends(rhs_name, lhs_name)) return false;
        return null;
    }

    if (!resolver.derivedExtends(lhs_name, rhs_name)) return false;
    return null;
}

fn typeSpecsExactlyMatch(lhs: symbols.TypeSpec, rhs: symbols.TypeSpec) bool {
    if (lhs.lowered_kind != rhs.lowered_kind) return false;
    if (lhs.kind_value != rhs.kind_value) return false;
    if (lhs.char_len_kind != rhs.char_len_kind) return false;
    if (lhs.char_len != rhs.char_len) return false;
    if (lhs.polymorphic != rhs.polymorphic) return false;
    if (lhs.lowered_kind != .derived) return true;
    if (lhs.derived_type_name == null or rhs.derived_type_name == null) {
        return lhs.derived_type_name == null and rhs.derived_type_name == null;
    }
    return std.ascii.eqlIgnoreCase(lhs.derived_type_name.?, rhs.derived_type_name.?);
}

fn evalConstExprMeasure(
    args: []const *ast.Expr,
    resolver: anytype,
    eval_const_fn: anytype,
    measure: ExprMeasureKind,
) !?ConstValue {
    if (args.len == 0 or args.len > 2) return null;
    const res = resolver orelse return null;
    if (args.len == 2) {
        const kind_value = (try eval_const_fn(args[1], resolver)) orelse return null;
        if (kind_value != .integer) return null;
    }
    return .{ .integer = res.exprMeasure(args[0], measure) orelse return null };
}

const ModelInquiry = enum { digits, precision, range, radix };

const TypeModel = struct {
    base: ast.TypeKind,
    kind: i64,
};

/// DIGITS/PRECISION/RANGE/RADIX are inquiry intrinsics whose result depends only
/// on the model of the argument, so they are constant when the argument type is
/// known (F2018 16.9.76, 16.9.158, 16.9.161, 16.9.163).
fn evalConstModelInquiry(
    inquiry: ModelInquiry,
    args: []*ast.Expr,
    resolver: anytype,
    eval_const_fn: anytype,
) !?ConstValue {
    if (args.len != 1) return null;
    const model = (try evalConstTypeModel(args[0], resolver, eval_const_fn)) orelse return null;
    const value = switch (inquiry) {
        .radix => switch (model.base) {
            .integer, .real, .complex, .double_precision, .complex_double => @as(i64, 2),
            else => return null,
        },
        .digits => switch (model.base) {
            .integer => @max(modelBits(model) - 1, 1),
            .real, .complex, .double_precision, .complex_double => realModelDigits(model.kind),
            else => return null,
        },
        .precision => switch (model.base) {
            .integer => decimalDigitsForIntegerKind(model.kind),
            .real, .complex, .double_precision, .complex_double => realModelPrecision(model.kind),
            else => return null,
        },
        .range => switch (model.base) {
            .integer => decimalDigitsForIntegerKind(model.kind),
            .real, .complex, .double_precision, .complex_double => realModelRange(model.kind),
            else => return null,
        },
    };
    return .{ .integer = value };
}

fn evalConstTypeModel(expr: *const ast.Expr, resolver: anytype, eval_const_fn: anytype) !?TypeModel {
    if (resolver) |res| {
        if (res.exprTypeSpec(expr)) |spec| {
            const base: ?ast.TypeKind = switch (spec.lowered_kind) {
                .integer => .integer,
                .logical => .logical,
                .real, .double_precision => .real,
                .complex, .complex_double => .complex,
                .character => .character,
                .derived => null,
            };
            if (base) |kind| {
                const default_kind: i64 = switch (spec.lowered_kind) {
                    .double_precision, .complex_double => 8,
                    .character => 1,
                    else => 4,
                };
                return .{ .base = kind, .kind = spec.kind_value orelse default_kind };
            }
        }
    }
    return switch (expr.*) {
        .literal => |lit| switch (lit.kind) {
            .integer => .{ .base = .integer, .kind = (try literalKindValueOrDefault(lit.text, resolver, 4)) orelse 4 },
            .logical => .{ .base = .logical, .kind = (try literalKindValueOrDefault(lit.text, resolver, 4)) orelse 4 },
            .real => .{ .base = .real, .kind = (try literalKindValueOrDefault(lit.text, resolver, if (literals.realLiteralHasDoublePrecisionHint(lit.text)) 8 else 4)) orelse 4 },
            .string, .hollerith => .{ .base = .character, .kind = 1 },
            else => null,
        },
        else => blk: {
            const value = (try eval_const_fn(expr, resolver)) orelse break :blk null;
            break :blk switch (value) {
                .integer => TypeModel{ .base = .integer, .kind = 4 },
                .logical => TypeModel{ .base = .logical, .kind = 4 },
                .real => |v| TypeModel{ .base = .real, .kind = if (v.is_double) 8 else 4 },
                .complex => |v| TypeModel{ .base = .complex, .kind = if (v.is_double) 8 else 4 },
                .string => TypeModel{ .base = .character, .kind = 1 },
            };
        },
    };
}

fn modelBits(model: TypeModel) i64 {
    if (model.kind <= 0) return 32;
    return if (model.kind <= 16) model.kind * 8 else model.kind;
}

fn decimalDigitsForIntegerKind(kind: i64) i64 {
    return switch (modelBits(.{ .base = .integer, .kind = kind })) {
        8 => 2,
        16 => 4,
        32 => 9,
        64 => 18,
        128 => 38,
        else => 9,
    };
}

fn realModelDigits(kind: i64) i64 {
    return switch (kind) {
        4 => 24,
        8 => 53,
        10 => 64,
        16 => 113,
        else => 24,
    };
}

fn realModelPrecision(kind: i64) i64 {
    return switch (kind) {
        4 => 6,
        8 => 15,
        10 => 18,
        16 => 33,
        else => 6,
    };
}

fn realModelRange(kind: i64) i64 {
    return switch (kind) {
        4 => 37,
        8 => 307,
        10 => 4931,
        16 => 4931,
        else => 37,
    };
}

/// REAL(BOZ) reinterprets the bit pattern of the literal, e.g.
/// `real(z'7F800000')` is +Inf for a default REAL (F2018 16.9.162).
fn evalConstBozReal(args: []*ast.Expr, resolver: anytype, eval_const_fn: anytype) !?ConstValue {
    const literal = switch (args[0].*) {
        .literal => |lit| lit,
        else => return null,
    };
    if (literal.kind != .string) return null;
    if (literals.parseBozDigits(literal.text) == null) return null;
    const requested_double = if (args.len == 2) blk: {
        const kind_arg = (try eval_const_fn(args[1], resolver)) orelse return null;
        break :blk switch (kind_arg) {
            .integer => |value| value >= 8,
            else => return null,
        };
    } else false;
    const bits: u7 = if (requested_double) 64 else 32;
    const pattern = literals.parseBozLowBits(literal.text, bits) orelse return null;
    const raw: u64 = @bitCast(pattern);
    const value: f64 = if (requested_double)
        @bitCast(raw)
    else
        @floatCast(@as(f32, @bitCast(@as(u32, @truncate(raw)))));
    return .{ .real = .{ .value = value, .is_double = requested_double } };
}

fn evalConstKind(expr: *const ast.Expr, resolver: anytype, eval_const_fn: anytype) !?i64 {
    return switch (expr.*) {
        .literal => |lit| switch (lit.kind) {
            .integer, .logical => literalKindValueOrDefault(lit.text, resolver, 4),
            .real => literalKindValueOrDefault(lit.text, resolver, if (literals.realLiteralHasDoublePrecisionHint(lit.text)) 8 else 4),
            .string => quotedStringKindValueOrDefault(lit.text, resolver, 1),
            .hollerith => 1,
            else => null,
        },
        .identifier, .unary, .binary, .call_or_subscript, .complex_literal => blk: {
            if (resolver) |res| {
                if (res.exprTypeSpec(expr)) |spec| {
                    if (typeSpecKindValue(spec)) |kind_value| break :blk kind_value;
                }
            }
            const value = (try eval_const_fn(expr, resolver)) orelse break :blk null;
            break :blk switch (value) {
                .integer => 4,
                .logical => 4,
                .real => |v| if (v.is_double) 8 else 4,
                .complex => |v| if (v.is_double) 16 else 8,
                .string => 1,
            };
        },
        else => blk: {
            const res = resolver orelse break :blk null;
            const spec = res.exprTypeSpec(expr) orelse break :blk null;
            break :blk switch (spec.lowered_kind) {
                .integer, .logical => spec.kind_value orelse 4,
                .real => spec.kind_value orelse 4,
                .double_precision => spec.kind_value orelse 8,
                .complex => spec.kind_value orelse 4,
                .complex_double => spec.kind_value orelse 8,
                .character => spec.kind_value orelse 1,
                .derived => null,
            };
        },
    };
}

fn typeSpecKindValue(spec: symbols.TypeSpec) ?i64 {
    return switch (spec.lowered_kind) {
        .integer, .logical, .real, .complex => spec.kind_value orelse 4,
        .double_precision, .complex_double => spec.kind_value orelse 8,
        .character => spec.kind_value orelse 1,
        .derived => null,
    };
}

fn literalKindValueOrDefault(text: []const u8, resolver: anytype, default_kind: i64) !?i64 {
    const suffix = literals.literalKindSuffix(text) orelse return default_kind;
    return (try evalKindSelectorValue(suffix, resolver)) orelse default_kind;
}

fn quotedStringKindValueOrDefault(text: []const u8, resolver: anytype, default_kind: i64) !?i64 {
    const prefix = literals.characterLiteralKindPrefix(text) orelse return default_kind;
    return (try evalKindSelectorValue(prefix, resolver)) orelse default_kind;
}

fn evalConstBitSize(expr: *const ast.Expr, resolver: anytype, eval_const_fn: anytype) !?i64 {
    return switch (expr.*) {
        .literal => |lit| switch (lit.kind) {
            .integer, .logical => try literalBitSize(lit.text, resolver, 32),
            .real => try literalBitSize(lit.text, resolver, if (literals.realLiteralHasDoublePrecisionHint(lit.text)) 64 else 32),
            else => null,
        },
        .identifier, .unary, .binary, .call_or_subscript => blk: {
            _ = (try eval_const_fn(expr, resolver)) orelse return null;
            break :blk 32;
        },
        else => null,
    };
}

fn literalBitSize(text: []const u8, resolver: anytype, default_bits: i64) !?i64 {
    const suffix = literals.literalKindSuffix(text) orelse return default_bits;
    const kind_value = (try evalKindSelectorValue(suffix, resolver)) orelse return default_bits;
    return kindValueToBitSize(kind_value);
}

fn signedIntegerMinForBits(bits: u8) i64 {
    const normalized: u8 = if (bits == 0) 32 else @min(bits, 64);
    if (normalized >= 64) return std.math.minInt(i64);
    const shift_amt: u6 = @intCast(normalized - 1);
    const limit: i128 = @as(i128, 1) << shift_amt;
    return @intCast(-limit);
}

fn signedIntegerMaxForBits(bits: u8) i64 {
    const normalized: u8 = if (bits == 0) 32 else @min(bits, 64);
    if (normalized >= 64) return std.math.maxInt(i64);
    const shift_amt: u6 = @intCast(normalized - 1);
    const limit: i128 = @as(i128, 1) << shift_amt;
    return @intCast(limit - 1);
}

fn evalKindSelectorValue(suffix: []const u8, resolver: anytype) !?i64 {
    if (suffix.len == 0) return null;
    if (std.ascii.isDigit(suffix[0])) return try literals.parseInt(suffix);
    if (resolver) |res| {
        if (res.resolve(suffix)) |value| {
            return switch (value) {
                .integer => |v| v,
                else => null,
            };
        }
    }
    if (std.ascii.eqlIgnoreCase(suffix, "int8")) return 1;
    if (std.ascii.eqlIgnoreCase(suffix, "int16")) return 2;
    if (std.ascii.eqlIgnoreCase(suffix, "int32")) return 4;
    if (std.ascii.eqlIgnoreCase(suffix, "int64")) return 8;
    if (std.ascii.eqlIgnoreCase(suffix, "real32")) return 4;
    if (std.ascii.eqlIgnoreCase(suffix, "real64")) return 8;
    return null;
}

fn kindValueToBitSize(kind_value: i64) i64 {
    return if (kind_value > 0 and kind_value <= 16) kind_value * 8 else kind_value;
}
