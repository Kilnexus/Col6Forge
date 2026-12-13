//! Result-rank helpers for call and subscript expressions.
//!
//! Split out of `calls.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const actual_keywords = @import("../check_statements/actual_keywords.zig");
const static_shapes = @import("../check_statements/static_shapes.zig");
const symbols_mod = @import("../resolve_symbols.zig");

pub fn intrinsicResultRank(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
    comptime deps: anytype,
) ?usize {
    var upper_buf: [64]u8 = undefined;
    if (name.len > upper_buf.len) return null;
    for (name, 0..) |ch, i| upper_buf[i] = std.ascii.toUpper(ch);
    const upper = upper_buf[0..name.len];

    if (std.mem.eql(u8, upper, "SUM")) {
        if (args.len == 0) return 0;
        const array_rank = deps.exprRank(self, args[0]);
        if (args.len >= 2) return array_rank -| 1;
        return 0;
    }
    if (std.mem.eql(u8, upper, "COUNT")) {
        if (args.len == 0) return 0;
        const array_rank = deps.exprRank(self, args[0]);
        if (args.len >= 3 and constIntLiteralValue(args[2]) != null) return array_rank -| 1;
        if (args.len >= 2 and constIntLiteralValue(args[1]) != null) return array_rank -| 1;
        return 0;
    }
    if (std.mem.eql(u8, upper, "MINLOC") or std.mem.eql(u8, upper, "MAXLOC")) {
        if (args.len == 0) return 0;
        const array_rank = deps.exprRank(self, args[0]);
        return if (minMaxDimArgPresent(self, args, deps)) array_rank -| 1 else 1;
    }
    if (std.mem.eql(u8, upper, "FINDLOC")) {
        if (args.len == 0) return 0;
        const array_rank = deps.exprRank(self, args[0]);
        return if (findlocDimArgPresent(self, args, deps)) array_rank -| 1 else 0;
    }
    if (std.mem.eql(u8, upper, "MINVAL") or std.mem.eql(u8, upper, "MAXVAL")) {
        if (args.len == 0) return 0;
        const array_rank = deps.exprRank(self, args[0]);
        return if (minMaxDimArgPresent(self, args, deps)) array_rank -| 1 else 0;
    }
    if (std.mem.eql(u8, upper, "SHAPE")) return 1;
    if (std.mem.eql(u8, upper, "LBOUND") or std.mem.eql(u8, upper, "UBOUND")) {
        for (args[1..]) |arg| {
            if (actual_keywords.exprHasOwnKeyword(self, arg, "kind")) continue;
            return 0;
        }
        return 1;
    }
    if (std.mem.eql(u8, upper, "RESHAPE")) {
        if (args.len < 2) return null;
        if (reshapeResultRank(self, args[1], deps)) |rank| return rank;
        return 1;
    }
    if (std.mem.eql(u8, upper, "PACK")) {
        if (args.len == 0) return null;
        return 1;
    }
    if (std.mem.eql(u8, upper, "TRANSPOSE")) {
        if (args.len == 0) return null;
        return deps.exprRank(self, args[0]);
    }
    if (std.mem.eql(u8, upper, "CSHIFT") or std.mem.eql(u8, upper, "EOSHIFT")) {
        if (args.len == 0) return null;
        return deps.exprRank(self, args[0]);
    }
    if (ElementalArrayConversionIntrinsicMap.has(upper)) {
        return elementalActualRank(self, args, deps);
    }
    if (std.mem.eql(u8, upper, "MERGE")) {
        return elementalActualRank(self, args, deps);
    }
    return null;
}

pub fn reshapeResultRank(
    self: *context.Context,
    shape_expr: *ast.Expr,
    comptime deps: anytype,
) ?usize {
    return switch (shape_expr.*) {
        .array_constructor => |ctor| blk: {
            // The result rank is the number of elements of SHAPE. Array
            // items contribute all their elements, not one.
            if (static_shapes.staticElementCountForExpr(self, shape_expr)) |count| {
                if (count > 0) break :blk @intCast(count);
            }
            break :blk ctor.items.len;
        },
        .call_or_subscript => |call| blk: {
            if (std.ascii.eqlIgnoreCase(call.name, "shape") or
                std.ascii.eqlIgnoreCase(call.name, "lbound") or
                std.ascii.eqlIgnoreCase(call.name, "ubound"))
            {
                if (call.args.len == 0) break :blk 1;
                break :blk deps.exprRank(self, call.args[0]);
            }
            break :blk null;
        },
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk null;
            if (self.symbols.items[idx].dims.len == 1) {
                const extent = constantShapeVectorLength(self.symbols.items[idx].dims[0]) orelse break :blk null;
                break :blk extent;
            }
            break :blk null;
        },
        else => null,
    };
}

