const std = @import("std");
const ast = @import("../../../../input.zig");
const shared = @import("shared.zig");
const array_actuals = @import("array_actuals.zig");
const common = @import("../../common.zig");
const memory = @import("../memory.zig");
const dispatch = @import("../dispatch/mod.zig");
const resolution = @import("../dispatch/resolution.zig");
const casting = @import("../casting.zig");
const utils = @import("../../utils.zig");
const procedure_name_resolution = @import("../procedure_name_resolution.zig");
const managed_slots = @import("../../context/support/managed_slots.zig");
const memory_intrinsics = @import("../../../shared/memory_intrinsics.zig");

const Expr = shared.Expr;
const IRType = shared.IRType;
const Context = shared.Context;
const ValueRef = shared.ValueRef;
const ArgPointerResult = shared.ArgPointerResult;
const emitOwnedHeapArgFrees = array_actuals.emitOwnedHeapArgFrees;
const emitCharacterLengthArg = array_actuals.emitCharacterLengthArg;
const materializeActualDescriptor = array_actuals.materializeActualDescriptor;
const materializeKnownActualDescriptor = array_actuals.materializeKnownActualDescriptor;
const emitMaterializedArrayExprActual = array_actuals.emitMaterializedArrayExprActual;
const resolveArrayActual = array_actuals.resolveArrayActual;
const isIntrinsicArrayConversionArg = array_actuals.isIntrinsicArrayConversionArg;
const emitIntrinsicArrayConversionArgPointer = array_actuals.emitIntrinsicArrayConversionArgPointer;
const analyzeAddressableArrayActual = array_actuals.analyzeAddressableArrayActual;
const allocaCharBuffer = array_actuals.allocaCharBuffer;
const unpackComplexF32Return = array_actuals.unpackComplexF32Return;

/// One slot per actual for the call sites that have no dummy metadata.
fn slotsFromArgs(ctx: *Context, args: []*Expr) ![]?*Expr {
    const slots = try ctx.allocator.alloc(?*Expr, args.len);
    for (args, 0..) |arg, idx| slots[idx] = arg;
    return slots;
}

pub fn emitCall(ctx: *Context, builder: anytype, fn_name: []const u8, ret_ty: IRType, args: []*Expr, discard: bool) anyerror!ValueRef {
    const slots = try slotsFromArgs(ctx, args);
    defer ctx.allocator.free(slots);
    return emitCallSlots(ctx, builder, fn_name, ret_ty, slots, discard);
}

/// Like `emitCall`, but the callee's dummy slots are already resolved: a `null`
/// entry is an absent OPTIONAL dummy and keeps its position in the argument
/// list instead of letting a later actual shift into it.
pub fn emitCallSlots(ctx: *Context, builder: anytype, fn_name: []const u8, ret_ty: IRType, slots: []const ?*Expr, discard: bool) anyerror!ValueRef {
    const abi_ret_ty = ctx.abiFunctionReturnType(ret_ty);
    var complex_result_ptr: ?ValueRef = null;

    if (ctx.abiUsesHiddenResultPtr(ret_ty)) {
        const result_tmp = try ctx.nextTemp();
        try builder.alloca(result_tmp, ret_ty);
        complex_result_ptr = .{ .name = result_tmp, .ty = .ptr, .is_ptr = true };
    }

    var abi_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer abi_args.deinit();
    var owned_heap_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer owned_heap_args.deinit();
    if (complex_result_ptr) |result_ptr| {
        try abi_args.append(result_ptr);
    }
    try appendAbiActualArgs(ctx, builder, &abi_args, &owned_heap_args, slots, ctx.lookupKnownProcedureSig(fn_name), null);

    if (discard or ret_ty == .void) {
        try builder.callTyped(null, abi_ret_ty, fn_name, abi_args.items);
        try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
        return .{ .name = "", .ty = ret_ty, .is_ptr = false };
    }

    if (ret_ty == .complex_f32 and (abi_ret_ty == .i64 or abi_ret_ty == .v2f32)) {
        const packed_tmp = try ctx.nextTemp();
        try builder.callTyped(packed_tmp, abi_ret_ty, fn_name, abi_args.items);
        try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
        return unpackComplexF32Return(ctx, builder, packed_tmp, abi_ret_ty);
    }
    if (ctx.abiUsesHiddenResultPtr(ret_ty)) {
        const sret_ptr = complex_result_ptr orelse return error.InvalidAbiState;
        try builder.callTyped(null, abi_ret_ty, fn_name, abi_args.items);
        try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
        const value_tmp = try ctx.nextTemp();
        try builder.load(value_tmp, ret_ty, sret_ptr);
        return .{ .name = value_tmp, .ty = ret_ty, .is_ptr = false };
    }

    const tmp = try ctx.nextTemp();
    try builder.callTyped(tmp, abi_ret_ty, fn_name, abi_args.items);
    try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
    if (abi_ret_ty != ret_ty) {
        return try casting.coerce(ctx, builder, .{ .name = tmp, .ty = abi_ret_ty, .is_ptr = false }, ret_ty);
    }
    return .{ .name = tmp, .ty = ret_ty, .is_ptr = false };
}

