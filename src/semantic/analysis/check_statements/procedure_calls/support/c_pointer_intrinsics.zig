const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const symbols = @import("../../../../symbol/mod.zig");
const context = @import("../../../context.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const expr_diagnostics = @import("../../../expr_diagnostics.zig");

pub const CFPointerActuals = struct {
    cptr: ?*ast.Expr = null,
    fptr: ?*ast.Expr = null,
    shape: ?*ast.Expr = null,
};

pub fn collectCFPointerActuals(args: []const ast.CallArg) CFPointerActuals {
    var actuals: CFPointerActuals = .{};
    var positional_idx: usize = 0;
    for (args) |arg| {
        switch (arg) {
            .alt_return => {},
            .expr => |actual| {
                if (actual.keyword) |keyword| {
                    if (std.ascii.eqlIgnoreCase(keyword, "cptr")) {
                        actuals.cptr = actual.value;
                    } else if (std.ascii.eqlIgnoreCase(keyword, "fptr")) {
                        actuals.fptr = actual.value;
                    } else if (std.ascii.eqlIgnoreCase(keyword, "shape")) {
                        actuals.shape = actual.value;
                    }
                    continue;
                }
                switch (positional_idx) {
                    0 => actuals.cptr = actual.value,
                    1 => actuals.fptr = actual.value,
                    2 => actuals.shape = actual.value,
                    else => {},
                }
                positional_idx += 1;
            },
        }
    }
    return actuals;
}

pub fn checkCFPointerCallConstraints(self: *context.Context, args: []const ast.CallArg) anyerror!void {
    const actuals = collectCFPointerActuals(args);
    if (actuals.cptr) |cptr| {
        const spec = try resolve_expr.exprTypeSpec(self, cptr);
        if (!isIsoCBindingDerivedType(self, spec, "c_ptr")) {
            return emitIntrinsicArgDiagnostic(self, cptr, "Argument CPTR at (1) to C_F_POINTER shall have the type TYPE(C_PTR).");
        }
    }
    const fptr = actuals.fptr orelse return;
    if (!exprHasPointerAttribute(self, fptr)) {
        return emitIntrinsicArgDiagnostic(self, fptr, "Argument FPTR at (2) to C_F_POINTER must be a pointer");
    }
    const fptr_spec = try resolve_expr.exprTypeSpec(self, fptr);
    if (fptr_spec.polymorphic) {
        return emitIntrinsicArgDiagnostic(self, fptr, "Argument FPTR at (2) to C_F_POINTER shall not be polymorphic");
    }
    const fptr_rank = resolve_expr.exprRank(self, fptr);
    const shape = actuals.shape orelse {
        if (fptr_rank != 0) return emitIntrinsicArgDiagnostic(self, fptr, "Expected SHAPE argument to C_F_POINTER with array FPTR");
        return;
    };
    if (fptr_rank == 0) return emitIntrinsicArgDiagnostic(self, shape, "Unexpected SHAPE argument at (1) to C_F_POINTER with scalar FPTR");
    if (resolve_expr.exprRank(self, shape) != 1) return emitIntrinsicArgDiagnostic(self, shape, "SHAPE argument to C_F_POINTER must be of rank 1");
    const shape_spec = try resolve_expr.exprTypeSpec(self, shape);
    if (shape_spec.lowered_kind != .integer) return emitIntrinsicArgDiagnostic(self, shape, "SHAPE argument to C_F_POINTER must be INTEGER");
}

pub fn checkCFProcPointerCallConstraints(self: *context.Context, args: []const ast.CallArg) anyerror!void {
    const actuals = collectCFPointerActuals(args);
    const cptr = actuals.cptr orelse return;
    const spec = try resolve_expr.exprTypeSpec(self, cptr);
    if (isIsoCBindingDerivedType(self, spec, "c_funptr")) return;
    return emitIntrinsicArgDiagnostic(self, cptr, "Argument CPTR at (1) to C_F_PROCPOINTER shall have the type TYPE(C_FUNPTR).");
}

pub fn isIsoCBindingDerivedType(self: *context.Context, spec: symbols.TypeSpec, expected_name: []const u8) bool {
    if (spec.lowered_kind != .derived) return false;
    const actual_name = spec.derived_type_name orelse return false;
    if (std.ascii.eqlIgnoreCase(actual_name, expected_name)) return true;
    const strict_c_handle =
        std.ascii.eqlIgnoreCase(expected_name, "c_ptr") or
        std.ascii.eqlIgnoreCase(expected_name, "c_funptr");
    if (resolve_symbols.findSymbolIndex(self, actual_name)) |idx| {
        const alias_sym = self.symbols.items[idx];
        if (alias_sym.type_spec.lowered_kind == .derived) {
            if (alias_sym.type_spec.derived_type_name) |canonical_name| {
                if (std.ascii.eqlIgnoreCase(canonical_name, expected_name)) return true;
                if (!strict_c_handle and resolve_symbols.areConcreteDerivedTypesCompatible(self, expected_name, canonical_name)) return true;
            }
        }
    }
    if (isoCBindingAliasMatches(actual_name, expected_name)) return true;
    if (strict_c_handle) return false;
    return resolve_symbols.areConcreteDerivedTypesCompatible(self, expected_name, actual_name);
}

pub fn isoCBindingAliasMatches(actual_name: []const u8, expected_name: []const u8) bool {
    var actual_buf: [128]u8 = undefined;
    var expected_buf: [32]u8 = undefined;
    if (actual_name.len > actual_buf.len or expected_name.len > expected_buf.len) return false;
    for (actual_name, 0..) |ch, i| actual_buf[i] = std.ascii.toLower(ch);
    for (expected_name, 0..) |ch, i| expected_buf[i] = std.ascii.toLower(ch);
    const actual = actual_buf[0..actual_name.len];
    const expected = expected_buf[0..expected_name.len];
    return std.mem.indexOf(u8, actual, expected) != null;
}

fn emitIntrinsicArgDiagnostic(self: *context.Context, expr_node: *ast.Expr, message: []const u8) anyerror {
    return expr_diagnostics.emitExprKindDiagnostic(self, expr_node, .invalid_argument, message);
}

fn exprHasPointerAttribute(self: *context.Context, expr_node: *ast.Expr) bool {
    return expr_attributes.isPointerEntity(self, expr_node);
}
