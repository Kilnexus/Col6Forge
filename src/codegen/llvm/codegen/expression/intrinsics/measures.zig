//! Measures behind SIZEOF, C_SIZEOF and STORAGE_SIZE: the answer is a function of
//! the declared type, not of the IR type, so a plain INTEGER(8) array element and
//! a LOGICAL that lives in an i1 register both report gfortran's widths.

const std = @import("std");
const input = @import("../../../../input.zig");
const casting = @import("../casting.zig");
const dispatch = @import("../dispatch/mod.zig");
const shared = @import("shared.zig");

const Context = shared.Context;
const Expr = shared.Expr;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

pub fn emitSizeof(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len < 1 or args.len > 2) return error.InvalidIntrinsicCall;
    const bits = elementBits(ctx, args[0]) catch return ctx.constDefaultInteger(0);
    const count = elementCount(ctx, args[0]) catch return ctx.constDefaultInteger(0);
    return ctx.constDefaultInteger(@divTrunc(bits, 8) * count);
}

pub fn emitStorageSize(ctx: *Context, args: []*Expr) EmitError!ValueRef {
    if (args.len < 1 or args.len > 2) return error.InvalidIntrinsicCall;
    const bits = elementBits(ctx, args[0]) catch return ctx.constDefaultInteger(0);
    return ctx.constDefaultInteger(bits);
}

fn elementBits(ctx: *Context, expr: *Expr) EmitError!i64 {
    if (dispatch.isCharacterExpr(ctx, expr)) {
        const len = dispatch.constantCharacterLenForExpr(ctx, expr) orelse return error.Unmeasurable;
        return @intCast(len * 8);
    }
    if (try derivedTypeBytes(ctx, expr)) |bytes| return bytes * 8;
    if (expr.* == .identifier) {
        const sym = ctx.findSymbol(expr.identifier) orelse return error.Unmeasurable;
        return declaredElementBits(sym.type_spec);
    }
    const ty = try casting.exprType(ctx, expr);
    return switch (ty) {
        .i1 => 32,
        .i32, .f32 => 32,
        .i64, .f64, .complex_f32 => 64,
        .complex_f64 => 128,
        else => error.Unmeasurable,
    };
}

/// Kind values are byte counts for INTEGER/REAL/LOGICAL; a COMPLEX element is
/// twice its component width.
fn declaredElementBits(spec: input.TypeSpec) EmitError!i64 {
    const bytes: i64 = switch (spec.lowered_kind) {
        .integer, .real, .logical => spec.kind_value orelse 4,
        .complex => 2 * (spec.kind_value orelse 4),
        .character => @intCast(spec.char_len orelse return error.Unmeasurable),
        else => return error.Unmeasurable,
    };
    return bytes * 8;
}

fn derivedTypeBytes(ctx: *Context, expr: *Expr) EmitError!?i64 {
    const maybe_name = ctx.derivedTypeNameForExpr(expr);
    if (maybe_name == null) return null;
    const layout = ctx.findDerivedTypeLayout(maybe_name.?) orelse return error.Unmeasurable;
    return @intCast(layout.size);
}

/// Elements the argument spans: a whole array with constant bounds multiplies its
/// extents, a section multiplies its subscript extents, and a scalar counts as one.
fn elementCount(ctx: *Context, expr: *Expr) EmitError!i64 {
    if (expr.* == .identifier) {
        const sym = ctx.findSymbol(expr.identifier) orelse return 1;
        return arrayExtents(ctx, sym.dims);
    }
    if (expr.* == .call_or_subscript) return sectionElementCount(ctx, expr.call_or_subscript);
    return 1;
}

fn arrayExtents(ctx: *Context, dims: []*Expr) EmitError!i64 {
    var product: i64 = 1;
    for (dims) |dim| {
        const extent = constantDimExtent(ctx, dim) catch return error.Unmeasurable;
        product = std.math.mul(i64, product, extent) catch return error.Unmeasurable;
    }
    return product;
}

