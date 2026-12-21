const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const symbols = @import("../symbol/mod.zig");
const intrinsics = @import("intrinsics.zig");
const literals = @import("literals.zig");
const unary_binary = @import("unary_binary.zig");
const internal_expr_names = @import("../../common/internal_expr_names.zig");

const ConstValue = symbols.ConstValue;
pub const ExprMeasureKind = enum {
    storage_size_bits,
    sizeof_bytes,
    c_sizeof_bytes,
};

pub const ConstResolver = struct {
    ctx: *anyopaque,
    resolveFn: *const fn (ctx: *anyopaque, name: []const u8) ?ConstValue,
    allocator: ?std.mem.Allocator = null,
    internStringFn: ?*const fn (ctx: *anyopaque, text: []const u8) anyerror![]const u8 = null,
    arrayExtentFn: ?*const fn (ctx: *anyopaque, name: []const u8, dim: ?usize) ?i64 = null,
    arrayInitializerFn: ?*const fn (ctx: *anyopaque, name: []const u8) ?*const ast.Expr = null,
    arrayLowerBoundFn: ?*const fn (ctx: *anyopaque, name: []const u8, dim: usize) ?i64 = null,
    exprMeasureFn: ?*const fn (ctx: *anyopaque, expr: *const ast.Expr, measure: ExprMeasureKind) ?i64 = null,
    exprTypeSpecFn: ?*const fn (ctx: *anyopaque, expr: *const ast.Expr) ?symbols.TypeSpec = null,
    derivedExtendsFn: ?*const fn (ctx: *anyopaque, candidate: []const u8, base: []const u8) bool = null,
    componentConstFn: ?*const fn (ctx: *anyopaque, base: *const ast.Expr, name: []const u8) ?ConstValue = null,
    range_check: bool = true,

    pub fn resolve(self: ConstResolver, name: []const u8) ?ConstValue {
        return self.resolveFn(self.ctx, name);
    }

    pub fn internString(self: ConstResolver, text: []const u8) anyerror![]const u8 {
        if (self.internStringFn) |intern| return intern(self.ctx, text);
        if (self.allocator) |alloc| return alloc.dupe(u8, text);
        return text;
    }

    pub fn arrayExtent(self: ConstResolver, name: []const u8, dim: ?usize) ?i64 {
        if (self.arrayExtentFn) |extent_fn| return extent_fn(self.ctx, name, dim);
        return null;
    }

    pub fn arrayInitializer(self: ConstResolver, name: []const u8) ?*const ast.Expr {
        if (self.arrayInitializerFn) |initializer_fn| return initializer_fn(self.ctx, name);
        return null;
    }

    pub fn arrayLowerBound(self: ConstResolver, name: []const u8, dim: usize) ?i64 {
        if (self.arrayLowerBoundFn) |lower_fn| return lower_fn(self.ctx, name, dim);
        return null;
    }

    pub fn exprMeasure(self: ConstResolver, expr: *const ast.Expr, measure: ExprMeasureKind) ?i64 {
        if (self.exprMeasureFn) |measure_fn| return measure_fn(self.ctx, expr, measure);
        return null;
    }

    pub fn exprTypeSpec(self: ConstResolver, expr: *const ast.Expr) ?symbols.TypeSpec {
        if (self.exprTypeSpecFn) |type_spec_fn| return type_spec_fn(self.ctx, expr);
        return null;
    }

    pub fn derivedExtends(self: ConstResolver, candidate: []const u8, base: []const u8) bool {
        if (self.derivedExtendsFn) |extends_fn| return extends_fn(self.ctx, candidate, base);
        return false;
    }

    pub fn resolveComponentConst(self: ConstResolver, base: *const ast.Expr, name: []const u8) ?ConstValue {
        if (self.componentConstFn) |component_fn| return component_fn(self.ctx, base, name);
        return null;
    }
};

pub const realLiteralHasDoublePrecisionHint = literals.realLiteralHasDoublePrecisionHint;
pub const parseInt = literals.parseInt;
pub const parseReal = literals.parseReal;

