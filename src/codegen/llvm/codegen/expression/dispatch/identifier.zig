const ast = @import("../../../../input.zig");
const ir = @import("../../../../ir.zig");
const llvm_types = @import("../../../types.zig");
const common = @import("../../common.zig");

const casting = @import("../casting.zig");
const shared = @import("shared.zig");

const Context = shared.Context;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

pub fn emitResolved(
    ctx: *Context,
    builder: anytype,
    name: []const u8,
    sym: ast.sema.Symbol,
) EmitError!ValueRef {
    if (sym.kind == .parameter) {
        if (sym.const_value) |value| return casting.emitConstTypedForSpec(ctx, builder, value, sym.type_spec);
    }
    if (!ctx.locals.contains(name) and common.isIsoCNullPointerNamedConstant(sym, name)) {
        return .{ .name = "null", .ty = .ptr, .is_ptr = false };
    }
    if (sym.is_pointer) {
        const data_ptr = try emitPointerValue(ctx, builder, name);
        if (isScalarDataPointer(ctx, name, sym)) {
            return emitScalarPointeeValue(ctx, builder, data_ptr, sym.type_spec);
        }
        return data_ptr;
    }
    if (sym.isCharacter()) {
        const ptr = try ctx.getPointer(name);
        return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
    }
    const ptr = try ctx.getPointer(name);
    if (sym.loweredKind() == .derived) {
        if (sym.storage == .dummy) {
            return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
        }
        if (common.localHoldsDataPointer(sym)) {
            return .{ .name = ptr.name, .ty = .ptr, .is_ptr = false };
        }
        const tmp = try ctx.nextTemp();
        try builder.load(tmp, .ptr, ptr);
        return .{ .name = tmp, .ty = .ptr, .is_ptr = false };
    }
    const ty = ctx.typeForSymbol(sym);
    const load_ty = common.symbolStorageIRType(sym, ctx.options.target_layout);
    const tmp = try ctx.nextTemp();
    try builder.load(tmp, load_ty, ptr);
    var value = ValueRef{ .name = tmp, .ty = load_ty, .is_ptr = false };
    if (sym.loweredKind() == .logical) {
        value = try casting.coerce(ctx, builder, value, ty);
    }
    return value;
}

pub fn emitPointerValue(ctx: *Context, builder: anytype, name: []const u8) EmitError!ValueRef {
    const slot = try ctx.getPointer(name);
    const tmp = try ctx.nextTemp();
    try builder.load(tmp, .ptr, slot);
    return .{ .name = tmp, .ty = .ptr, .is_ptr = false };
}

pub fn emitScalarPointeeValue(
    ctx: *Context,
    builder: anytype,
    data_ptr: ValueRef,
    spec: ast.sema.TypeSpec,
) EmitError!ValueRef {
    const kind = spec.lowered_kind;
    const value_ty = if (kind == .logical) ctx.typeFromKind(kind) else ctx.typeForTypeSpec(spec);
    const load_ty = if (kind == .logical)
        llvm_types.defaultIntegerType(ctx.options.target_layout)
    else
        ctx.typeForTypeSpec(spec);
    const tmp = try ctx.nextTemp();
    try builder.load(tmp, load_ty, data_ptr);
    var value = ValueRef{ .name = tmp, .ty = load_ty, .is_ptr = false };
    if (kind == .logical) value = try casting.coerce(ctx, builder, value, value_ty);
    return value;
}

fn isScalarDataPointer(ctx: *Context, name: []const u8, sym: ast.sema.Symbol) bool {
    return sym.kind == .variable and
        sym.dims.len == 0 and
        !sym.isCharacter() and
        sym.loweredKind() != .derived and
        ctx.lookupKnownProcedureSig(name) == null;
}
