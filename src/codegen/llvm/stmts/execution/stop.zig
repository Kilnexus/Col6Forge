const std = @import("std");
const ast = @import("../../../input.zig");
const context = @import("../../codegen/context/mod.zig");
const expression = @import("../../codegen/expression/mod.zig");
const character = @import("../../codegen/expression/dispatch/character.zig");
const ir = @import("../../../ir.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

/// The runtime prints a code only when the source named one; this sentinel says
/// "the statement had no numeric code".
const no_code: i32 = std.math.minInt(i32);

/// `STOP` terminates the program (it does not return to the caller). The exit
/// status follows GNU Fortran: the code when one is written, 0 for a bare STOP
/// or a message, and 1 for a bare or textual ERROR STOP.
pub fn emitStop(ctx: *Context, builder: anytype, stop: ast.StopStmt) EmitError!void {
    const kind: i32 = if (stop.is_error) 1 else 0;
    var exit_code: ValueRef = try ctx.constI32(if (stop.is_error) 1 else 0);

    if (stop.code) |code_expr| {
        if (character.isCharacterExpr(ctx, code_expr)) {
            const plan = (try character.emitCharacterValuePlan(ctx, builder, code_expr)) orelse
                return error.UnsupportedCharacterArgumentLength;
            var len_value = plan.logical_len;
            if (len_value.ty != .i32) len_value = try expression.coerce(ctx, builder, len_value, .i32);
            try emitReport(ctx, builder, .{ .kind = try ctx.constI32(kind), .code = try ctx.constI32(no_code), .message = plan.ptr, .len = len_value });
        } else {
            const raw = try expression.emitExpr(ctx, builder, code_expr);
            const code = if (raw.ty == .i32) raw else try expression.coerce(ctx, builder, raw, .i32);
            try emitReport(ctx, builder, .{ .kind = try ctx.constI32(kind), .code = code, .message = .{ .name = "null", .ty = .ptr, .is_ptr = false }, .len = try ctx.constI32(0) });
            exit_code = code;
        }
    } else {
        try emitReport(ctx, builder, .{ .kind = try ctx.constI32(kind), .code = try ctx.constI32(no_code), .message = .{ .name = "null", .ty = .ptr, .is_ptr = false }, .len = try ctx.constI32(0) });
    }

    try emitExit(ctx, builder, exit_code);
}

const ReportArgs = struct {
    kind: ValueRef,
    code: ValueRef,
    message: ValueRef,
    len: ValueRef,
};

fn emitReport(ctx: *Context, builder: anytype, args: ReportArgs) EmitError!void {
    const report_name = try ctx.ensureDeclRaw(
        "col6forge_stop_report",
        .void,
        &[_]ir.IRType{ .i32, .i32, .ptr, .i32 },
        false,
    );
    try builder.callTyped(null, .void, report_name, &.{ args.kind, args.code, args.message, args.len });
}

fn emitExit(ctx: *Context, builder: anytype, code: ValueRef) EmitError!void {
    const exit_name = try ctx.ensureDeclRaw("exit", .void, &[_]ir.IRType{.i32}, false);
    try builder.callTyped(null, .void, exit_name, &.{code});
    try builder.emitUnreachable();
}
