const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const bound_helpers = @import("../resolve_expr/calls/bound_helpers.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const literals = @import("../../evaluator/literals.zig");

pub fn staticShapeForExpr(self: *context.Context, expr_node: *ast.Expr) ?[]const i64 {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk null;
            break :blk staticShapeForDims(self, self.symbols.items[idx].dims);
        },
        .array_constructor => |ctor| blk: {
            const count = staticArrayConstructorElementCount(self, ctor) orelse break :blk null;
            const out = self.arena.alloc(i64, 1) catch return null;
            out[0] = count;
            break :blk out;
        },
        .call_or_subscript => |call| staticShapeForCallOrSubscript(self, expr_node, call),
        .component => |component| staticShapeForComponent(self, component),
        .substring => |sub| staticShapeForSubstring(self, sub),
        .unary => |un| staticShapeForExpr(self, un.expr),
        .binary => |bin| staticShapeForBinary(self, bin),
        .implied_do => |implied| blk: {
            const count = staticImpliedDoElementCount(self, implied) orelse break :blk null;
            const out = self.arena.alloc(i64, 1) catch return null;
            out[0] = count;
            break :blk out;
        },
        else => null,
    };
}

fn staticShapeForComponent(self: *context.Context, component: ast.ComponentExpr) ?[]const i64 {
    if (!component.has_parens) return null;
    const base_spec = resolve_expr.exprTypeSpec(self, component.base) catch return null;
    const derived_name = base_spec.derived_type_name orelse return null;
    const binding = resolve_symbols.lookupDerivedBinding(self, derived_name, component.name) orelse return null;
    const sig = bound_helpers.typeBoundProcedureSig(self, binding) orelse return null;
    if (sig.kind != .function or sig.result_shape_signature.len == 0) return null;
    const shape = self.arena.alloc(i64, sig.result_shape_signature.len) catch return null;
    for (sig.result_shape_signature, 0..) |extent, idx| {
        shape[idx] = std.fmt.parseInt(i64, extent, 10) catch return null;
    }
    return shape;
}

fn staticShapeForBinary(
    self: *context.Context,
    bin: ast.BinaryExpr,
) ?[]const i64 {
    const left_rank = resolve_expr.exprRank(self, bin.left);
    const right_rank = resolve_expr.exprRank(self, bin.right);
    if (left_rank == 0 and right_rank == 0) return null;
    if (left_rank == 0) return staticShapeForExpr(self, bin.right);
    if (right_rank == 0) return staticShapeForExpr(self, bin.left);

    const left_shape = staticShapeForExpr(self, bin.left) orelse return null;
    const right_shape = staticShapeForExpr(self, bin.right) orelse return null;
    if (left_shape.len != right_shape.len) return null;
    for (left_shape, right_shape) |lhs, rhs| {
        if (lhs != rhs) return null;
    }
    return left_shape;
}

pub fn staticShapeForDims(self: *context.Context, dims: []*ast.Expr) ?[]const i64 {
    if (dims.len == 0) return null;
    const out = self.arena.alloc(i64, dims.len) catch return null;
    for (dims, 0..) |dim_expr, idx| {
        out[idx] = staticDimExtent(self, dim_expr) orelse return null;
    }
    return out;
}

pub fn staticIntValue(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    const value = resolve_const.evalConst(self, expr_node) catch return null;
    return switch (value orelse return null) {
        .integer => |v| v,
        else => null,
    };
}

