const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const symbols = @import("../symbol/mod.zig");
const literals = @import("literals.zig");

const ConstValue = symbols.ConstValue;
const ComplexConst = symbols.ComplexConst;

pub fn evalUnary(op: ast.UnaryOp, inner: ConstValue) !?ConstValue {
    return switch (op) {
        .plus => switch (inner) {
            .integer, .real, .complex => inner,
            else => null,
        },
        .minus => negateConst(inner),
        .not => switch (inner) {
            .logical => |v| .{ .logical = !v },
            else => null,
        },
    };
}

pub fn evalBinary(op: ast.BinaryOp, left: ConstValue, right: ConstValue, resolver: anytype) !?ConstValue {
    const range_check = if (resolver) |res| res.range_check else true;
    if (op == .concat) {
        if (left != .string or right != .string) return null;
        if (left.string.len == 0) return right;
        if (right.string.len == 0) return left;
        const allocator = if (resolver) |res| res.allocator orelse return null else return null;
        const joined = try literals.concatStringLiterals(allocator, left.string, right.string);
        if (resolver) |res| return .{ .string = try res.internString(joined) };
        return .{ .string = joined };
    }
    if (left == .string or right == .string) {
        if (!(left == .string and right == .string)) return null;
        const ordering = compareCharacterConst(left.string, right.string);
        return switch (op) {
            .eq => .{ .logical = ordering == .eq },
            .ne => .{ .logical = ordering != .eq },
            .lt => .{ .logical = ordering == .lt },
            .le => .{ .logical = ordering != .gt },
            .gt => .{ .logical = ordering == .gt },
            .ge => .{ .logical = ordering != .lt },
            else => null,
        };
    }

    const left_is_logical = left == .logical;
    const right_is_logical = right == .logical;
    if (left_is_logical or right_is_logical) {
        if (!(left_is_logical and right_is_logical)) return null;
        const l = left.logical;
        const r = right.logical;
        return switch (op) {
            .and_ => .{ .logical = l and r },
            .or_ => .{ .logical = l or r },
            .eqv, .eq => .{ .logical = l == r },
            .neqv, .ne => .{ .logical = l != r },
            else => null,
        };
    }

    if (left == .complex or right == .complex) {
        const l = toComplex(left) orelse return null;
        const r = toComplex(right) orelse return null;
        const result_is_double = l.is_double or r.is_double;
        const checked_complex = struct {
            fn make(real: f64, imag: f64, is_double: bool, check_range: bool) !ConstValue {
                if (check_range and (!std.math.isFinite(real) or !std.math.isFinite(imag))) return error.ArithmeticOverflow;
                return .{ .complex = .{ .real = real, .imag = imag, .is_double = is_double } };
            }
        };
        return switch (op) {
            .add => try checked_complex.make(l.real + r.real, l.imag + r.imag, result_is_double, range_check),
            .sub => try checked_complex.make(l.real - r.real, l.imag - r.imag, result_is_double, range_check),
            .mul => try checked_complex.make(
                (l.real * r.real) - (l.imag * r.imag),
                (l.real * r.imag) + (l.imag * r.real),
                result_is_double,
                range_check,
            ),
            .div => blk: {
                const denom = (r.real * r.real) + (r.imag * r.imag);
                if (denom == 0.0 and range_check) return error.DivisionByZero;
                break :blk try checked_complex.make(
                    ((l.real * r.real) + (l.imag * r.imag)) / denom,
                    ((l.imag * r.real) - (l.real * r.imag)) / denom,
                    result_is_double,
                    range_check,
                );
            },
            .power => blk: {
                const exponent = if (right == .complex) r.real else r.real;
                const magnitude = std.math.hypot(l.real, l.imag);
                if (magnitude == 0.0 and exponent < 0.0 and range_check) return error.DivisionByZero;
                const log_magnitude = @log(magnitude);
                const angle = std.math.atan2(l.imag, l.real);
                const scaled = std.math.exp(exponent * log_magnitude);
                break :blk try checked_complex.make(
                    scaled * @cos(exponent * angle),
                    scaled * @sin(exponent * angle),
                    true,
                    range_check,
                );
            },
            .eq => .{ .logical = l.real == r.real and l.imag == r.imag },
            .ne => .{ .logical = l.real != r.real or l.imag != r.imag },
            else => null,
        };
    }

    const left_is_real = switch (left) {
        .real => true,
        else => false,
    };
    const right_is_real = switch (right) {
        .real => true,
        else => false,
    };
    if (left_is_real or right_is_real) {
        const l = toReal(left);
        const r = toReal(right);
        const result_is_double = constValueIsDoubleReal(left) or constValueIsDoubleReal(right);
        const checked_real = struct {
            fn make(value: f64, is_double: bool, check_range: bool) !ConstValue {
                if (check_range and !std.math.isFinite(value)) return error.ArithmeticOverflow;
                return .{ .real = .{ .value = value, .is_double = is_double } };
            }
        };
        return switch (op) {
            .add => try checked_real.make(l + r, result_is_double, range_check),
            .sub => try checked_real.make(l - r, result_is_double, range_check),
            .mul => try checked_real.make(l * r, result_is_double, range_check),
            .div => blk: {
                if (r == 0.0 and range_check) return error.DivisionByZero;
                break :blk try checked_real.make(l / r, result_is_double, range_check);
            },
            .power => try checked_real.make(std.math.pow(f64, l, r), true, range_check),
            .eq => .{ .logical = l == r },
            .ne => .{ .logical = l != r },
            .lt => .{ .logical = l < r },
            .le => .{ .logical = l <= r },
            .gt => .{ .logical = l > r },
            .ge => .{ .logical = l >= r },
            else => null,
        };
    }

    const l = left.integer;
    const r = right.integer;
    return switch (op) {
        .add => .{ .integer = try checkedAddI64(l, r) },
        .sub => .{ .integer = try checkedSubI64(l, r) },
        .mul => .{ .integer = try checkedMulI64(l, r) },
        .div => blk: {
            if (r == 0) return error.DivisionByZero;
            break :blk .{ .integer = @divTrunc(l, r) };
        },
        .power => .{ .integer = try intPow(l, r) },
        .eq => .{ .logical = l == r },
        .ne => .{ .logical = l != r },
        .lt => .{ .logical = l < r },
        .le => .{ .logical = l <= r },
        .gt => .{ .logical = l > r },
        .ge => .{ .logical = l >= r },
        else => null,
    };
}