pub fn emitIndirectCall(ctx: *Context, builder: anytype, fn_ptr: ValueRef, ret_ty: IRType, args: []*Expr, discard: bool) anyerror!ValueRef {
    // A procedure pointer designator always reaches here as a pointer value;
    // anything else cannot be called through the indirect ABI.
    if (fn_ptr.ty != .ptr) return error.InvalidAbiState;
    const slots = try slotsFromArgs(ctx, args);
    defer ctx.allocator.free(slots);
    return emitIndirectCallSlots(ctx, builder, fn_ptr, ret_ty, slots, discard);
}

pub fn emitIndirectCallSlots(ctx: *Context, builder: anytype, fn_ptr: ValueRef, ret_ty: IRType, slots: []const ?*Expr, discard: bool) anyerror!ValueRef {
    const abi_ret_ty = ctx.abiFunctionReturnType(ret_ty);
    var complex_result_ptr: ?ValueRef = null;

    if (ctx.abiUsesHiddenResultPtr(ret_ty)) {
        const result_tmp = try ctx.nextTemp();
        try builder.alloca(result_tmp, ret_ty);
        complex_result_ptr = .{ .name = result_tmp, .ty = .ptr, .is_ptr = true };
    }

    var abi_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer abi_args.deinit();
    var owned_heap_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer owned_heap_args.deinit();
    if (complex_result_ptr) |result_ptr| {
        try abi_args.append(result_ptr);
    }
    try appendAbiActualArgs(ctx, builder, &abi_args, &owned_heap_args, slots, null, null);

    if (discard or ret_ty == .void) {
        try builder.callIndirectTyped(null, abi_ret_ty, fn_ptr.name, abi_args.items);
        try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
        return .{ .name = "", .ty = ret_ty, .is_ptr = false };
    }

    if (ret_ty == .complex_f32 and (abi_ret_ty == .i64 or abi_ret_ty == .v2f32)) {
        const packed_tmp = try ctx.nextTemp();
        try builder.callIndirectTyped(packed_tmp, abi_ret_ty, fn_ptr.name, abi_args.items);
        try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
        return unpackComplexF32Return(ctx, builder, packed_tmp, abi_ret_ty);
    }
    if (ctx.abiUsesHiddenResultPtr(ret_ty)) {
        const sret_ptr = complex_result_ptr orelse return error.InvalidAbiState;
        try builder.callIndirectTyped(null, abi_ret_ty, fn_ptr.name, abi_args.items);
        try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
        const value_tmp = try ctx.nextTemp();
        try builder.load(value_tmp, ret_ty, sret_ptr);
        return .{ .name = value_tmp, .ty = ret_ty, .is_ptr = false };
    }

    const tmp = try ctx.nextTemp();
    try builder.callIndirectTyped(tmp, abi_ret_ty, fn_ptr.name, abi_args.items);
    try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
    if (abi_ret_ty != ret_ty) {
        return try casting.coerce(ctx, builder, .{ .name = tmp, .ty = abi_ret_ty, .is_ptr = false }, ret_ty);
    }
    return .{ .name = tmp, .ty = ret_ty, .is_ptr = false };
}

pub fn emitCharacterCall(ctx: *Context, builder: anytype, fn_name: []const u8, result_len: usize, args: []*Expr) !ValueRef {
    const slots = try slotsFromArgs(ctx, args);
    defer ctx.allocator.free(slots);
    const result_ptr = try allocaCharBuffer(ctx, builder, result_len);
    var abi_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer abi_args.deinit();
    var owned_heap_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer owned_heap_args.deinit();
    try abi_args.append(result_ptr);
    const result_len_val = try ctx.abiCharacterLenConst(@intCast(result_len));
    try appendAbiActualArgs(ctx, builder, &abi_args, &owned_heap_args, slots, ctx.lookupKnownProcedureSig(fn_name), result_len_val);

    try builder.callTyped(null, .void, fn_name, abi_args.items);
    try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
    return .{ .name = result_ptr.name, .ty = .ptr, .is_ptr = false };
}

