//! Expression-argument intrinsic constraint checks plus the shared argument
//! leaves (diagnostic emitter, constant folding, type text) used by both this
//! file and `intrinsics_call_constraints.zig`.

const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const catalog = @import("../../../../../common/error_catalog.zig");
const symbols = @import("../../../../symbol/mod.zig");
const literal_utils = @import("../../../../evaluator/literals.zig");
const context = @import("../../../context.zig");
const constants = @import("../../../resolve_const.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");
const symbols_mod = @import("../../../resolve_symbols.zig");
const static_shapes = @import("../../static_shapes.zig");

const CheckError = anyerror;

pub fn exprIsBozLiteral(expr_node: *ast.Expr) bool {
    if (expr_node.* != .literal or expr_node.literal.kind != .string) return false;
    return literal_utils.parseBozDigits(expr_node.literal.text) != null;
}

pub fn checkTransferExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 2) return;
    if (exprNamesProcedure(self, args[0])) {
        return emitIntrinsicArgDiagnostic(self, args[0], "'SOURCE' argument of 'TRANSFER' at (1) must be a variable");
    }
    if (exprNamesProcedure(self, args[1])) {
        return emitIntrinsicArgDiagnostic(self, args[1], "'MOLD' argument of 'TRANSFER' at (1) must be a variable");
    }
    if (resolve_expr.exprRank(self, args[1]) == 0) return;
    const mold_storage_bits = constants.exprMeasure(self, args[1], .storage_size_bits) orelse return;
    if (mold_storage_bits != 0) return;
    return emitIntrinsicArgDiagnostic(self, args[1], "MOLD argument at (1) to TRANSFER shall not have storage size 0");
}

pub fn checkStorageSizeExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len == 0) return;
    if (exprIsNullPointerIntrinsic(args[0])) {
        return emitIntrinsicArgDiagnostic(self, args[0], "cannot be an actual argument to STORAGE_SIZE");
    }
    if (args.len < 2) return;
    const kind_arg = args[1];
    if (resolve_expr.exprRank(self, kind_arg) != 0) {
        return emitIntrinsicArgDiagnostic(self, kind_arg, "must be a scalar");
    }
    const kind_spec = try resolve_expr.exprTypeSpec(self, kind_arg);
    if (kind_spec.lowered_kind != .integer) {
        return emitIntrinsicArgDiagnostic(self, kind_arg, "must be INTEGER");
    }
    _ = constants.evalConst(self, kind_arg) catch null orelse {
        return emitIntrinsicArgDiagnostic(self, kind_arg, "must be a constant");
    };
}

fn exprIsNullPointerIntrinsic(expr_node: *ast.Expr) bool {
    return switch (expr_node.*) {
        .call_or_subscript => |call| std.ascii.eqlIgnoreCase(call.name, "null"),
        else => false,
    };
}

pub fn checkComplexExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (std.ascii.eqlIgnoreCase(name, "complex") and args.len < 2) {
        if (args.len == 0) return error.InvalidArgumentCount;
        return emitIntrinsicArgDiagnostic(self, args[0], "Missing actual argument");
    }
    for (args) |arg| {
        if (exprIsBozLiteral(arg)) continue;
        const spec = resolve_expr.exprTypeSpec(self, arg) catch continue;
        if (std.ascii.eqlIgnoreCase(name, "complex") and spec.unsigned) {
            return emitIntrinsicArgDiagnostic(self, arg, "shall not be UNSIGNED");
        }
        switch (spec.lowered_kind) {
            .integer, .real, .double_precision, .complex, .complex_double => {},
            else => return emitIntrinsicArgDiagnostic(self, arg, "must be INTEGER or REAL"),
        }
    }
}

const MinMaxFamily = enum { variadic, fixed_two };

fn minMaxFamily(name: []const u8) ?MinMaxFamily {
    if (std.ascii.eqlIgnoreCase(name, "max") or
        std.ascii.eqlIgnoreCase(name, "min") or
        std.ascii.eqlIgnoreCase(name, "max0") or
        std.ascii.eqlIgnoreCase(name, "min0") or
        std.ascii.eqlIgnoreCase(name, "amax0") or
        std.ascii.eqlIgnoreCase(name, "amin0")) return .variadic;
    if (std.ascii.eqlIgnoreCase(name, "max1") or
        std.ascii.eqlIgnoreCase(name, "amax1") or
        std.ascii.eqlIgnoreCase(name, "dmax1") or
        std.ascii.eqlIgnoreCase(name, "min1") or
        std.ascii.eqlIgnoreCase(name, "amin1") or
        std.ascii.eqlIgnoreCase(name, "dmin1")) return .fixed_two;
    return null;
}