fn staticShapeForCallOrSubscript(
    self: *context.Context,
    expr_node: *ast.Expr,
    call: ast.CallOrSubscript,
) ?[]const i64 {
    if (std.ascii.eqlIgnoreCase(call.name, "shape")) {
        if (call.args.len != 1) return null;
        const out = self.arena.alloc(i64, 1) catch return null;
        out[0] = @intCast(resolve_expr.exprRank(self, call.args[0]));
        return out;
    }

    if (std.ascii.eqlIgnoreCase(call.name, "lbound") or std.ascii.eqlIgnoreCase(call.name, "ubound")) {
        if (call.args.len != 1) return null;
        const out = self.arena.alloc(i64, 1) catch return null;
        out[0] = @intCast(resolve_expr.exprRank(self, call.args[0]));
        return out;
    }

    if (std.ascii.eqlIgnoreCase(call.name, "pack")) {
        if (call.args.len != 3) return null;
        return staticShapeForExpr(self, call.args[2]);
    }

    if (std.ascii.eqlIgnoreCase(call.name, "reshape")) {
        if (call.args.len < 2) return null;
        return staticShapeVector(self, call.args[1]);
    }

    if (std.ascii.eqlIgnoreCase(call.name, "transfer")) {
        if (call.args.len < 2 or resolve_expr.exprRank(self, call.args[1]) == 0) return null;
        const result_count: i64 = if (call.args.len >= 3)
            staticIntValue(self, call.args[2]) orelse return null
        else switch (call.args[0].*) {
            .literal => |lit| if ((literals.literalByteLen(lit) orelse return null) == 0) 0 else return null,
            else => if ((staticElementCountForExpr(self, call.args[0]) orelse return null) == 0) 0 else return null,
        };
        if (result_count < 0) return null;
        const out = self.arena.alloc(i64, 1) catch return null;
        out[0] = result_count;
        return out;
    }

    if (isDimReduction(call.name)) {
        if (call.args.len < 2) return null;
        const dim = staticIntValue(self, call.args[1]) orelse return null;
        return staticShapeWithoutDim(self, call.args[0], dim);
    }

    if (std.ascii.eqlIgnoreCase(call.name, "minloc") or std.ascii.eqlIgnoreCase(call.name, "maxloc")) {
        if (call.args.len == 0) return null;
        const base_shape = staticShapeForExpr(self, call.args[0]) orelse return null;
        if (call.args.len >= 2) {
            if (staticIntValue(self, call.args[1])) |dim| return staticShapeWithoutDim(self, call.args[0], dim);
        }
        const out = self.arena.alloc(i64, 1) catch return null;
        out[0] = @intCast(base_shape.len);
        return out;
    }

    if (std.ascii.eqlIgnoreCase(call.name, "transpose")) {
        if (call.args.len != 1) return null;
        const source_shape = staticShapeForExpr(self, call.args[0]) orelse return null;
        if (source_shape.len != 2) return null;
        const out = self.arena.alloc(i64, 2) catch return null;
        out[0] = source_shape[1];
        out[1] = source_shape[0];
        return out;
    }

    if (std.ascii.eqlIgnoreCase(call.name, "cshift") or std.ascii.eqlIgnoreCase(call.name, "eoshift")) {
        if (call.args.len == 0) return null;
        return staticShapeForExpr(self, call.args[0]);
    }

    if (std.ascii.eqlIgnoreCase(call.name, "unpack")) {
        if (call.args.len != 3) return null;
        return staticShapeForExpr(self, call.args[1]);
    }

    if (std.ascii.eqlIgnoreCase(call.name, "spread")) {
        if (call.args.len != 3) return null;
        const source_shape = if (resolve_expr.exprRank(self, call.args[0]) == 0)
            &.{}
        else
            staticShapeForExpr(self, call.args[0]) orelse return null;
        const dim = staticIntValue(self, call.args[1]) orelse return null;
        const copies = staticIntValue(self, call.args[2]) orelse return null;
        if (dim <= 0 or dim > @as(i64, @intCast(source_shape.len + 1)) or copies < 0) return null;
        const dim_index: usize = @intCast(dim - 1);
        const out = self.arena.alloc(i64, source_shape.len + 1) catch return null;
        var source_idx: usize = 0;
        for (out, 0..) |*extent, idx| {
            if (idx == dim_index) {
                extent.* = copies;
            } else {
                extent.* = source_shape[source_idx];
                source_idx += 1;
            }
        }
        return out;
    }

    if (std.ascii.eqlIgnoreCase(call.name, "matmul")) {
        if (call.args.len != 2) return null;
        const lhs_shape = staticShapeForExpr(self, call.args[0]) orelse return null;
        const rhs_shape = staticShapeForExpr(self, call.args[1]) orelse return null;
        const lhs_rank = resolve_expr.exprRank(self, call.args[0]);
        const rhs_rank = resolve_expr.exprRank(self, call.args[1]);
        if (!((lhs_rank == 1 or lhs_rank == 2) and (rhs_rank == 1 or rhs_rank == 2))) return null;
        const lhs_inner = if (lhs_rank == 1) lhs_shape[0] else lhs_shape[1];
        const rhs_inner = rhs_shape[0];
        if (lhs_inner != rhs_inner) return null;

        if (lhs_rank == 2 and rhs_rank == 2) {
            const out = self.arena.alloc(i64, 2) catch return null;
            out[0] = lhs_shape[0];
            out[1] = rhs_shape[1];
            return out;
        }
        if (lhs_rank == 2 and rhs_rank == 1) {
            const out = self.arena.alloc(i64, 1) catch return null;
            out[0] = lhs_shape[0];
            return out;
        }
        if (lhs_rank == 1 and rhs_rank == 2) {
            const out = self.arena.alloc(i64, 1) catch return null;
            out[0] = rhs_shape[1];
            return out;
        }
        return self.arena.alloc(i64, 0) catch null;
    }

    if (resolve_symbols.lookupKnownProcedureSig(self, call.name)) |sig| {
        if (sig.elemental and sig.result_rank == 0) {
            // Elemental scalar results inherit the conforming non-scalar actual shape.
            return staticElementalScalarResultShape(self, call.args, sig);
        }
    }

    return staticShapeForSubscript(self, expr_node, call);
}

