//! Assignment-context helpers: intrinsic/defined assignment compatibility,
//! character and shape conformance, and pointer-assignment value checks.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const spelling = @import("../spelling.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const static_shapes = @import("static_shapes.zig");
const operators = @import("../resolve_expr/operators.zig");
pub const isHollerithLiteral = operators.isHollerithLiteral;
const procedure_interfaces = @import("procedure_interfaces.zig");
const decl_scan = @import("../decl_scan.zig");
const stmt_diagnostics = @import("diagnostics.zig");
const expr_semantics = @import("expr_semantics.zig");

pub const CheckError = anyerror;

const emitExprConstraint = stmt_diagnostics.emitExprConstraint;

pub fn rejectStaticShapeMismatch(
    self: *context.Context,
    target: *ast.Expr,
    value: *ast.Expr,
) CheckError!void {
    const target_rank = resolve_expr.exprRank(self, target);
    const value_rank = resolve_expr.exprRank(self, value);
    if (value_rank != 0 and target_rank != value_rank) {
        return emitExprConstraint(self, value, "Incompatible ranks");
    }

    const target_shape = static_shapes.staticShapeForExpr(self, target) orelse return;
    const value_shape = static_shapes.staticShapeForExpr(self, value) orelse return;
    if (target_shape.len != value_shape.len) {
        return emitExprConstraint(self, value, "Different shape");
    }
    for (target_shape, value_shape) |expected, actual| {
        if (expected != actual) return emitExprConstraint(self, value, "Different shape");
    }
}