fn minMaxKeywordNumber(keyword: []const u8) ?usize {
    if (keyword.len < 2) return null;
    if (keyword[0] != 'a' and keyword[0] != 'A') return null;
    var value: usize = 0;
    for (keyword[1..]) |ch| {
        if (!std.ascii.isDigit(ch)) return null;
        value = value * 10 + (ch - '0');
    }
    return if (value == 0) null else value;
}

pub fn checkMinMaxKeywordArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    const family = minMaxFamily(name) orelse return;
    if (args.len == 0) return;

    var used: [256]bool = @splat(false);
    var positional: usize = 0;
    var saw_keyword = false;
    for (args) |arg| {
        const keyword = ast.assignmentKeywordBefore(self.sourceForExpr(arg) orelse .{});
        if (keyword) |kw| {
            saw_keyword = true;
            const number = minMaxKeywordNumber(kw) orelse {
                const message = std.fmt.allocPrint(self.arena, "Unknown argument '{s}'", .{kw}) catch "Unknown argument";
                return emitIntrinsicArgDiagnostic(self, arg, message);
            };
            if (number <= positional) {
                const message = std.fmt.allocPrint(self.arena, "Duplicate argument 'a{d}'", .{number}) catch "Duplicate argument";
                return emitIntrinsicArgDiagnostic(self, arg, message);
            }
            if (number < used.len and used[number]) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Argument keyword '{s}' has already appeared in the current argument list",
                    .{kw},
                ) catch "has already appeared in the current argument list";
                return emitIntrinsicArgDiagnostic(self, arg, message);
            }
            if (number < used.len) used[number] = true;
        } else {
            if (saw_keyword) {
                return emitIntrinsicArgDiagnostic(self, arg, "Missing keyword name in actual argument list");
            }
            positional += 1;
        }
    }

    const expected_count: usize = switch (family) {
        .variadic => args.len,
        .fixed_two => 2,
    };
    var number: usize = 1;
    while (number <= expected_count and number < used.len) : (number += 1) {
        if (number <= positional or used[number]) continue;
        const message = std.fmt.allocPrint(
            self.arena,
            "Missing 'a{d}' argument to the {s} intrinsic",
            .{ number, name },
        ) catch "Missing argument to the intrinsic";
        return emitIntrinsicArgDiagnostic(self, args[args.len - 1], message);
    }
}

pub fn checkAcharExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len == 0 or args.len > 2) return;
    const scalar_value = try constIntegerValue(self, args[0]) orelse return;
    if (scalar_value < 0) {
        return emitIntrinsicArgDiagnostic(self, args[0], "negative");
    }
    const max_value = try acharMaxValue(self, args);
    if (scalar_value > max_value) {
        return emitIntrinsicArgDiagnostic(self, args[0], "too large for the collating sequence");
    }
}

fn acharMaxValue(self: *context.Context, args: []*ast.Expr) CheckError!i64 {
    if (args.len < 2) return 255;
    const kind_value = try constIntegerValue(self, args[1]) orelse return 255;
    if (kind_value == 4) return std.math.maxInt(u21);
    return 255;
}

fn constIntegerValue(self: *context.Context, expr_node: *ast.Expr) CheckError!?i64 {
    const value = (try constants.evalConst(self, expr_node)) orelse return null;
    return switch (value) {
        .integer => |int_value| int_value,
        else => null,
    };
}

pub fn constIntegerScalarOrSingleElement(self: *context.Context, expr_node: *ast.Expr) CheckError!?i64 {
    if (expr_node.* == .array_constructor and expr_node.array_constructor.items.len == 1) {
        return constIntegerValue(self, expr_node.array_constructor.items[0]);
    }
    if (exprIsBozLiteral(expr_node)) return literal_utils.parseBozInt(expr_node.literal.text) catch null;
    return constIntegerValue(self, expr_node);
}

