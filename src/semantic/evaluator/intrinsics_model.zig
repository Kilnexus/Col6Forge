//! Constant-folding helpers for model inquiry intrinsics.
//!
//! Split out of `intrinsics.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const symbols = @import("../symbol/mod.zig");
const literals = @import("literals.zig");
const evaluator = @import("../evaluator.zig");

const ConstValue = symbols.ConstValue;

pub fn evalConstMinMax(args: []const *ast.Expr, resolver: anytype, eval_const_fn: anytype, is_min: bool) !?ConstValue {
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

pub fn evalConstExtendsTypeOf(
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

pub fn typeSpecsExactlyMatch(lhs: symbols.TypeSpec, rhs: symbols.TypeSpec) bool {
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

const ModelInquiry = enum { digits, precision, range, radix };

const TypeModel = struct {
    base: ast.TypeKind,
    kind: i64,
};

/// DIGITS/PRECISION/RANGE/RADIX are inquiry intrinsics whose result depends only
/// on the model of the argument, so they are constant when the argument type is
/// known (F2018 16.9.76, 16.9.158, 16.9.161, 16.9.163).
pub fn evalConstModelInquiry(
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
pub fn evalConstBozReal(args: []*ast.Expr, resolver: anytype, eval_const_fn: anytype) !?ConstValue {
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

pub fn evalConstKind(expr: *const ast.Expr, resolver: anytype, eval_const_fn: anytype) !?i64 {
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

pub fn evalKindSelectorValue(suffix: []const u8, resolver: anytype) !?i64 {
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
