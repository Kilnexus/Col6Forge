//! Statement-level leaf predicates: elemental call rank agreement, DO control
//! value conformance, and coarray collective naming.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const stmt_diagnostics = @import("diagnostics.zig");

pub const CheckError = anyerror;

const emitExprConstraint = stmt_diagnostics.emitExprConstraint;

pub fn rejectElementalCallRankMismatch(
    self: *context.Context,
    call_name: []const u8,
    args: []const ast.CallArg,
) CheckError!void {
    const sig = resolve_symbols.lookupKnownProcedureSig(self, call_name) orelse return;
    if (!sig.elemental) return;

    var expected_rank: ?usize = null;
    for (args, 0..) |arg, idx| {
        if (arg != .expr) continue;
        if (idx >= sig.args.len or sig.args[idx].rank != 0) continue;
        const actual_rank = resolve_expr.exprRank(self, arg.expr.value);
        if (actual_rank == 0) continue;
        if (expected_rank == null) {
            expected_rank = actual_rank;
            continue;
        }
        if (expected_rank.? != actual_rank) {
            return emitExprConstraint(self, arg.expr.value, "Incompatible ranks in elemental procedure");
        }
    }
    const array_rank = expected_rank orelse return;
    for (args, 0..) |arg, idx| {
        if (arg != .expr) continue;
        if (idx >= sig.args.len or sig.args[idx].rank != 0) continue;
        const intent = sig.args[idx].intent orelse continue;
        if (intent != .out and intent != .inout) continue;
        if (resolve_expr.exprRank(self, arg.expr.value) == array_rank) continue;
        return emitExprConstraint(self, arg.expr.value, "is a scalar");
    }
}

pub fn rejectDoControlValueOverflow(self: *context.Context, expr: *ast.Expr, kind_bytes: i64) CheckError!void {
    if (kind_bytes <= 0 or kind_bytes >= 8) return;
    const value = (try resolve_const.evalConst(self, expr)) orelse return;
    const v = switch (value) {
        .integer => |int_value| int_value,
        else => return,
    };
    const fits = switch (kind_bytes) {
        1 => v >= -128 and v <= 127,
        2 => v >= -32768 and v <= 32767,
        4 => v >= std.math.minInt(i32) and v <= std.math.maxInt(i32),
        else => true,
    };
    if (fits) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "overflow converting DO control value to INTEGER({d}) at (1)",
        .{kind_bytes},
    ) catch "overflow converting DO control value";
    return emitExprConstraint(self, expr, message);
}

pub fn isLegacyDialectDoControlKind(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision => true,
        else => false,
    };
}

pub fn isCoarrayCollectiveName(name: []const u8) bool {
    const collectives = [_][]const u8{ "CO_MAX", "CO_MIN", "CO_SUM", "CO_BROADCAST", "CO_REDUCE" };
    for (collectives) |entry| {
        if (std.ascii.eqlIgnoreCase(entry, name)) return true;
    }
    return false;
}

fn assignCallExprSource(call: ast.CallStmt) *ast.Expr {
    _ = call;
    return undefined;
}