pub fn pointerAssignmentTargetIsAbstractInterfaceName(self: *context.Context, expr: *ast.Expr) bool {
    const name = switch (expr.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    return procedure_interfaces.abstractInterfaceNameBlocksVariableUse(self, name);
}

pub fn dummyArgTypeCompatible(
    self: *context.Context,
    expected: symbols.TypeSpec,
    actual: symbols.TypeSpec,
) bool {
    if (expected.assumed_type) return true;
    if (actual.assumed_type) return false;
    if (expected.polymorphic and expected.derived_type_name == null) {
        return true;
    }
    if (expected.lowered_kind != actual.lowered_kind) return false;
    if (expected.lowered_kind != .derived) return true;

    const expected_name = resolve_symbols.canonicalUseImportedName(self, expected.derived_type_name orelse return false);
    const actual_name = resolve_symbols.canonicalUseImportedName(self, actual.derived_type_name orelse return false);
    if (std.ascii.eqlIgnoreCase(expected_name, actual_name)) return true;
    const expected_iso_family = isoCBindingHandleFamily(expected_name);
    const actual_iso_family = isoCBindingHandleFamily(actual_name);
    if (expected_iso_family != null or actual_iso_family != null) {
        return expected_iso_family != null and actual_iso_family != null and expected_iso_family.? == actual_iso_family.?;
    }
    return if (expected.polymorphic)
        resolve_symbols.isSameOrExtension(self, actual_name, expected_name)
    else
        resolve_symbols.areConcreteDerivedTypesCompatible(self, expected_name, actual_name);
}

fn isoCBindingHandleFamily(name: []const u8) ?enum { c_ptr, c_funptr } {
    var lower_buf: [128]u8 = undefined;
    if (name.len > lower_buf.len) return null;
    for (name, 0..) |ch, i| lower_buf[i] = std.ascii.toLower(ch);
    const lower = lower_buf[0..name.len];
    if (std.mem.indexOf(u8, lower, "c_funptr") != null) return .c_funptr;
    if (std.mem.indexOf(u8, lower, "c_ptr") != null) return .c_ptr;
    return null;
}

pub fn rejectInvalidPolymorphicIntrinsicAssignment(
    self: *context.Context,
    target: *ast.Expr,
    target_spec: symbols.TypeSpec,
    defined_assignment_compatible: bool,
) CheckError!void {
    if (defined_assignment_compatible) return;
    if (target_spec.lowered_kind != .derived or !target_spec.polymorphic) return;
    if (assignmentTargetAllowsPolymorphicIntrinsicAssignment(self, target)) return;
    if (self.current_stmt) |stmt| {
        if (stmt.source_line != 0) {
            self.setDiagnostic(
                stmt.source_line,
                if (stmt.source_column == 0) 1 else stmt.source_column,
                catalog.semantic.invalid_arithmetic_operands.code,
                "Nonallocatable variable must not be polymorphic in intrinsic assignment; check that there is a matching specific subroutine for this type bound generic call",
                stmt.source_text,
            );
        }
    }
    return emitExprConstraint(self, target, "Nonallocatable variable must not be polymorphic in intrinsic assignment");
}

/// Assignment to an allocatable polymorphic variable reallocates the left-hand
/// side, which -fno-realloc-lhs disables (gfortran rejects it at compile time).
pub fn rejectAllocatablePolymorphicAssignment(
    self: *context.Context,
    target: *ast.Expr,
    target_spec: symbols.TypeSpec,
) CheckError!void {
    if (target_spec.lowered_kind != .derived or !target_spec.polymorphic) return;
    const name = switch (target.*) {
        .identifier => |ident| ident,
        else => return,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    if (!self.symbols.items[idx].is_allocatable) return;
    const source = self.sourceForExpr(target) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.realloc_lhs_required.code,
        "Assignment to an allocatable polymorphic variable at (1) requires '-frealloc-lhs'",
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn assignmentTargetAllowsPolymorphicIntrinsicAssignment(
    self: *context.Context,
    target: *ast.Expr,
) bool {
    return switch (target.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_allocatable;
        },
        .component => |comp| blk: {
            if (comp.has_parens) break :blk false;
            const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch break :blk false;
            if (base_spec.lowered_kind != .derived) break :blk false;
            const derived_name = base_spec.derived_type_name orelse break :blk false;
            const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse break :blk false;
            break :blk component.allocatable;
        },
        else => false,
    };
}

pub fn rejectCharacterLiteralAssignmentConversion(
    self: *context.Context,
    value: *ast.Expr,
    target_spec: symbols.TypeSpec,
    value_spec: symbols.TypeSpec,
) CheckError!void {
    if (!self.fbackslash) return;
    if (target_spec.lowered_kind != .character or value_spec.lowered_kind != .character) return;

    const target_kind = target_spec.kind_value orelse 1;
    const value_kind = value_spec.kind_value orelse 1;
    if (target_kind == value_kind) return;
    if (value.* != .literal or value.literal.kind != .string) return;

    const cp = literal_utils.firstBackslashEscapeExceedingCharacterKind(value.literal.text, target_kind) orelse return;
    const source = self.sourceForExpr(value) orelse ast.SourceRef{};
    const message = std.fmt.allocPrint(
        self.arena,
        "Unicode character U+{X} cannot be converted to character kind {d}",
        .{ cp, target_kind },
    ) catch "cannot be converted";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

pub fn rejectMixedCharacterArrayConstructorLengths(
    self: *context.Context,
    value: *ast.Expr,
    target_spec: symbols.TypeSpec,
) CheckError!void {
    if (target_spec.lowered_kind != .character) return;
    if (resolve_expr.exprRank(self, value) == 0) return;
    const ctor = switch (value.*) {
        .array_constructor => |ctor| ctor,
        else => return,
    };
    var expected_len: ?usize = null;
    for (ctor.items) |item| {
        const item_len = characterExprLogicalLen(self, item) orelse return;
        if (expected_len == null) {
            expected_len = item_len;
            continue;
        }
        if (expected_len.? != item_len) {
            return emitExprConstraint(self, value, "Different CHARACTER lengths");
        }
    }
}

fn characterExprLogicalLen(self: *context.Context, expr_node: *ast.Expr) ?usize {
    return switch (expr_node.*) {
        .literal => |lit| switch (lit.kind) {
            .string, .hollerith => literal_utils.literalByteLen(lit),
            else => null,
        },
        else => blk: {
            const spec = resolve_expr.exprTypeSpec(self, expr_node) catch break :blk null;
            if (spec.lowered_kind != .character) break :blk null;
            break :blk switch (spec.char_len_kind) {
                .constant => spec.char_len,
                .none => spec.char_len orelse 1,
                .assumed, .deferred => null,
            };
        },
    };
}

pub fn rejectProcedureNameAssignment(self: *context.Context, target: *ast.Expr) CheckError!void {
    const name = switch (target.*) {
        .identifier => |ident| ident,
        else => return,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.kind != .function and sym.kind != .subroutine) return;
    if (std.ascii.eqlIgnoreCase(name, self.unit.name)) return;
    if (self.unit.result_name) |result_name| {
        if (std.ascii.eqlIgnoreCase(name, result_name)) return;
    }
    const kind_text = if (sym.kind == .function) "Function" else "Subroutine";
    const message = std.fmt.allocPrint(
        self.arena,
        "{s} '{s}' at (1) is not a variable; it is not a VALUE",
        .{ kind_text, name },
    ) catch "is not a variable";
    return emitExprConstraint(self, target, message);
}

/// gfortran accepts assigning a Hollerith constant to a non-character
/// intrinsic target as an extension; the numeric result is implementation
/// defined, so warn instead of rejecting.
pub fn emitHollerithAssignmentWarnings(self: *context.Context, value: *ast.Expr, target_kind: ast.TypeKind) CheckError!void {
    const type_name = switch (target_kind) {
        .integer => "INTEGER",
        .logical => "LOGICAL",
        .real => "REAL",
        .double_precision => "REAL(8)",
        .complex, .complex_double => "COMPLEX",
        else => return,
    };
    const source = self.sourceForExpr(value) orelse ast.SourceRef{};
    const first = std.fmt.allocPrint(
        self.arena,
        "Hollerith constant at (1) converted to {s}",
        .{type_name},
    ) catch "Hollerith constant";
    const second = std.fmt.allocPrint(
        self.arena,
        "Conversion from Hollerith string to {s} has undefined result",
        .{type_name},
    ) catch "Conversion from Hollerith string has undefined result";
    self.setDiagnosticDetailedWithSeverity(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.lexer.invalid_hollerith.code,
        first,
        source.text,
        .warning,
        &.{},
        &.{},
    );
    self.setDiagnosticDetailedWithSeverity(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.lexer.invalid_hollerith.code,
        second,
        source.text,
        .warning,
        &.{},
        &.{},
    );
}

pub fn hollerithWithKindSelector(expr_node: *ast.Expr) bool {
    if (expr_node.* != .literal or expr_node.literal.kind != .hollerith) return false;
    const text = expr_node.literal.text;
    for (text, 0..) |ch, idx| {
        if (ch != 'h' and ch != 'H') continue;
        if (idx == 0) return false;
        return std.mem.indexOfScalar(u8, text[0..idx], '_') != null;
    }
    return false;
}

pub fn rejectVectorSubscriptPointerValue(self: *context.Context, value: *ast.Expr) CheckError!void {
    if (value.* != .call_or_subscript) return;
    const call = value.call_or_subscript;
    const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.dims.len == 0 or call.args.len != sym.dims.len) return;
    for (call.args) |arg| {
        if (resolve_expr.exprRank(self, arg) == 0) continue;
        return emitExprConstraint(self, value, "Array section with vector subscript is invalid in pointer assignment");
    }
}

pub fn rejectCharacterPointerLengthMismatch(self: *context.Context, target: *ast.Expr, value: *ast.Expr) CheckError!void {
    const target_spec = resolve_expr.exprTypeSpec(self, target) catch return;
    if (target_spec.lowered_kind != .character or target_spec.char_len_kind == .deferred) return;
    const target_len = target_spec.char_len orelse characterExprLogicalLen(self, target) orelse return;
    const value_len = pointerValueCharacterLength(self, value) orelse return;
    if (target_len == value_len) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "Unequal character lengths ({d}/{d})",
        .{ target_len, value_len },
    ) catch "Unequal character lengths";
    return emitExprConstraint(self, value, message);
}

/// Character length of a pointer-assignment value. Substring designators do
/// not resolve to a constant TypeSpec, so derive their length from the base
/// symbol length and the constant bounds.
fn pointerValueCharacterLength(self: *context.Context, expr_node: *ast.Expr) ?usize {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch null;
    if (spec) |resolved| {
        if (resolved.lowered_kind == .character and resolved.char_len_kind == .constant) {
            return resolved.char_len;
        }
    }
    return switch (expr_node.*) {
        .substring => |sub| substringLengthFromBounds(self, sub.name, sub.start, sub.end),
        .call_or_subscript => |call| blk: {
            if (call.args.len != 1 or call.args[0].* != .dim_range) break :blk null;
            const range = call.args[0].dim_range;
            break :blk substringLengthFromBounds(self, call.name, range.lower, range.upper);
        },
        else => null,
    };
}

fn substringLengthFromBounds(
    self: *context.Context,
    name: []const u8,
    start: ?*ast.Expr,
    end: ?*ast.Expr,
) ?usize {
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return null;
    const sym = self.symbols.items[idx];
    const base_len = sym.effectiveCharLen() orelse return null;
    const lower = if (start) |expr_node| constantBoundInteger(self, expr_node) orelse return null else 1;
    const upper = if (end) |expr_node| constantBoundInteger(self, expr_node) orelse @as(i64, @intCast(base_len)) else @as(i64, @intCast(base_len));
    if (upper < lower) return 0;
    const length = upper - lower + 1;
    if (length <= 0) return 0;
    return @intCast(length);
}

fn constantBoundInteger(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    const value = resolve_const.evalConst(self, expr_node) catch return null;
    return switch (value orelse return null) {
        .integer => |int_value| int_value,
        else => null,
    };
}

pub fn rejectNullPointerMoldMismatch(self: *context.Context, target: *ast.Expr, value: *ast.Expr) CheckError!void {
    const mold = nullPointerMold(value) orelse return;
    const target_spec = resolve_expr.exprTypeSpec(self, target) catch return;
    const mold_spec = resolve_expr.exprTypeSpec(self, mold) catch return;
    if (!pointerMoldTypeCompatible(self, target_spec, mold_spec)) {
        return emitExprConstraint(self, value, "types in pointer assignment");
    }
    if (resolve_expr.exprRank(self, target) != resolve_expr.exprRank(self, mold)) {
        return emitExprConstraint(self, value, "ranks in pointer assignment");
    }
}

fn nullPointerMold(value: *ast.Expr) ?*ast.Expr {
    return switch (value.*) {
        .call_or_subscript => |call| if (std.ascii.eqlIgnoreCase(call.name, "null") and call.args.len >= 1) call.args[0] else null,
        else => null,
    };
}

pub fn assignmentTargetHasNoImplicitType(self: *context.Context, target: *ast.Expr) bool {
    if (!decl_scan.implicitNoneActive(self)) return false;
    if (target.* != .identifier) return false;
    const idx = resolve_symbols.findSymbolIndex(self, target.identifier) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.type_explicit or sym.storage == .dummy or sym.storage == .common or sym.is_host_associated) return false;
    const source = self.sourceForExpr(target) orelse self.current_source orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        (if (spelling.suggestSymbol(self, target.identifier)) |suggestion|
            std.fmt.allocPrint(self.arena, "Symbol '{s}' at (1) has no IMPLICIT type; did you mean '{s}'?", .{ target.identifier, suggestion }) catch "has no IMPLICIT type"
        else
            std.fmt.allocPrint(self.arena, "Symbol '{s}' at (1) has no IMPLICIT type", .{target.identifier}) catch "has no IMPLICIT type"),
        source.text,
    );
    return true;
}

