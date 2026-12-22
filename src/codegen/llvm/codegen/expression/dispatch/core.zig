const std = @import("std");
const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const common = @import("../../common.zig");
const context = @import("../../context/mod.zig");
const const_eval = @import("../../context/support/const_eval.zig");
const utils = @import("../../utils.zig");
const use_association = @import("../../../../../common/use_association.zig");

const binary = @import("../binary.zig");
const call = @import("../call/mod.zig");
const casting = @import("../casting.zig");
const complex = @import("../complex.zig");
const intrinsics = @import("../intrinsics/mod.zig");
const memory = @import("../memory.zig");

const character = @import("character.zig");
const structure_constructor = @import("core_structure_constructor.zig");
const defined_operators = @import("defined_operators.zig");
const identifier = @import("identifier.zig");
const resolution = @import("resolution.zig");
const shared = @import("shared.zig");

const Expr = shared.Expr;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

const emitProcedureComponentCall = structure_constructor.emitProcedureComponentCall;
const isStructureConstructorCall = structure_constructor.isStructureConstructorCall;
const emitStructureConstructor = structure_constructor.emitStructureConstructor;
const emitStructureConstructorByTypeName = structure_constructor.emitStructureConstructorByTypeName;

pub const emitStructureConstructorComponentStore = structure_constructor.emitStructureConstructorComponentStore;
pub const storeStructureConstructorDescriptorSlot = structure_constructor.storeStructureConstructorDescriptorSlot;
pub const constI64 = structure_constructor.constI64;

pub fn emitLValue(ctx: *Context, builder: anytype, expr: *Expr) !ValueRef {
    const prev_source = ctx.current_source;
    ctx.setCurrentSource(ctx.sourceForExpr(expr));
    defer ctx.setCurrentSource(prev_source);
    switch (expr.*) {
        .identifier => |name| {
            return ctx.getPointer(name);
        },
        .array_constructor => return error.InvalidAssignmentTarget,
        .call_or_subscript => |call_or_sub| {
            var kind = ctx.ref_kinds.get(@as(usize, @intFromPtr(expr))) orelse .unknown;
            if (kind == .unknown) {
                if (ctx.findSymbol(call_or_sub.name)) |sym| {
                    if (sym.dims.len > 0) {
                        kind = .subscript;
                    } else if (sym.is_external or sym.is_intrinsic or sym.kind == .function) {
                        kind = .call;
                    }
                }
            }
            if (kind == .subscript) {
                return memory.emitSubscriptPtr(ctx, builder, call_or_sub);
            }
            return error.InvalidAssignmentTarget;
        },
        .substring => {
            const plan = (try character.emitCharacterValuePlan(ctx, builder, expr)) orelse return error.UnsupportedSubstring;
            return plan.ptr;
        },
        .component => |comp| {
            return memory.emitComponentPtr(ctx, builder, comp);
        },
        .implied_do => return error.InvalidAssignmentTarget,
        else => return error.InvalidAssignmentTarget,
    }
}

pub fn emitExpr(ctx: *Context, builder: anytype, expr: *Expr) EmitError!ValueRef {
    const source = ctx.sourceForExpr(expr);
    return emitExprImpl(ctx, builder, expr, ctx.stmt_func_stack.items.len) catch |err| {
        if (!ctx.hasDiagnostic()) {
            if (source) |src| ctx.setDiagnosticFromSource(src, err);
        }
        return err;
    };
}