fn isDimReduction(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "sum") or
        std.ascii.eqlIgnoreCase(name, "product") or
        std.ascii.eqlIgnoreCase(name, "maxval") or
        std.ascii.eqlIgnoreCase(name, "minval") or
        std.ascii.eqlIgnoreCase(name, "count") or
        std.ascii.eqlIgnoreCase(name, "any") or
        std.ascii.eqlIgnoreCase(name, "all");
}

pub fn staticShapeWithoutDim(self: *context.Context, source: *ast.Expr, dim: i64) ?[]const i64 {
    const base_shape = staticShapeForExpr(self, source) orelse return null;
    if (dim <= 0) return null;
    const dim_index: usize = @intCast(dim - 1);
    if (dim_index >= base_shape.len) return null;
    const out = self.arena.alloc(i64, base_shape.len - 1) catch return null;
    var out_idx: usize = 0;
    for (base_shape, 0..) |extent, idx| {
        if (idx == dim_index) continue;
        out[out_idx] = extent;
        out_idx += 1;
    }
    return out;
}

fn staticElementalScalarResultShape(
    self: *context.Context,
    args: []*ast.Expr,
    sig: context.Context.ProcedureSig,
) ?[]const i64 {
    var expected_shape: ?[]const i64 = null;
    for (args, 0..) |arg, idx| {
        if (idx >= sig.args.len or sig.args[idx].rank != 0) continue;
        if (resolve_expr.exprRank(self, arg) == 0) continue;
        const actual_shape = staticShapeForExpr(self, arg) orelse return null;
        if (expected_shape == null) {
            expected_shape = actual_shape;
            continue;
        }
        if (!sameShape(expected_shape.?, actual_shape)) return null;
    }
    return expected_shape;
}

pub fn staticIntVector(self: *context.Context, expr_node: *ast.Expr) ?[]const i64 {
    var out = std.array_list.Managed(i64).init(self.arena);
    collectStaticIntValues(self, expr_node, null, &out, 0) orelse return null;
    return out.toOwnedSlice() catch null;
}

const IntBinding = struct {
    name: []const u8,
    value: i64,
    parent: ?*const IntBinding,
};

