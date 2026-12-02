const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const symbols = @import("../../symbol/mod.zig");

const ConstValue = symbols.ConstValue;

pub fn evalConstSum(args: []const *ast.Expr, resolver: anytype, eval_const_fn: anytype) !?ConstValue {
    if (args.len != 1) return null;
    const source = switch (args[0].*) {
        .array_constructor => args[0],
        .identifier => |name| (resolver orelse return null).arrayInitializer(name) orelse return null,
        else => return null,
    };
    if (source.* != .array_constructor) return null;

    var integer_sum: i64 = 0;
    var real_sum: f64 = 0;
    var has_real = false;
    var real_is_double = false;
    for (source.array_constructor.items) |item| {
        if (item.* == .implied_do) return null;
        switch ((try eval_const_fn(item, resolver)) orelse return null) {
            .integer => |value| {
                integer_sum = std.math.add(i64, integer_sum, value) catch return error.ArithmeticOverflow;
                real_sum += @floatFromInt(value);
            },
            .real => |value| {
                has_real = true;
                real_is_double = real_is_double or value.is_double;
                real_sum += value.value;
            },
            else => return null,
        }
    }
    if (has_real and !std.math.isFinite(real_sum)) return error.ArithmeticOverflow;
    return if (has_real)
        .{ .real = .{ .value = real_sum, .is_double = real_is_double } }
    else
        .{ .integer = integer_sum };
}

pub fn evalConstMinMaxVal(args: []const *ast.Expr, resolver: anytype, eval_const_fn: anytype, is_min: bool) !?ConstValue {
    if (args.len == 0 or args.len > 3) return null;
    const ctor = switch (args[0].*) {
        .array_constructor => |ctor| ctor,
        .identifier => |name| blk: {
            const initializer = (resolver orelse return null).arrayInitializer(name) orelse return null;
            break :blk switch (initializer.*) {
                .array_constructor => |ctor| ctor,
                else => return null,
            };
        },
        else => return null,
    };

    var mask_expr: ?*ast.Expr = null;
    if (args.len >= 2) {
        if (try eval_const_fn(args[1], resolver)) |second| {
            if (second == .integer) {
                if (second.integer != 1) return null;
                if (args.len == 3) mask_expr = args[2];
            } else {
                if (args.len != 2) return null;
                mask_expr = args[1];
            }
        } else {
            // A non-scalar second argument can only be the MASK array.
            if (args.len != 2) return null;
            mask_expr = args[1];
        }
    }
    const mask_items = if (mask_expr) |mask| switch (mask.*) {
        .array_constructor => |mask_ctor| mask_ctor.items,
        else => @as([]const *ast.Expr, (&[_]*ast.Expr{mask})[0..]),
    } else null;

    var any_real = false;
    var best_real: f64 = 0.0;
    var best_real_is_double = false;
    var best_int: i64 = 0;
    var initialized = false;
    var value_index: usize = 0;

    for (ctor.items) |item| {
        if (item.* == .implied_do) {
            if (try impliedDoExecutesZeroTimes(item.implied_do, resolver, eval_const_fn)) continue;
            return null;
        }
        if (mask_items) |items| {
            if (items.len != 1 and value_index >= items.len) return null;
            const mask_value = (try eval_const_fn(if (items.len == 1) items[0] else items[value_index], resolver)) orelse return null;
            if (mask_value != .logical) return null;
            if (!mask_value.logical) {
                value_index += 1;
                continue;
            }
        }
        const value = (try eval_const_fn(item, resolver)) orelse return null;
        switch (value) {
            .integer => |v| {
                if (!initialized) {
                    best_int = v;
                    best_real = @floatFromInt(v);
                    initialized = true;
                } else if (is_min) {
                    if (v < best_int) best_int = v;
                    if (@as(f64, @floatFromInt(v)) < best_real) best_real = @floatFromInt(v);
                } else {
                    if (v > best_int) best_int = v;
                    if (@as(f64, @floatFromInt(v)) > best_real) best_real = @floatFromInt(v);
                }
            },
            .real => |v| {
                any_real = true;
                if (!initialized or (if (is_min) v.value < best_real else v.value > best_real)) {
                    best_real = v.value;
                    best_int = @intFromFloat(v.value);
                    best_real_is_double = v.is_double;
                    initialized = true;
                }
            },
            else => return null,
        }
        value_index += 1;
    }
    if (!initialized) return minMaxValIdentity(args[0], resolver, is_min);
    return if (any_real)
        .{ .real = .{ .value = best_real, .is_double = best_real_is_double } }
    else
        .{ .integer = best_int };
}