/// The ISO_C_BINDING functions whose names resolve to a module interface but
/// still have a direct lowering.
fn isModuleBoundInteropIntrinsic(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "c_loc") or
        std.ascii.eqlIgnoreCase(name, "c_funloc") or
        std.ascii.eqlIgnoreCase(name, "c_associated") or
        std.ascii.eqlIgnoreCase(name, "c_sizeof");
}
/// A USE association may rename an iso_c_binding function (`use iso_c_binding,
/// only: bar => c_sizeof`); the alias still names the intrinsic.
fn useAssociatedInteropIntrinsicName(ctx: *Context, name: []const u8) ?[]const u8 {
    var targets = use_association.targetIterator(ctx.unit.use_imports, name);
    while (targets.next()) |target| {
        if (!std.ascii.eqlIgnoreCase(target.module_name, "iso_c_binding")) continue;
        if (isModuleBoundInteropIntrinsic(target.remote_name)) return target.remote_name;
    }
    return null;
}
/// True when a procedure with this Fortran name is defined in the unit being
/// emitted (contained, host, or module-owned), which shadows an intrinsic of the
/// same name.
fn isLocalProcedureDefinition(ctx: *Context, name: []const u8) bool {
    if (ctx.defined.contains(name)) return true;
    var it = ctx.defined.iterator();
    while (it.next()) |entry| {
        const key = entry.key_ptr.*;
        if (key.len <= name.len) continue;
        const suffix = key[key.len - name.len ..];
        if (!std.ascii.eqlIgnoreCase(suffix, name)) continue;
        const prefix = key[0 .. key.len - name.len];
        if (std.mem.endsWith(u8, prefix, "__") or std.mem.endsWith(u8, prefix, "_")) return true;
    }
    return false;
}
fn canFallbackToIntrinsicCall(sym: ast.sema.Symbol) bool {
    return sym.dims.len == 0 and
        !sym.is_external and
        !sym.is_intrinsic and
        sym.kind == .variable;
}

