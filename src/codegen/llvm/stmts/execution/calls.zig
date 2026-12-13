const std = @import("std");
const ast = @import("../../../input.zig");
const call_binding = @import("../../../../common/call_binding.zig");
const context = @import("../../codegen/context/mod.zig");
const expr = @import("../../codegen/expression/mod.zig");
const expr_call = @import("../../codegen/expression/call/mod.zig");
const array_actuals = @import("../../codegen/expression/call/array_actuals.zig");
const call_shared = @import("../../codegen/expression/call/shared.zig");
const expr_memory = @import("../../codegen/expression/memory.zig");
const intrinsic_calls = @import("intrinsic_calls.zig");
const array_shape_checks = @import("../../shared/array_shape_checks.zig");
const utils = @import("../../codegen/utils.zig");
const cfg = @import("../cfg.zig");
const ir = @import("../../../ir.zig");
const llvm_types = @import("../../types.zig");
const procedure_pass = @import("../../../../common/procedure_pass.zig");
const use_association = @import("../../../../common/use_association.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

pub fn emitCall(ctx: *Context, builder: anytype, call: ast.CallStmt) EmitError!void {
    const prev_source = ctx.current_source;
    ctx.setCurrentSource(if (call.source.line != 0) call.source else prev_source);
    defer ctx.setCurrentSource(prev_source);
    if (call.binding_base) |base| {
        const base_name = ctx.derivedTypeNameForExpr(base) orelse return error.UnknownSymbol;
        if (ctx.lookupDerivedComponentLayout(base_name, call.name)) |component| {
            if (!component.procedure) return error.UnknownSymbol;
            const base_actuals = try collectCallExprArgs(ctx.allocator, call);
            defer ctx.allocator.free(base_actuals);
            const actuals = try buildProcedureComponentActuals(ctx, base, component, base_actuals);
            defer ctx.allocator.free(actuals);

            const slot_ptr = try expr_memory.emitComponentStoragePtr(ctx, builder, .{
                .base = base,
                .name = call.name,
                .args = &.{},
                .has_parens = false,
            });
            const fn_ptr_name = try ctx.nextTemp();
            try builder.load(fn_ptr_name, .ptr, slot_ptr);
            const fn_ptr = ValueRef{ .name = fn_ptr_name, .ty = .ptr, .is_ptr = false };
            _ = try expr.emitIndirectCall(ctx, builder, fn_ptr, .void, actuals, true);
            return;
        }
        const base_actuals = try collectCallExprArgs(ctx.allocator, call);
        defer ctx.allocator.free(base_actuals);
        const binding = ctx.lookupDerivedBindingForCall(base_name, call.name, base_actuals.len) orelse
            return error.UnknownSymbol;
        const proc_name = binding.implementation_name orelse binding.interface_name orelse binding.name;
        const lookup_name = try boundProcedureLookupName(ctx, binding, proc_name);
        const ir_name = try boundProcedureIRName(ctx, binding, proc_name);

        const extra: usize = if (binding.nopass) 0 else 1;
        const actuals = try ctx.allocator.alloc(*ast.Expr, base_actuals.len + extra);
        defer ctx.allocator.free(actuals);
        var out_idx: usize = 0;
        if (!binding.nopass) {
            actuals[out_idx] = base;
            out_idx += 1;
        }
        for (base_actuals) |arg| {
            actuals[out_idx] = arg;
            out_idx += 1;
        }

        const fn_name = try ensureTypedExternalDeclForResolvedCall(ctx, lookup_name, ir_name, .void, actuals);
        _ = try expr.emitCall(ctx, builder, fn_name, .void, actuals, true);
        return;
    }
    const args = try collectCallExprArgs(ctx.allocator, call);
    if (ctx.lookupKnownProcedureSig(call.name)) |sig| {
        if (sig.elemental and try emitElementalSubroutineCall(ctx, builder, call.name, args, sig)) return;
    }
    if (ctx.findSymbol(call.name)) |sym| {
        if (try expr_call.callableProcedurePointer(ctx, builder, call.name, sym)) |fn_ptr| {
            _ = try expr.emitIndirectCall(ctx, builder, fn_ptr, .void, args, true);
            return;
        }
    }
    if (try intrinsic_calls.emitIntrinsicSubroutineCall(ctx, builder, call.name, args)) return;
    const proc_sig = ctx.lookupKnownProcedureSig(call.name);
    const slots = try collectCallActualSlots(ctx, call, proc_sig);
    defer ctx.allocator.free(slots);
    const fn_name = try ensureTypedExternalDeclForSlots(ctx, call.name, .void, slots);
    _ = try expr.emitCallSlots(ctx, builder, fn_name, .void, slots, true);
}

fn emitElementalSubroutineCall(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    args: []*ast.Expr,
    sig: ast.sema.KnownProcedureSig,
) EmitError!bool {
    var basis: ?call_shared.ArrayActualPlan = null;
    var resolved = std.array_list.Managed(?call_shared.ArrayActualPlan).init(ctx.allocator);
    defer resolved.deinit();

    for (args, 0..) |arg, idx| {
        if (idx >= sig.args.len) return false;
        const arg_sig = sig.args[idx];
        if (arg_sig.requires_descriptor or arg_sig.rank != 0 or arg_sig.pointer or arg_sig.allocatable or arg_sig.is_procedure or arg_sig.type_spec.lowered_kind == .character or arg_sig.type_spec.lowered_kind == .derived or arg_sig.value_attr) {
            return false;
        }
        const actual = try array_actuals.resolveArrayActual(ctx, builder, arg);
        try resolved.append(actual);
        if (actual) |array_actual| {
            try array_actual.validate();
            if (array_actual.extents.len == 0) return false;
            if (basis) |base_actual| {
                if (base_actual.extents.len != array_actual.extents.len) return false;
                try emitRequireSameArrayShape(ctx, builder, base_actual.extents, array_actual.extents);
            } else {
                basis = array_actual;
            }
        }
    }

    const basis_actual = basis orelse return false;
    const decl_slots = try ctx.allocator.alloc(?*ast.Expr, args.len);
    defer ctx.allocator.free(decl_slots);
    for (args, 0..) |arg, idx| decl_slots[idx] = arg;
    const fn_name = try ensureTypedExternalDeclForSlots(ctx, name, .void, decl_slots);
    const elem_count = try emitExtentProductI64(ctx, builder, basis_actual.extents);
    const loop_preheader = try ctx.nextLabel("elemental_subroutine_preheader");
    const loop_body = try ctx.nextLabel("elemental_subroutine_body");
    const loop_exit = try ctx.nextLabel("elemental_subroutine_exit");
    const idx_ptr_name = try ctx.nextTemp();
    try builder.alloca(idx_ptr_name, .i64);
    const idx_ptr = ValueRef{ .name = idx_ptr_name, .ty = .ptr, .is_ptr = true };
    try builder.store(.{ .name = "0", .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_preheader);
    const idx_name = try ctx.nextTemp();
    try builder.load(idx_name, .i64, idx_ptr);
    const idx_val = ValueRef{ .name = idx_name, .ty = .i64, .is_ptr = false };
    const cond_name = try ctx.nextTemp();
    try builder.compare(cond_name, "icmp", "slt", .i64, idx_val, elem_count);
    try builder.brCond(.{ .name = cond_name, .ty = .i1, .is_ptr = false }, loop_body, loop_exit);

    try builder.label(loop_body);
    var abi_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer abi_args.deinit();
    for (args, 0..) |arg, idx| {
        if (resolved.items[idx]) |actual| {
            const ptr = try array_actuals.emitArrayActualElementPtr(
                ctx,
                builder,
                actual.base_ptr,
                actual.elem_ty,
                actual.extents,
                actual.multipliers,
                actual.address_scale,
                actual.contiguous,
                idx_val,
            );
            try abi_args.append(ptr);
        } else {
            try abi_args.append(try expr_call.emitArgPointer(ctx, builder, arg));
        }
    }
    try builder.callTyped(null, .void, fn_name, abi_args.items);

    const next_name = try ctx.nextTemp();
    try builder.binary(next_name, "add", .i64, idx_val, .{ .name = "1", .ty = .i64, .is_ptr = false });
    try builder.store(.{ .name = next_name, .ty = .i64, .is_ptr = false }, idx_ptr);
    try builder.br(loop_preheader);

    try builder.label(loop_exit);
    for (resolved.items) |actual| {
        if (actual) |array_actual| {
            if (array_actual.owned_heap_ptr) |owned_heap_ptr| {
                try array_actuals.emitOwnedHeapActualFree(ctx, builder, owned_heap_ptr);
            }
        }
    }
    return true;
}

fn emitRequireSameArrayShape(
    ctx: *Context,
    builder: anytype,
    lhs_extents: []const ValueRef,
    rhs_extents: []const ValueRef,
) EmitError!void {
    return array_shape_checks.emitRequireEqualExtents(
        ctx,
        builder,
        lhs_extents,
        rhs_extents,
        error.UnsupportedArrayActual,
        "elemental_call_shape_ok",
        "elemental_call_shape_fail",
    );
}

fn emitExtentProductI64(
    ctx: *Context,
    builder: anytype,
    extents: []const ValueRef,
) EmitError!ValueRef {
    var total = ValueRef{ .name = "1", .ty = .i64, .is_ptr = false };
    for (extents) |extent| {
        total = try expr.emitMul(ctx, builder, total, extent);
    }
    return total;
}

fn buildProcedureComponentActuals(
    ctx: *Context,
    base: *ast.Expr,
    component: context.DerivedComponentLayout,
    args: []*ast.Expr,
) ![]*ast.Expr {
    const extra: usize = if (component.procedure_nopass) 0 else 1;
    const actuals = try ctx.allocator.alloc(*ast.Expr, args.len + extra);
    const pass_idx = if (component.procedure_nopass)
        null
    else if (component.procedure_sig == null)
        @as(?usize, 0)
    else
        procedure_pass.procedurePassArgIndex(component.procedure_sig.?.args, component.procedure_pass_name);
    var actual_idx: usize = 0;
    var arg_idx: usize = 0;
    while (actual_idx < actuals.len) : (actual_idx += 1) {
        if (pass_idx != null and actual_idx == pass_idx.?) {
            actuals[actual_idx] = base;
            continue;
        }
        actuals[actual_idx] = args[arg_idx];
        arg_idx += 1;
    }
    return actuals;
}

pub fn emitCallValue(ctx: *Context, builder: anytype, call: ast.CallStmt, ret_ty: ir.IRType) EmitError!ValueRef {
    const prev_source = ctx.current_source;
    ctx.setCurrentSource(if (call.source.line != 0) call.source else prev_source);
    defer ctx.setCurrentSource(prev_source);
    const args = try collectCallExprArgs(ctx.allocator, call);
    if (ctx.findSymbol(call.name)) |sym| {
        if (try expr_call.callableProcedurePointer(ctx, builder, call.name, sym)) |fn_ptr| {
            return expr.emitIndirectCall(ctx, builder, fn_ptr, ret_ty, args, false);
        }
    }
    const proc_sig = ctx.lookupKnownProcedureSig(call.name);
    const slots = try collectCallActualSlots(ctx, call, proc_sig);
    defer ctx.allocator.free(slots);
    const fn_name = try ensureTypedExternalDeclForSlots(ctx, call.name, ret_ty, slots);
    return expr.emitCallSlots(ctx, builder, fn_name, ret_ty, slots, false);
}

/// Resolve `call.args` onto the callee's dummies. With a known explicit
/// interface a keyword actual names its dummy and an omitted OPTIONAL stays a
/// `null` slot; without one the actuals keep source order (an implicit
/// interface has no dummy names to bind to).
fn collectCallActualSlots(
    ctx: *Context,
    call: ast.CallStmt,
    proc_sig: ?ast.sema.KnownProcedureSig,
) EmitError![]?*ast.Expr {
    const sig = proc_sig orelse {
        const args = try collectCallExprArgs(ctx.allocator, call);
        defer ctx.allocator.free(args);
        const slots = try ctx.allocator.alloc(?*ast.Expr, args.len);
        for (args, 0..) |arg, idx| slots[idx] = arg;
        return slots;
    };
    const binding = try call_binding.bindSignature(ctx.allocator, sig.args, call.args);
    const slots = try ctx.allocator.alloc(?*ast.Expr, sig.args.len);
    for (binding.slots, 0..) |slot, idx| slots[idx] = if (slot) |actual| actual.value else null;
    ctx.allocator.free(binding.slots);
    return slots;
}

fn ensureTypedExternalDeclForSlots(
    ctx: *Context,
    name: []const u8,
    ret_ty: ir.IRType,
    slots: []const ?*ast.Expr,
) EmitError![]const u8 {
    const mangled = try externalProcedureIRName(ctx, name);
    return ensureTypedExternalDeclForResolvedSlots(ctx, name, mangled, ret_ty, slots);
}

fn externalProcedureIRName(ctx: *Context, name: []const u8) ![]const u8 {
    const plain = try ctx.mangleName(name);
    if (try localContainedProcedureIRName(ctx, name)) |local| return local;
    if (try useAssociatedProcedureIRName(ctx, name)) |imported| return imported;
    return plain;
}

fn localContainedProcedureIRName(ctx: *Context, name: []const u8) !?[]const u8 {
    if (try procedureIRNameForOwner(ctx, ctx.unit.name, name, .procedure, true)) |local| return local;
    const owner_name = ctx.unit.owner_name orelse return null;
    return procedureIRNameForOwner(ctx, owner_name, name, ctx.unit.owner_kind orelse .procedure, true);
}

fn useAssociatedProcedureIRName(ctx: *Context, local_name: []const u8) !?[]const u8 {
    var match: ?[]const u8 = null;
    var targets = use_association.targetIterator(ctx.unit.use_imports, local_name);
    while (targets.next()) |target| {
        const candidate = (try procedureIRNameForOwner(ctx, target.module_name, target.remote_name, .module, false)) orelse continue;
        if (match) |existing| {
            if (!std.ascii.eqlIgnoreCase(existing, candidate)) return null;
        } else {
            match = candidate;
        }
    }
    return match;
}

fn procedureIRNameForOwner(
    ctx: *Context,
    owner_name: []const u8,
    procedure_name: []const u8,
    owner_kind: ast.LexicalOwnerKind,
    require_definition: bool,
) !?[]const u8 {
    const qualified = try std.fmt.allocPrint(ctx.allocator, "{s}::{s}", .{ owner_name, procedure_name });
    defer ctx.allocator.free(qualified);
    const sig = ctx.known_procedure_sigs.get(qualified) orelse return null;
    const ir_name = try utils.mangleProcedureUnitName(ctx.allocator, .{
        .kind = sig.kind,
        .name = procedure_name,
        .owner_name = owner_name,
        .owner_kind = owner_kind,
        .args = &.{},
        .ancestor_module_names = ctx.unit.ancestor_module_names,
        .decls = &.{},
        .stmts = &.{},
    });
    if (require_definition and !ctx.defined.contains(ir_name)) {
        ctx.allocator.free(ir_name);
        return null;
    }
    return ir_name;
}

fn ensureTypedExternalDeclForResolvedCall(
    ctx: *Context,
    lookup_name: []const u8,
    mangled: []const u8,
    ret_ty: ir.IRType,
    args: []*ast.Expr,
) EmitError![]const u8 {
    const slots = try ctx.allocator.alloc(?*ast.Expr, args.len);
    defer ctx.allocator.free(slots);
    for (args, 0..) |arg, idx| slots[idx] = arg;
    return ensureTypedExternalDeclForResolvedSlots(ctx, lookup_name, mangled, ret_ty, slots);
}

fn ensureTypedExternalDeclForResolvedSlots(
    ctx: *Context,
    lookup_name: []const u8,
    mangled: []const u8,
    ret_ty: ir.IRType,
    slots: []const ?*ast.Expr,
) EmitError![]const u8 {
    if (ctx.defined.contains(mangled)) return mangled;

    if (ctx.decls.get(mangled)) |existing| {
        if (!existing.varargs) return mangled;
        const param_types = try buildSubroutineAbiParamTypes(ctx, lookup_name, slots);
        try ctx.decls.put(mangled, .{
            .ret_type = ctx.abiFunctionReturnType(ret_ty),
            .sig = try formatParamSig(ctx, param_types),
            .varargs = false,
        });
        return mangled;
    }

    const param_types = try buildSubroutineAbiParamTypes(ctx, lookup_name, slots);
    return ctx.ensureDeclRaw(
        mangled,
        ctx.abiFunctionReturnType(ret_ty),
        param_types,
        false,
    );
}

fn boundProcedureLookupName(
    ctx: *Context,
    binding: context.DerivedBindingInfo,
    proc_name: []const u8,
) ![]const u8 {
    if (binding.owner_name) |owner_name| {
        return std.fmt.allocPrint(ctx.allocator, "{s}::{s}", .{ owner_name, proc_name });
    }
    return proc_name;
}

fn boundProcedureIRName(
    ctx: *Context,
    binding: context.DerivedBindingInfo,
    proc_name: []const u8,
) ![]const u8 {
    if (binding.owner_name) |owner_name| {
        if (binding.owner_kind) |owner_kind| {
            return utils.mangleOwnedProcedureName(
                ctx.allocator,
                .subroutine,
                proc_name,
                owner_name,
                owner_kind,
                ctx.unit.ancestor_module_names,
            );
        }
    }
    return ctx.mangleName(proc_name);
}

fn buildSubroutineAbiParamTypes(
    ctx: *Context,
    name: []const u8,
    slots: []const ?*ast.Expr,
) EmitError![]const llvm_types.IRType {
    var tys = std.array_list.Managed(llvm_types.IRType).init(ctx.allocator);
    defer tys.deinit();

    const proc_sig = ctx.lookupKnownProcedureSig(name);
    for (slots, 0..) |_, idx| {
        try tys.append(.ptr);
        if (proc_sig) |sig| {
            if (idx < sig.args.len and sig.args[idx].requires_descriptor) {
                try tys.append(.ptr);
                try tys.append(.ptr);
            }
        }
    }
    if (proc_sig) |sig| {
        for (slots, 0..) |maybe_arg, idx| {
            const formal_is_character = idx < sig.args.len and sig.args[idx].type_spec.lowered_kind == .character;
            if (maybe_arg) |arg| {
                if (expr_call.isCharacterActualArg(ctx, arg)) try tys.append(ctx.abiCharacterLenType());
            } else if (formal_is_character) {
                try tys.append(ctx.abiCharacterLenType());
            }
        }
        return tys.toOwnedSlice();
    }
    for (slots) |maybe_arg| {
        const arg = maybe_arg orelse continue;
        if (expr_call.isCharacterActualArg(ctx, arg)) {
            try tys.append(ctx.abiCharacterLenType());
        }
    }
    return tys.toOwnedSlice();
}

fn formatParamSig(ctx: *Context, param_types: []const llvm_types.IRType) EmitError![]const u8 {
    if (param_types.len == 0) return "";
    var text = std.array_list.Managed(u8).init(ctx.allocator);
    defer text.deinit();
    for (param_types, 0..) |param_ty, idx| {
        if (idx != 0) try text.appendSlice(", ");
        try text.appendSlice(llvm_types.irTypeText(param_ty));
    }
    return text.toOwnedSlice();
}

pub fn emitCallWithAlternateReturns(
    ctx: *Context,
    builder: anytype,
    call: ast.CallStmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!void {
    const alt_labels = try collectAltReturnLabels(ctx.allocator, call);
    if (alt_labels.len == 0) {
        try emitCall(ctx, builder, call);
        try builder.br(next_block);
        return;
    }
    const result = try emitCallValue(ctx, builder, call, .i32);
    var idx: usize = 0;
    while (idx < alt_labels.len) : (idx += 1) {
        const label = alt_labels[idx];
        const target = cfg.resolveLabel(ctx, local_label_map, label) orelse return error.MissingLabel;
        const idx_val = ValueRef{
            .name = try ctx.intLiteral(@as(i64, @intCast(idx + 1))),
            .ty = .i32,
            .is_ptr = false,
        };
        const cmp_tmp = try ctx.nextTemp();
        try builder.compare(cmp_tmp, "icmp", "eq", .i32, result, idx_val);
        const cond = ValueRef{ .name = cmp_tmp, .ty = .i1, .is_ptr = false };
        const fallthrough = if (idx + 1 == alt_labels.len) next_block else try ctx.nextLabel("altret");
        try builder.brCond(cond, target, fallthrough);
        if (idx + 1 != alt_labels.len) {
            try builder.label(fallthrough);
        }
    }
}

pub fn callHasAltReturns(call: ast.CallStmt) bool {
    for (call.args) |arg| {
        switch (arg) {
            .alt_return => return true,
            .expr => {},
        }
    }
    return false;
}

pub fn collectCallExprArgs(allocator: std.mem.Allocator, call: ast.CallStmt) EmitError![]*ast.Expr {
    var args = std.array_list.Managed(*ast.Expr).init(allocator);
    for (call.args) |arg| {
        switch (arg) {
            .expr => |actual| try args.append(actual.value),
            .alt_return => {},
        }
    }
    return args.toOwnedSlice();
}

fn collectAltReturnLabels(allocator: std.mem.Allocator, call: ast.CallStmt) EmitError![]const []const u8 {
    var labels = std.array_list.Managed([]const u8).init(allocator);
    for (call.args) |arg| {
        switch (arg) {
            .alt_return => |label| try labels.append(label),
            .expr => {},
        }
    }
    return labels.toOwnedSlice();
}