pub fn evalConst(expr: *const ast.Expr, resolver: ?ConstResolver) !?ConstValue {
    return switch (expr.*) {
        .literal => |lit| {
            return switch (lit.kind) {
                .integer => .{ .integer = try literals.parseInt(lit.text) },
                .real => .{ .real = try literals.parseReal(lit.text) },
                .logical => .{ .logical = try literals.parseLogical(lit.text) },
                .string, .hollerith => blk: {
                    // String constants are decoded from source text directly when possible.
                    // Allocator is only required for escaped-quote normalization and concat.
                    const maybe_allocator = if (resolver) |res| res.allocator else null;
                    const bytes = (try literals.decodeLiteralBytes(lit, maybe_allocator)) orelse break :blk null;
                    if (resolver) |res| {
                        break :blk .{ .string = try res.internString(bytes) };
                    }
                    break :blk .{ .string = bytes };
                },
                .assumed_size => null,
            };
        },
        .array_constructor => return null,
        .identifier => |name| {
            if (resolver) |res| return res.resolve(name);
            return null;
        },
        .unary => |un| {
            const inner = (try evalConst(un.expr, resolver)) orelse return null;
            return unary_binary.evalUnary(un.op, inner);
        },
        .binary => |bin| {
            const left = (try evalConst(bin.left, resolver)) orelse return null;
            const right = (try evalConst(bin.right, resolver)) orelse return null;
            return try unary_binary.evalBinary(bin.op, left, right, resolver);
        },
        .complex_literal => |lit| {
            const real_val = (try evalConst(lit.real, resolver)) orelse return null;
            const imag_val = (try evalConst(lit.imag, resolver)) orelse return null;
            const real = unary_binary.toComplex(real_val) orelse return null;
            const imag = unary_binary.toComplex(imag_val) orelse return null;
            if (real.imag != 0.0 or imag.imag != 0.0) return null;
            return .{ .complex = .{
                .real = real.real,
                .imag = imag.real,
                .is_double = real.is_double or imag.is_double,
            } };
        },
        .substring => |sub| {
            const res = resolver orelse return null;
            if (sub.args.len != 0) return null;
            const base = res.resolve(sub.name) orelse return null;
            return substringOfConstant(base, sub.start, sub.end, false, res, evalConst);
        },
        .component => |comp| {
            if (resolver) |res| {
                if (std.ascii.eqlIgnoreCase(comp.name, "len")) {
                    const len = exprConstantCharacterLen(comp.base, res) orelse return null;
                    return .{ .integer = std.math.cast(i64, len) orelse return error.NumberTooLong };
                }
                if (std.ascii.eqlIgnoreCase(comp.name, "kind")) {
                    const base_spec = res.exprTypeSpec(comp.base) orelse return null;
                    return .{ .integer = typeSpecKindValue(base_spec) orelse return null };
                }
                if (res.resolveComponentConst(comp.base, comp.name)) |value| return value;
            }
            return null;
        },
        .call_or_subscript => |call| blk: {
            if (internal_expr_names.isLiteralSubstring(call.name)) {
                if (call.args.len != 3) break :blk null;
                const res = resolver orelse break :blk null;
                const base = (try evalConst(call.args[0], resolver)) orelse break :blk null;
                break :blk try substringOfConstant(base, call.args[1], call.args[2], true, res, evalConst);
            }
            if (try intrinsics.evalConstCall(call, resolver, evalConst, unary_binary.toReal)) |value| break :blk value;
            const res = resolver orelse return null;
            if (try evalParameterArrayElement(call, res)) |value| break :blk value;
            const spec = res.exprTypeSpec(expr) orelse return null;
            if (spec.lowered_kind != .derived or call.args.len != 0) return null;
            const derived_name = spec.derived_type_name orelse return null;
            if (!std.ascii.eqlIgnoreCase(call.name, derived_name)) return null;
            const bytes = res.exprMeasure(expr, .sizeof_bytes) orelse return null;
            const alloc = res.allocator orelse return null;
            const len = std.math.cast(usize, bytes) orelse return null;
            const out = try alloc.alloc(u8, len);
            @memset(out, 0);
            break :blk ConstValue{ .string = out };
        },
        .dim_range => return null,
        .implied_do => return null,
    };
}

