//! I/O statement checking: data transfer, file positioning, OPEN/CLOSE/INQUIRE,
//! and the control-specifier, format-label, and I/O list helpers they share.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const assumed_size = @import("../assumed_size.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const leaf_helpers = @import("leaf_helpers.zig");
const derived_io = @import("derived_io.zig");
const do_iterators = @import("do_iterators.zig");
const expr_semantics = @import("expr_semantics.zig");
const stmt_diagnostics = @import("diagnostics.zig");
const procedure_calls = @import("procedure_calls.zig");
const statements_assignment = @import("statements_assignment.zig");

pub const CheckError = anyerror;

const emitCurrentStmtConstraint = stmt_diagnostics.emitCurrentStmtConstraint;
const emitExprConstraint = stmt_diagnostics.emitExprConstraint;
const dummyArgTypeCompatible = statements_assignment.dummyArgTypeCompatible;

pub fn checkWrite(self: *context.Context, write: ast.WriteStmt) CheckError!void {
    try expr_semantics.checkExpr(self, write.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    try validateIomsgControls(self, write.controls);
    try leaf_helpers.checkDataTransferUnit(self, write.unit);
    if (write.unit.* == .literal and write.unit.literal.kind == .string) {
        return emitExprConstraint(self, write.unit, "Invalid form of WRITE statement; the internal file unit must be a variable");
    }
    try leaf_helpers.checkFormatSpec(self, write.format);
    try checkFormatLabelReference(self, write.format);
    try rejectUnformattedInternalUnit(self, write.format, write.unit, write.controls);
    if (write.rec) |rec| try expr_semantics.checkExpr(self, rec, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    for (write.args) |arg| {
        try rejectConstantEvaluationFailureInExpr(self, arg);
        if (!self.allow_invalid_boz and
            arg.* == .literal and arg.literal.kind == .string and
            literal_utils.parseBozDigits(arg.literal.text) != null)
        {
            return emitExprConstraint(self, arg, "BOZ literal constant cannot appear in an output IO list");
        }
        if (assumed_size.exprReferencesInvalidDimensions(self, arg)) {
            return emitExprConstraint(self, arg, "has no IMPLICIT type; the symbol has no type");
        }
        if (arg.* == .identifier and writeItemNamesProcedure(self, arg.identifier)) {
            return emitExprConstraint(self, arg, "Procedure name at (1) is not a floating constant; a procedure reference needs an argument list");
        }
        try expr_semantics.checkExpr(self, arg, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        try derived_io.rejectProcedurePointerComponent(self, arg);
        try derived_io.rejectAllocatableComponent(self, arg);
        try derived_io.rejectPolymorphic(self, arg);
        try derived_io.rejectInaccessiblePrivateComponent(self, arg);
    }
    if (write.iostat) |io| {
        try expr_semantics.checkExpr(self, io, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        try rejectProtectedOutputSpecifier(self, io);
    }
    try rejectProtectedIoControls(self, write.controls);
    for (write.controls) |ctrl| if (ctrl.name == null or !std.ascii.eqlIgnoreCase(ctrl.name.?, "NML"))
        try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    try validateDataTransferPosControls(self, write.unit, write.rec, write.controls);
    try leaf_helpers.rejectNamedIoControl(self, write.controls, "END", "END tag is not allowed in output statement");
    try leaf_helpers.checkAdvanceControls(self, write.controls);
    try leaf_helpers.checkDataTransferAsyncControls(self, write.controls);
    try leaf_helpers.checkNamedDefaultCharacterControls(self, write.controls, &.{ "BLANK", "DELIM", "PAD", "ROUND", "SIGN" });
}

pub fn checkRead(self: *context.Context, read: ast.ReadStmt) CheckError!void {
    try expr_semantics.checkExpr(self, read.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    try validateIomsgControls(self, read.controls);
    try leaf_helpers.checkDataTransferUnit(self, read.unit);
    try leaf_helpers.checkFormatSpec(self, read.format);
    try checkFormatLabelReference(self, read.format);
    try rejectUnformattedInternalUnit(self, read.format, read.unit, read.controls);
    try leaf_helpers.checkReadFormatPositiveWidths(self, read.format);
    if (read.rec) |rec| try expr_semantics.checkExpr(self, rec, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    for (read.args) |arg| {
        try rejectReadListItemDefinition(self, arg);
        try do_iterators.rejectActiveControlDefinition(self, arg);
        if (assumed_size.exprReferencesInvalidDimensions(self, arg)) {
            return emitExprConstraint(self, arg, "has no IMPLICIT type; the symbol has no type");
        }
        if (arg.* == .identifier and writeItemNamesProcedure(self, arg.identifier)) {
            return emitExprConstraint(self, arg, "Procedure name at (1) is not a floating constant; a procedure reference needs an argument list");
        }
        try expr_semantics.checkExpr(self, arg, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        try derived_io.rejectProcedurePointerComponent(self, arg);
        try derived_io.rejectAllocatableComponent(self, arg);
        try derived_io.rejectPolymorphic(self, arg);
        try derived_io.rejectInaccessiblePrivateComponent(self, arg);
    }
    if (read.iostat) |io| {
        try do_iterators.rejectActiveControlDefinition(self, io);
        try expr_semantics.checkExpr(self, io, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    }
    for (read.controls) |ctrl| if (ctrl.name == null or !std.ascii.eqlIgnoreCase(ctrl.name.?, "NML")) {
        if (ctrl.name) |name| if (leaf_helpers.textInSet(name, &.{ "IOSTAT", "SIZE" })) try do_iterators.rejectActiveControlDefinition(self, ctrl.value);
        try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    };
    try leaf_helpers.checkAdvanceControls(self, read.controls);
    try leaf_helpers.checkDataTransferAsyncControls(self, read.controls);
    try leaf_helpers.checkNamedDefaultCharacterControls(self, read.controls, &.{ "BLANK", "DELIM", "PAD", "ROUND", "SIGN" });
}

pub fn checkOpen(self: *context.Context, open_stmt: ast.OpenStmt) CheckError!void {
    try expr_semantics.checkExpr(self, open_stmt.unit, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    try validateIomsgControls(self, open_stmt.controls);
    if (open_stmt.newunit) |newunit_expr| {
        try expr_semantics.checkExpr(self, newunit_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        try rejectProtectedOutputSpecifier(self, newunit_expr);
        const newunit_spec = try resolve_expr.exprTypeSpec(self, newunit_expr);
        if (newunit_spec.lowered_kind != .integer or resolve_expr.exprRank(self, newunit_expr) != 0) {
            return emitExprConstraint(self, newunit_expr, "NEWUNIT specifier must be an INTEGER scalar variable");
        }
        // gfortran only rejects an OPEN with NEWUNIT when neither FILE nor
        // STATUS appears at all: a STATUS= that is a runtime value (or any
        // explicit status) is accepted here and resolved at execution time.
        if (open_stmt.file == null and open_stmt.status == null) {
            return stmt_diagnostics.emitCurrentStmtConstraint(self, "NEWUNIT specifier must have either FILE or STATUS='SCRATCH' provided");
        }
    }
    if (open_stmt.status) |status_expr| {
        try expr_semantics.checkExpr(self, status_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        const status_spec = try resolve_expr.exprTypeSpec(self, status_expr);
        if (status_spec.lowered_kind != .character) {
            return stmt_diagnostics.emitCurrentStmtConstraint(self, "STATUS= specifier must be of type CHARACTER");
        }
        if (leaf_helpers.controlLiteralText(status_expr)) |status_text| {
            const needs_file = leaf_helpers.textInSet(status_text, &.{ "NEW", "OLD", "REPLACE" });
            const warning_message: ?[]const u8 = if (needs_file and open_stmt.file == null)
                "no FILE specifier is present"
            else if (std.ascii.eqlIgnoreCase(status_text, "SCRATCH") and open_stmt.file != null)
                "cannot have the value SCRATCH if a FILE specifier is present"
            else
                null;
            if (warning_message) |message| {
                const source = self.current_source orelse ast.SourceRef{};
                self.setDiagnosticStructuredWithSeverity(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_io_control_value.code,
                    message,
                    source.text,
                    .warning,
                    "",
                    &.{},
                    &.{},
                    &.{},
                );
            }
        } else if (statusExprIsNamedConstant(self, status_expr)) {
            // A named constant is resolved at compile time, so an unknown
            // value is a compile-time error; a runtime character value is
            // accepted and checked by the I/O library instead.
            return stmt_diagnostics.emitCurrentStmtConstraint(self, "STATUS specifier in OPEN statement");
        }
    }
    if (open_stmt.recl) |recl| {
        try expr_semantics.checkExpr(self, recl, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        const recl_spec = try resolve_expr.exprTypeSpec(self, recl);
        if (recl_spec.lowered_kind != .integer or resolve_expr.exprRank(self, recl) != 0) {
            return stmt_diagnostics.emitCurrentStmtConstraint(self, "RECL= specifier must be of type INTEGER");
        }
        if (try resolve_const.evalConst(self, recl)) |value| {
            if (value == .integer and value.integer <= 0) {
                return stmt_diagnostics.emitCurrentStmtConstraint(self, "RECL value must be positive");
            }
        }
    }
    if (open_stmt.file) |file_expr| try expr_semantics.checkExpr(self, file_expr, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    if (open_stmt.access) |access| try expr_semantics.checkExpr(self, access, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    if (open_stmt.form) |form| try expr_semantics.checkExpr(self, form, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    if (open_stmt.blank) |blank| try expr_semantics.checkExpr(self, blank, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    if (open_stmt.status) |status| try expr_semantics.checkExpr(self, status, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    try leaf_helpers.checkOpenControl(self, open_stmt.access, &.{ "DIRECT", "SEQUENTIAL", "STREAM" }, "ACCESS");
    try leaf_helpers.checkOpenControl(self, open_stmt.form, &.{ "FORMATTED", "UNFORMATTED" }, "FORM");
    try leaf_helpers.checkOpenControl(self, open_stmt.blank, &.{ "NULL", "ZERO" }, "BLANK");
    try leaf_helpers.checkOpenControl(self, open_stmt.status, &.{ "UNKNOWN", "OLD", "NEW", "SCRATCH", "REPLACE" }, "STATUS");
    for (open_stmt.controls) |ctrl| try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    try leaf_helpers.checkNamedDefaultCharacterControls(self, open_stmt.controls, &.{ "DECIMAL", "ENCODING", "ROUND", "SIGN" });
    if (open_stmt.form) |form_expr| {
        if (leaf_helpers.controlLiteralText(form_expr)) |form_text| {
            if (std.ascii.eqlIgnoreCase(form_text, "UNFORMATTED")) {
                for (open_stmt.controls) |ctrl| {
                    const name = ctrl.name orelse continue;
                    if (leaf_helpers.textInSet(name, &.{ "DELIM", "PAD", "BLANK" })) {
                        return stmt_diagnostics.emitCurrentStmtConstraint(self, "specifier is not allowed in OPEN statement for unformatted I/O");
                    }
                }
            }
        }
    }
    if (open_stmt.access) |access_expr| {
        if (leaf_helpers.controlLiteralText(access_expr)) |access_text| {
            if (std.ascii.eqlIgnoreCase(access_text, "DIRECT")) {
                for (open_stmt.controls) |ctrl| {
                    const name = ctrl.name orelse continue;
                    if (leaf_helpers.textInSet(name, &.{"POSITION"})) {
                        if (leaf_helpers.controlLiteralText(ctrl.value)) |pos_text| {
                            if (std.ascii.eqlIgnoreCase(pos_text, "APPEND")) {
                                return stmt_diagnostics.emitCurrentStmtConstraint(self, "POSITION= specifier only allowed for stream or sequential ACCESS");
                            }
                        }
                    }
                }
            }
        }
    }
    for (open_stmt.controls) |ctrl| {
        const name = ctrl.name orelse continue;
        if (leaf_helpers.textInSet(name, &.{ "ACTION", "POSITION", "DELIM", "PAD", "ROUND", "ENCODING", "DECIMAL" })) {
            const literal_text = leaf_helpers.controlLiteralText(ctrl.value);
            const missing_literal = literal_text == null and leaf_helpers.textInSet(name, &.{ "ACTION", "POSITION", "PAD", "STATUS" });
            if (literal_text) |text| {
                const valid = if (std.ascii.eqlIgnoreCase(name, "ACTION"))
                    leaf_helpers.textInSet(text, &.{ "READ", "WRITE", "READWRITE" })
                else if (std.ascii.eqlIgnoreCase(name, "POSITION"))
                    leaf_helpers.textInSet(text, &.{ "ASIS", "REWIND", "APPEND" })
                else if (std.ascii.eqlIgnoreCase(name, "DELIM"))
                    leaf_helpers.textInSet(text, &.{ "APOSTROPHE", "QUOTE", "NONE" })
                else if (std.ascii.eqlIgnoreCase(name, "PAD"))
                    leaf_helpers.textInSet(text, &.{ "YES", "NO" })
                else if (std.ascii.eqlIgnoreCase(name, "ROUND"))
                    leaf_helpers.textInSet(text, &.{ "UP", "DOWN", "ZERO", "NEAREST", "PROCESSOR_DEFINED", "COMPATIBLE" })
                else if (std.ascii.eqlIgnoreCase(name, "ENCODING"))
                    leaf_helpers.textInSet(text, &.{ "UTF-8", "DEFAULT" })
                else
                    leaf_helpers.textInSet(text, &.{ "COMMA", "POINT" });
                if (!valid) {
                    const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                    const message = std.fmt.allocPrint(self.arena, "{s} specifier in OPEN statement", .{name}) catch "specifier in OPEN statement";
                    self.setDiagnostic(
                        if (source.line == 0) 1 else source.line,
                        if (source.column == 0) 1 else source.column,
                        catalog.semantic.invalid_io_control_value.code,
                        message,
                        source.text,
                    );
                    return error.InvalidIoControlValue;
                }
            } else if (missing_literal) {
                const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                const message = std.fmt.allocPrint(self.arena, "{s} specifier in OPEN statement", .{name}) catch "specifier in OPEN statement";
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_io_control_value.code,
                    message,
                    source.text,
                );
                return error.InvalidIoControlValue;
            }
        }
    }
}

pub fn checkInquire(self: *context.Context, inq: ast.InquireStmt) CheckError!void {
    for (inq.controls) |ctrl| {
        if (ctrl.name) |name| if (leaf_helpers.textInSet(name, &.{ "IOLENGTH", "IOSTAT", "EXIST", "OPENED", "NUMBER", "NAMED", "NAME", "ACCESS", "SEQUENTIAL", "DIRECT", "FORM", "FORMATTED", "UNFORMATTED", "RECL", "NEXTREC", "BLANK", "POSITION", "ACTION", "READ", "WRITE", "READWRITE", "DELIM", "PAD", "ASYNCHRONOUS", "DECIMAL", "ENCODING", "SIGN", "STREAM", "ROUND", "SIZE" })) try do_iterators.rejectActiveControlDefinition(self, ctrl.value);
        try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
    }
    try leaf_helpers.checkInquireControls(self, inq.controls);
}

pub fn checkClose(self: *context.Context, cls: ast.CloseStmt) CheckError!void {
    var has_close_unit = false;
    for (cls.controls) |ctrl| {
        if (ctrl.name == null) has_close_unit = true;
        if (ctrl.name) |ctrl_name| {
            if (std.ascii.eqlIgnoreCase(ctrl_name, "UNIT")) has_close_unit = true;
        }
    }
    if (!has_close_unit) {
        return stmt_diagnostics.emitCurrentStmtConstraint(self, "CLOSE statement requires a UNIT number");
    }
    try validateIomsgControls(self, cls.controls);
    for (cls.controls) |ctrl| {
        try expr_semantics.checkExpr(self, ctrl.value, .{ .dummyArgTypeCompatible = dummyArgTypeCompatible });
        if (ctrl.name) |name| {
            if (std.ascii.eqlIgnoreCase(name, "STATUS")) {
                self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                try leaf_helpers.checkCharControlExpr(self, ctrl.value);
                const close_status_text = leaf_helpers.controlLiteralText(ctrl.value);
                if (close_status_text) |text| {
                    if (!leaf_helpers.textInSet(text, &.{ "KEEP", "DELETE" })) {
                        const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                        self.setDiagnostic(
                            if (source.line == 0) 1 else source.line,
                            if (source.column == 0) 1 else source.column,
                            catalog.semantic.invalid_io_control_value.code,
                            "STATUS specifier in CLOSE statement",
                            source.text,
                        );
                        return error.InvalidIoControlValue;
                    }
                } else {
                    const source = if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value) orelse ast.SourceRef{};
                    self.setDiagnostic(
                        if (source.line == 0) 1 else source.line,
                        if (source.column == 0) 1 else source.column,
                        catalog.semantic.invalid_io_control_value.code,
                        "STATUS specifier in CLOSE statement",
                        source.text,
                    );
                    return error.InvalidIoControlValue;
                }
            }
        }
    }
}

fn rejectUnformattedInternalUnit(
    self: *context.Context,
    format_spec: ast.FormatSpec,
    unit: *ast.Expr,
    controls: []const ast.ControlItem,
) CheckError!void {
    switch (format_spec) {
        .none => {},
        else => return,
    }
    // NAMELIST-directed transfer on an internal unit is formatted I/O.
    for (controls) |ctrl| {
        if (ctrl.name) |name| {
            if (std.ascii.eqlIgnoreCase(name, "NML")) return;
        }
    }
    const unit_spec = resolve_expr.exprTypeSpec(self, unit) catch return;
    if (unit_spec.lowered_kind != .character) return;
    return emitExprConstraint(self, unit, "Unformatted I/O not allowed with internal unit");
}

fn checkFormatLabelReference(self: *context.Context, format_spec: ast.FormatSpec) CheckError!void {
    const label = switch (format_spec) {
        .label => |value| value,
        .expr => |expr_node| switch (expr_node.*) {
            .identifier => |name| name,
            else => return,
        },
        else => return,
    };
    if (label.len == 0) return;
    var all_digits = true;
    for (label) |ch| {
        if (!std.ascii.isDigit(ch)) {
            all_digits = false;
            break;
        }
    }
    if (!all_digits) {
        // A bare identifier may name a character format expression or an
        // integer variable assigned a statement label by ASSIGN.
        const idx = resolve_symbols.findSymbolIndex(self, label) orelse return;
        const sym = self.symbols.items[idx];
        if (sym.isCharacter() or sym.is_intrinsic) return;
        if (sym.loweredKind() != .integer or sym.dims.len != 0) return;
        if (!unitAssignsStatementLabel(self, label)) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Variable '{s}' at (1) has not been assigned a format label",
                .{label},
            ) catch "Variable has not been assigned a format label";
            return emitCurrentStmtConstraint(self, message);
        }
        return;
    }
    if (label.len > 5) return emitCurrentStmtConstraint(self, "Too many digits in statement label");
    var all_zero = true;
    for (label) |ch| {
        if (ch != '0') {
            all_zero = false;
            break;
        }
    }
    if (all_zero) return emitCurrentStmtConstraint(self, "Statement label (0) is zero");
    if (!unitHasFormatLabel(self, label)) {
        const message = std.fmt.allocPrint(self.arena, "FORMAT label ({s}) not defined", .{label}) catch "FORMAT label not defined";
        return emitCurrentStmtConstraint(self, message);
    }
}

pub fn unitAssignsStatementLabel(self: *context.Context, name: []const u8) bool {
    return stmtsAssignStatementLabel(self.unit.stmts, name);
}

fn stmtsAssignStatementLabel(stmts: []const ast.Stmt, name: []const u8) bool {
    for (stmts) |stmt| {
        if (stmtNodeAssignsStatementLabel(stmt.node, name)) return true;
    }
    return false;
}

fn stmtNodeAssignsStatementLabel(node: ast.StmtNode, name: []const u8) bool {
    switch (node) {
        .assign_label => |assign| return std.ascii.eqlIgnoreCase(assign.target, name),
        .if_single => |single| return stmtNodeAssignsStatementLabel(single.stmt.*, name),
        .if_block => |blk| {
            return stmtsAssignStatementLabel(blk.then_stmts, name) or
                stmtsAssignStatementLabel(blk.else_stmts, name);
        },
        .associate_block => |blk| {
            if (stmtsAssignStatementLabel(blk.stmts, name)) return true;
            if (blk.select_rank) |select_rank| {
                for (select_rank.clauses) |clause| {
                    if (stmtsAssignStatementLabel(clause.stmts, name)) return true;
                }
            }
            return false;
        },
        .select_type_block => |blk| {
            if (stmtsAssignStatementLabel(blk.leading_stmts, name)) return true;
            for (blk.clauses) |clause| {
                if (stmtsAssignStatementLabel(clause.stmts, name)) return true;
            }
            return false;
        },
        .orphan_select_type_clause => |clause| return stmtsAssignStatementLabel(clause.stmts, name),
        else => return false,
    }
}

fn unitHasFormatLabel(self: *context.Context, label: []const u8) bool {
    return stmtsHaveFormatLabel(self.unit.stmts, label);
}

fn stmtsHaveFormatLabel(stmts: []const ast.Stmt, label: []const u8) bool {
    for (stmts) |stmt| {
        if (stmt.node == .format) {
            const stmt_label = stmt.label orelse continue;
            if (labelsEqual(stmt_label, label)) return true;
            continue;
        }
        if (stmtNodeHasFormatLabel(stmt.node, label)) return true;
    }
    return false;
}

fn stmtNodeHasFormatLabel(node: ast.StmtNode, label: []const u8) bool {
    switch (node) {
        .if_single => |single| return stmtNodeHasFormatLabel(single.stmt.*, label),
        .if_block => |blk| {
            return stmtsHaveFormatLabel(blk.then_stmts, label) or
                stmtsHaveFormatLabel(blk.else_stmts, label);
        },
        .associate_block => |blk| {
            if (stmtsHaveFormatLabel(blk.stmts, label)) return true;
            if (blk.select_rank) |select_rank| {
                for (select_rank.clauses) |clause| {
                    if (stmtsHaveFormatLabel(clause.stmts, label)) return true;
                }
            }
            return false;
        },
        .select_type_block => |blk| {
            if (stmtsHaveFormatLabel(blk.leading_stmts, label)) return true;
            for (blk.clauses) |clause| {
                if (stmtsHaveFormatLabel(clause.stmts, label)) return true;
            }
            return false;
        },
        .orphan_select_type_clause => |clause| return stmtsHaveFormatLabel(clause.stmts, label),
        else => return false,
    }
}

fn labelsEqual(a: []const u8, b: []const u8) bool {
    var a_start: usize = 0;
    while (a_start + 1 < a.len and a[a_start] == '0') : (a_start += 1) {}
    var b_start: usize = 0;
    while (b_start + 1 < b.len and b[b_start] == '0') : (b_start += 1) {}
    return std.mem.eql(u8, a[a_start..], b[b_start..]);
}

fn rejectReadListItemDefinition(self: *context.Context, arg: *ast.Expr) CheckError!void {
    if (procedure_calls.procedurePointerExprSig(self, arg) != null) {
        return emitExprConstraint(self, arg, "Expecting variable");
    }
    const name = ioListItemName(arg) orelse return;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.kind == .parameter) {
        return emitExprConstraint(self, arg, "cannot be used in a variable definition context");
    }
    if (sym.is_protected and !resolve_symbols.ownerAccessibleFromCurrentUnit(self, sym.declaration_owner_name)) {
        const message = std.fmt.allocPrint(
            self.arena,
            "I/O list item at (1) contains the symbol '{s}' which may not be assigned",
            .{name},
        ) catch "I/O list item contains a symbol which may not be assigned";
        return emitExprConstraint(self, arg, message);
    }
}

fn ioListItemName(expr_node: *ast.Expr) ?[]const u8 {
    return switch (expr_node.*) {
        .identifier => |name| name,
        .call_or_subscript => |call| call.name,
        .substring => |sub| sub.name,
        .component => |comp| ioListItemName(comp.base),
        else => null,
    };
}

fn rejectConstantEvaluationFailureInExpr(self: *context.Context, expr: *ast.Expr) CheckError!void {
    _ = resolve_const.evalConst(self, expr) catch |err| switch (err) {
        error.ArithmeticOverflow => {
            const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.arithmetic_overflow.code,
                "arithmetic overflow in constant expression",
                source.text,
            );
            return error.ArithmeticOverflow;
        },
        error.DivisionByZero => {
            const source = self.sourceForExpr(expr) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.division_by_zero.code,
                "division by zero in constant expression",
                source.text,
            );
            return error.DivisionByZero;
        },
        else => {},
    };
}

fn statusExprIsNamedConstant(self: *context.Context, status_expr: *ast.Expr) bool {
    const name = switch (status_expr.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    return self.symbols.items[idx].kind == .parameter;
}

fn rejectProtectedOutputSpecifier(self: *context.Context, expr: *ast.Expr) CheckError!void {
    if (!expr_semantics.protectedDefinitionProhibited(self, expr, true)) return;
    return stmt_diagnostics.emitCurrentStmtConstraint(self, "cannot be used in a variable definition context");
}

fn rejectProtectedIoControls(self: *context.Context, controls: []const ast.ControlItem) CheckError!void {
    const definition_specifiers = [_][]const u8{ "IOMSG", "SIZE", "NUMBER", "ENCODING", "FORMATTED", "UNFORMATTED", "NEXTREC", "NAME", "STREAM", "ACCESS", "SEQUENTIAL", "DIRECT", "FORM", "ACTION", "READWRITE", "READ", "WRITE" };
    for (controls) |ctrl| {
        const name = ctrl.name orelse continue;
        var is_definition_output = false;
        for (definition_specifiers) |specifier| {
            if (std.ascii.eqlIgnoreCase(name, specifier)) {
                is_definition_output = true;
                break;
            }
        }
        if (!is_definition_output) continue;
        try rejectProtectedOutputSpecifier(self, ctrl.value);
    }
}

fn validateDataTransferPosControls(
    self: *context.Context,
    unit_expr: *ast.Expr,
    rec_expr: ?*ast.Expr,
    controls: []const ast.ControlItem,
) CheckError!void {
    var has_pos = false;
    for (controls) |ctrl| {
        if (ctrl.name) |name| {
            if (std.ascii.eqlIgnoreCase(name, "POS")) has_pos = true;
        }
    }
    if (!has_pos) return;
    if (rec_expr != null) {
        return stmt_diagnostics.emitCurrentStmtConstraint(self, "POS= is not allowed with REC=");
    }
    const unit_spec = resolve_expr.exprTypeSpec(self, unit_expr) catch return;
    if (unit_spec.lowered_kind == .character) {
        return stmt_diagnostics.emitCurrentStmtConstraint(self, "POS= specifier is incompatible with internal unit");
    }
}

fn validateIomsgControls(self: *context.Context, controls: []const ast.ControlItem) CheckError!void {
    for (controls) |ctrl| {
        const name = ctrl.name orelse continue;
        if (!std.ascii.eqlIgnoreCase(name, "IOMSG")) continue;
        try validateIomsgSpecifier(self, ctrl.value);
    }
}

pub fn validateIomsgSpecifier(self: *context.Context, expr: *ast.Expr) CheckError!void {
    if (expr.* == .literal and expr.literal.kind == .string) {
        return emitExprConstraint(self, expr, "Non-variable expression in IOMSG= specifier");
    }
    const spec = try resolve_expr.exprTypeSpec(self, expr);
    if (spec.lowered_kind != .character) {
        return emitExprConstraint(self, expr, "IOMSG= variable must be of type CHARACTER");
    }
    if (resolve_expr.exprRank(self, expr) != 0) {
        return emitExprConstraint(self, expr, "IOMSG= variable must be scalar");
    }
}

fn writeItemNamesProcedure(self: *context.Context, name: []const u8) bool {
    if (resolve_symbols.findSymbolIndex(self, name)) |idx| {
        const sym = self.symbols.items[idx];
        if (!sym.is_pointer and (sym.kind == .function or sym.kind == .subroutine)) return true;
    }
    return resolve_symbols.lookupKnownProcedureSig(self, name) != null;
}