fn collectStaticIntValues(
    self: *context.Context,
    expr_node: *ast.Expr,
    binding: ?*const IntBinding,
    out: *std.array_list.Managed(i64),
    depth: usize,
) ?void {
    if (depth >= 64) return null;
    if (evalStaticInt(self, expr_node, binding, depth + 1)) |value| {
        out.append(value) catch return null;
        return;
    }

    switch (expr_node.*) {
        .identifier => |name| {
            const values = staticParameterArrayValues(self, name, depth + 1) orelse return null;
            out.appendSlice(values) catch return null;
        },
        .array_constructor => |ctor| {
            for (ctor.items) |item| {
                collectStaticIntValues(self, item, binding, out, depth + 1) orelse return null;
            }
        },
        .implied_do => |implied| {
            const start = evalStaticInt(self, implied.start, binding, depth + 1) orelse return null;
            const end = evalStaticInt(self, implied.end, binding, depth + 1) orelse return null;
            const step = if (implied.step) |step_expr|
                evalStaticInt(self, step_expr, binding, depth + 1) orelse return null
            else
                1;
            const iterations = staticTripletExtent(start, end, step) orelse return null;
            for (0..@intCast(iterations)) |iteration| {
                const offset = std.math.mul(i64, @intCast(iteration), step) catch return null;
                var current = IntBinding{
                    .name = implied.var_name,
                    .value = std.math.add(i64, start, offset) catch return null,
                    .parent = binding,
                };
                for (implied.items) |item| {
                    collectStaticIntValues(self, item, &current, out, depth + 1) orelse return null;
                }
            }
        },
        .unary => |un| {
            var values = std.array_list.Managed(i64).init(self.arena);
            collectStaticIntValues(self, un.expr, binding, &values, depth + 1) orelse return null;
            for (values.items) |value| {
                out.append(switch (un.op) {
                    .plus => value,
                    .minus => std.math.sub(i64, 0, value) catch return null,
                    else => return null,
                }) catch return null;
            }
        },
        .binary => |bin| {
            var left = std.array_list.Managed(i64).init(self.arena);
            var right = std.array_list.Managed(i64).init(self.arena);
            collectStaticIntValues(self, bin.left, binding, &left, depth + 1) orelse return null;
            collectStaticIntValues(self, bin.right, binding, &right, depth + 1) orelse return null;
            const count = if (left.items.len == 1)
                right.items.len
            else if (right.items.len == 1 or right.items.len == left.items.len)
                left.items.len
            else
                return null;
            for (0..count) |idx| {
                const lhs = left.items[if (left.items.len == 1) 0 else idx];
                const rhs = right.items[if (right.items.len == 1) 0 else idx];
                out.append(evalStaticIntBinary(bin.op, lhs, rhs) orelse return null) catch return null;
            }
        },
        else => return null,
    }
}

fn evalStaticInt(
    self: *context.Context,
    expr_node: *ast.Expr,
    binding: ?*const IntBinding,
    depth: usize,
) ?i64 {
    if (depth >= 64) return null;
    return switch (expr_node.*) {
        .identifier => |name| lookupIntBinding(binding, name) orelse blk: {
            if (resolve_symbols.findSymbolIndex(self, name)) |idx| {
                if (self.symbols.items[idx].dims.len != 0) break :blk null;
            }
            break :blk staticIntValue(self, expr_node);
        },
        .unary => |un| blk: {
            const value = evalStaticInt(self, un.expr, binding, depth + 1) orelse break :blk null;
            break :blk switch (un.op) {
                .plus => value,
                .minus => std.math.sub(i64, 0, value) catch null,
                else => null,
            };
        },
        .binary => |bin| blk: {
            const lhs = evalStaticInt(self, bin.left, binding, depth + 1) orelse break :blk null;
            const rhs = evalStaticInt(self, bin.right, binding, depth + 1) orelse break :blk null;
            break :blk evalStaticIntBinary(bin.op, lhs, rhs);
        },
        .call_or_subscript => |call| evalStaticParameterArrayElement(self, call, binding, depth + 1),
        else => staticIntValue(self, expr_node),
    };
}

fn lookupIntBinding(binding: ?*const IntBinding, name: []const u8) ?i64 {
    var current = binding;
    while (current) |entry| : (current = entry.parent) {
        if (std.ascii.eqlIgnoreCase(entry.name, name)) return entry.value;
    }
    return null;
}