fn sectionElementCount(ctx: *Context, subscript: input.CallOrSubscript) EmitError!i64 {
    const sym = ctx.findSymbol(subscript.name) orelse return error.Unmeasurable;
    if (sym.dims.len == 0 or subscript.args.len != sym.dims.len) return error.Unmeasurable;
    var product: i64 = 1;
    var section_seen = false;
    for (subscript.args, 0..) |arg, index| {
        if (!isDimRange(arg)) continue;
        section_seen = true;
        const extent = subscriptExtent(ctx, arg, sym.dims[index]) catch return error.Unmeasurable;
        product = std.math.mul(i64, product, extent) catch return error.Unmeasurable;
    }
    if (!section_seen) return error.Unmeasurable;
    return product;
}

fn isDimRange(expr: *Expr) bool {
    return expr.* == .dim_range;
}

/// Extent of one section subscript; an omitted bound takes the declared bound.
fn subscriptExtent(ctx: *Context, arg: *Expr, symbol_dim: *Expr) EmitError!i64 {
    const range = switch (arg.*) {
        .dim_range => |value| value,
        else => return error.Unmeasurable,
    };
    const bounds = symbolDimBounds(ctx, symbol_dim) catch return error.Unmeasurable;
    const lower = if (range.lower) |bound| try constantIntOf(ctx, bound) else bounds.lower;
    const upper = if (isOmittedUpper(range.upper)) bounds.upper else try constantIntOf(ctx, range.upper);
    const stride = if (range.stride) |step| try constantIntOf(ctx, step) else 1;
    if (stride == 0) return error.Unmeasurable;
    return @divFloor(upper - lower, stride) + 1;
}

/// `a(2::2)` parses its omitted upper bound as an ASSUMED_SIZE literal.
fn isOmittedUpper(expr: *Expr) bool {
    return switch (expr.*) {
        .literal => |lit| lit.kind == .assumed_size,
        else => false,
    };
}

const DimBounds = struct { lower: i64, upper: i64 };

fn symbolDimBounds(ctx: *Context, dim: *Expr) EmitError!DimBounds {
    return switch (dim.*) {
        .literal => |lit| blk: {
            if (lit.kind != .integer) return error.Unmeasurable;
            const extent = std.fmt.parseInt(i64, lit.text, 10) catch return error.Unmeasurable;
            break :blk .{ .lower = 1, .upper = extent };
        },
        .dim_range => |range| blk: {
            if (range.assumed_shape or isOmittedUpper(range.upper)) return error.Unmeasurable;
            const lower = if (range.lower) |bound| try constantIntOf(ctx, bound) else 1;
            const upper = try constantIntOf(ctx, range.upper);
            break :blk .{ .lower = lower, .upper = upper };
        },
        else => return error.Unmeasurable,
    };
}

fn constantDimExtent(ctx: *Context, dim: *Expr) EmitError!i64 {
    return switch (dim.*) {
        .literal => |lit| if (lit.kind == .integer) std.fmt.parseInt(i64, lit.text, 10) catch return error.Unmeasurable else error.Unmeasurable,
        .dim_range => |range| blk: {
            if (range.assumed_shape) return error.Unmeasurable;
            const upper = if (isOmittedUpper(range.upper)) return error.Unmeasurable else try constantIntOf(ctx, range.upper);
            const lower = if (range.lower) |bound| try constantIntOf(ctx, bound) else 1;
            const stride = if (range.stride) |step| try constantIntOf(ctx, step) else 1;
            if (stride == 0) return error.Unmeasurable;
            break :blk @divFloor(upper - lower, stride) + 1;
        },
        else => constantIntOf(ctx, dim),
    };
}

fn constantIntOf(ctx: *Context, expr: *Expr) EmitError!i64 {
    return switch (expr.*) {
        .literal => |lit| if (lit.kind == .integer) std.fmt.parseInt(i64, lit.text, 10) catch return error.Unmeasurable else error.Unmeasurable,
        .identifier => |name| blk: {
            const sym = ctx.findSymbol(name) orelse return error.Unmeasurable;
            const value = sym.const_value orelse return error.Unmeasurable;
            break :blk switch (value) {
                .integer => |number| number,
                else => error.Unmeasurable,
            };
        },
        .unary => |un| switch (un.op) {
            .plus => constantIntOf(ctx, un.expr),
            .minus => -(try constantIntOf(ctx, un.expr)),
            .not => error.Unmeasurable,
        },
        else => error.Unmeasurable,
    };
}