pub fn integerStorageBits(self: *context.Context, expr_node: *ast.Expr) CheckError!?i64 {
    if (exprIsBozLiteral(expr_node)) return self.target_layout.default_integer_bits;
    const spec = try resolve_expr.exprTypeSpec(self, expr_node);
    if (spec.lowered_kind != .integer) return null;
    const kind_bytes = spec.kind_value orelse @divTrunc(@as(i64, self.target_layout.default_integer_bits), 8);
    return kind_bytes * 8;
}

pub fn checkBitExprIntrinsicConstraints(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
) CheckError!void {
    if (std.ascii.eqlIgnoreCase(name, "btest")) {
        if (args.len < 2) return;
        const pos = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        if (pos < 0) return emitIntrinsicArgDiagnostic(self, args[1], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse return;
        if (pos >= bits) return emitIntrinsicArgDiagnostic(self, args[1], "must be less than");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "ibclr") or std.ascii.eqlIgnoreCase(name, "ibset")) {
        if (args.len < 2) return;
        const pos = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        if (pos < 0) return emitIntrinsicArgDiagnostic(self, args[1], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse return;
        if (pos >= bits) return emitIntrinsicArgDiagnostic(self, args[1], "must be less than");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "ibits")) {
        if (args.len < 3) return;
        const pos = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        const len = try constIntegerScalarOrSingleElement(self, args[2]) orelse return;
        if (pos < 0) return emitIntrinsicArgDiagnostic(self, args[1], "must be nonnegative");
        if (len < 0) return emitIntrinsicArgDiagnostic(self, args[2], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse return;
        if (pos + len > bits) return emitIntrinsicArgDiagnostic(self, args[2], "must be less than");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "ishft") or std.ascii.eqlIgnoreCase(name, "ishftc")) {
        if (args.len < 2) return;
        const shift = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
        const size = if (args.len >= 3)
            try constIntegerScalarOrSingleElement(self, args[2]) orelse return
        else
            try integerStorageBits(self, args[0]) orelse return;
        if (size <= 0) return emitIntrinsicArgDiagnostic(self, args[2], "must be positive");
        if (@abs(shift) > size) return emitIntrinsicArgDiagnostic(self, args[1], "absolute value of SHIFT");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "dshiftl") or std.ascii.eqlIgnoreCase(name, "dshiftr")) {
        if (args.len < 3) return;
        if (exprIsBozLiteral(args[0]) and exprIsBozLiteral(args[1])) {
            return emitIntrinsicArgDiagnostic(self, args[1], "cannot both be");
        }
        if (!exprIsBozLiteral(args[0]) and !exprIsBozLiteral(args[1])) {
            const left_spec = try resolve_expr.exprTypeSpec(self, args[0]);
            const right_spec = try resolve_expr.exprTypeSpec(self, args[1]);
            if (left_spec.lowered_kind != right_spec.lowered_kind or left_spec.kind_value != right_spec.kind_value) {
                return emitIntrinsicArgDiagnostic(self, args[1], "must be the same type and kind");
            }
        }
        const shift = try constIntegerScalarOrSingleElement(self, args[2]) orelse return;
        if (shift < 0) return emitIntrinsicArgDiagnostic(self, args[2], "must be nonnegative");
        const bits = try integerStorageBits(self, args[0]) orelse try integerStorageBits(self, args[1]) orelse return;
        if (shift > bits) return emitIntrinsicArgDiagnostic(self, args[2], "must be less than or equal");
        return;
    }
    if (std.ascii.eqlIgnoreCase(name, "maskl") or std.ascii.eqlIgnoreCase(name, "maskr")) {
        if (args.len < 1) return;
        const bits = try constIntegerScalarOrSingleElement(self, args[0]) orelse return;
        if (bits < 0) return emitIntrinsicArgDiagnostic(self, args[0], "must be nonnegative");
        const kind_bits: i64 = if (args.len >= 2)
            (try constIntegerScalarOrSingleElement(self, args[1]) orelse 4) * 8
        else
            self.target_layout.default_integer_bits;
        if (bits > kind_bits) return emitIntrinsicArgDiagnostic(self, args[0], "must be less than or equal");
    }
}