fn evalStaticParameterArrayElement(
    self: *context.Context,
    call: ast.CallOrSubscript,
    binding: ?*const IntBinding,
    depth: usize,
) ?i64 {
    const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return null;
    const sym = self.symbols.items[idx];
    if (sym.kind != .parameter or sym.dims.len == 0 or call.args.len != sym.dims.len) return null;
    const shape = staticShapeForDims(self, sym.dims) orelse return null;
    var linear_index: i64 = 0;
    var multiplier: i64 = 1;
    for (call.args, 0..) |arg, dim_idx| {
        const index = evalStaticInt(self, arg, binding, depth + 1) orelse return null;
        const bounds = staticDeclaredDimBounds(self, sym.dims[dim_idx]) orelse return null;
        const offset = std.math.sub(i64, index, bounds.lower) catch return null;
        if (offset < 0 or offset >= shape[dim_idx]) return null;
        linear_index = std.math.add(i64, linear_index, std.math.mul(i64, offset, multiplier) catch return null) catch return null;
        multiplier = std.math.mul(i64, multiplier, shape[dim_idx]) catch return null;
    }
    const values = staticParameterArrayValues(self, call.name, depth + 1) orelse return null;
    const value_index = std.math.cast(usize, linear_index) orelse return null;
    return if (value_index < values.len) values[value_index] else null;
}

fn staticParameterArrayValues(self: *context.Context, name: []const u8, depth: usize) ?[]const i64 {
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return null;
    const sym = self.symbols.items[idx];
    if (sym.kind != .parameter or sym.dims.len == 0) return null;
    const initializer = resolve_const.arrayInitializer(self, name) orelse return null;
    var values = std.array_list.Managed(i64).init(self.arena);
    collectStaticIntValues(self, @constCast(initializer), null, &values, depth + 1) orelse return null;
    const count_i64 = shapeElementCount(staticShapeForDims(self, sym.dims) orelse return null) orelse return null;
    const count = std.math.cast(usize, count_i64) orelse return null;
    if (values.items.len == count) return values.toOwnedSlice() catch null;
    if (values.items.len != 1) return null;
    const scalar = values.items[0];
    values.ensureTotalCapacity(count) catch return null;
    while (values.items.len < count) values.appendAssumeCapacity(scalar);
    return values.toOwnedSlice() catch null;
}

fn evalStaticIntBinary(op: ast.BinaryOp, lhs: i64, rhs: i64) ?i64 {
    return switch (op) {
        .add => std.math.add(i64, lhs, rhs) catch null,
        .sub => std.math.sub(i64, lhs, rhs) catch null,
        .mul => std.math.mul(i64, lhs, rhs) catch null,
        .div => if (rhs == 0 or (lhs == std.math.minInt(i64) and rhs == -1)) null else @divTrunc(lhs, rhs),
        .power => integerPower(lhs, rhs),
        else => null,
    };
}

fn integerPower(base: i64, exponent: i64) ?i64 {
    if (exponent < 0) return null;
    var result: i64 = 1;
    var factor = base;
    var remaining: u64 = @intCast(exponent);
    while (remaining != 0) : (remaining >>= 1) {
        if (remaining & 1 != 0) result = std.math.mul(i64, result, factor) catch return null;
        if (remaining > 1) factor = std.math.mul(i64, factor, factor) catch return null;
    }
    return result;
}

fn staticShapeVector(self: *context.Context, expr_node: *ast.Expr) ?[]const i64 {
    return staticIntVector(self, expr_node);
}

fn sameShape(lhs: []const i64, rhs: []const i64) bool {
    if (lhs.len != rhs.len) return false;
    for (lhs, rhs) |left, right| {
        if (left != right) return false;
    }
    return true;
}

fn staticShapeForSubscript(
    self: *context.Context,
    expr_node: *ast.Expr,
    call: ast.CallOrSubscript,
) ?[]const i64 {
    _ = expr_node;
    const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return null;
    const sym = self.symbols.items[idx];
    if (sym.dims.len == 0 or call.args.len != sym.dims.len) return null;

    var rank: usize = 0;
    for (call.args) |arg| {
        if (arg.* == .dim_range or resolve_expr.exprRank(self, arg) > 0) rank += 1;
    }
    if (rank == 0) return null;

    const out = self.arena.alloc(i64, rank) catch return null;
    var out_idx: usize = 0;
    for (call.args, 0..) |arg, dim_idx| {
        if (arg.* == .dim_range) {
            out[out_idx] = staticSubscriptDimExtent(self, arg.dim_range, sym.dims[dim_idx]) orelse return null;
        } else if (resolve_expr.exprRank(self, arg) > 0) {
            const subscript_shape = staticShapeForExpr(self, arg) orelse return null;
            if (subscript_shape.len != 1) return null;
            out[out_idx] = subscript_shape[0];
        } else {
            continue;
        }
        out_idx += 1;
    }
    return out;
}