/// A substring of a character constant is itself a constant expression
/// (F2018 10.1.12). `omitted_is_zero` mirrors the parser encoding used for
/// literal substrings, where an absent bound is written as the literal 0.
fn substringOfConstant(
    base: ConstValue,
    start_expr: ?*const ast.Expr,
    end_expr: ?*const ast.Expr,
    omitted_is_zero: bool,
    resolver: ConstResolver,
    comptime eval_fn: anytype,
) anyerror!?ConstValue {
    const bytes = switch (base) {
        .string => |value| value,
        else => return null,
    };
    const len: i64 = @intCast(bytes.len);
    var start: i64 = 1;
    if (start_expr) |bound| {
        start = switch ((try eval_fn(bound, resolver)) orelse return null) {
            .integer => |value| value,
            else => return null,
        };
        if (omitted_is_zero and start == 0) start = 1;
    }
    var end: i64 = len;
    if (end_expr) |bound| {
        end = switch ((try eval_fn(bound, resolver)) orelse return null) {
            .integer => |value| value,
            else => return null,
        };
        if (omitted_is_zero and end == 0) end = len;
    }
    if (start < 1 or start > len + 1) return null;
    if (end < start - 1 or end > len) return null;
    const from: usize = @intCast(start - 1);
    const to: usize = if (end < start) from else @intCast(end);
    return .{ .string = try resolver.internString(bytes[from..to]) };
}

fn evalParameterArrayElement(call: ast.CallOrSubscript, resolver: ConstResolver) anyerror!?ConstValue {
    const initializer = resolver.arrayInitializer(call.name) orelse return null;
    if (call.args.len == 0) return null;

    var linear_index: i64 = 0;
    var stride: i64 = 1;
    for (call.args, 0..) |arg, dim_index| {
        const value = (try evalConst(arg, resolver)) orelse return null;
        const index = switch (value) {
            .integer => |integer| integer,
            else => return null,
        };
        const dim = dim_index + 1;
        const lower = resolver.arrayLowerBound(call.name, dim) orelse 1;
        const extent = resolver.arrayExtent(call.name, dim) orelse return null;
        const offset = std.math.sub(i64, index, lower) catch return null;
        if (offset < 0 or offset >= extent) return null;
        linear_index = std.math.add(i64, linear_index, std.math.mul(i64, offset, stride) catch return null) catch return null;
        stride = std.math.mul(i64, stride, extent) catch return null;
    }
    if (resolver.arrayExtent(call.name, call.args.len + 1) != null) return null;

    const item = flatInitializerItem(initializer, std.math.cast(usize, linear_index) orelse return null) orelse return null;
    return evalConst(item, resolver);
}

fn flatInitializerItem(expr: *const ast.Expr, index: usize) ?*const ast.Expr {
    return switch (expr.*) {
        .array_constructor => |constructor| if (index < constructor.items.len) constructor.items[index] else null,
        .call_or_subscript => |call| if (std.ascii.eqlIgnoreCase(call.name, "reshape") and call.args.len == 2)
            flatInitializerItem(call.args[0], index)
        else
            null,
        else => null,
    };
}

fn typeSpecKindValue(spec: symbols.TypeSpec) ?i64 {
    return switch (spec.lowered_kind) {
        .integer, .logical => spec.kind_value orelse 4,
        .real => spec.kind_value orelse 4,
        .double_precision => spec.kind_value orelse 8,
        .complex => spec.kind_value orelse 4,
        .complex_double => spec.kind_value orelse 8,
        .character => spec.kind_value orelse 1,
        .derived => null,
    };
}