pub fn checkParameterBitConstraints(self: *context.Context, expr_node: *ast.Expr) CheckError!void {
    switch (expr_node.*) {
        .call_or_subscript => |call| {
            if (std.ascii.eqlIgnoreCase(call.name, "btest") or
                std.ascii.eqlIgnoreCase(call.name, "ibclr") or
                std.ascii.eqlIgnoreCase(call.name, "ibset") or
                std.ascii.eqlIgnoreCase(call.name, "ibits"))
            {
                try checkBitExprIntrinsicConstraints(self, call.name, call.args);
            }
            for (call.args) |arg| try checkParameterBitConstraints(self, arg);
        },
        .array_constructor => |ctor| {
            for (ctor.items) |item| try checkParameterBitConstraints(self, item);
        },
        .implied_do => |implied| {
            var bind_index: ?usize = null;
            var saved_const: ?symbols.ConstValue = null;
            if (symbols_mod.findSymbolIndex(self, implied.var_name)) |idx| {
                const start_const = constants.evalConst(self, implied.start) catch null;
                if (start_const) |start_value| {
                    if (start_value == .integer and self.symbols.items[idx].kind == .variable) {
                        saved_const = self.symbols.items[idx].const_value;
                        self.symbols.items[idx].const_value = start_value;
                        bind_index = idx;
                    }
                }
            }
            defer if (bind_index) |idx| {
                self.symbols.items[idx].const_value = saved_const;
            };
            try checkParameterBitConstraints(self, implied.start);
            try checkParameterBitConstraints(self, implied.end);
            if (implied.step) |step| try checkParameterBitConstraints(self, step);
            for (implied.items) |item| try checkParameterBitConstraints(self, item);
        },
        .unary => |un| try checkParameterBitConstraints(self, un.expr),
        .binary => |bin| {
            try checkParameterBitConstraints(self, bin.left);
            try checkParameterBitConstraints(self, bin.right);
        },
        .complex_literal => |lit| {
            try checkParameterBitConstraints(self, lit.real);
            try checkParameterBitConstraints(self, lit.imag);
        },
        .substring => |sub| {
            for (sub.args) |arg| try checkParameterBitConstraints(self, arg);
            if (sub.start) |start| try checkParameterBitConstraints(self, start);
            if (sub.end) |end| try checkParameterBitConstraints(self, end);
        },
        .component => |comp| {
            try checkParameterBitConstraints(self, comp.base);
            for (comp.args) |arg| try checkParameterBitConstraints(self, arg);
        },
        .dim_range => |range| {
            if (range.lower) |lower| try checkParameterBitConstraints(self, lower);
            try checkParameterBitConstraints(self, range.upper);
            if (range.stride) |stride| try checkParameterBitConstraints(self, stride);
        },
        else => {},
    }
}

pub fn checkRepeatExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (!std.ascii.eqlIgnoreCase(name, "repeat") or args.len < 2) return;
    const copies = try constIntegerScalarOrSingleElement(self, args[1]) orelse return;
    if (copies < 0) return emitIntrinsicArgDiagnostic(self, args[1], "Argument NCOPIES of REPEAT intrinsic is negative");
    const spec = try resolve_expr.exprTypeSpec(self, args[0]);
    const char_len = spec.char_len orelse return;
    if (char_len > 0 and copies > @divTrunc(std.math.maxInt(i64), @as(i64, @intCast(char_len)))) {
        return emitIntrinsicArgDiagnostic(self, args[1], "Argument NCOPIES of REPEAT intrinsic is too large");
    }
}

pub fn checkSelectedCharKindExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    try checkSelectedKindScalarArg(self, args, true, "must be CHARACTER");
}

pub fn checkSelectedRealKindExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len == 0) {
        const source = self.current_source orelse ast.SourceRef{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.invalid_argument_count.code,
            "SELECTED_REAL_KIND has neither 'P' nor 'R' argument",
            source.text,
        );
        return error.InvalidArgumentCount;
    }
    for (args) |arg| {
        if (resolve_expr.exprRank(self, arg) != 0) {
            return emitIntrinsicArgDiagnostic(self, arg, "must be a scalar");
        }
        const arg_spec = try resolve_expr.exprTypeSpec(self, arg);
        if (arg_spec.lowered_kind != .integer) {
            return emitIntrinsicArgDiagnostic(self, arg, "must be INTEGER");
        }
    }
}