pub fn emitIndirectCharacterCall(ctx: *Context, builder: anytype, fn_ptr: ValueRef, result_len: usize, args: []*Expr) !ValueRef {
    const slots = try slotsFromArgs(ctx, args);
    defer ctx.allocator.free(slots);
    const result_ptr = try allocaCharBuffer(ctx, builder, result_len);
    var abi_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer abi_args.deinit();
    var owned_heap_args = std.array_list.Managed(ValueRef).init(ctx.allocator);
    defer owned_heap_args.deinit();
    try abi_args.append(result_ptr);
    const result_len_val = try ctx.abiCharacterLenConst(@intCast(result_len));
    try appendAbiActualArgs(ctx, builder, &abi_args, &owned_heap_args, slots, null, result_len_val);

    try builder.callIndirectTyped(null, .void, fn_ptr.name, abi_args.items);
    try emitOwnedHeapArgFrees(ctx, builder, owned_heap_args.items);
    return .{ .name = result_ptr.name, .ty = .ptr, .is_ptr = false };
}

pub fn emitArgPointer(ctx: *Context, builder: anytype, expr: *Expr) !ValueRef {
    return (try emitArgPointerDetailed(ctx, builder, expr)).ptr;
}

pub fn procedureDesignatorPointer(ctx: *Context, name: []const u8) !?ValueRef {
    if (try ctx.ensureIntrinsicWrapper(name)) |wrapper| {
        const ptr_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{wrapper});
        return .{ .name = ptr_name, .ty = .ptr, .is_ptr = true };
    }

    const known_sig = ctx.lookupKnownProcedureSig(name);
    const sym = ctx.findSymbol(name) orelse {
        if (known_sig == null) return null;
        if (try procedureDefinedIRName(ctx, name, null)) |ir_name| {
            const ptr_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{ir_name});
            return .{ .name = ptr_name, .ty = .ptr, .is_ptr = true };
        }
        return null;
    };
    if (sym.is_pointer) return null;
    if (!(sym.kind == .function or sym.kind == .subroutine or sym.is_external or known_sig != null)) return null;
    if (sym.storage == .dummy and (sym.kind == .function or sym.kind == .subroutine or sym.is_external)) {
        return try ctx.getPointer(name);
    }
    if (try procedureDefinedIRName(ctx, name, sym)) |ir_name| {
        const ptr_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{ir_name});
        return .{ .name = ptr_name, .ty = .ptr, .is_ptr = true };
    }
    if (!sym.is_external and known_sig == null) return null;

    const ret_ty = procedureReturnIRType(ctx, name, sym);
    const mangled = try ctx.ensureDecl(name, ret_ty);
    const ptr_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{mangled});
    return .{ .name = ptr_name, .ty = .ptr, .is_ptr = true };
}

pub fn callableProcedurePointer(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    sym: ast.sema.Symbol,
) !?ValueRef {
    if (sym.storage == .dummy and (sym.kind == .function or sym.kind == .subroutine)) {
        return try ctx.getPointer(name);
    }
    if (sym.is_pointer) {
        if (!ctx.locals.contains(name)) return null;
        const slot_ptr = try ctx.getPointer(name);
        const fn_ptr_name = try ctx.nextTemp();
        try builder.load(fn_ptr_name, .ptr, slot_ptr);
        return .{ .name = fn_ptr_name, .ty = .ptr, .is_ptr = false };
    }
    return null;
}

