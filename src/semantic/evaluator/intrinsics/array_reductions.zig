const ast = @import("../../../ast/nodes.zig");
const symbols = @import("../../symbol/mod.zig");

const ConstValue = symbols.ConstValue;

pub fn evalConstMinMaxVal(args: []const *ast.Expr, resolver: anytype, eval_const_fn: anytype, is_min: bool) !?ConstValue {
    if (args.len == 0 or args.len > 3) return null;
    const ctor = switch (args[0].*) {
        .array_constructor => |ctor| ctor,
        else => return null,
    };
    const mask_items = if (args.len >= 2) switch (args[1].*) {
        .array_constructor => |mask_ctor| mask_ctor.items,
        .literal => |lit| blk: {
            if (lit.kind != .logical) break :blk null;
            break :blk @as([]const *ast.Expr, args[1..2]);
        },
        else => null,
    } else null;
    if (mask_items) |items| {
        if (items.len != 1 and items.len != ctor.items.len) return null;
    }

    var any_real = false;
    var best_real: f64 = 0.0;
    var best_real_is_double = false;
    var best_int: i64 = 0;
    var initialized = false;

    for (ctor.items, 0..) |item, idx| {
        if (mask_items) |items| {
            const mask_expr = if (items.len == 1) items[0] else items[idx];
            const mask_value = (try eval_const_fn(mask_expr, resolver)) orelse return null;
            if (mask_value != .logical) return null;
            if (!mask_value.logical) continue;
        }
        const value = (try eval_const_fn(item, resolver)) orelse return null;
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
    }
    if (!initialized) return null;
    return if (any_real)
        .{ .real = .{ .value = best_real, .is_double = best_real_is_double } }
    else
        .{ .integer = best_int };
}
