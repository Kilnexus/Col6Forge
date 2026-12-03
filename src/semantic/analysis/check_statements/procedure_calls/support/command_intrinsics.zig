const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const catalog = @import("../../../../../common/error_catalog.zig");
const context = @import("../../../context.zig");
const diagnostics = @import("../../procedure_call_diagnostics.zig");

const CheckError = anyerror;

const Actual = struct {
    keyword: ?[]const u8,
    value: *ast.Expr,
};

pub fn checkCall(self: *context.Context, name: []const u8, args: []const ast.CallArg) CheckError!bool {
    if (std.ascii.eqlIgnoreCase(name, "execute_command_line")) {
        try checkExecuteCommandLine(self, args);
        return true;
    }
    if (std.ascii.eqlIgnoreCase(name, "kill")) {
        try checkKill(self, args);
        return true;
    }
    return false;
}

pub fn checkDateAndTime(
    self: *context.Context,
    args: []const ast.CallArg,
    comptime hooks: anytype,
) CheckError!void {
    const date = nthOrKeywordActual(args, 0, "date");
    const time = nthOrKeywordActual(args, 1, "time");
    const zone = nthOrKeywordActual(args, 2, "zone");
    for ([_]?Actual{ date, time, zone }) |actual_opt| {
        const actual = actual_opt orelse continue;
        if (!hooks.exprIsScalarCharacterVariableKindOne(self, actual.value)) {
            return hooks.emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, false);
        }
    }
}

pub fn checkGetCommand(
    self: *context.Context,
    args: []const ast.CallArg,
    comptime hooks: anytype,
) CheckError!void {
    if (nthOrKeywordActual(args, 0, "command")) |actual| {
        if (!hooks.exprIsScalarCharacterVariableKindOne(self, actual.value)) {
            return hooks.emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, true);
        }
    }
}

pub fn checkGetCommandArgument(
    self: *context.Context,
    args: []const ast.CallArg,
    comptime hooks: anytype,
) CheckError!void {
    if (nthOrKeywordActual(args, 1, "value")) |actual| {
        if (!hooks.exprIsScalarCharacterVariableKindOne(self, actual.value)) {
            return hooks.emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, true);
        }
    }
}

pub fn checkGetEnvironmentVariable(
    self: *context.Context,
    args: []const ast.CallArg,
    comptime hooks: anytype,
) CheckError!void {
    if (nthOrKeywordActual(args, 0, "name")) |actual| {
        if (!hooks.exprIsScalarCharacterKindOne(self, actual.value)) {
            return hooks.emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, true);
        }
    }
    if (nthOrKeywordActual(args, 1, "value")) |actual| {
        if (!hooks.exprIsScalarCharacterVariableKindOne(self, actual.value)) {
            return hooks.emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, true);
        }
    }
}

pub fn checkExecuteCommandLine(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    const outputs = [_]struct { position: usize, keyword: []const u8 }{
        .{ .position = 2, .keyword = "exitstat" },
        .{ .position = 3, .keyword = "cmdstat" },
        .{ .position = 4, .keyword = "cmdmsg" },
    };
    for (outputs) |output| {
        const actual = nthOrKeywordActual(args, output.position, output.keyword) orelse continue;
        if (!diagnostics.exprIsVariableDefinitionActual(self, actual.value)) {
            return diagnostics.emitVariableDefinitionContextDiagnostic(
                self,
                "execute_command_line",
                output.keyword,
                actual.value,
            );
        }
    }
}

fn checkKill(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    const status = nthOrKeywordActual(args, 2, "status") orelse return;
    if (diagnostics.exprIsVariableDefinitionActual(self, status.value)) return;
    const source = self.sourceForExpr(status.value) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.invalid_argument_count.code,
        "KILL STATUS argument shall be an INTENT(OUT) or INTENT(INOUT) variable",
        source.text,
    );
    return error.InvalidArgumentCount;
}

fn nthOrKeywordActual(args: []const ast.CallArg, position: usize, keyword_name: []const u8) ?Actual {
    for (args) |arg| {
        if (arg != .expr) continue;
        const actual = arg.expr;
        if (actual.keyword) |keyword| {
            if (std.ascii.eqlIgnoreCase(keyword, keyword_name)) return .{ .keyword = keyword, .value = actual.value };
        }
    }
    var positional_idx: usize = 0;
    for (args) |arg| {
        if (arg != .expr or arg.expr.keyword != null) continue;
        if (positional_idx == position) return .{ .keyword = null, .value = arg.expr.value };
        positional_idx += 1;
    }
    return null;
}
