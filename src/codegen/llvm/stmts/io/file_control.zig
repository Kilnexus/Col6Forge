const std = @import("std");
const ast = @import("../../../input.zig");
const context = @import("../../codegen/context/mod.zig");
const expr = @import("../../codegen/expression/mod.zig");
const cfg = @import("../cfg.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

const io_utils = @import("utils.zig");

const charLenForExpr = io_utils.charLenForExpr;
const evalConstIntSem = io_utils.evalConstIntSem;
const coerceRuntimeI32 = io_utils.coerceRuntimeI32;
const RuntimeI32OutArg = io_utils.RuntimeI32OutArg;
const storeRuntimeI32Value = io_utils.storeRuntimeI32Value;
const prepareRuntimeI32OutArg = io_utils.prepareRuntimeI32OutArg;
const commitRuntimeI32OutArg = io_utils.commitRuntimeI32OutArg;

fn constI32(ctx: *Context, value: i64) EmitError!ValueRef {
    return ctx.constI32(value);
}

fn nullPtr() ValueRef {
    return .{ .name = "null", .ty = .ptr, .is_ptr = false };
}

const CharArg = struct {
    ptr: ValueRef,
    len: ValueRef,
};

fn lookupCharArgLen(ctx: *Context, name: []const u8) ?ValueRef {
    return ctx.char_arg_lens.get(name);
}

fn emitCharSymbolLenValue(ctx: *Context, name: []const u8, sym: ast.sema.Symbol) EmitError!ValueRef {
    _ = lookupCharArgLen;
    return expr.emitCharacterSymbolLenValue(ctx, name, sym);
}

fn emitSubstringLenValue(ctx: *Context, builder: anytype, sub: ast.SubstringExpr) EmitError!ValueRef {
    const sym = ctx.findSymbol(sub.name) orelse return error.UnknownSymbol;
    if (!sym.isCharacter()) return error.UnsupportedCast;

    var end_val = try emitCharSymbolLenValue(ctx, sub.name, sym);
    if (sub.end) |end_expr| {
        end_val = try expr.emitExpr(ctx, builder, end_expr);
        if (end_val.ty != .i32) end_val = try coerceRuntimeI32(ctx, builder, end_val);
    }

    var start_val = try constI32(ctx, 1);
    if (sub.start) |start_expr| {
        start_val = try expr.emitExpr(ctx, builder, start_expr);
        if (start_val.ty != .i32) start_val = try coerceRuntimeI32(ctx, builder, start_val);
    }

    const diff_tmp = try ctx.nextTemp();
    try builder.binary(diff_tmp, "sub", .i32, end_val, start_val);
    const len_tmp = try ctx.nextTemp();
    try builder.binary(len_tmp, "add", .i32, .{ .name = diff_tmp, .ty = .i32, .is_ptr = false }, try constI32(ctx, 1));
    return .{ .name = len_tmp, .ty = .i32, .is_ptr = false };
}

fn emitCharExprLen(ctx: *Context, builder: anytype, expr_node: *ast.Expr) EmitError!?ValueRef {
    switch (expr_node.*) {
        .identifier => |name| {
            const sym = ctx.findSymbol(name) orelse return null;
            if (!sym.isCharacter()) return null;
            return try emitCharSymbolLenValue(ctx, name, sym);
        },
        .call_or_subscript => |call| {
            const sym = ctx.findSymbol(call.name) orelse return null;
            if (!sym.isCharacter()) return null;
            return try emitCharSymbolLenValue(ctx, call.name, sym);
        },
        .substring => |sub| {
            return try emitSubstringLenValue(ctx, builder, sub);
        },
        .binary => |bin| {
            if (bin.op != .concat) return null;
            const left = try emitCharExprLen(ctx, builder, bin.left) orelse return null;
            const right = try emitCharExprLen(ctx, builder, bin.right) orelse return null;
            const sum_tmp = try ctx.nextTemp();
            try builder.binary(sum_tmp, "add", .i32, left, right);
            return .{ .name = sum_tmp, .ty = .i32, .is_ptr = false };
        },
        else => {
            return try expr.emitCharacterLenValue(ctx, builder, expr_node);
        },
    }
}

fn emitCharExprLenOrZero(ctx: *Context, builder: anytype, node: ?*ast.Expr) EmitError!ValueRef {
    const expr_node = node orelse return try constI32(ctx, 0);
    return (try emitCharExprLen(ctx, builder, expr_node)) orelse try constI32(ctx, 0);
}

fn controlLabelFromExpr(node: *ast.Expr) ?[]const u8 {
    return switch (node.*) {
        .identifier => |name| name,
        .literal => |lit| if (lit.kind == .integer) lit.text else null,
        else => null,
    };
}

fn emitIoStatusOutcome(
    ctx: *Context,
    builder: anytype,
    status: ValueRef,
    iostat_expr: ?*ast.Expr,
    err_label: ?[]const u8,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    if (iostat_expr) |iostat_node| {
        try storeRuntimeI32Value(ctx, builder, iostat_node, status);
    }

    if (err_label) |label| {
        const err_target = cfg.resolveLabel(ctx, local_label_map, label) orelse return error.MissingLabel;
        const cmp_tmp = try ctx.nextTemp();
        try builder.compare(cmp_tmp, "icmp", "ne", .i32, status, try constI32(ctx, 0));
        const cond = ValueRef{ .name = cmp_tmp, .ty = .i1, .is_ptr = false };
        try builder.brCond(cond, err_target, next_block);
        return true;
    }

    if (iostat_expr == null) return false;

    return false;
}

fn emitCharArg(ctx: *Context, builder: anytype, node: ?*ast.Expr) EmitError!CharArg {
    if (node) |expr_node| {
        const value = try expr.emitExpr(ctx, builder, expr_node);
        if (value.ty == .ptr) {
            const len = try emitCharExprLen(ctx, builder, expr_node) orelse try constI32(ctx, 1);
            return .{ .ptr = value, .len = len };
        }
    }
    return .{ .ptr = nullPtr(), .len = try constI32(ctx, 0) };
}

fn forgetDirectRecl(ctx: *Context, unit_expr: *ast.Expr) EmitError!void {
    if (unit_expr.* == .identifier) _ = ctx.direct_recl_by_name.remove(unit_expr.identifier);
    if (try evalConstIntSem(ctx, unit_expr)) |unit_const| {
        // Unit numbers are runtime INTEGER values; only those that fit the
        // i32 key type can have been registered.
        if (std.math.cast(i32, unit_const)) |unit_key| {
            _ = ctx.direct_recl.remove(unit_key);
        }
    }
}

pub fn emitOpen(
    ctx: *Context,
    builder: anytype,
    open: ast.OpenStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    try forgetDirectRecl(ctx, open.unit);
    const unit_i32 = if (open.newunit == null) blk: {
        const unit_value = try expr.emitExpr(ctx, builder, open.unit);
        break :blk try coerceRuntimeI32(ctx, builder, unit_value);
    } else try constI32(ctx, 0);
    const file_arg = try emitCharArg(ctx, builder, open.file);
    const access_arg = try emitCharArg(ctx, builder, open.access);
    const form_arg = try emitCharArg(ctx, builder, open.form);
    const blank_arg = try emitCharArg(ctx, builder, open.blank);
    const status_arg = try emitCharArg(ctx, builder, open.status);

    var recl_i32 = try constI32(ctx, 0);
    var has_recl_i32 = try constI32(ctx, 0);
    if (open.recl) |recl_expr| {
        const recl_value = try expr.emitExpr(ctx, builder, recl_expr);
        recl_i32 = try coerceRuntimeI32(ctx, builder, recl_value);
        has_recl_i32 = try constI32(ctx, 1);

        // Track constant RECL by unit number (when constant) and by unit variable
        // name (when the unit is an identifier).
        if (try evalConstIntSem(ctx, recl_expr)) |recl_const| {
            const recl_key: usize = @intCast(recl_const);
            if (open.unit.* == .identifier) {
                try ctx.direct_recl_by_name.put(open.unit.identifier, recl_key);
            }
            if (try evalConstIntSem(ctx, open.unit)) |unit_const| {
                if (std.math.cast(i32, unit_const)) |unit_key| {
                    try ctx.direct_recl.put(unit_key, recl_key);
                }
            }
        }
    }

    const status_tmp = try ctx.nextTemp();
    var status: ValueRef = undefined;
    if (open.newunit) |newunit_expr| {
        const open_name = try ctx.ensureDeclRaw("col6forge_open_newunit_ex", .i32, &.{ .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .i32, .i32 }, false);
        const args = [_]ValueRef{
            file_arg.ptr,
            file_arg.len,
            access_arg.ptr,
            access_arg.len,
            form_arg.ptr,
            form_arg.len,
            blank_arg.ptr,
            blank_arg.len,
            status_arg.ptr,
            status_arg.len,
            recl_i32,
            has_recl_i32,
        };
        try builder.callTyped(status_tmp, .i32, open_name, args[0..]);
        const assigned = ValueRef{ .name = status_tmp, .ty = .i32, .is_ptr = false };
        const target_ptr = try expr.emitLValue(ctx, builder, newunit_expr);
        const target_ty = try expr.exprType(ctx, newunit_expr);
        const stored = if (target_ty == .i32) assigned else try expr.coerce(ctx, builder, assigned, target_ty);
        try builder.store(stored, target_ptr);
        const failed_tmp = try ctx.nextTemp();
        try builder.compare(failed_tmp, "icmp", "eq", .i32, assigned, try constI32(ctx, 0));
        const code_tmp = try ctx.nextTemp();
        try builder.select(code_tmp, .i32, .{ .name = failed_tmp, .ty = .i1, .is_ptr = false }, try constI32(ctx, 1), try constI32(ctx, 0));
        status = .{ .name = code_tmp, .ty = .i32, .is_ptr = false };
    } else {
        const open_name = try ctx.ensureDeclRaw("col6forge_open_ex", .i32, &.{ .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .i32, .i32 }, false);
        const args = [_]ValueRef{
            unit_i32,
            file_arg.ptr,
            file_arg.len,
            access_arg.ptr,
            access_arg.len,
            form_arg.ptr,
            form_arg.len,
            blank_arg.ptr,
            blank_arg.len,
            status_arg.ptr,
            status_arg.len,
            recl_i32,
            has_recl_i32,
        };
        try builder.callTyped(status_tmp, .i32, open_name, args[0..]);
        status = .{ .name = status_tmp, .ty = .i32, .is_ptr = false };
    }
    return emitIoStatusOutcome(ctx, builder, status, open.iostat, open.err_label, next_block, local_label_map);
}
pub fn emitRewind(
    ctx: *Context,
    builder: anytype,
    rewind: ast.RewindStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    return emitSingleUnitStatusOp(ctx, builder, rewind.unit, rewind.iostat, rewind.iomsg, rewind.err_label, next_block, local_label_map, "col6forge_rewind");
}
const InquireSpec = struct {
    unit_expr: ?*ast.Expr = null,
    file_expr: ?*ast.Expr = null,
    iostat_expr: ?*ast.Expr = null,
    exist_expr: ?*ast.Expr = null,
    opened_expr: ?*ast.Expr = null,
    number_expr: ?*ast.Expr = null,
    access_expr: ?*ast.Expr = null,
    sequential_expr: ?*ast.Expr = null,
    direct_expr: ?*ast.Expr = null,
    form_expr: ?*ast.Expr = null,
    formatted_expr: ?*ast.Expr = null,
    unformatted_expr: ?*ast.Expr = null,
    blank_expr: ?*ast.Expr = null,
    recl_expr: ?*ast.Expr = null,
    nextrec_expr: ?*ast.Expr = null,
    pos_expr: ?*ast.Expr = null,
};

fn analyzeInquireStmt(inquire: ast.InquireStmt) InquireSpec {
    var spec = InquireSpec{};
    for (inquire.controls) |control| {
        if (control.name) |name| {
            if (std.ascii.eqlIgnoreCase(name, "UNIT")) {
                spec.unit_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "FILE")) {
                spec.file_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "IOSTAT")) {
                spec.iostat_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "EXIST")) {
                spec.exist_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "OPENED")) {
                spec.opened_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "NUMBER")) {
                spec.number_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "ACCESS")) {
                spec.access_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "SEQUENTIAL")) {
                spec.sequential_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "DIRECT")) {
                spec.direct_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "FORM")) {
                spec.form_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "FORMATTED")) {
                spec.formatted_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "UNFORMATTED")) {
                spec.unformatted_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "BLANK")) {
                spec.blank_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "RECL")) {
                spec.recl_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "NEXTREC")) {
                spec.nextrec_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "POS")) {
                spec.pos_expr = control.value;
            }
        }
    }
    return spec;
}
pub fn emitInquire(ctx: *Context, builder: anytype, inquire: ast.InquireStmt) EmitError!void {
    if (inquire.controls.len == 0) return;
    const spec = analyzeInquireStmt(inquire);

    const iostat_out = try prepareRuntimeI32OutArg(ctx, builder, spec.iostat_expr);
    const exist_out = try prepareRuntimeI32OutArg(ctx, builder, spec.exist_expr);
    const opened_out = try prepareRuntimeI32OutArg(ctx, builder, spec.opened_expr);
    const number_out = try prepareRuntimeI32OutArg(ctx, builder, spec.number_expr);
    const access_ptr = if (spec.access_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const access_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.access_expr);
    const sequential_ptr = if (spec.sequential_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const sequential_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.sequential_expr);
    const direct_ptr = if (spec.direct_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const direct_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.direct_expr);
    const form_ptr = if (spec.form_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const form_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.form_expr);
    const formatted_ptr = if (spec.formatted_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const formatted_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.formatted_expr);
    const unformatted_ptr = if (spec.unformatted_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const unformatted_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.unformatted_expr);
    const blank_ptr = if (spec.blank_expr) |expr_node| try expr.emitLValue(ctx, builder, expr_node) else nullPtr();
    const blank_len_i32 = try emitCharExprLenOrZero(ctx, builder, spec.blank_expr);
    const recl_out = try prepareRuntimeI32OutArg(ctx, builder, spec.recl_expr);
    const nextrec_out = try prepareRuntimeI32OutArg(ctx, builder, spec.nextrec_expr);
    // POS is a byte position rather than a flag, so it gets its own slot.
    const pos_slot: ?ValueRef = if (spec.pos_expr != null) blk: {
        const slot_name = try ctx.nextTemp();
        try builder.alloca(slot_name, .i64);
        const slot = ValueRef{ .name = slot_name, .ty = .ptr, .is_ptr = true };
        try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, slot);
        break :blk slot;
    } else null;

    const numeric_outs = [_]RuntimeI32OutArg{
        iostat_out,
        exist_out,
        opened_out,
        number_out,
        recl_out,
        nextrec_out,
    };

    if (spec.file_expr) |file_node| {
        const file_val = try expr.emitExpr(ctx, builder, file_node);
        const file_len_i32 = (try emitCharExprLen(ctx, builder, file_node)) orelse try constI32(ctx, 1);
        const args = [_]ValueRef{
            file_val,
            file_len_i32,
            iostat_out.runtime_ptr,
            exist_out.runtime_ptr,
            opened_out.runtime_ptr,
            number_out.runtime_ptr,
            access_ptr,
            access_len_i32,
            sequential_ptr,
            sequential_len_i32,
            direct_ptr,
            direct_len_i32,
            form_ptr,
            form_len_i32,
            formatted_ptr,
            formatted_len_i32,
            unformatted_ptr,
            unformatted_len_i32,
            blank_ptr,
            blank_len_i32,
            recl_out.runtime_ptr,
            nextrec_out.runtime_ptr,
        };
        const fn_name = try ctx.ensureDeclRaw("col6forge_inquire_file", .void, &.{ .ptr, .i32, .ptr, .ptr, .ptr, .ptr, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .ptr }, true);
        try builder.callTyped(null, .void, fn_name, args[0..]);
        inline for (numeric_outs) |out_arg| {
            try commitRuntimeI32OutArg(ctx, builder, out_arg);
        }
        return;
    }

    const unit_node = spec.unit_expr orelse inquire.controls[0].value;
    const unit_value = try expr.emitExpr(ctx, builder, unit_node);
    const unit_i32 = try coerceRuntimeI32(ctx, builder, unit_value);
    const pos_out = pos_slot orelse nullPtr();
    const args = [_]ValueRef{
        unit_i32,
        iostat_out.runtime_ptr,
        exist_out.runtime_ptr,
        opened_out.runtime_ptr,
        number_out.runtime_ptr,
        access_ptr,
        access_len_i32,
        sequential_ptr,
        sequential_len_i32,
        direct_ptr,
        direct_len_i32,
        form_ptr,
        form_len_i32,
        formatted_ptr,
        formatted_len_i32,
        unformatted_ptr,
        unformatted_len_i32,
        blank_ptr,
        blank_len_i32,
        recl_out.runtime_ptr,
        nextrec_out.runtime_ptr,
        pos_out,
    };
    const fn_name = try ctx.ensureDeclRaw("col6forge_inquire_unit", .void, &.{ .i32, .ptr, .ptr, .ptr, .ptr, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .i32, .ptr, .ptr, .ptr }, true);
    try builder.callTyped(null, .void, fn_name, args[0..]);
    inline for (numeric_outs) |out_arg| {
        try commitRuntimeI32OutArg(ctx, builder, out_arg);
    }
    if (pos_slot) |slot| {
        if (spec.pos_expr) |target| {
            const target_ptr = try expr.emitLValue(ctx, builder, target);
            const target_ty = try expr.exprType(ctx, target);
            const loaded_name = try ctx.nextTemp();
            try builder.load(loaded_name, .i64, slot);
            const loaded = ValueRef{ .name = loaded_name, .ty = .i64, .is_ptr = false };
            const stored = try expr.coerce(ctx, builder, loaded, if (target_ty == .i1) ctx.defaultIntegerIRType() else target_ty);
            try builder.store(stored, target_ptr);
        }
    }
}
pub fn emitClose(
    ctx: *Context,
    builder: anytype,
    close_stmt: ast.CloseStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    var unit_expr: ?*ast.Expr = null;
    var status_expr: ?*ast.Expr = null;
    var iostat_expr: ?*ast.Expr = null;
    var err_label: ?[]const u8 = null;
    for (close_stmt.controls) |control| {
        if (control.name) |name| {
            if (std.ascii.eqlIgnoreCase(name, "UNIT")) {
                unit_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "STATUS")) {
                status_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "IOSTAT")) {
                iostat_expr = control.value;
            } else if (std.ascii.eqlIgnoreCase(name, "ERR")) {
                err_label = controlLabelFromExpr(control.value);
            }
        } else if (unit_expr == null) {
            unit_expr = control.value;
        }
    }
    const unit_node = unit_expr orelse return false;
    try forgetDirectRecl(ctx, unit_node);
    const unit_value = try expr.emitExpr(ctx, builder, unit_node);
    const unit_i32 = try coerceRuntimeI32(ctx, builder, unit_value);
    const status_arg = try emitCharArg(ctx, builder, status_expr);
    const fn_name = try ctx.ensureDeclRaw("col6forge_close_ex", .i32, &.{ .i32, .ptr, .i32 }, false);
    const status_tmp = try ctx.nextTemp();
    try builder.callTyped(status_tmp, .i32, fn_name, &.{ unit_i32, status_arg.ptr, status_arg.len });
    const status = ValueRef{ .name = status_tmp, .ty = .i32, .is_ptr = false };
    return emitIoStatusOutcome(ctx, builder, status, iostat_expr, err_label, next_block, local_label_map);
}
pub fn emitBackspace(
    ctx: *Context,
    builder: anytype,
    backspace: ast.BackspaceStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    return emitSingleUnitStatusOp(ctx, builder, backspace.unit, backspace.iostat, backspace.iomsg, backspace.err_label, next_block, local_label_map, "col6forge_backspace");
}
pub fn emitEndfile(
    ctx: *Context,
    builder: anytype,
    endfile: ast.EndfileStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    return emitSingleUnitStatusOp(ctx, builder, endfile.unit, endfile.iostat, endfile.iomsg, endfile.err_label, next_block, local_label_map, "col6forge_endfile");
}

