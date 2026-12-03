const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const literal_utils = @import("../evaluator/literals.zig");
const context = @import("context.zig");
const resolve_expr = @import("resolve_expr.zig");
const symbols_mod = @import("resolve_symbols.zig");

pub fn validate(self: *context.Context, target_name: []const u8, expr: *ast.Expr) !void {
    const idx = symbols_mod.findSymbolIndex(self, target_name) orelse return;
    const target = self.symbols.items[idx];
    return validateKnownType(self, target.type_spec, target.dims.len, expr);
}

pub fn validateKnownType(
    self: *context.Context,
    target_spec: symbols.TypeSpec,
    target_rank: usize,
    init_expr: ?*ast.Expr,
) !void {
    const expr = init_expr orelse return;
    const actual_spec = authoritativeInitializerTypeSpec(self, expr) orelse return;
    const actual_rank = resolve_expr.exprRank(self, expr);
    const message: []const u8 = if ((target_rank == 0 and actual_rank != 0) or
        (target_rank != 0 and actual_rank != 0 and target_rank != actual_rank))
        "Incompatible ranks in initialization"
    else blk: {
        if (typesCompatible(target_spec, actual_spec, expr)) return;
        const actual_label = try typeLabel(self, actual_spec);
        const target_label = try typeLabel(self, target_spec);
        break :blk try std.fmt.allocPrint(self.arena, "Cannot convert {s} to {s}", .{ actual_label, target_label });
    };
    const source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn authoritativeInitializerTypeSpec(self: *context.Context, expr: *ast.Expr) ?symbols.TypeSpec {
    return switch (expr.*) {
        .literal, .complex_literal => resolve_expr.exprTypeSpec(self, expr) catch null,
        .call_or_subscript => |call| blk: {
            const derived = symbols_mod.lookupDerivedType(self, call.name) orelse break :blk null;
            break :blk symbols.TypeSpec.fromDerived(derived.name);
        },
        .array_constructor => |ctor| blk: {
            if (ctor.type_spec != null) break :blk resolve_expr.exprTypeSpec(self, expr) catch null;
            if (ctor.items.len == 0) break :blk null;
            break :blk authoritativeInitializerTypeSpec(self, ctor.items[0]);
        },
        .unary => |unary| authoritativeInitializerTypeSpec(self, unary.expr),
        else => null,
    };
}

fn typesCompatible(target: symbols.TypeSpec, actual: symbols.TypeSpec, expr: *const ast.Expr) bool {
    if (isLegacyLiteral(expr)) return true;
    if (target.lowered_kind == actual.lowered_kind) {
        if (target.lowered_kind != .derived) return true;
        const target_name = target.derived_type_name orelse return target.polymorphic or target.assumed_type;
        const actual_name = actual.derived_type_name orelse return false;
        return std.ascii.eqlIgnoreCase(target_name, actual_name);
    }
    if (isNumeric(target.lowered_kind) and isNumeric(actual.lowered_kind)) return true;
    return (target.lowered_kind == .logical and actual.lowered_kind == .integer) or
        (target.lowered_kind == .integer and actual.lowered_kind == .logical);
}

fn isLegacyLiteral(expr: *const ast.Expr) bool {
    if (expr.* != .literal) return false;
    const lit = expr.literal;
    return lit.kind == .hollerith or
        (lit.kind == .string and literal_utils.parseBozDigits(lit.text) != null);
}

fn isNumeric(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision, .complex, .complex_double => true,
        else => false,
    };
}

fn typeLabel(self: *context.Context, spec: symbols.TypeSpec) ![]const u8 {
    return switch (spec.lowered_kind) {
        .character => try std.fmt.allocPrint(self.arena, "CHARACTER({d})", .{spec.char_len orelse 1}),
        .derived => if (spec.derived_type_name) |name|
            try std.fmt.allocPrint(self.arena, "TYPE({s})", .{name})
        else
            "TYPE",
        .integer => try kindLabel(self, "INTEGER", spec.kind_value),
        .logical => try kindLabel(self, "LOGICAL", spec.kind_value),
        .real => try kindLabel(self, "REAL", spec.kind_value),
        .double_precision => "REAL(8)",
        .complex => try kindLabel(self, "COMPLEX", spec.kind_value),
        .complex_double => "COMPLEX(8)",
    };
}

fn kindLabel(self: *context.Context, name: []const u8, kind_value: ?i64) ![]const u8 {
    const default_kind: i64 = @intCast(@max(self.target_layout.default_integer_bits, 32) / 8);
    return std.fmt.allocPrint(self.arena, "{s}({d})", .{ name, kind_value orelse default_kind });
}
