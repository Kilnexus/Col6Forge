const std = @import("std");
const ast = @import("../../../../input.zig");
const context = @import("../../../codegen/context/mod.zig");
const pointer_misc = @import("pointer_misc.zig");
const whole_array = @import("whole_array.zig");
const len_trim_assign = @import("whole_array/len_trim.zig");
const flatten_mod = @import("flatten/mod.zig");
const character_mod = @import("character.zig");
const common = @import("../../../codegen/common.zig");
const llvm_types = @import("../../../types.zig");
const expr = @import("../../../codegen/expression/mod.zig");
const expr_dispatch = @import("../../../codegen/expression/dispatch/mod.zig");
const complex = @import("../../../codegen/expression/complex.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

pub fn emitAssignment(ctx: *Context, builder: anytype, assign: ast.Assignment) EmitError!void {
    try lowerArraySectionSubstringExpr(ctx, assign.target);
    try lowerArraySectionSubstringExpr(ctx, assign.value);

    if (try emitComplexPartAssignment(ctx, builder, assign)) return;

    // Deferred-length allocatable character targets own their storage, so the
    // assignment reallocates them to the value length before copying.
    if (try character_mod.emitDeferredCharacterAssignment(ctx, builder, assign.target, assign.value)) {
        character_mod.trackCharAssignment(ctx, assign.target, null);
        return;
    }

    if (assign.target.* == .call_or_subscript) {
        const target = assign.target.call_or_subscript;
        const kind = ctx.ref_kinds.get(@as(usize, @intFromPtr(assign.target))) orelse .unknown;
        if (kind == .call) {
            const params = try pointer_misc.extractStatementFunctionParams(ctx, target.args);
            try ctx.addStatementFunction(target.name, params, assign.value);
            return;
        }
    }
    if (assign.target.* == .substring and !whole_array.isArraySectionSubstringTarget(ctx, assign.target.substring)) {
        const target_ptr = try pointer_misc.emitAssignmentTargetPtr(ctx, builder, assign.target);
        const target_len = try character_mod.emitSubstringLenValue(ctx, builder, assign.target.substring);
        try character_mod.storeCharacterValueDynamic(ctx, builder, target_ptr, target_len, assign.value);
        character_mod.trackCharAssignment(ctx, assign.target, null);
        return;
    }
    if (try whole_array.emitDerivedArrayConstructorAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeCharacterArrayActualAssignment(ctx, builder, assign)) {
        character_mod.trackCharAssignment(ctx, assign.target, null);
        return;
    }
    if (try whole_array.emitWholeArrayCopyAssignment(ctx, builder, assign)) return;
    if (try len_trim_assign.emitElementalLenTrimArrayAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeArrayGeneratedAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeArrayRuntimeGeneratedAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeArrayConstructorAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitDirectArrayActualAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeArrayExprAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitProjectedComponentConstructorAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeCharacterArrayScalarAssignment(ctx, builder, assign)) {
        character_mod.trackCharAssignment(ctx, assign.target, null);
        return;
    }
    if (try whole_array.emitCharacterSectionScalarAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitSectionArrayActualAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitSectionScalarAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitProjectedSectionComponentScalarAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitProjectedWholeComponentScalarAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitContiguousSectionWholeArrayCopyAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitContiguousSectionSubstringWholeArrayCopyAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitContiguousSectionScalarAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitContiguousComponentSectionScalarAssignment(ctx, builder, assign)) return;
    if (try whole_array.emitWholeArrayScalarAssignment(ctx, builder, assign)) return;
    if (character_mod.charLenForExpr(ctx, assign.target)) |char_len| {
        const target_ptr = try pointer_misc.emitAssignmentTargetPtr(ctx, builder, assign.target);
        if (assign.value.* == .substring and character_mod.charLenForExpr(ctx, assign.value) == null) {
            const target_len = character_mod.constI32(ctx, @intCast(char_len));
            try character_mod.storeCharacterValueDynamic(ctx, builder, target_ptr, target_len, assign.value);
        } else {
            try character_mod.storeCharacterValue(ctx, builder, target_ptr, char_len, assign.value);
        }
        const const_value = try character_mod.evalCharConst(ctx, assign.value, char_len);
        character_mod.trackCharAssignment(ctx, assign.target, const_value);
        return;
    }
    if (try expr_dispatch.emitCharacterLenValue(ctx, builder, assign.target)) |target_len| {
        const target_ptr = try pointer_misc.emitAssignmentTargetPtr(ctx, builder, assign.target);
        try character_mod.storeCharacterValueDynamic(ctx, builder, target_ptr, target_len, assign.value);
        character_mod.trackCharAssignment(ctx, assign.target, null);
        return;
    }
    const target_ptr = try pointer_misc.emitAssignmentTargetPtr(ctx, builder, assign.target);
    const value = try expr.emitExpr(ctx, builder, assign.value);
    const target_ty = try assignmentTargetIRType(ctx, assign.target);
    const coerced = try expr.coerce(ctx, builder, value, target_ty);
    const narrowed = try narrowUnsignedTarget(ctx, builder, coerced, assign.target);
    try builder.store(narrowed, target_ptr);
}

fn narrowUnsignedTarget(ctx: *Context, builder: anytype, value: ValueRef, target: *ast.Expr) EmitError!ValueRef {
    if (target.* != .identifier) return value;
    const sym = ctx.findSymbol(target.identifier) orelse return value;
    if (!sym.type_spec.unsigned or sym.type_spec.lowered_kind != .integer) return value;
    const kind_value = sym.type_spec.kind_value orelse return value;
    if (kind_value >= 4 or (value.ty != .i32 and value.ty != .i64)) return value;
    const bits: u6 = if (kind_value <= 1) 8 else if (kind_value == 2) 16 else 32;
    const mask: i64 = (@as(i64, 1) << bits) - 1;
    const mask_name = try ctx.intLiteral(mask);
    const narrowed_name = try ctx.nextTemp();
    try builder.binary(narrowed_name, "and", value.ty, value, .{ .name = mask_name, .ty = value.ty, .is_ptr = false });
    return .{ .name = narrowed_name, .ty = value.ty, .is_ptr = false };
}

fn emitComplexPartAssignment(ctx: *Context, builder: anytype, assign: ast.Assignment) EmitError!bool {
    if (assign.target.* != .component) return false;
    const target = assign.target.component;
    if (target.has_parens or target.args.len != 0) return false;
    const is_imag = std.ascii.eqlIgnoreCase(target.name, "im");
    if (!is_imag and !std.ascii.eqlIgnoreCase(target.name, "re")) return false;

    const current = try expr.emitExpr(ctx, builder, target.base);
    if (!complex.isComplexType(current.ty)) return false;
    const elem_ty = complex.complexElemType(current.ty) orelse return error.UnsupportedComplexType;
    var replacement = try expr.emitExpr(ctx, builder, assign.value);
    if (replacement.ty != elem_ty) replacement = try expr.coerce(ctx, builder, replacement, elem_ty);
    const preserved = try complex.extractComplex(ctx, builder, current, if (is_imag) 0 else 1);
    const updated = if (is_imag)
        try complex.buildComplex(ctx, builder, preserved, replacement, current.ty)
    else
        try complex.buildComplex(ctx, builder, replacement, preserved, current.ty);
    try builder.store(updated, try expr.emitLValue(ctx, builder, target.base));
    return true;
}

pub fn emitPointerAssignment(ctx: *Context, builder: anytype, assign: ast.PointerAssignment) EmitError!void {
    return pointer_misc.emitPointerAssignment(ctx, builder, assign);
}

pub fn emitNullify(ctx: *Context, builder: anytype, stmt: ast.NullifyStmt) EmitError!void {
    return pointer_misc.emitNullify(ctx, builder, stmt);
}

pub fn emitAssignLabel(ctx: *Context, builder: anytype, assign: ast.AssignLabelStmt) EmitError!void {
    return pointer_misc.emitAssignLabel(ctx, builder, assign);
}

pub fn flattenArrayValuedExprItems(ctx: *Context, expr_node: *ast.Expr) EmitError!?[]const *ast.Expr {
    return flatten_mod.flattenArrayValuedExprItems(ctx, expr_node);
}

pub fn emitLinearFillLoop(
    ctx: *Context,
    builder: anytype,
    base_ptr: ValueRef,
    elem_ty: @import("../../../../ir.zig").IRType,
    count: ValueRef,
    value: ValueRef,
) EmitError!void {
    return whole_array.emitLinearFillLoop(ctx, builder, base_ptr, elem_ty, count, value);
}

pub fn evalCharConst(ctx: *Context, value: *ast.Expr, target_len: usize) !?[]const u8 {
    return character_mod.evalCharConst(ctx, value, target_len);
}

pub fn trackCharAssignment(ctx: *Context, target: *ast.Expr, value: ?[]const u8) void {
    return character_mod.trackCharAssignment(ctx, target, value);
}

pub fn targetExprSymbol(ctx: *Context, expr_node: *ast.Expr) ?ast.sema.Symbol {
    return pointer_misc.targetExprSymbol(ctx, expr_node);
}

pub fn storeCharacterValue(ctx: *Context, builder: anytype, target_ptr: ValueRef, char_len: usize, value_expr: *ast.Expr) EmitError!void {
    return character_mod.storeCharacterValue(ctx, builder, target_ptr, char_len, value_expr);
}

pub fn constI64(ctx: *Context, value: i64) ValueRef {
    return character_mod.constI64(ctx, value);
}

pub fn charLenForExpr(ctx: *Context, expr_node: *ast.Expr) ?usize {
    return character_mod.charLenForExpr(ctx, expr_node);
}

fn assignmentTargetIRType(ctx: *Context, target: *ast.Expr) EmitError!@import("../../../../ir.zig").IRType {
    if (pointer_misc.targetExprSymbol(ctx, target)) |sym| {
        return common.symbolElementIRType(sym, ctx.options.target_layout);
    }
    if (target.* == .component) {
        const comp = target.component;
        const base_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
        const component = ctx.lookupDerivedComponentLayout(base_name, comp.name) orelse return error.UnknownSymbol;
        if (!component.procedure and (component.pointer or component.allocatable)) {
            return if (component.type_spec.lowered_kind == .logical)
                llvm_types.defaultIntegerType(ctx.options.target_layout)
            else
                ctx.typeForTypeSpec(component.type_spec);
        }
    }
    return expr.exprType(ctx, target);
}

fn lowerArraySectionSubstringExpr(ctx: *Context, expr_node: *ast.Expr) EmitError!void {
    switch (expr_node.*) {
        .array_constructor => {},
        .call_or_subscript => |call| for (call.args) |arg| try lowerArraySectionSubstringExpr(ctx, arg),
        .component => |comp| {
            try lowerArraySectionSubstringExpr(ctx, comp.base);
            for (comp.args) |arg| try lowerArraySectionSubstringExpr(ctx, arg);
        },
        .dim_range => |range| {
            if (range.lower) |lower| try lowerArraySectionSubstringExpr(ctx, lower);
            try lowerArraySectionSubstringExpr(ctx, range.upper);
            if (range.stride) |stride| try lowerArraySectionSubstringExpr(ctx, stride);
        },
        .unary => |un| try lowerArraySectionSubstringExpr(ctx, un.expr),
        .binary => |bin| {
            try lowerArraySectionSubstringExpr(ctx, bin.left);
            try lowerArraySectionSubstringExpr(ctx, bin.right);
        },
        .complex_literal => |lit| {
            try lowerArraySectionSubstringExpr(ctx, lit.real);
            try lowerArraySectionSubstringExpr(ctx, lit.imag);
        },
        .implied_do => |implied| {
            for (implied.items) |item| try lowerArraySectionSubstringExpr(ctx, item);
            try lowerArraySectionSubstringExpr(ctx, implied.start);
            try lowerArraySectionSubstringExpr(ctx, implied.end);
            if (implied.step) |step| try lowerArraySectionSubstringExpr(ctx, step);
        },
        .substring => |sub| {
            for (sub.args) |arg| try lowerArraySectionSubstringExpr(ctx, arg);
            if (sub.start) |start| try lowerArraySectionSubstringExpr(ctx, start);
            if (sub.end) |end| try lowerArraySectionSubstringExpr(ctx, end);
            if (!whole_array.isArraySectionSubstringTarget(ctx, sub)) return;
            const sym = ctx.findSymbol(sub.name) orelse return;
            if (sym.dims.len != 1) return;

            const upper_expr = if (sub.end) |end_expr|
                end_expr
            else blk: {
                const assumed = try ctx.allocator.create(ast.Expr);
                assumed.* = .{ .literal = .{
                    .kind = .assumed_size,
                    .text = "*",
                } };
                break :blk assumed;
            };

            const range = try ctx.allocator.create(ast.Expr);
            range.* = .{ .dim_range = .{
                .lower = sub.start,
                .upper = upper_expr,
                .stride = null,
                .assumed_shape = sub.end == null,
            } };
            const args = try ctx.allocator.alloc(*ast.Expr, 1);
            args[0] = range;

            expr_node.* = .{ .call_or_subscript = .{
                .name = sub.name,
                .args = args,
            } };
            try ctx.ref_kinds.put(@as(usize, @intFromPtr(expr_node)), .subscript);
        },
        else => {},
    }
}