fn addressableSymbolPtr(ctx: *Context, builder: anytype, name: []const u8) !ValueRef {
    // Managed allocatables keep their data pointer in an entry-block slot;
    // loading it here keeps argument pointers valid across control-flow merges.
    if (managed_slots.get(ctx, name)) |slot| {
        const loaded_name = try ctx.nextTemp();
        try builder.load(loaded_name, .ptr, slot);
        return .{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
    }
    // Scalar derived-type locals hold the object address in a pointer slot
    // (see installFunctionLocals). Pass the object, not the slot: the callee
    // dereferences derived-type dummies as object pointers.
    if (ctx.findSymbol(name)) |sym| {
        if (sym.loweredKind() == .derived and sym.dims.len == 0 and
            sym.storage != .dummy and !sym.is_pointer and !sym.is_allocatable)
        {
            const slot = try ctx.getPointer(name);
            const loaded_name = try ctx.nextTemp();
            try builder.load(loaded_name, .ptr, slot);
            return .{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
        }
    }
    return ctx.getPointer(name);
}

fn emitArgPointerDetailed(ctx: *Context, builder: anytype, expr: *Expr) !ArgPointerResult {
    if (try resolveArrayActual(ctx, builder, expr)) |actual| {
        if (actual.base_ptr.name.len != 0) {
            return .{ .ptr = actual.base_ptr, .owned_heap_ptr = actual.owned_heap_ptr, .descriptor_actual = actual };
        }
    }
    switch (expr.*) {
        .identifier => |name| {
            if (try procedureDesignatorPointer(ctx, name)) |proc_ptr| {
                return .{ .ptr = proc_ptr };
            }
        },
        else => {},
    }
    if (!isArraySubstringActualExpr(expr)) {
        if (try dispatch.emitCharacterValuePlan(ctx, builder, expr)) |char_value| {
            if (isTrimIntrinsicResult(expr)) {
                const temp = try materializeCharacterActualTemp(ctx, builder, char_value.ptr, char_value.logical_len);
                return .{ .ptr = temp };
            }
            return .{ .ptr = char_value.ptr };
        }
    }
    switch (expr.*) {
        .identifier => |name| {
            if (try procedureDesignatorPointer(ctx, name)) |proc_ptr| {
                return .{ .ptr = proc_ptr };
            }
            if (ctx.findSymbol(name)) |sym| {
                if (sym.is_intrinsic or (!sym.type_explicit and !sym.is_external)) {
                    if (try ctx.ensureIntrinsicWrapper(name)) |wrapper| {
                        const ptr_name = try std.fmt.allocPrint(ctx.allocator, "@{s}", .{wrapper});
                        return .{ .ptr = .{ .name = ptr_name, .ty = .ptr, .is_ptr = true } };
                    }
                }
                if (sym.kind == .parameter) {
                    if (sym.const_value) |cv| {
                        const ty = common.symbolStorageIRType(sym, ctx.options.target_layout);
                        const tmp = try ctx.nextTemp();
                        try builder.alloca(tmp, ty);
                        const ptr = ValueRef{ .name = tmp, .ty = .ptr, .is_ptr = true };
                        var value = casting.emitConstTyped(ctx, builder, cv, sym.loweredKind());
                        if (sym.loweredKind() == .logical) {
                            value = try casting.coerce(ctx, builder, value, ty);
                        }
                        try builder.store(value, ptr);
                        return .{ .ptr = ptr };
                    }
                }
                if (!ctx.locals.contains(name) and common.isIsoCNullPointerNamedConstant(sym, name)) {
                    const tmp = try ctx.nextTemp();
                    try builder.alloca(tmp, .ptr);
                    const ptr = ValueRef{ .name = tmp, .ty = .ptr, .is_ptr = true };
                    try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = false }, ptr);
                    return .{ .ptr = ptr };
                }
            }
            if (common.isIsoCNullPointerName(name) or common.isIsoCNullFunPointerName(name)) {
                const tmp = try ctx.nextTemp();
                try builder.alloca(tmp, .ptr);
                const ptr = ValueRef{ .name = tmp, .ty = .ptr, .is_ptr = true };
                try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = false }, ptr);
                return .{ .ptr = ptr };
            }
            if (common.isIsoCNullCharName(name)) {
                const tmp = try ctx.nextTemp();
                try builder.alloca(tmp, .i8);
                const ptr = ValueRef{ .name = tmp, .ty = .ptr, .is_ptr = true };
                try builder.store(.{ .name = "0", .ty = .i8, .is_ptr = false }, ptr);
                return .{ .ptr = ptr };
            }
            return .{ .ptr = try addressableSymbolPtr(ctx, builder, name) };
        },
        .call_or_subscript => |call| {
            if (std.ascii.eqlIgnoreCase(call.name, "null")) {
                return .{ .ptr = .{ .name = "null", .ty = .ptr, .is_ptr = true } };
            }
            var kind = ctx.ref_kinds.get(@as(usize, @intFromPtr(expr))) orelse .unknown;
            if (kind == .unknown) {
                if (ctx.findSymbol(call.name)) |sym| {
                    if (sym.dims.len > 0) {
                        kind = .subscript;
                    } else if (sym.is_external or sym.is_intrinsic or sym.kind == .function) {
                        kind = .call;
                    }
                } else if (ctx.lookupKnownProcedureSig(call.name) != null) {
                    kind = .call;
                }
            }
            if (kind == .call and isIntrinsicArrayConversionArg(ctx, call)) {
                return try emitIntrinsicArrayConversionArgPointer(ctx, builder, call);
            }
            if (try analyzeAddressableArrayActual(ctx, builder, expr)) |actual| {
                return .{ .ptr = actual.base_ptr, .owned_heap_ptr = actual.owned_heap_ptr, .descriptor_actual = actual };
            }
            if (kind == .subscript) {
                return .{ .ptr = try memory.emitSubscriptPtr(ctx, builder, call) };
            }
            if (kind == .call) {
                if (try emitPointerLikeArrayCallActual(ctx, builder, call)) |ptr| {
                    return .{ .ptr = ptr };
                }
            }
            // Non-subscript call expressions are not addressable.
        },
        .component => |comp| {
            if (try analyzeAddressableArrayActual(ctx, builder, expr)) |actual| {
                return .{ .ptr = actual.base_ptr, .owned_heap_ptr = actual.owned_heap_ptr, .descriptor_actual = actual };
            }
            if (ctx.derivedTypeNameForExpr(comp.base)) |base_type_name| {
                if (ctx.lookupDerivedComponentLayout(base_type_name, comp.name)) |component| {
                    if (!component.procedure) return .{ .ptr = try dispatch.emitLValue(ctx, builder, expr) };
                }
            }
        },
        .substring => {
            if (try analyzeAddressableArrayActual(ctx, builder, expr)) |actual| {
                return .{ .ptr = actual.base_ptr, .owned_heap_ptr = actual.owned_heap_ptr, .descriptor_actual = actual };
            }
            return .{ .ptr = try dispatch.emitLValue(ctx, builder, expr) };
        },
        else => {},
    }
    // For non-addressable actual arguments (literals/expressions), pass a temp.
    const value = try dispatch.emitExpr(ctx, builder, expr);
    if (value.ty == .ptr) {
        // Character/substring expressions already evaluate to data pointers.
        return .{ .ptr = .{ .name = value.name, .ty = .ptr, .is_ptr = true } };
    }
    const alloc_ty = if (value.ty == .i1) ctx.defaultIntegerIRType() else value.ty;
    const tmp = try ctx.nextTemp();
    try builder.alloca(tmp, alloc_ty);
    const ptr = ValueRef{ .name = tmp, .ty = .ptr, .is_ptr = true };
    const stored = if (alloc_ty == value.ty) value else try casting.coerce(ctx, builder, value, alloc_ty);
    try builder.store(stored, ptr);
    return .{ .ptr = ptr };
}