fn emitSingleUnitStatusOp(
    ctx: *Context,
    builder: anytype,
    unit_expr: *ast.Expr,
    iostat_expr: ?*ast.Expr,
    iomsg_expr: ?*ast.Expr,
    err_label: ?[]const u8,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
    comptime runtime_name: []const u8,
) EmitError!bool {
    const unit_value = try expr.emitExpr(ctx, builder, unit_expr);
    const unit_i32 = try coerceRuntimeI32(ctx, builder, unit_value);
    const fn_name = try ctx.ensureDeclRaw(runtime_name, .i32, &.{.i32}, false);
    const status_tmp = try ctx.nextTemp();
    try builder.callTyped(status_tmp, .i32, fn_name, &.{unit_i32});
    const status = ValueRef{ .name = status_tmp, .ty = .i32, .is_ptr = false };
    try emitIoMessageValue(ctx, builder, unit_i32, iomsg_expr);
    return emitIoStatusOutcome(ctx, builder, status, iostat_expr, err_label, next_block, local_label_map);
}

/// IOMSG receives the text of the failure the statement just recorded; the
/// runtime blank-fills the rest of the variable.
fn emitIoMessageValue(
    ctx: *Context,
    builder: anytype,
    unit_i32: ValueRef,
    iomsg_expr: ?*ast.Expr,
) EmitError!void {
    const target = iomsg_expr orelse return;
    const data_ptr = try expr.emitLValue(ctx, builder, target);
    const len_i32 = (try emitCharExprLen(ctx, builder, target)) orelse try constI32(ctx, 1);
    const fn_name = try ctx.ensureDeclRaw("col6forge_unit_error_message", .i32, &.{ .i32, .ptr, .i32 }, false);
    const copied = try ctx.nextTemp();
    try builder.callTyped(copied, .i32, fn_name, &.{ unit_i32, data_ptr, len_i32 });
}