fn pointerMoldTypeCompatible(self: *context.Context, target: symbols.TypeSpec, mold: symbols.TypeSpec) bool {
    if (!dummyArgTypeCompatible(self, target, mold)) return false;
    if (target.kind_value != null and mold.kind_value != null and target.kind_value.? != mold.kind_value.?) return false;
    return true;
}

pub fn rejectAssignmentLiteralOverflow(
    self: *context.Context,
    target: *ast.Expr,
    value: *ast.Expr,
    target_spec: symbols.TypeSpec,
) !void {
    if (target.* == .identifier and declarationUsesUnsigned(self, target.identifier)) return;
    if (value.* != .literal) {
        if (target_spec.lowered_kind != .integer) return;
        const folded = resolve_const.evalConst(self, value) catch return;
        const number = switch (folded orelse return) {
            .real => |real| real.value,
            else => return,
        };
        if (std.math.isFinite(number)) return;
        const source = self.sourceForExpr(value) orelse ast.SourceRef{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.assignment_type_mismatch.code,
            "Conversion of an Infinity or Not-a-Number at (1) to INTEGER",
            source.text,
        );
        return error.AssignmentTypeMismatch;
    }
    const lit = value.literal;
    if (target_spec.lowered_kind == .integer and lit.kind == .integer) {
        const kind = target_spec.kind_value orelse 4;
        if (kind >= 8) return;
        const parsed = literal_utils.parseInt(lit.text) catch return;
        const bits: u6 = @intCast(kind * 8);
        const limit = std.math.shl(i64, 1, bits - 1);
        if (parsed < -limit or parsed > limit - 1) {
            const source = self.sourceForExpr(value) orelse ast.SourceRef{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Arithmetic overflow converting to INTEGER({d}) at (1)",
                .{kind},
            ) catch "Arithmetic overflow";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.assignment_type_mismatch.code,
                message,
                source.text,
            );
            return error.AssignmentTypeMismatch;
        }
        return;
    }
    if ((target_spec.lowered_kind == .real or target_spec.lowered_kind == .double_precision) and lit.kind == .real) {
        const parsed = literal_utils.parseReal(lit.text) catch return;
        if (std.math.isFinite(parsed.value)) return;
        const source = self.sourceForExpr(value) orelse ast.SourceRef{};
        const message = std.fmt.allocPrint(
            self.arena,
            "Arithmetic overflow converting to REAL({d}) at (1)",
            .{target_spec.kind_value orelse 4},
        ) catch "Arithmetic overflow";
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.assignment_type_mismatch.code,
            message,
            source.text,
        );
        return error.AssignmentTypeMismatch;
    }
}

fn declarationUsesUnsigned(self: *context.Context, name: []const u8) bool {
    for (self.unit.decl_sources) |source| {
        if (source.text.len == 0) continue;
        if (std.ascii.indexOfIgnoreCase(source.text, "unsigned") == null) continue;
        if (std.ascii.indexOfIgnoreCase(source.text, name) == null) continue;
        return true;
    }
    return false;
}