pub fn checkSelectedIntKindExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    try checkSelectedKindScalarArg(self, args, false, "must be INTEGER");
}

fn checkSelectedKindScalarArg(
    self: *context.Context,
    args: []*ast.Expr,
    expect_character: bool,
    expected_message: []const u8,
) CheckError!void {
    if (args.len != 1) return;
    const arg = args[0];
    if (resolve_expr.exprRank(self, arg) != 0) {
        return emitIntrinsicArgDiagnostic(self, arg, "must be a scalar");
    }
    const arg_spec = try resolve_expr.exprTypeSpec(self, arg);
    const is_match = if (expect_character)
        arg_spec.lowered_kind == .character
    else
        arg_spec.lowered_kind == .integer;
    if (!is_match) {
        return emitIntrinsicArgDiagnostic(self, arg, expected_message);
    }
}

fn typeStringForProcedureTypeSpec(self: *context.Context, type_spec: symbols.TypeSpec) []const u8 {
    return switch (type_spec.lowered_kind) {
        .integer => std.fmt.allocPrint(self.arena, "INTEGER({d})", .{type_spec.kind_value orelse self.target_layout.default_integer_bits}) catch "INTEGER(4)",
        .real => std.fmt.allocPrint(self.arena, "REAL({d})", .{type_spec.kind_value orelse 4}) catch "REAL(4)",
        .double_precision => std.fmt.allocPrint(self.arena, "REAL({d})", .{type_spec.kind_value orelse 8}) catch "REAL(8)",
        .complex => std.fmt.allocPrint(self.arena, "COMPLEX({d})", .{type_spec.kind_value orelse 4}) catch "COMPLEX(4)",
        .complex_double => std.fmt.allocPrint(self.arena, "COMPLEX({d})", .{type_spec.kind_value orelse 8}) catch "COMPLEX(8)",
        .logical => std.fmt.allocPrint(self.arena, "LOGICAL({d})", .{type_spec.kind_value orelse self.target_layout.default_integer_bits}) catch "LOGICAL(4)",
        .character => blk: {
            const len_text = switch (type_spec.char_len_kind) {
                .assumed, .deferred => "*",
                .constant => std.fmt.allocPrint(self.arena, "{d}", .{type_spec.char_len orelse 1}) catch "1",
                .none => "1",
            };
            const kind_value = type_spec.kind_value orelse 1;
            break :blk if (kind_value == 1)
                std.fmt.allocPrint(self.arena, "CHARACTER({s})", .{len_text}) catch "CHARACTER(*)"
            else
                std.fmt.allocPrint(self.arena, "CHARACTER({s},{d})", .{ len_text, kind_value }) catch "CHARACTER(*)";
        },
        .derived => blk: {
            if (type_spec.assumed_type) break :blk "TYPE(*)";
            if (type_spec.polymorphic) {
                if (type_spec.derived_type_name) |name| {
                    break :blk std.fmt.allocPrint(self.arena, "CLASS({s})", .{name}) catch "CLASS(*)";
                }
                break :blk "CLASS(*)";
            }
            if (type_spec.derived_type_name) |name| {
                break :blk std.fmt.allocPrint(self.arena, "TYPE({s})", .{name}) catch "TYPE(*)";
            }
            break :blk "TYPE(*)";
        },
    };
}

pub fn typeMismatchArgumentMessage(self: *context.Context, actual: symbols.TypeSpec, formal: symbols.TypeSpec) []const u8 {
    return std.fmt.allocPrint(
        self.arena,
        "passed {s} to {s}",
        .{ typeStringForProcedureTypeSpec(self, actual), typeStringForProcedureTypeSpec(self, formal) },
    ) catch "Type mismatch in argument";
}

pub fn emitIntrinsicArgDiagnostic(self: *context.Context, expr_node: *ast.Expr, message: []const u8) CheckError {
    return expr_diagnostics.emitExprKindDiagnostic(self, expr_node, .invalid_argument, message);
}