pub fn exprConstantCharacterLen(expr: *const ast.Expr, resolver: ConstResolver) ?usize {
    return switch (expr.*) {
        .literal => |lit| switch (lit.kind) {
            .string, .hollerith => literals.literalByteLen(lit),
            else => null,
        },
        .identifier => |name| blk: {
            if (resolver.resolve(name)) |value| {
                break :blk switch (value) {
                    .string => |bytes| bytes.len,
                    else => null,
                };
            }
            const spec = resolver.exprTypeSpec(expr) orelse break :blk null;
            break :blk typeSpecConstantCharacterLen(spec);
        },
        .binary => |bin| blk: {
            if (bin.op != .concat) break :blk null;
            const left_len = exprConstantCharacterLen(bin.left, resolver) orelse break :blk null;
            const right_len = exprConstantCharacterLen(bin.right, resolver) orelse break :blk null;
            break :blk std.math.add(usize, left_len, right_len) catch null;
        },
        .substring => |sub| substringConstantCharacterLen(sub, resolver),
        .call_or_subscript => |call| blk: {
            if (std.ascii.eqlIgnoreCase(call.name, "transfer") and call.args.len >= 2) {
                const mold_spec = resolver.exprTypeSpec(call.args[1]) orelse break :blk null;
                if (typeSpecConstantCharacterLen(mold_spec)) |len| break :blk len;
            }
            const spec = resolver.exprTypeSpec(expr) orelse break :blk null;
            break :blk typeSpecConstantCharacterLen(spec);
        },
        .component => |comp| blk: {
            if (std.ascii.eqlIgnoreCase(comp.name, "len")) {
                break :blk null;
            }
            const spec = resolver.exprTypeSpec(expr) orelse resolver.exprTypeSpec(comp.base) orelse break :blk null;
            if (std.ascii.eqlIgnoreCase(comp.name, "kind")) {
                break :blk null;
            }
            if (comp.has_parens and comp.args.len != 0) {
                const maybe_range = comp.args[comp.args.len - 1];
                if (maybe_range.* == .dim_range) {
                    const range = maybe_range.dim_range;
                    const start_val = if (range.lower) |lower|
                        constIntFromResolver(lower, resolver) orelse break :blk null
                    else
                        1;
                    if (start_val < 1) break :blk 0;
                    const end_val = constIntFromResolver(range.upper, resolver) orelse break :blk null;
                    if (end_val < start_val) break :blk 0;
                    break :blk std.math.cast(usize, end_val - start_val + 1);
                }
            }
            break :blk typeSpecConstantCharacterLen(spec);
        },
        else => blk: {
            const spec = resolver.exprTypeSpec(expr) orelse break :blk null;
            break :blk typeSpecConstantCharacterLen(spec);
        },
    };
}

fn substringConstantCharacterLen(sub: ast.SubstringExpr, resolver: ConstResolver) ?usize {
    const start_val = if (sub.start) |expr|
        constIntFromResolver(expr, resolver) orelse return null
    else
        1;
    if (start_val < 1) return 0;
    const end_val = if (sub.end) |expr|
        constIntFromResolver(expr, resolver) orelse return null
    else blk: {
        const base_spec = resolver.exprTypeSpec(&ast.Expr{ .substring = .{
            .name = sub.name,
            .args = sub.args,
            .start = null,
            .end = null,
        } }) orelse return null;
        break :blk @as(i64, @intCast(typeSpecConstantCharacterLen(base_spec) orelse return null));
    };
    if (end_val < start_val) return 0;
    return std.math.cast(usize, end_val - start_val + 1);
}

fn constIntFromResolver(expr: *const ast.Expr, resolver: ConstResolver) ?i64 {
    const value = evalConst(expr, resolver) catch return null;
    return switch (value orelse return null) {
        .integer => |int_val| int_val,
        else => null,
    };
}

fn typeSpecConstantCharacterLen(spec: symbols.TypeSpec) ?usize {
    if (spec.lowered_kind != .character) return null;
    return switch (spec.char_len_kind) {
        .constant => spec.char_len,
        .none => spec.char_len orelse 1,
        .assumed, .deferred => null,
    };
}

test {
    _ = @import("tests.zig");
}