fn emitExprImpl(ctx: *Context, builder: anytype, expr: *Expr, subst_depth: usize) EmitError!ValueRef {
    const prev_source = ctx.current_source;
    ctx.setCurrentSource(ctx.sourceForExpr(expr));
    defer ctx.setCurrentSource(prev_source);
    switch (expr.*) {
        .identifier => |name| {
            if (subst_depth > 0) {
                var depth = subst_depth;
                while (depth > 0) {
                    depth -= 1;
                    const subst = ctx.stmt_func_stack.items[depth];
                    if (shared.findParamIndex(subst.params, name)) |idx| {
                        return emitExprImpl(ctx, builder, subst.actuals[idx], depth);
                    }
                }
            }
            const sym = ctx.findSymbol(name) orelse {
                if (common.isIsoCNullPointerName(name) or common.isIsoCNullFunPointerName(name)) {
                    return .{ .name = "null", .ty = .ptr, .is_ptr = false };
                }
                return error.UnknownSymbol;
            };
            return identifier.emitResolved(ctx, builder, name, sym);
        },
        .array_constructor => return error.UnsupportedArrayConstructor,
        .literal => |lit| {
            return casting.emitLiteral(ctx, builder, lit);
        },
        .component => |comp| {
            if (emitPseudoComponentExpr(ctx, builder, comp, subst_depth)) |value| {
                return value;
            } else |err| switch (err) {
                error.NotPseudoComponent => {},
                else => return err,
            }
            const base_type_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
            if (ctx.lookupDerivedComponentLayout(base_type_name, comp.name)) |component| {
                if (!comp.has_parens and comp.args.len == 0 and component.dims.len == 0) {
                    if (const_eval.componentConstValue(ctx, comp.base, comp.name)) |value| {
                        return casting.emitConstTyped(ctx, builder, value, component.type_spec.lowered_kind);
                    }
                }
                if (component.procedure) {
                    if (comp.has_parens) return emitProcedureComponentCall(ctx, builder, comp, component);
                    if (comp.args.len != 0) return error.InvalidSubscript;
                    const ptr = try memory.emitComponentStoragePtr(ctx, builder, comp);
                    const tmp = try ctx.nextTemp();
                    try builder.load(tmp, .ptr, ptr);
                    return .{ .name = tmp, .ty = .ptr, .is_ptr = false };
                }
                const ptr = try memory.emitComponentPtr(ctx, builder, comp);
                const ty = try ctx.componentIRType(comp);
                if (component.pointer) {
                    if (component.dims.len == 0 and component.type_spec.lowered_kind != .character and component.type_spec.lowered_kind != .derived) {
                        const data_ptr = try memory.emitLoadedComponentDataPtr(ctx, builder, comp);
                        return identifier.emitScalarPointeeValue(ctx, builder, data_ptr, component.type_spec.lowered_kind);
                    }
                    const tmp = try ctx.nextTemp();
                    try builder.load(tmp, .ptr, ptr);
                    return .{ .name = tmp, .ty = .ptr, .is_ptr = false };
                }
                if (ty == .ptr) return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
                const tmp = try ctx.nextTemp();
                try builder.load(tmp, ty, ptr);
                return .{ .name = tmp, .ty = ty, .is_ptr = false };
            }
            if (comp.has_parens) {
                return emitTypeBoundProcedureCall(ctx, builder, comp);
            }
            return error.UnknownSymbol;
        },
        .complex_literal => |lit| {
            var real_val = try emitExprImpl(ctx, builder, lit.real, subst_depth);
            var imag_val = try emitExprImpl(ctx, builder, lit.imag, subst_depth);
            const elem_ty: ir.IRType = if (real_val.ty == .f64 or imag_val.ty == .f64) .f64 else .f32;
            if (real_val.ty != elem_ty) real_val = try casting.coerce(ctx, builder, real_val, elem_ty);
            if (imag_val.ty != elem_ty) imag_val = try casting.coerce(ctx, builder, imag_val, elem_ty);
            const complex_ty: ir.IRType = if (elem_ty == .f64) .complex_f64 else .complex_f32;
            return complex.buildComplex(ctx, builder, real_val, imag_val, complex_ty);
        },
        .unary => |un| {
            // Defined unary operators apply to PLUS/MINUS/NOT alike.
            if (try defined_operators.emitDefinedUnaryOperatorExprCall(ctx, builder, expr, un)) |value| {
                return value;
            }
            const inner = try emitExprImpl(ctx, builder, un.expr, subst_depth);
            switch (un.op) {
                .plus => return inner,
                .minus => {
                    if (complex.isComplexType(inner.ty)) {
                        return complex.emitComplexNegate(ctx, builder, inner);
                    }
                    const zero = utils.zeroValue(inner.ty);
                    return binary.emitBinary(ctx, builder, .sub, zero, inner);
                },
                .not => {
                    if (inner.ty != .i1) return error.UnsupportedLogicalOp;
                    const tmp = try ctx.nextTemp();
                    try builder.xorI1(tmp, inner);
                    return .{ .name = tmp, .ty = .i1, .is_ptr = false };
                },
            }
        },
        .binary => |bin| {
            if (try defined_operators.emitDefinedBinaryOperatorExprCall(ctx, builder, bin)) |value| {
                return value;
            }
            if (bin.op == .eq or bin.op == .ne or bin.op == .lt or bin.op == .le or bin.op == .gt or bin.op == .ge) {
                if (try character.emitCharacterValuePlanImpl(ctx, builder, bin.left, subst_depth)) |lhs_char| {
                    if (try character.emitCharacterValuePlanImpl(ctx, builder, bin.right, subst_depth)) |rhs_char| {
                        return character.emitCharCompare(ctx, builder, bin.op, lhs_char, rhs_char);
                    }
                }
            }
            if (bin.op == .concat) {
                const plan = (try character.emitCharacterValuePlanImpl(ctx, builder, expr, subst_depth)) orelse return error.UnsupportedConcat;
                return .{ .name = plan.ptr.name, .ty = .ptr, .is_ptr = false };
            }
            const lhs = try emitExprImpl(ctx, builder, bin.left, subst_depth);
            const rhs = if (try emitNegativeZeroLiteral(ctx, bin.right)) |negative_zero|
                negative_zero
            else
                try emitExprImpl(ctx, builder, bin.right, subst_depth);
            return binary.emitBinary(ctx, builder, bin.op, lhs, rhs);
        },
        .call_or_subscript => |call_or_sub| {
            if (call_or_sub.args.len == 0 and std.ascii.eqlIgnoreCase(call_or_sub.name, "null")) {
                return .{ .name = "null", .ty = .ptr, .is_ptr = false };
            }
            const sym = ctx.findSymbol(call_or_sub.name) orelse {
                if (ctx.lookupKnownProcedureSig(call_or_sub.name) == null and ctx.findDerivedTypeLayout(call_or_sub.name) != null) {
                    return emitStructureConstructorByTypeName(ctx, builder, call_or_sub, call_or_sub.name);
                }
                return intrinsics.emitIntrinsicCall(ctx, builder, call_or_sub.name, call_or_sub.args) catch |err| switch (err) {
                    error.UnknownIntrinsic => error.UnknownSymbol,
                    else => err,
                };
            };
            if (sym.kind == .parameter) {
                if (sym.const_value) |cv| {
                    return casting.emitConstTyped(ctx, builder, cv, sym.loweredKind());
                }
            }
            var kind = ctx.ref_kinds.get(@as(usize, @intFromPtr(expr))) orelse .unknown;
            if (kind == .unknown) {
                if (sym.dims.len > 0) {
                    kind = .subscript;
                } else if (sym.is_external or sym.is_intrinsic or sym.kind == .function) {
                    kind = .call;
                }
            }
            if (kind == .subscript) {
                const ptr = try memory.emitSubscriptPtr(ctx, builder, call_or_sub);
                if (sym.isCharacter()) {
                    return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
                }
                const ty = ctx.typeFromKind(sym.loweredKind());
                const load_ty = common.symbolElementIRType(sym, ctx.options.target_layout);
                const tmp = try ctx.nextTemp();
                try builder.load(tmp, load_ty, ptr);
                var value = ValueRef{ .name = tmp, .ty = load_ty, .is_ptr = false };
                if (sym.loweredKind() == .logical) {
                    value = try casting.coerce(ctx, builder, value, ty);
                }
                return value;
            }
            if (kind == .unknown and canFallbackToIntrinsicCall(sym)) {
                if (intrinsics.emitIntrinsicCall(ctx, builder, call_or_sub.name, call_or_sub.args)) |value| {
                    return value;
                } else |err| switch (err) {
                    error.UnknownIntrinsic => {},
                    else => return err,
                }
            }
            if (kind != .call) return error.AmbiguousCallOrSubscript;
            const known_proc_sig = ctx.lookupKnownProcedureSig(call_or_sub.name);
            if (known_proc_sig) |proc_sig| {
                if (proc_sig.result_rank != 0) return error.UnsupportedArrayActual;
            }
            if (isStructureConstructorCall(ctx, sym, call_or_sub)) {
                return emitStructureConstructor(ctx, builder, call_or_sub, sym);
            }
            if (ctx.getStatementFunction(call_or_sub.name)) |def| {
                return emitStatementFunctionCall(ctx, builder, call_or_sub.name, def, call_or_sub.args);
            }
            if (!sym.is_intrinsic) {
                if (resolution.resolveGenericCallTarget(ctx, call_or_sub.name, call_or_sub.args)) |resolved_generic| {
                    const result_spec = resolved_generic.sig.result_type_spec;
                    const ret_ty: ir.IRType = if (resolved_generic.sig.is_pointer)
                        .ptr
                    else if (result_spec) |spec|
                        (if (spec.lowered_kind == .derived or spec.lowered_kind == .character) .ptr else ctx.typeFromKind(spec.lowered_kind))
                    else
                        ctx.typeFromKind(sym.loweredKind());
                    if (result_spec != null and result_spec.?.lowered_kind == .character) {
                        const result_len = result_spec.?.char_len orelse 1;
                        const fn_name = try resolution.ensureExternalDeclForResolvedCall(ctx, resolved_generic.lookup_name, resolved_generic.ir_name, .void, call_or_sub.args, true);
                        const ptr = try call.emitCharacterCall(ctx, builder, fn_name, result_len, call_or_sub.args);
                        return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
                    }
                    const fn_name = try resolution.ensureExternalDeclForResolvedCall(ctx, resolved_generic.lookup_name, resolved_generic.ir_name, ret_ty, call_or_sub.args, false);
                    return call.emitCall(ctx, builder, fn_name, ret_ty, call_or_sub.args, false);
                }
            }
            if (sym.is_intrinsic) {
                return intrinsics.emitIntrinsicCall(ctx, builder, call_or_sub.name, call_or_sub.args);
            }
            // An intrinsic that USE association bound to a module interface
            // (iso_c_binding's C_LOC and friends) is still the intrinsic: there is
            // no Fortran body here to call.
            const interop_name: ?[]const u8 = if (isModuleBoundInteropIntrinsic(call_or_sub.name))
                call_or_sub.name
            else
                useAssociatedInteropIntrinsicName(ctx, call_or_sub.name);
            if (!sym.is_intrinsic and kind == .call and interop_name != null and
                !isLocalProcedureDefinition(ctx, call_or_sub.name))
            {
                if (intrinsics.emitIntrinsicCall(ctx, builder, interop_name.?, call_or_sub.args)) |value| {
                    return value;
                } else |err| switch (err) {
                    error.UnknownIntrinsic => {},
                    else => return err,
                }
            }
            const ret_ty: ir.IRType = if (known_proc_sig) |proc_sig|
                switch (proc_sig.kind) {
                    .function => blk: {
                        if (proc_sig.is_pointer or proc_sig.result_rank != 0 or proc_sig.result_allocatable) break :blk .ptr;
                        if (proc_sig.result_type_spec) |spec| {
                            break :blk if (spec.lowered_kind == .derived or spec.lowered_kind == .character) .ptr else ctx.typeFromKind(spec.lowered_kind);
                        }
                        break :blk ctx.typeFromKind(sym.loweredKind());
                    },
                    else => .void,
                }
            else if (sym.kind == .function and sym.is_pointer)
                .ptr
            else
                ctx.typeFromKind(sym.loweredKind());
            const is_character_function = if (known_proc_sig) |proc_sig|
                proc_sig.kind == .function and proc_sig.result_type_spec != null and proc_sig.result_type_spec.?.lowered_kind == .character
            else
                sym.kind == .function and sym.isCharacter();
            if (is_character_function) {
                const plan = (try character.emitCharacterValuePlanImpl(ctx, builder, expr, subst_depth)) orelse return error.NonConstantCharacterLength;
                return .{ .name = plan.ptr.name, .ty = .ptr, .is_ptr = false };
            }
            if (try call.callableProcedurePointer(ctx, builder, call_or_sub.name, sym)) |fn_ptr| {
                return call.emitIndirectCall(ctx, builder, fn_ptr, ret_ty, call_or_sub.args, false);
            }
            const fn_name = try resolution.ensureExternalDeclForCall(ctx, call_or_sub.name, ret_ty, call_or_sub.args, false);
            return call.emitCall(ctx, builder, fn_name, ret_ty, call_or_sub.args, false);
        },
        .substring => {
            const plan = (try character.emitCharacterValuePlanImpl(ctx, builder, expr, subst_depth)) orelse return error.UnsupportedSubstring;
            return .{ .name = plan.ptr.name, .ty = .ptr, .is_ptr = false };
        },
        .dim_range => return error.InvalidExpression,
        .implied_do => return error.UnsupportedImpliedDo,
    }
}