pub fn exprNamesProcedure(self: *context.Context, expr: *ast.Expr) bool {
    if (expr.* != .identifier) return false;
    const name = expr.identifier;
    if (self.unit.kind == .function) {
        if (std.ascii.eqlIgnoreCase(name, self.unit.name)) return false;
        if (self.unit.result_name) |result_name| {
            if (std.ascii.eqlIgnoreCase(name, result_name)) return false;
        }
    }
    if (symbols_mod.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        return (sym.kind == .function or sym.kind == .subroutine) and !sym.is_pointer;
    }
    return symbols_mod.lookupKnownProcedureSig(self, name) != null;
}

pub fn checkUnpackExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 3) return;
    if (static_shapes.staticElementCountForExpr(self, args[1])) |mask_elements| {
        if (static_shapes.staticElementCountForExpr(self, args[2])) |field_elements| {
            if (mask_elements != field_elements) {
                const shape_error = emitIntrinsicArgDiagnostic(self, args[2], "MASK and FIELD arguments of UNPACK at (1) must have identical shape");
                const source = self.sourceForExpr(args[2]) orelse self.current_source orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_argument_count.code,
                    "Cannot simplify expression",
                    source.text,
                );
                return shape_error;
            }
        }
    }
    const mask_count = parameterLogicalTrueCount(self, args[1]) orelse return;
    const vector_size = constructorElementCount(args[0]) orelse return;
    if (vector_size >= mask_count) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "Field argument of UNPACK must provide at least {d} elements",
        .{mask_count},
    ) catch "Field argument of UNPACK must provide at least enough elements";
    return emitIntrinsicArgDiagnostic(self, args[0], message);
}

fn parameterLogicalTrueCount(self: *context.Context, mask: *ast.Expr) ?usize {
    if (mask.* != .identifier) return null;
    const name = mask.identifier;
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
                    const init_expr = item.init orelse return null;
                    return logicalTrueCountInExpr(init_expr);
                }
            },
            else => {},
        }
    }
    return null;
}

fn logicalTrueCountInExpr(expr: *ast.Expr) ?usize {
    return switch (expr.*) {
        .array_constructor => |constructor| blk: {
            var count: usize = 0;
            for (constructor.items) |item| {
                if (item.* == .implied_do) break :blk null;
                count += logicalTrueCountInExpr(item) orelse break :blk null;
            }
            break :blk count;
        },
        .call_or_subscript => |call| blk: {
            if (!std.ascii.eqlIgnoreCase(call.name, "reshape") or call.args.len == 0) break :blk null;
            break :blk logicalTrueCountInExpr(call.args[0]);
        },
        .literal => |lit| if (lit.kind == .logical)
            (if (lit.text.len > 0 and (lit.text[0] == '1' or std.mem.indexOfAny(u8, lit.text, "TtRr") != null)) @as(?usize, 1) else @as(?usize, 0))
        else
            null,
        else => null,
    };
}

fn constructorElementCount(expr: *ast.Expr) ?usize {
    if (expr.* != .array_constructor) return null;
    for (expr.array_constructor.items) |item| {
        if (item.* == .implied_do) return null;
    }
    return expr.array_constructor.items.len;
}

/// Dummy-argument slots of an intrinsic call. The AST keeps actual arguments
/// positionally and drops the keyword names, so the dummy an actual binds to is
/// recovered from the source text: a `keyword=` actual fills the slot of that
/// dummy, positional actuals fill the remaining slots in order.
fn bindIntrinsicActuals(
    self: *context.Context,
    args: []*ast.Expr,
    comptime dummy_names: []const []const u8,
) [dummy_names.len]?*ast.Expr {
    var slots: [dummy_names.len]?*ast.Expr = undefined;
    inline for (0..dummy_names.len) |index| slots[index] = null;
    var positional: usize = 0;
    for (args) |arg| {
        const keyword = ast.assignmentKeywordBefore(self.sourceForExpr(arg) orelse .{});
        if (keyword) |name| {
            inline for (dummy_names, 0..) |dummy, index| {
                if (std.ascii.eqlIgnoreCase(name, dummy)) slots[index] = arg;
            }
            continue;
        }
        while (positional < slots.len and slots[positional] != null) positional += 1;
        if (positional < slots.len) {
            slots[positional] = arg;
            positional += 1;
        }
    }
    return slots;
}

