const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const constants = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const expr_diagnostics = @import("../expr_diagnostics.zig");
const actual_keywords = @import("actual_keywords.zig");

pub const CheckError = anyerror;

pub fn checkMaxMinDimArgs(self: *context.Context, name: []const u8, args: []*ast.Expr) CheckError!void {
    if (!isMaxMinDimIntrinsic(name) or args.len < 2) return;
    const dim_arg = args[1];
    if (isNonDimKeywordActual(self, name, dim_arg)) return;
    if (exprIsOptionalDummy(self, dim_arg)) {
        return expr_diagnostics.emitExprKindDiagnostic(self, dim_arg, .assignment_mismatch, "must not be OPTIONAL");
    }
    if (resolve_expr.exprRank(self, dim_arg) != 0) {
        return expr_diagnostics.emitExprKindDiagnostic(self, dim_arg, .assignment_mismatch, "must be a scalar");
    }
    const dim_spec = try resolve_expr.exprTypeSpec(self, dim_arg);
    if (dim_spec.lowered_kind != .integer) {
        return expr_diagnostics.emitExprKindDiagnostic(self, dim_arg, .assignment_mismatch, "must be INTEGER");
    }
    const value = (try constants.evalConst(self, dim_arg)) orelse return;
    const dim = switch (value) {
        .integer => |int| int,
        else => return,
    };
    const rank = resolve_expr.exprRank(self, args[0]);
    if (dim < 1 or dim > rank) {
        return expr_diagnostics.emitExprKindDiagnostic(self, dim_arg, .assignment_mismatch, "is not a valid dimension index");
    }
}

fn isMaxMinDimIntrinsic(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "maxloc") or
        std.ascii.eqlIgnoreCase(name, "minloc") or
        std.ascii.eqlIgnoreCase(name, "maxval") or
        std.ascii.eqlIgnoreCase(name, "minval");
}

fn isNonDimKeywordActual(self: *context.Context, intrinsic_name: []const u8, arg: *ast.Expr) bool {
    if (actual_keywords.exprHasOwnKeyword(self, arg, "dim")) return false;
    if (actual_keywords.exprHasOwnKeyword(self, arg, "mask")) return true;
    if (actual_keywords.exprHasOwnKeyword(self, arg, "kind")) return true;
    if (actual_keywords.exprHasOwnKeyword(self, arg, "back")) return true;
    // MAXLOC/MINLOC accept MASK as the second positional argument. Its
    // declared type is LOGICAL whereas DIM is always INTEGER, so the type
    // alone distinguishes the two, whether or not the dummy is OPTIONAL.
    if (isMaxLocMinLocIntrinsic(intrinsic_name)) {
        if (resolve_expr.exprTypeSpec(self, arg)) |spec| {
            if (spec.lowered_kind == .logical) return true;
        } else |_| {}
    }
    const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
    if (!actual_keywords.sourceHasKeywordAssignment(source.text, "mask")) return false;
    const spec = resolve_expr.exprTypeSpec(self, arg) catch return false;
    if (spec.lowered_kind == .logical) return true;
    return false;
}

fn isMaxLocMinLocIntrinsic(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "maxloc") or std.ascii.eqlIgnoreCase(name, "minloc");
}

fn exprIsOptionalDummy(self: *context.Context, expr: *ast.Expr) bool {
    const name = switch (expr.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    if (self.symbols.items[idx].storage != .dummy) return false;
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.optional) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .optional => |optional_decl| {
                for (optional_decl.names) |opt_name| {
                    if (std.ascii.eqlIgnoreCase(opt_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}
