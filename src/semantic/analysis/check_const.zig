const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const constants = @import("resolve_const.zig");
const literal_utils = @import("../evaluator/literals.zig");
const resolve_symbols = @import("resolve_symbols.zig");
const kind_selector_validation = @import("kind_selector_validation.zig");

const ConstValue = symbols.ConstValue;

pub fn checkParameterAssign(self: *context.Context, assign: ast.ParamAssign) !ConstValue {
    kind_selector_validation.requireLiteralKindConstants(self, assign.value) catch |err| {
        if (resolve_symbols.findSymbolIndex(self, assign.name)) |idx| {
            self.symbols.items[idx].type_explicit = false;
            self.symbols.items[idx].initializer_invalid = true;
        }
        return err;
    };
    if (assign.value.* == .literal and
        assign.value.literal.kind == .string and
        literal_utils.parseBozDigits(assign.value.literal.text) != null)
    {
        const idx = resolve_symbols.findSymbolIndex(self, assign.name) orelse return error.ParameterNotConstant;
        const target_spec = self.symbols.items[idx].type_spec;
        if (target_spec.lowered_kind == .derived) {
            const source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnosticDetailed(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.parameter_type_mismatch.code,
                "Derived type PARAMETER is incompatible with a BOZ literal",
                source.text,
                &.{.{ .text = "The rejected named constant has no IMPLICIT type for later references." }},
                &.{},
            );
            return error.ParameterTypeMismatch;
        }
        if (self.allow_invalid_boz and target_spec.lowered_kind == .integer) {
            const bit_width: u7 = @intCast(integerBitWidthForTypeSpec(self, target_spec));
            const value = literal_utils.parseBozLowBits(assign.value.literal.text, bit_width) orelse
                return error.ParameterTypeMismatch;
            return .{ .integer = value };
        }
    }
    return (try constants.evalConst(self, assign.value)) orelse error.ParameterNotConstant;
}

pub fn coerceParameterValue(
    self: *context.Context,
    target_spec: symbols.TypeSpec,
    value: ConstValue,
) !ConstValue {
    const target = target_spec.lowered_kind;
    const target_char_len = if (target == .character) target_spec.char_len else null;
    switch (target) {
        .character => {
            if (value != .string) return error.ParameterTypeMismatch;
            const source = value.string;
            const out_len = target_char_len orelse source.len;
            if (source.len == out_len) return value;
            return .{ .string = try adjustCharacterLen(self.arena, source, out_len) };
        },
        .logical => switch (value) {
            .logical => return value,
            else => return error.ParameterTypeMismatch,
        },
        .integer => switch (value) {
            .integer => |v| return .{ .integer = try checkedIntegerForTypeSpec(self, target_spec, v) },
            .real => |v| return .{ .integer = try realToIntegerForTypeSpec(self, target_spec, v.value) },
            .complex, .logical, .string => return error.ParameterTypeMismatch,
        },
        .real => switch (value) {
            .integer => |v| return .{ .real = .{ .value = try checkedRealForTarget(self, .real, @floatFromInt(v)), .is_double = false } },
            .real => |v| return .{ .real = .{ .value = try checkedRealForTarget(self, .real, v.value), .is_double = false } },
            .complex, .logical, .string => return error.ParameterTypeMismatch,
        },
        .double_precision => switch (value) {
            .integer => |v| return .{ .real = .{ .value = @as(f64, @floatFromInt(v)), .is_double = true } },
            .real => |v| return .{ .real = .{ .value = v.value, .is_double = true } },
            .complex, .logical, .string => return error.ParameterTypeMismatch,
        },
        .complex => switch (value) {
            .integer => |v| return .{ .complex = try checkedComplexForTarget(self, .complex, @floatFromInt(v), 0.0) },
            .real => |v| return .{ .complex = try checkedComplexForTarget(self, .complex, v.value, 0.0) },
            .complex => |c| return .{ .complex = try checkedComplexForTarget(self, .complex, c.real, c.imag) },
            .logical, .string => return error.ParameterTypeMismatch,
        },
        .complex_double => switch (value) {
            .integer => |v| return .{ .complex = try checkedComplexForTarget(self, .complex_double, @floatFromInt(v), 0.0) },
            .real => |v| return .{ .complex = try checkedComplexForTarget(self, .complex_double, v.value, 0.0) },
            .complex => |c| return .{ .complex = try checkedComplexForTarget(self, .complex_double, c.real, c.imag) },
            .logical, .string => return error.ParameterTypeMismatch,
        },
        .derived => switch (value) {
            .string => return value,
            else => return error.ParameterTypeMismatch,
        },
    }
}

fn realToIntegerForTypeSpec(self: *context.Context, target_spec: symbols.TypeSpec, v: f64) !i64 {
    if (!std.math.isFinite(v)) return error.ParameterTypeMismatch;
    const truncated = @trunc(v);
    const bounds = integerBoundsForTypeSpec(self, target_spec);
    const min: f64 = @floatFromInt(bounds.min);
    const max: f64 = @floatFromInt(bounds.max);
    if (truncated < min or truncated > max) return error.ParameterTypeMismatch;
    return @as(i64, @intFromFloat(truncated));
}

fn checkedIntegerForTypeSpec(self: *context.Context, target_spec: symbols.TypeSpec, v: i64) !i64 {
    const bounds = integerBoundsForTypeSpec(self, target_spec);
    if (v < bounds.min or v > bounds.max) return error.ParameterTypeMismatch;
    return v;
}

fn integerBoundsForTypeSpec(self: *context.Context, spec: symbols.TypeSpec) context.Context.IntegerBounds {
    const layout: context.Context.TargetLayout = .{ .default_integer_bits = integerBitWidthForTypeSpec(self, spec) };
    return layout.integerBounds(.integer);
}

fn integerBitWidthForTypeSpec(self: *context.Context, spec: symbols.TypeSpec) u16 {
    const default_bits = if (self.target_layout.default_integer_bits == 0)
        32
    else
        @min(self.target_layout.default_integer_bits, 64);
    const kind_value = spec.kind_value orelse return default_bits;
    if (kind_value <= 0) return default_bits;
    const bits = if (kind_value <= 16) kind_value * 8 else kind_value;
    return @intCast(@min(bits, 64));
}

fn checkedRealForTarget(self: *context.Context, target: ast.TypeKind, value: f64) !f64 {
    if (self.range_check and !std.math.isFinite(value)) return error.ArithmeticOverflow;
    if (target == .real or target == .complex) {
        const narrowed: f32 = @floatCast(value);
        if (self.range_check and !std.math.isFinite(narrowed)) return error.ParameterTypeMismatch;
        return @as(f64, @floatCast(narrowed));
    }
    return value;
}

fn checkedComplexForTarget(self: *context.Context, target: ast.TypeKind, real: f64, imag: f64) !symbols.ComplexConst {
    return .{
        .real = try checkedRealForTarget(self, target, real),
        .imag = try checkedRealForTarget(self, target, imag),
        .is_double = (target == .complex_double),
    };
}

fn adjustCharacterLen(allocator: std.mem.Allocator, source: []const u8, target_len: usize) ![]const u8 {
    const out = try allocator.alloc(u8, target_len);
    @memset(out, ' ');
    const copy_len = @min(source.len, target_len);
    @memcpy(out[0..copy_len], source[0..copy_len]);
    return out;
}