pub fn checkEoshiftExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    // BOUNDARY is optional, so reading `args[2]` positionally mistakes a
    // DIM-only call (or a `dim=`/`boundary=` keyword) for the boundary value.
    const slots = bindIntrinsicActuals(self, args, &.{ "array", "shift", "boundary", "dim" });
    const array_arg = slots[0] orelse return;
    const boundary = slots[2] orelse return;
    const array_spec = resolve_expr.exprTypeSpec(self, array_arg) catch return;
    if (resolve_expr.exprRank(self, boundary) == 0) {
        const boundary_spec = resolve_expr.exprTypeSpec(self, boundary) catch return;
        if (boundary_spec.lowered_kind != array_spec.lowered_kind or
            (array_spec.lowered_kind == .character and boundary_spec.char_len != array_spec.char_len))
        {
            return emitIntrinsicArgDiagnostic(self, boundary, "BOUNDARY argument of EOSHIFT at (1) must be of the same type and kind as ARRAY");
        }
        return;
    }
    // SHIFT and an array BOUNDARY both have rank n-1 and the shape of ARRAY with
    // dimension DIM removed; DIM is 1 when it is absent (F2018 16.9.77).
    const dim = if (slots[3]) |dim_arg| (static_shapes.staticIntValue(self, dim_arg) orelse return) else 1;
    const expected = static_shapes.staticShapeWithoutDim(self, array_arg, dim) orelse return;
    const boundary_shape = static_shapes.staticShapeForExpr(self, boundary) orelse return;
    try requireEoshiftArgShape(self, boundary, "BOUNDARY", boundary_shape, expected);
    const shift = slots[1] orelse return;
    if (resolve_expr.exprRank(self, shift) == 0) return;
    const shift_shape = static_shapes.staticShapeForExpr(self, shift) orelse return;
    try requireEoshiftArgShape(self, shift, "SHIFT", shift_shape, expected);
}

fn requireEoshiftArgShape(
    self: *context.Context,
    arg: *ast.Expr,
    name: []const u8,
    actual_shape: []const i64,
    expected_shape: []const i64,
) CheckError!void {
    if (actual_shape.len != expected_shape.len) {
        const message = try std.fmt.allocPrint(self.arena, "{s} argument of EOSHIFT at (1) has invalid shape", .{name});
        return emitIntrinsicArgDiagnostic(self, arg, message);
    }
    for (actual_shape, expected_shape, 0..) |actual, wanted, dim_index| {
        if (actual == wanted) continue;
        const message = try std.fmt.allocPrint(
            self.arena,
            "{s} argument of EOSHIFT at (1) has invalid shape in dimension {d} ({d}/{d})",
            .{ name, dim_index + 1, wanted, actual },
        );
        return emitIntrinsicArgDiagnostic(self, arg, message);
    }
}

pub fn checkMatmulExprArgs(self: *context.Context, args: []*ast.Expr) CheckError!void {
    if (args.len < 2) return;
    const left = resolve_expr.exprTypeSpec(self, args[0]) catch return;
    const right = resolve_expr.exprTypeSpec(self, args[1]) catch return;
    const left_ok = left.lowered_kind != .character;
    const right_ok = right.lowered_kind != .character;
    if (!left_ok or !right_ok) {
        _ = emitIntrinsicArgDiagnostic(self, args[0], "MATMUL arguments must be numeric or LOGICAL") catch {};
        return;
    }
    if (left.lowered_kind != right.lowered_kind or left.kind_value != right.kind_value) {
        _ = emitIntrinsicArgDiagnostic(self, args[0], "MATMUL argument types must match") catch {};
    }
}

pub fn checkMergeExprArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (!std.ascii.eqlIgnoreCase(name, "merge") or args.len < 3) return;
    const first_len = mergeCharacterLength(self, args[0]) orelse return;
    const second_len = mergeCharacterLength(self, args[1]) orelse return;
    if (first_len == second_len) return;
    return emitIntrinsicArgDiagnostic(self, args[1], "Unequal character lengths in MERGE");
}

fn mergeCharacterLength(self: *context.Context, expr_node: *ast.Expr) ?usize {
    if (expr_node.* == .literal and expr_node.literal.kind == .string) {
        return expr_node.literal.text.len;
    }
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return null;
    if (spec.lowered_kind != .character) return null;
    return spec.char_len;
}