pub fn evalConstMinMaxLoc(args: []const *ast.Expr, resolver: anytype, eval_const_fn: anytype, is_min: bool) !?ConstValue {
    if (args.len != 2) return null;
    const dim = (try eval_const_fn(args[1], resolver)) orelse return null;
    if (dim != .integer or dim.integer != 1) return null;
    const res = resolver orelse return null;

    const source, const extent = switch (args[0].*) {
        .array_constructor => |ctor| .{ @as(*const ast.Expr, args[0]), (try constructorElementCount(ctor, resolver, eval_const_fn)) orelse return null },
        .identifier => |name| .{ res.arrayInitializer(name) orelse return null, res.arrayExtent(name, 1) orelse return null },
        else => return null,
    };
    if (extent <= 0) return .{ .integer = 0 };

    if (source.* != .array_constructor) {
        _ = (try eval_const_fn(source, resolver)) orelse return null;
        return .{ .integer = 1 };
    }

    var best: ?ConstValue = null;
    var best_index: i64 = 0;
    var value_index: i64 = 0;
    for (source.array_constructor.items) |item| {
        if (item.* == .implied_do) {
            if (try impliedDoExecutesZeroTimes(item.implied_do, resolver, eval_const_fn)) continue;
            return null;
        }
        value_index += 1;
        const candidate = (try eval_const_fn(item, resolver)) orelse return null;
        if (best == null or (valueIsBetter(candidate, best.?, is_min) orelse return null)) {
            best = candidate;
            best_index = value_index;
        }
    }
    return .{ .integer = best_index };
}

fn constructorElementCount(ctor: ast.ArrayConstructor, resolver: anytype, eval_const_fn: anytype) !?i64 {
    var count: i64 = 0;
    for (ctor.items) |item| {
        if (item.* == .implied_do) {
            if (try impliedDoExecutesZeroTimes(item.implied_do, resolver, eval_const_fn)) continue;
            return null;
        }
        count += 1;
    }
    return count;
}

fn impliedDoExecutesZeroTimes(ido: ast.ImpliedDo, resolver: anytype, eval_const_fn: anytype) !bool {
    const start_value = (try eval_const_fn(ido.start, resolver)) orelse return false;
    const end_value = (try eval_const_fn(ido.end, resolver)) orelse return false;
    if (start_value != .integer or end_value != .integer) return false;
    const step = if (ido.step) |step_expr| blk: {
        const step_value = (try eval_const_fn(step_expr, resolver)) orelse return false;
        if (step_value != .integer) return false;
        break :blk step_value.integer;
    } else 1;
    if (step == 0) return false;
    return if (step > 0) start_value.integer > end_value.integer else start_value.integer < end_value.integer;
}

fn minMaxValIdentity(source: *const ast.Expr, resolver: anytype, is_min: bool) ?ConstValue {
    const res = resolver orelse return null;
    const spec = res.exprTypeSpec(source) orelse return null;
    return switch (spec.lowered_kind) {
        .integer => .{ .integer = if (is_min)
            (if ((spec.kind_value orelse 4) >= 8) std.math.maxInt(i64) else std.math.maxInt(i32))
        else if ((spec.kind_value orelse 4) >= 8)
            std.math.minInt(i64)
        else
            std.math.minInt(i32) },
        .real => .{ .real = .{
            .value = if (is_min) std.math.floatMax(f32) else -std.math.floatMax(f32),
            .is_double = false,
        } },
        .double_precision => .{ .real = .{
            .value = if (is_min) std.math.floatMax(f64) else -std.math.floatMax(f64),
            .is_double = true,
        } },
        else => null,
    };
}

fn valueIsBetter(candidate: ConstValue, current: ConstValue, is_min: bool) ?bool {
    return switch (candidate) {
        .integer => |candidate_value| switch (current) {
            .integer => |current_value| if (is_min) candidate_value < current_value else candidate_value > current_value,
            .real => |current_value| if (is_min) @as(f64, @floatFromInt(candidate_value)) < current_value.value else @as(f64, @floatFromInt(candidate_value)) > current_value.value,
            else => null,
        },
        .real => |candidate_value| switch (current) {
            .integer => |current_value| if (is_min) candidate_value.value < @as(f64, @floatFromInt(current_value)) else candidate_value.value > @as(f64, @floatFromInt(current_value)),
            .real => |current_value| if (is_min) candidate_value.value < current_value.value else candidate_value.value > current_value.value,
            else => null,
        },
        .string => |candidate_value| switch (current) {
            .string => |current_value| switch (std.mem.order(u8, candidate_value, current_value)) {
                .lt => is_min,
                .gt => !is_min,
                .eq => false,
            },
            else => null,
        },
        else => null,
    };
}