const StaticDimBounds = struct {
    lower: i64,
    upper: i64,
};

fn staticSubscriptDimExtent(
    self: *context.Context,
    section: ast.DimRange,
    declared_dim: *ast.Expr,
) ?i64 {
    const bounds = staticDeclaredDimBounds(self, declared_dim) orelse return null;
    const lower = if (section.lower) |expr_node| staticIntValue(self, expr_node) orelse return null else bounds.lower;
    const upper = if (section.assumed_shape or
        (section.upper.* == .literal and section.upper.literal.kind == .assumed_size))
        bounds.upper
    else
        staticIntValue(self, section.upper) orelse return null;
    const stride = if (section.stride) |expr_node| staticIntValue(self, expr_node) orelse return null else 1;
    return staticTripletExtent(lower, upper, stride);
}

fn staticDeclaredDimBounds(self: *context.Context, dim: *ast.Expr) ?StaticDimBounds {
    return switch (dim.*) {
        .dim_range => |range| blk: {
            if (range.assumed_shape or
                (range.upper.* == .literal and range.upper.literal.kind == .assumed_size)) break :blk null;
            const lower = if (range.lower) |expr_node| staticIntValue(self, expr_node) orelse break :blk null else 1;
            const upper = staticIntValue(self, range.upper) orelse break :blk null;
            break :blk .{ .lower = lower, .upper = upper };
        },
        else => blk: {
            const extent = staticIntValue(self, dim) orelse break :blk null;
            break :blk .{ .lower = 1, .upper = extent };
        },
    };
}

fn staticTripletExtent(lower: i64, upper: i64, stride: i64) ?i64 {
    if (stride == 0) return null;
    if (stride > 0) {
        if (lower > upper) return 0;
        return @divTrunc(upper - lower, stride) + 1;
    }
    if (lower < upper) return 0;
    return @divTrunc(lower - upper, -stride) + 1;
}

fn staticShapeForSubstring(
    self: *context.Context,
    sub: ast.SubstringExpr,
) ?[]const i64 {
    if (sub.args.len != 0) return null;
    const idx = resolve_symbols.findSymbolIndex(self, sub.name) orelse return null;
    const sym = self.symbols.items[idx];
    if (sym.dims.len != 1) return null;

    const dim_expr = sym.dims[0];
    const extent = if (sub.start == null and sub.end == null)
        staticDimExtent(self, dim_expr)
    else
        staticSubstringSectionExtent(self, dim_expr, sub);
    const out = self.arena.alloc(i64, 1) catch return null;
    out[0] = extent orelse return null;
    return out;
}

fn staticSubstringSectionExtent(
    self: *context.Context,
    dim_expr: *ast.Expr,
    sub: ast.SubstringExpr,
) ?i64 {
    switch (dim_expr.*) {
        .dim_range => |range| {
            var compat_range = ast.Expr{ .dim_range = .{
                .lower = if (sub.start) |start_expr| start_expr else range.lower,
                .upper = if (sub.end) |end_expr| end_expr else range.upper,
            } };
            return staticDimExtent(self, &compat_range);
        },
        else => {
            var compat_range = ast.Expr{ .dim_range = .{
                .lower = if (sub.start) |start_expr| start_expr else null,
                .upper = if (sub.end) |end_expr| end_expr else dim_expr,
            } };
            return staticDimExtent(self, &compat_range);
        },
    }
}