fn emitPseudoComponentExpr(
    ctx: *Context,
    builder: anytype,
    comp: ast.ComponentExpr,
    subst_depth: usize,
) EmitError!ValueRef {
    if (comp.has_parens or comp.args.len != 0) return error.NotPseudoComponent;

    if (std.ascii.eqlIgnoreCase(comp.name, "re") or std.ascii.eqlIgnoreCase(comp.name, "im")) {
        const base_val = try emitExprImpl(ctx, builder, comp.base, subst_depth);
        if (!complex.isComplexType(base_val.ty)) return error.InvalidSubscript;
        const index: usize = if (std.ascii.eqlIgnoreCase(comp.name, "im")) 1 else 0;
        return complex.extractComplex(ctx, builder, base_val, index);
    }

    if (std.ascii.eqlIgnoreCase(comp.name, "len")) {
        var len_val = (try character.emitCharacterLenValue(ctx, builder, comp.base)) orelse return error.NonConstantCharacterLength;
        const target_ty = ctx.defaultIntegerIRType();
        if (len_val.ty != target_ty) {
            len_val = try casting.coerce(ctx, builder, len_val, target_ty);
        }
        return len_val;
    }

    if (std.ascii.eqlIgnoreCase(comp.name, "kind")) {
        const kind_value = try pseudoComponentKindValue(ctx, builder, comp.base, subst_depth);
        return ctx.constDefaultInteger(kind_value);
    }

    return error.NotPseudoComponent;
}