fn isTrimIntrinsicResult(expr: *Expr) bool {
    return switch (expr.*) {
        .call_or_subscript => |call| std.ascii.eqlIgnoreCase(call.name, "trim") and call.args.len == 1,
        else => false,
    };
}

/// TRIM denotes a value, not a definable variable. Passing its substring view
/// directly would let a definition through an aliased dummy (for example the
/// actual of an INTENT(OUT) dummy) change the value after it was evaluated.
fn materializeCharacterActualTemp(
    ctx: *Context,
    builder: anytype,
    src_ptr: ValueRef,
    len_in: ValueRef,
) !ValueRef {
    const len = if (len_in.ty == .i32) len_in else try casting.coerce(ctx, builder, len_in, .i32);
    const buf_name = try ctx.nextTemp();
    try builder.allocaArrayValue(buf_name, .i8, len);
    const buf = ValueRef{ .name = buf_name, .ty = .ptr, .is_ptr = true };
    const size = if (len.ty == .i64) len else try casting.coerce(ctx, builder, len, .i64);
    try memory_intrinsics.emitMemcpyBytes(ctx, builder, buf, src_ptr, size);
    return buf;
}

fn isArraySubstringActualExpr(expr: *Expr) bool {
    return switch (expr.*) {
        .substring => |sub| sub.args.len != 0,
        else => false,
    };
}

fn emitPointerLikeArrayCallActual(
    ctx: *Context,
    builder: anytype,
    call: ast.CallOrSubscript,
) !?ValueRef {
    const sig = ctx.lookupKnownProcedureSig(call.name) orelse return null;
    if (sig.result_rank == 0) return null;
    if (!sig.is_pointer and !sig.result_allocatable) return null;
    const fn_name = try resolution.ensureExternalDeclForCall(ctx, call.name, .ptr, call.args, false);
    return try emitCall(ctx, builder, fn_name, .ptr, call.args, false);
}

fn procedureDefinedIRName(
    ctx: *Context,
    name: []const u8,
    sym_opt: ?ast.sema.Symbol,
) !?[]const u8 {
    const plain = try ctx.mangleName(name);
    if (ctx.defined.contains(plain) or ctx.decls.contains(plain)) return plain;

    const proc_kind = if (sym_opt) |sym|
        switch (sym.kind) {
            .function => ast.ProgramUnitKind.function,
            else => ast.ProgramUnitKind.subroutine,
        }
    else if (ctx.lookupKnownProcedureSig(name)) |sig|
        sig.kind
    else
        ast.ProgramUnitKind.subroutine;

    if (try visibleQualifiedProcedureIRName(ctx, name, sym_opt, proc_kind)) |qualified| return qualified;
    if (try procedure_name_resolution.uniqueProcedureIRNameBySuffix(ctx, name)) |mangled| return mangled;
    if (sym_opt) |sym| {
        if (hostAssociatedProcedureIRName(ctx, name, proc_kind, sym)) |host_ir| return host_ir;
    }

    const owner_name = ctx.unit.owner_name orelse switch (ctx.unit.kind) {
        .program, .subroutine, .function => ctx.unit.name,
        else => return null,
    };
    const owner_kind = ctx.unit.owner_kind orelse switch (ctx.unit.kind) {
        .module => ast.LexicalOwnerKind.module,
        else => ast.LexicalOwnerKind.procedure,
    };
    const owned = try utils.mangleProcedureUnitName(ctx.allocator, .{
        .kind = proc_kind,
        .name = name,
        .owner_name = owner_name,
        .owner_kind = owner_kind,
        .args = &.{},
        .ancestor_module_names = ctx.unit.ancestor_module_names,
        .decls = &.{},
        .stmts = &.{},
    });
    if (ctx.defined.contains(owned) or ctx.decls.contains(owned)) return owned;
    return null;
}

