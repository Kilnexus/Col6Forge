const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const common_diag = @import("../../../common/diagnostic.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");

pub fn noteLoopStart(self: *context.Context, stmt: ast.Stmt, loop: ast.DoLoopStmt) !void {
    const source = ast.SourceRef{
        .line = stmt.source_line,
        .column = stmt.source_column,
        .text = stmt.source_text,
    };
    if (loop.concurrent and loop.concurrent_controls.len != 0) {
        for (loop.concurrent_controls) |control| {
            try self.active_do_controls.append(.{
                .name = control.var_name,
                .end_label = loop.end_label,
                .concurrent = true,
                .source = source,
            });
        }
        return;
    }
    try self.active_do_controls.append(.{
        .name = loop.var_name,
        .end_label = loop.end_label,
        .concurrent = loop.concurrent,
        .source = source,
    });
}

pub fn validateConcurrentHeader(self: *context.Context, loop: ast.DoLoopStmt) !void {
    if (!loop.concurrent) return;
    var invalid = false;
    for (loop.locality_specs, 0..) |spec, spec_idx| {
        for (spec.names, 0..) |name, name_idx| {
            if (isConcurrentIndex(loop, name)) {
                const message = try std.fmt.allocPrint(self.arena, "Index variable '{s}' at (1) cannot be specified in a locality-spec", .{name});
                emitLocalityDiagnostic(self, spec.source, message);
                invalid = true;
                continue;
            }
            if (localityNameSeenBefore(loop.locality_specs, spec_idx, name_idx, name)) {
                const message = try std.fmt.allocPrint(self.arena, "Variable '{s}' at (1) has already been specified in a locality-spec", .{name});
                emitLocalityDiagnostic(self, spec.source, message);
                invalid = true;
                continue;
            }
            if (spec.kind == .local or spec.kind == .local_init) {
                if (findDummyArraySymbol(self, name)) {
                    const kind_text = if (spec.kind == .local) "LOCAL" else "LOCAL_INIT";
                    const message = try std.fmt.allocPrint(
                        self.arena,
                        "Sorry, {s} specifier at (1) for assumed-size array '{s}' is not yet supported",
                        .{ kind_text, name },
                    );
                    emitLocalityDiagnostic(self, spec.source, message);
                    invalid = true;
                }
            }
        }
    }
    if (invalid) return error.AssignmentTypeMismatch;
}

pub fn requiresPureProcedureReference(self: *const context.Context) bool {
    if (self.unit.pure) return true;
    for (self.active_do_controls.items) |control| {
        if (control.concurrent) return true;
    }
    return false;
}

pub fn closeLoopRangesEndingAt(self: *context.Context, stmt: ast.Stmt) void {
    const label = stmt.label orelse return;
    while (self.active_do_controls.items.len > 0) {
        const last = self.active_do_controls.items[self.active_do_controls.items.len - 1];
        if (!std.ascii.eqlIgnoreCase(last.end_label, label)) return;
        _ = self.active_do_controls.pop();
    }
}

pub fn rejectActiveControlDefinition(self: *context.Context, expr_node: *ast.Expr) !void {
    const control = activeControlForDefinition(self, expr_node) orelse return;
    return emitDoControlDefinitionDiagnostic(self, expr_node, control);
}

pub fn rejectActiveControlNameDefinition(self: *context.Context, name: []const u8) !void {
    for (self.active_do_controls.items) |control| {
        if (!std.ascii.eqlIgnoreCase(control.name, name)) continue;
        return emitDoControlNameDiagnostic(self, name, control);
    }
}

pub fn activeControlForDefinition(self: *context.Context, expr_node: *ast.Expr) ?context.Context.ActiveDoControl {
    const target_name = rootDefinedName(expr_node) orelse return null;
    for (self.active_do_controls.items) |control| {
        if (!std.ascii.eqlIgnoreCase(control.name, target_name)) continue;
        return control;
    }
    return null;
}

fn rootDefinedName(expr_node: *ast.Expr) ?[]const u8 {
    return switch (expr_node.*) {
        .identifier => |name| name,
        .call_or_subscript => |call| call.name,
        .substring => |sub| sub.name,
        .component => |component| rootDefinedName(component.base),
        else => null,
    };
}

fn emitDoControlDefinitionDiagnostic(
    self: *context.Context,
    expr_node: *ast.Expr,
    control: context.Context.ActiveDoControl,
) anyerror {
    const source = self.sourceForExpr(expr_node) orelse stmtSource(self);
    return emitDiagnosticAtSource(self, source, control);
}

fn emitDoControlNameDiagnostic(
    self: *context.Context,
    name: []const u8,
    control: context.Context.ActiveDoControl,
) anyerror {
    _ = name;
    return emitDiagnosticAtSource(self, stmtSource(self), control);
}

fn emitDiagnosticAtSource(
    self: *context.Context,
    source: ast.SourceRef,
    control: context.Context.ActiveDoControl,
) anyerror {
    const related = [_]common_diag.DiagnosticSpan{.{
        .file_path = "",
        .line = if (control.source.line == 0) 1 else control.source.line,
        .column = if (control.source.column == 0) 1 else control.source.column,
        .line_text = control.source.text,
        .label = "DO loop begins here",
    }};
    self.setDiagnosticStructured(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        "DO variable cannot be redefined inside its loop",
        source.text,
        "cannot be redefined",
        &.{},
        &.{},
        related[0..],
    );
    return error.AssignmentTypeMismatch;
}

fn stmtSource(self: *context.Context) ast.SourceRef {
    const stmt = self.current_stmt orelse return .{};
    return .{
        .line = stmt.source_line,
        .column = stmt.source_column,
        .text = stmt.source_text,
    };
}

fn isConcurrentIndex(loop: ast.DoLoopStmt, name: []const u8) bool {
    if (loop.concurrent_controls.len == 0) return std.ascii.eqlIgnoreCase(loop.var_name, name);
    for (loop.concurrent_controls) |control| {
        if (std.ascii.eqlIgnoreCase(control.var_name, name)) return true;
    }
    return false;
}

fn findDummyArraySymbol(self: *context.Context, name: []const u8) bool {
    for (self.symbols.items) |symbol| {
        if (!std.ascii.eqlIgnoreCase(symbol.name, name)) continue;
        return symbol.storage == .dummy and symbol.dims.len != 0;
    }
    return false;
}

fn localityNameSeenBefore(
    specs: []const ast.DoLoopStmt.LocalitySpec,
    spec_idx: usize,
    name_idx: usize,
    name: []const u8,
) bool {
    for (specs[0..spec_idx]) |spec| {
        for (spec.names) |previous| {
            if (std.ascii.eqlIgnoreCase(previous, name)) return true;
        }
    }
    for (specs[spec_idx].names[0..name_idx]) |previous| {
        if (std.ascii.eqlIgnoreCase(previous, name)) return true;
    }
    return false;
}

fn emitLocalityDiagnostic(self: *context.Context, source_hint: ast.SourceRef, message: []const u8) void {
    const source = if (source_hint.line != 0) source_hint else stmtSource(self);
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
}