fn constantShapeVectorLength(dim: *ast.Expr) ?usize {
    return switch (dim.*) {
        .dim_range => |range| blk: {
            const lower = if (range.lower) |expr| constIntLiteralValue(expr) orelse break :blk null else 1;
            if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) break :blk null;
            const upper = constIntLiteralValue(range.upper) orelse break :blk null;
            const stride = if (range.stride) |expr| constIntLiteralValue(expr) orelse break :blk null else 1;
            if (stride == 0) break :blk null;
            if (stride > 0 and upper < lower) break :blk 0;
            if (stride < 0 and upper > lower) break :blk 0;
            const count = if (stride > 0)
                @divTrunc(upper - lower, stride) + 1
            else
                @divTrunc(lower - upper, -stride) + 1;
            if (count < 0) break :blk null;
            break :blk @intCast(count);
        },
        .literal => |lit| blk: {
            if (lit.kind != .integer) break :blk null;
            const value = std.fmt.parseInt(i64, lit.text, 10) catch break :blk null;
            if (value < 0) break :blk null;
            break :blk @intCast(value);
        },
        else => null,
    };
}

pub fn sectionResultRank(
    self: *context.Context,
    args: []*ast.Expr,
    comptime deps: anytype,
) usize {
    var rank: usize = 0;
    var saw_section = false;
    for (args) |arg| {
        switch (arg.*) {
            .dim_range => {
                saw_section = true;
                rank += 1;
            },
            else => {
                const arg_rank = deps.exprRank(self, arg);
                if (arg_rank != 0) {
                    saw_section = true;
                    rank += 1;
                }
            },
        }
    }
    return if (saw_section) rank else 0;
}

pub fn singleTargetGenericInterfaceSig(
    self: *context.Context,
    interface_block: ast.InterfaceBlock,
) ?context.Context.ProcedureSig {
    const total = interface_block.module_procedures.len +
        interface_block.specific_procedures.len +
        interface_block.procedures.len +
        interface_block.procedure_headers.len;
    if (total != 1) return null;

    if (interface_block.procedure_headers.len == 1) {
        return symbols_mod.lookupKnownProcedureSig(self, interface_block.procedure_headers[0].name);
    }
    if (interface_block.module_procedures.len == 1) {
        const proc_name = interface_block.module_procedures[0];
        if (symbols_mod.lookupKnownProcedureSig(self, proc_name)) |sig| return sig;
        const source = interface_block.module_procedure_sources[0];
        if (source.owner_name) |owner_name| {
            const qualified = std.fmt.allocPrint(self.arena, "{s}::{s}", .{ owner_name, proc_name }) catch return null;
            return symbols_mod.lookupKnownProcedureSig(self, qualified);
        }
        return null;
    }
    if (interface_block.specific_procedures.len == 1) {
        return symbols_mod.lookupKnownProcedureSig(self, interface_block.specific_procedures[0]);
    }
    if (interface_block.procedures.len == 1) {
        return symbols_mod.lookupKnownProcedureSig(self, interface_block.procedures[0]);
    }
    return null;
}

const ElementalArrayConversionIntrinsicMap = std.StaticStringMap(void).initComptime(.{
    .{ "REAL", {} },
    .{ "FLOAT", {} },
    .{ "SNGL", {} },
    .{ "DBLE", {} },
    .{ "INT", {} },
    .{ "IFIX", {} },
    .{ "IDINT", {} },
});

fn constIntLiteralValue(expr: *ast.Expr) ?i64 {
    return switch (expr.*) {
        .literal => |lit| if (lit.kind == .integer) std.fmt.parseInt(i64, lit.text, 10) catch null else null,
        .unary => |un| blk: {
            const inner = constIntLiteralValue(un.expr) orelse break :blk null;
            break :blk switch (un.op) {
                .plus => inner,
                .minus => -inner,
                else => null,
            };
        },
        else => null,
    };
}

pub fn elementalActualRank(
    self: *context.Context,
    args: []*ast.Expr,
    comptime deps: anytype,
) usize {
    var rank: usize = 0;
    for (args) |arg| rank = @max(rank, deps.exprRank(self, arg));
    return rank;
}

/// FINDLOC carries VALUE in the slot MINLOC uses for DIM, so its DIM is the third
/// positional argument (index 2) or a `dim=` keyword.
fn findlocDimArgPresent(self: *context.Context, args: []*ast.Expr, comptime deps: anytype) bool {
    return positionalDimArgPresent(self, args, 2, deps);
}
fn minMaxDimArgPresent(self: *context.Context, args: []*ast.Expr, comptime deps: anytype) bool {
    return positionalDimArgPresent(self, args, 1, deps);
}

/// True when the DIM argument is present at `first_positional` or as a keyword.
/// MINLOC/MAXLOC take DIM in the second slot and FINDLOC in the third.
fn positionalDimArgPresent(
    self: *context.Context,
    args: []*ast.Expr,
    first_positional: usize,
    comptime deps: anytype,
) bool {
    for (args[first_positional..], first_positional..) |arg, positional_index| {
        if (actual_keywords.exprHasOwnKeyword(self, arg, "dim")) return true;
        if (actual_keywords.exprHasOwnKeyword(self, arg, "mask") or
            actual_keywords.exprHasOwnKeyword(self, arg, "kind") or
            actual_keywords.exprHasOwnKeyword(self, arg, "back")) continue;
        if (positional_index != first_positional) return false;
        const spec = deps.exprTypeSpec(self, arg) catch return true;
        return spec.lowered_kind == .integer;
    }
    return false;
}