fn visibleQualifiedProcedureIRName(
    ctx: *Context,
    name: []const u8,
    sym_opt: ?ast.sema.Symbol,
    proc_kind: ast.ProgramUnitKind,
) !?[]const u8 {
    var match: ?[]const u8 = null;
    const lexical_owner_name = ctx.unit.owner_name orelse if (ctx.unit.kind == .program or ctx.unit.kind == .subroutine or ctx.unit.kind == .function)
        ctx.unit.name
    else
        null;
    const lexical_owner_kind = ctx.unit.owner_kind orelse if (ctx.unit.kind == .program or ctx.unit.kind == .subroutine or ctx.unit.kind == .function)
        ast.LexicalOwnerKind.procedure
    else
        null;
    var it = ctx.known_procedure_sigs.iterator();
    while (it.next()) |entry| {
        const qualified = entry.key_ptr.*;
        const sep = std.mem.lastIndexOf(u8, qualified, "::") orelse continue;
        if (!std.ascii.eqlIgnoreCase(qualified[sep + 2 ..], name)) continue;

        const owner_name = qualified[0..sep];
        const owner_kinds = ownerKindsForVisibleProcedure(owner_name, lexical_owner_name, lexical_owner_kind, sym_opt);
        for (owner_kinds) |owner_kind| {
            const candidate = try utils.mangleProcedureUnitName(ctx.allocator, .{
                .kind = proc_kind,
                .name = name,
                .owner_name = owner_name,
                .owner_kind = owner_kind,
                .args = &.{},
                .ancestor_module_names = ctx.unit.ancestor_module_names,
                .decls = &.{},
                .stmts = &.{},
            });
            const is_known_ir = ctx.defined.contains(candidate) or ctx.decls.contains(candidate);
            if (match) |existing| {
                if (!std.mem.eql(u8, existing, candidate)) {
                    if (isKnownPreferredVisibleProcedureCandidate(owner_name, lexical_owner_name, sym_opt)) return null;
                    continue;
                }
            } else {
                match = candidate;
            }
            if (is_known_ir) return candidate;
        }
    }
    return null;
}

fn ownerKindsForVisibleProcedure(
    owner_name: []const u8,
    lexical_owner_name: ?[]const u8,
    lexical_owner_kind: ?ast.LexicalOwnerKind,
    sym_opt: ?ast.sema.Symbol,
) []const ast.LexicalOwnerKind {
    if (sym_opt) |sym| {
        if (sym.is_host_associated) {
            if (sym.host_owner_name) |host_owner| {
                if (std.ascii.eqlIgnoreCase(host_owner, owner_name)) return &.{.module};
            }
        }
    }
    if (lexical_owner_name) |lexical_owner| {
        if (std.ascii.eqlIgnoreCase(lexical_owner, owner_name)) {
            if (lexical_owner_kind) |kind| return &.{kind};
            return &.{.procedure};
        }
    }
    return &.{ .module, .procedure };
}

fn isKnownPreferredVisibleProcedureCandidate(
    owner_name: []const u8,
    lexical_owner_name: ?[]const u8,
    sym_opt: ?ast.sema.Symbol,
) bool {
    if (sym_opt) |sym| {
        if (sym.is_host_associated) {
            if (sym.host_owner_name) |host_owner| {
                if (std.ascii.eqlIgnoreCase(host_owner, owner_name)) return true;
            }
        }
    }
    if (lexical_owner_name) |lexical_owner| {
        if (std.ascii.eqlIgnoreCase(lexical_owner, owner_name)) return true;
    }
    return false;
}

fn hostAssociatedProcedureIRName(
    ctx: *Context,
    name: []const u8,
    proc_kind: ast.ProgramUnitKind,
    sym: ast.sema.Symbol,
) ?[]const u8 {
    if (!sym.is_host_associated) return null;
    const owner_name = sym.host_owner_name orelse return null;
    return utils.mangleProcedureUnitName(ctx.allocator, .{
        .kind = proc_kind,
        .name = name,
        .owner_name = owner_name,
        .owner_kind = .module,
        .args = &.{},
        .ancestor_module_names = ctx.unit.ancestor_module_names,
        .decls = &.{},
        .stmts = &.{},
    }) catch null;
}