fn pseudoComponentKindValue(
    ctx: *Context,
    builder: anytype,
    base_expr: *Expr,
    subst_depth: usize,
) EmitError!i64 {
    if (character.isCharacterExpr(ctx, base_expr)) return 1;
    const base_val = try emitExprImpl(ctx, builder, base_expr, subst_depth);
    return switch (base_val.ty) {
        .i1, .i32 => 4,
        .i64 => 8,
        .f32 => 4,
        .f64 => 8,
        .complex_f32 => 8,
        .complex_f64 => 16,
        else => error.InvalidSubscript,
    };
}

fn emitTypeBoundProcedureCall(ctx: *Context, builder: anytype, comp: ast.ComponentExpr) !ValueRef {
    const base_type_name = ctx.derivedTypeNameForExpr(comp.base) orelse return error.UnknownSymbol;
    const binding = ctx.lookupDerivedBindingForCall(base_type_name, comp.name, comp.args.len) orelse return error.UnknownSymbol;
    const proc_name = binding.implementation_name orelse binding.interface_name orelse binding.name;
    const lookup_name = try resolution.boundProcedureLookupName(ctx, binding, proc_name);
    const ir_name = try resolution.boundProcedureIRName(ctx, binding, proc_name);
    const proc_sig = ctx.lookupKnownProcedureSig(lookup_name) orelse ctx.lookupKnownProcedureSig(proc_name) orelse return error.UnknownSymbol;

    const actuals = try resolution.buildTypeBoundProcedureActuals(ctx, comp, binding);
    defer ctx.allocator.free(actuals);

    if (proc_sig.kind != .function) return error.InvalidExpression;

    const result_spec = resolution.boundProcedureResultSpec(ctx, binding, proc_sig);
    const ret_ty: ir.IRType = if (proc_sig.is_pointer)
        .ptr
    else if (result_spec) |spec|
        (if (spec.lowered_kind == .derived or spec.lowered_kind == .character) .ptr else ctx.typeFromKind(spec.lowered_kind))
    else
        return error.UnknownSymbol;

    if (result_spec != null and result_spec.?.lowered_kind == .character) {
        const result_len = result_spec.?.char_len orelse 1;
        const fn_name = try resolution.ensureExternalDeclForResolvedCall(ctx, lookup_name, ir_name, .void, actuals, true);
        const ptr = try call.emitCharacterCall(ctx, builder, fn_name, result_len, actuals);
        return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
    }

    const fn_name = try resolution.ensureExternalDeclForResolvedCall(ctx, lookup_name, ir_name, ret_ty, actuals, false);
    return call.emitCall(ctx, builder, fn_name, ret_ty, actuals, false);
}