fn staticDimExtent(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    return switch (expr_node.*) {
        .dim_range => |range| blk: {
            if (range.stride != null) break :blk null;
            const maybe_upper = staticIntValue(self, range.upper);
            const maybe_lower = if (range.lower) |lower_expr| staticIntValue(self, lower_expr) else 1;
            if (maybe_upper != null and maybe_lower != null) {
                const upper = maybe_upper.?;
                const lower = maybe_lower.?;
                if (upper < lower) break :blk 0;
                break :blk upper - lower + 1;
            }

            const upper_affine = affineIntExpr(range.upper) orelse break :blk null;
            const lower_affine = if (range.lower) |lower_expr|
                affineIntExpr(lower_expr) orelse break :blk null
            else
                AffineIntExpr{ .base_name = null, .offset = 1 };
            if (!sameAffineBase(upper_affine.base_name, lower_affine.base_name)) break :blk null;
            break :blk upper_affine.offset - lower_affine.offset + 1;
        },
        else => blk: {
            const extent = staticIntValue(self, expr_node) orelse break :blk null;
            break :blk @max(extent, 0);
        },
    };
}

fn staticArrayConstructorElementCount(
    self: *context.Context,
    ctor: ast.ArrayConstructor,
) ?i64 {
    var total: i64 = 0;
    for (ctor.items) |item| {
        const count = staticElementCountForExpr(self, item) orelse return null;
        total = std.math.add(i64, total, count) catch return null;
    }
    return total;
}

fn staticImpliedDoElementCount(
    self: *context.Context,
    implied: ast.ImpliedDo,
) ?i64 {
    const start = staticIntValue(self, implied.start) orelse return null;
    const end = staticIntValue(self, implied.end) orelse return null;
    const step = if (implied.step) |step_expr| staticIntValue(self, step_expr) orelse return null else 1;
    const iterations = staticTripletExtent(start, end, step) orelse return null;

    var per_iteration: i64 = 0;
    for (implied.items) |item| {
        const count = staticElementCountForExpr(self, item) orelse return null;
        per_iteration = std.math.add(i64, per_iteration, count) catch return null;
    }
    return std.math.mul(i64, iterations, per_iteration) catch return null;
}

pub fn staticElementCountForExpr(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    if (staticShapeForExpr(self, expr_node)) |shape| return shapeElementCount(shape);
    return if (resolve_expr.exprRank(self, expr_node) == 0) 1 else null;
}

fn shapeElementCount(shape: []const i64) ?i64 {
    var total: i64 = 1;
    for (shape) |extent| {
        total = std.math.mul(i64, total, extent) catch return null;
    }
    return total;
}

const AffineIntExpr = struct {
    base_name: ?[]const u8,
    offset: i64,
};

fn affineIntExpr(expr_node: *ast.Expr) ?AffineIntExpr {
    return switch (expr_node.*) {
        .identifier => |name| .{ .base_name = name, .offset = 0 },
        .literal => |lit| blk: {
            if (lit.kind != .integer) break :blk null;
            break :blk .{ .base_name = null, .offset = std.fmt.parseInt(i64, lit.text, 10) catch return null };
        },
        .unary => |un| blk: {
            const inner = affineIntExpr(un.expr) orelse break :blk null;
            break :blk switch (un.op) {
                .plus => inner,
                .minus => if (inner.base_name == null) .{ .base_name = null, .offset = -inner.offset } else null,
                else => null,
            };
        },
        .binary => |bin| blk: {
            const left = affineIntExpr(bin.left) orelse break :blk null;
            const right = affineIntExpr(bin.right) orelse break :blk null;
            switch (bin.op) {
                .add => {
                    if (left.base_name != null and right.base_name != null) break :blk null;
                    if (left.base_name) |name| break :blk .{ .base_name = name, .offset = left.offset + right.offset };
                    if (right.base_name) |name| break :blk .{ .base_name = name, .offset = left.offset + right.offset };
                    break :blk .{ .base_name = null, .offset = left.offset + right.offset };
                },
                .sub => {
                    if (left.base_name != null and right.base_name != null) break :blk null;
                    if (left.base_name) |name| {
                        if (right.base_name != null) break :blk null;
                        break :blk .{ .base_name = name, .offset = left.offset - right.offset };
                    }
                    if (right.base_name != null) break :blk null;
                    break :blk .{ .base_name = null, .offset = left.offset - right.offset };
                },
                else => break :blk null,
            }
        },
        else => null,
    };
}

fn sameAffineBase(lhs: ?[]const u8, rhs: ?[]const u8) bool {
    if (lhs == null and rhs == null) return true;
    if (lhs == null or rhs == null) return false;
    return std.ascii.eqlIgnoreCase(lhs.?, rhs.?);
}