fn procedureReturnIRType(ctx: *Context, name: []const u8, sym: ast.sema.Symbol) IRType {
    if (ctx.lookupKnownProcedureSig(name)) |sig| {
        if (sig.kind != .function) return .void;
        if (sig.is_pointer or sig.result_rank != 0 or sig.result_allocatable) return .ptr;
        if (sig.result_type_spec) |spec| {
            return switch (spec.lowered_kind) {
                .character, .derived => .ptr,
                else => ctx.typeFromKind(spec.lowered_kind),
            };
        }
    }
    return if (sym.kind == .function) ctx.typeFromKind(sym.loweredKind()) else .void;
}

/// Descriptor for an actual that cannot be described as an array (assumed-rank
/// or scalar actual): a zeroed extents/multiplier block, so the callee observes
/// an empty box instead of dereferencing heap garbage.
fn emptyDescriptor(ctx: *Context, builder: anytype) !shared.MaterializedDescriptor {
    const buf = try ctx.nextTemp();
    try builder.allocaArray(buf, .i64, 16);
    const base = ValueRef{ .name = buf, .ty = .ptr, .is_ptr = true };
    const memset_name = try ctx.ensureDeclRaw(
        "llvm.memset.p0.i64",
        .void,
        &[_]IRType{ .ptr, .i8, .i64, .i1 },
        false,
    );
    try builder.callTyped(null, .void, memset_name, &.{
        base,
        .{ .name = "0", .ty = .i8, .is_ptr = false },
        .{ .name = "128", .ty = .i64, .is_ptr = false },
        .{ .name = "false", .ty = .i1, .is_ptr = false },
    });
    return .{ .extent_ptr = base, .multiplier_ptr = base };
}

fn nullPointerArg() ValueRef {
    return .{ .name = "null", .ty = .ptr, .is_ptr = false };
}

/// The value an actual contributes to its formal slot. Pointer and allocatable
/// objects are reached indirectly, and a non-pointer dummy designates the
/// target rather than the handle: a disassociated pointer or an unallocated
/// allocatable then contributes null, which is also what makes PRESENT false.
/// A pointer dummy keeps the handle, so a null pointer literal needs a slot of
/// its own there 鈥?the dummy is present while it is disassociated.
fn adjustActualForFormal(
    ctx: *Context,
    builder: anytype,
    arg: *Expr,
    formal: ast.sema.KnownProcedureSig.ArgSig,
    ptr: ValueRef,
) anyerror!ValueRef {
    if (ptr.ty != .ptr) return ptr;
    if (formal.pointer) {
        if (std.mem.eql(u8, ptr.name, "null")) {
            const slot_name = try ctx.nextTemp();
            try builder.alloca(slot_name, .ptr);
            const slot = ValueRef{ .name = slot_name, .ty = .ptr, .is_ptr = true };
            try builder.store(.{ .name = "null", .ty = .ptr, .is_ptr = false }, slot);
            return slot;
        }
        return ptr;
    }
    const name = switch (arg.*) {
        .identifier => |ident| ident,
        else => return ptr,
    };
    const sym = ctx.findSymbol(name) orelse return ptr;
    if (sym.dims.len != 0 or sym.isCharacter()) return ptr;
    if (sym.kind == .function or sym.kind == .subroutine) return ptr;
    // An allocatable dummy already received the data pointer from its caller;
    // a pointer dummy received the handle, so its target is one load away.
    if (sym.storage == .dummy) {
        if (!sym.is_pointer) return ptr;
        return loadPointerSlot(ctx, builder, ptr);
    }
    if (managed_slots.get(ctx, name)) |slot| return loadPointerSlot(ctx, builder, slot);
    if (!sym.is_pointer and !sym.is_allocatable) return ptr;
    // Host-associated objects live behind a module-level global that holds the
    // data pointer; an unallocated one is recorded as the null literal.
    if (std.mem.eql(u8, ptr.name, "null")) return ptr;
    return loadPointerSlot(ctx, builder, ptr);
}

fn loadPointerSlot(ctx: *Context, builder: anytype, slot: ValueRef) !ValueRef {
    const loaded_name = try ctx.nextTemp();
    try builder.load(loaded_name, .ptr, slot);
    return .{ .name = loaded_name, .ty = .ptr, .is_ptr = true };
}