fn emitStatementFunctionCall(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    def: context.StatementFunction,
    args: []*Expr,
) EmitError!ValueRef {
    if (def.params.len != args.len) return error.InvalidStatementFunctionCall;
    try ctx.stmt_func_stack.append(.{ .params = def.params, .actuals = args });
    defer _ = ctx.stmt_func_stack.pop();
    var value = try emitExprImpl(ctx, builder, def.expr, ctx.stmt_func_stack.items.len);
    if (ctx.findSymbol(name)) |sym| {
        const target_ty = ctx.typeFromKind(sym.loweredKind());
        value = try casting.coerce(ctx, builder, value, target_ty);
    }
    return value;
}

fn emitNegativeZeroLiteral(ctx: *Context, expr: *Expr) !?ValueRef {
    if (expr.* != .unary) return null;
    const unary = expr.unary;
    if (unary.op != .minus or unary.expr.* != .literal) return null;
    const lit = unary.expr.literal;
    if (lit.kind != .real) return null;
    const ty = utils.realLiteralType(lit.text);
    const normalized = try utils.normalizeFloatLiteral(ctx.allocator, lit.text);
    const value = std.fmt.parseFloat(f64, normalized) catch return null;
    if (value != 0.0) return null;
    return .{ .name = "-0.0", .ty = ty, .is_ptr = false };
}