pub fn toReal(value: ConstValue) f64 {
    return switch (value) {
        .real => |v| v.value,
        .integer => |v| @as(f64, @floatFromInt(v)),
        .complex => |v| v.real,
        .logical => 0,
        .string => 0,
    };
}

pub fn toComplex(value: ConstValue) ?ComplexConst {
    return switch (value) {
        .integer => |v| .{ .real = @as(f64, @floatFromInt(v)), .imag = 0.0, .is_double = false },
        .real => |v| .{ .real = v.value, .imag = 0.0, .is_double = v.is_double },
        .complex => |v| v,
        .logical => null,
        .string => null,
    };
}

fn negateConst(value: ConstValue) ?ConstValue {
    return switch (value) {
        .integer => |v| .{ .integer = checkedNegI64(v) catch return null },
        .real => |v| .{ .real = .{ .value = -v.value, .is_double = v.is_double } },
        .complex => |v| .{ .complex = .{ .real = -v.real, .imag = -v.imag, .is_double = v.is_double } },
        .logical, .string => null,
    };
}

fn intPow(base: i64, exp: i64) !i64 {
    if (exp < 0) {
        if (base == 0) return error.DivisionByZero;
        return error.NegativeIntegerExponent;
    }
    if (exp == 0) return 1;
    var result: i64 = 1;
    var factor = base;
    var rem: u64 = @intCast(exp);
    while (rem != 0) {
        if ((rem & 1) != 0) result = checkedMulI64(result, factor) catch return error.ArithmeticOverflow;
        rem >>= 1;
        if (rem != 0) factor = checkedMulI64(factor, factor) catch return error.ArithmeticOverflow;
    }
    return result;
}

fn checkedNegI64(value: i64) !i64 {
    const out = @subWithOverflow(@as(i64, 0), value);
    if (out[1] != 0) return error.NumberTooLong;
    return out[0];
}

fn checkedAddI64(left: i64, right: i64) !i64 {
    const out = @addWithOverflow(left, right);
    if (out[1] != 0) return error.NumberTooLong;
    return out[0];
}

fn checkedSubI64(left: i64, right: i64) !i64 {
    const out = @subWithOverflow(left, right);
    if (out[1] != 0) return error.NumberTooLong;
    return out[0];
}

fn checkedMulI64(left: i64, right: i64) !i64 {
    const out = @mulWithOverflow(left, right);
    if (out[1] != 0) return error.NumberTooLong;
    return out[0];
}

fn constValueIsDoubleReal(value: ConstValue) bool {
    return switch (value) {
        .real => |v| v.is_double,
        .complex => |v| v.is_double,
        .integer => false,
        .logical => false,
        .string => false,
    };
}

const Ordering = enum { lt, eq, gt };

fn compareCharacterConst(left: []const u8, right: []const u8) Ordering {
    const max_len = @max(left.len, right.len);
    var idx: usize = 0;
    while (idx < max_len) : (idx += 1) {
        const lhs = if (idx < left.len) left[idx] else ' ';
        const rhs = if (idx < right.len) right[idx] else ' ';
        if (lhs < rhs) return .lt;
        if (lhs > rhs) return .gt;
    }
    return .eq;
}