/// An absent trailing OPTIONAL actual is passed as a null placeholder so the
/// callee's parameter list keeps its declared shape; the callee answers
/// PRESENT from it. Only a run of trailing OPTIONAL dummies is padded:
/// positional actuals cannot skip a formal, so anything after a missing
/// required formal is still a malformed call left to the existing diagnostics.
fn absentOptionalFormalCount(sig: ast.sema.KnownProcedureSig, actual_count: usize) usize {
    if (actual_count >= sig.args.len) return 0;
    var count: usize = 0;
    var idx = actual_count;
    while (idx < sig.args.len) : (idx += 1) {
        if (!sig.args[idx].optional) break;
        count += 1;
    }
    return count;
}

/// Positional call sites (function references, character results) hand over one
/// slot per actual. Pad the trailing OPTIONAL dummies so the callee's parameter
/// list still has its declared shape.
fn padAbsentOptionalSlots(
    ctx: *Context,
    slots: []const ?*Expr,
    proc_sig: ?ast.sema.KnownProcedureSig,
) ![]const ?*Expr {
    const sig = proc_sig orelse return slots;
    const padding = absentOptionalFormalCount(sig, slots.len);
    if (padding == 0) return slots;
    const padded = try ctx.allocator.alloc(?*Expr, slots.len + padding);
    for (slots, 0..) |slot, idx| padded[idx] = slot;
    for (slots.len..padded.len) |idx| padded[idx] = null;
    return padded;
}

/// Assemble the callee's argument list. `slots` is already in dummy order; a
/// `null` entry is an absent OPTIONAL dummy, which contributes a null pointer
/// (and, for a character or descriptor dummy, the placeholder the callee's
/// parameter list expects). Actuals are evaluated in dummy order, which the
/// standard leaves unspecified.
fn appendAbiActualArgs(
    ctx: *Context,
    builder: anytype,
    abi_args: *std.array_list.Managed(ValueRef),
    owned_heap_args: *std.array_list.Managed(ValueRef),
    slots_in: []const ?*Expr,
    proc_sig: ?ast.sema.KnownProcedureSig,
    result_len: ?ValueRef,
) anyerror!void {
    const padded_slots = try padAbsentOptionalSlots(ctx, slots_in, proc_sig);
    defer if (padded_slots.ptr != slots_in.ptr) ctx.allocator.free(padded_slots);
    const slots = padded_slots;

    const resolved = try ctx.allocator.alloc(?ArgPointerResult, slots.len);
    defer ctx.allocator.free(resolved);
    @memset(resolved, null);

    for (slots, 0..) |maybe_arg, idx| {
        const arg = maybe_arg orelse {
            try abi_args.append(nullPointerArg());
            continue;
        };
        var actual = try emitArgPointerDetailed(ctx, builder, arg);
        if (proc_sig) |sig| {
            if (idx < sig.args.len) {
                actual.ptr = try adjustActualForFormal(ctx, builder, arg, sig.args[idx], actual.ptr);
            }
        }
        resolved[idx] = actual;
        try abi_args.append(actual.ptr);
        if (actual.owned_heap_ptr) |heap_ptr| {
            try owned_heap_args.append(heap_ptr);
        }
    }

    if (proc_sig) |sig| {
        for (slots, 0..) |maybe_arg, idx| {
            if (idx >= sig.args.len or !sig.args[idx].requires_descriptor) continue;
            const desc = if (maybe_arg) |arg| blk: {
                if (resolved[idx]) |actual| {
                    if (actual.descriptor_actual) |descriptor| {
                        break :blk materializeKnownActualDescriptor(ctx, builder, descriptor, sig.args[idx]) catch try emptyDescriptor(ctx, builder);
                    }
                }
                break :blk materializeActualDescriptor(ctx, builder, arg, sig.args[idx]) catch try emptyDescriptor(ctx, builder);
            } else try emptyDescriptor(ctx, builder);
            try abi_args.append(desc.extent_ptr);
            try abi_args.append(desc.multiplier_ptr);
        }
        if (result_len) |len_val| {
            try abi_args.append(len_val);
        }
        for (slots, 0..) |maybe_arg, idx| {
            const formal_is_character = idx < sig.args.len and sig.args[idx].type_spec.lowered_kind == .character;
            if (maybe_arg) |arg| {
                if (try emitCharacterLengthArg(ctx, builder, arg)) |len_val| {
                    try abi_args.append(len_val);
                }
            } else if (formal_is_character) {
                try abi_args.append(try ctx.abiCharacterLenConst(0));
            }
        }
        return;
    }

    if (result_len) |len_val| {
        try abi_args.append(len_val);
    }
    for (slots) |maybe_arg| {
        const arg = maybe_arg orelse continue;
        if (try emitCharacterLengthArg(ctx, builder, arg)) |len_val| {
            try abi_args.append(len_val);
        }
    }
}
