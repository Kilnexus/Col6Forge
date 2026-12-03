// TRANSFER intrinsic dispatch: source byte extraction and result buffer
// construction. Extracted from dispatch.zig to keep that file inside the
// architecture line budget; the function bodies are unchanged.
const std = @import("std");
const ast = @import("../../../../input.zig");
const common = @import("../../common.zig");
const utils = @import("../../utils.zig");
const casting = @import("../casting.zig");
const array_actuals = @import("../call/array_actuals.zig");
const dispatch = @import("../dispatch/mod.zig");
const const_components = @import("../../../shared/const_components.zig");
const memory_intrinsics = @import("../../../shared/memory_intrinsics.zig");
const evaluator = @import("../../../../../semantic/evaluator.zig");
const shared = @import("shared.zig");

const Expr = shared.Expr;
const Context = shared.Context;
const IRType = shared.IRType;
const ValueRef = shared.ValueRef;
const EmitError = shared.EmitError;

const TransferScalarResultInfo = struct {
    storage_size: usize,
    value_ty: ?IRType,
};

const TransferSourceBytes = struct {
    ptr: ValueRef,
    size: ValueRef,
};

pub fn emitIntrinsicTransfer(ctx: *Context, builder: anytype, args: []*Expr) EmitError!ValueRef {
    if (args.len < 2 or args.len > 3) return error.InvalidIntrinsicCall;
    if (args.len == 3) return error.UnsupportedIntrinsicType;

    if (try emitIntrinsicTransferCharacterResult(ctx, builder, args[0], args[1])) |char_result| {
        return char_result;
    }

    const result = try transferScalarResultInfo(ctx, args[1]);
    const dst_ptr = try allocaByteBuffer(ctx, builder, result.storage_size);
    try zeroByteBuffer(ctx, builder, dst_ptr, try ctx.constI64(@intCast(result.storage_size)));

    const src = try transferSourceBytes(ctx, builder, args[0]);
    const dst_size = try ctx.constI64(@intCast(result.storage_size));
    const copy_len = try emitTransferMinI64(ctx, builder, src.size, dst_size);
    try emitMemcpyBytes(ctx, builder, dst_ptr, src.ptr, copy_len);

    if (result.value_ty == null) {
        return .{ .name = dst_ptr.name, .ty = .ptr, .is_ptr = false };
    }

    const tmp = try ctx.nextTemp();
    try builder.load(tmp, result.value_ty.?, dst_ptr);
    return .{ .name = tmp, .ty = result.value_ty.?, .is_ptr = false };
}

fn emitIntrinsicTransferCharacterResult(
    ctx: *Context,
    builder: anytype,
    source_expr: *Expr,
    mold_expr: *Expr,
) EmitError!?ValueRef {
    if (!dispatch.isCharacterExpr(ctx, mold_expr)) return null;
    var char_len = (try dispatch.emitCharacterLenValue(ctx, builder, mold_expr)) orelse return error.UnsupportedIntrinsicType;
    if (char_len.ty != .i64) char_len = try casting.coerce(ctx, builder, char_len, .i64);

    const is_zero_name = try ctx.nextTemp();
    try builder.compare(is_zero_name, "icmp", "eq", .i64, char_len, try ctx.constI64(0));
    const storage_len_name = try ctx.nextTemp();
    try builder.select(
        storage_len_name,
        .i64,
        .{ .name = is_zero_name, .ty = .i1, .is_ptr = false },
        try ctx.constI64(1),
        char_len,
    );
    const storage_len = ValueRef{ .name = storage_len_name, .ty = .i64, .is_ptr = false };

    const dst_name = try ctx.nextTemp();
    try builder.allocaArrayValue(dst_name, .i8, storage_len);
    const dst_ptr = ValueRef{ .name = dst_name, .ty = .ptr, .is_ptr = true };
    try zeroByteBuffer(ctx, builder, dst_ptr, char_len);

    const src = try transferSourceBytes(ctx, builder, source_expr);
    const copy_len = try emitTransferMinI64(ctx, builder, src.size, char_len);
    try emitMemcpyBytes(ctx, builder, dst_ptr, src.ptr, copy_len);
    return .{ .name = dst_name, .ty = .ptr, .is_ptr = false };
}

fn transferScalarResultInfo(ctx: *Context, mold: *Expr) EmitError!TransferScalarResultInfo {
    if (ctx.derivedTypeNameForExpr(mold)) |derived_name| {
        const layout = ctx.findDerivedTypeLayout(derived_name) orelse return error.UnknownSymbol;
        if (isBuiltinIsoCPointerType(derived_name)) {
            return .{
                .storage_size = layout.size,
                .value_ty = .ptr,
            };
        }
        return .{
            .storage_size = layout.size,
            .value_ty = null,
        };
    }

    switch (mold.*) {
        .identifier => |name| {
            const sym = ctx.findSymbol(name) orelse return error.UnknownSymbol;
            if (sym.isCharacter()) return error.UnsupportedIntrinsicType;
            const storage_ty = common.symbolStorageIRType(sym, ctx.options.target_layout);
            const value_ty = switch (sym.loweredKind()) {
                .logical => ctx.typeFromKind(sym.loweredKind()),
                else => if (sym.loweredKind() == .derived) null else ctx.typeFromKind(sym.loweredKind()),
            };
            return .{
                .storage_size = byteSizeForIRType(storage_ty),
                .value_ty = value_ty,
            };
        },
        .literal => |lit| switch (lit.kind) {
            .integer => {
                const ty = integerLiteralIRType(ctx, lit.text);
                return .{ .storage_size = byteSizeForIRType(ty), .value_ty = ty };
            },
            .real => {
                const ty = casting.exprType(ctx, mold) catch return error.UnsupportedIntrinsicType;
                return .{ .storage_size = byteSizeForIRType(ty), .value_ty = ty };
            },
            .logical => {
                const storage_ty = ctx.defaultIntegerIRType();
                return .{ .storage_size = byteSizeForIRType(storage_ty), .value_ty = .i1 };
            },
            else => return error.UnsupportedIntrinsicType,
        },
        else => {
            const ty = casting.exprType(ctx, mold) catch return error.UnsupportedIntrinsicType;
            return .{ .storage_size = byteSizeForIRType(ty), .value_ty = ty };
        },
    }
}

fn transferSourceBytes(ctx: *Context, builder: anytype, expr: *Expr) EmitError!TransferSourceBytes {
    if (evaluator.evalConst(expr, transferConstResolver(ctx)) catch null) |const_value| {
        switch (const_value) {
            .string => |bytes| {
                const ptr = try emitConstTransferByteBuffer(ctx, builder, bytes);
                return .{ .ptr = ptr, .size = try ctx.constI64(@intCast(bytes.len)) };
            },
            else => {},
        }
    }

    if (try array_actuals.resolveArrayActual(ctx, builder, expr)) |actual| {
        const elem_count = try array_actuals.emitExtentProductI64(ctx, builder, actual.extents);
        var total_bytes = try array_actuals.emitMulI64(ctx, builder, elem_count, try ctx.constI64(@intCast(byteSizeForIRType(actual.elem_ty))));
        if (!array_actuals.valueRefEquals(actual.address_scale, try ctx.constI64(1))) {
            total_bytes = try array_actuals.emitMulI64(ctx, builder, total_bytes, actual.address_scale);
        }
        return .{ .ptr = actual.base_ptr, .size = total_bytes };
    }

    if (try dispatch.emitCharacterValuePlan(ctx, builder, expr)) |char_plan| {
        var char_len = char_plan.logical_len;
        if (char_len.ty != .i64) char_len = try casting.coerce(ctx, builder, char_len, .i64);
        return .{ .ptr = char_plan.ptr, .size = char_len };
    }

    switch (expr.*) {
        .literal => |lit| switch (lit.kind) {
            .string => {
                const ptr = try casting.emitLiteral(ctx, builder, lit);
                const len = try ctx.constI64(@intCast(utils.decodedStringLen(lit.text)));
                return .{ .ptr = .{ .name = ptr.name, .ty = .ptr, .is_ptr = true }, .size = len };
            },
            .hollerith => {
                const ptr = try casting.emitLiteral(ctx, builder, lit);
                const bytes = utils.hollerithBytes(lit.text) orelse return error.UnsupportedIntrinsicType;
                return .{ .ptr = .{ .name = ptr.name, .ty = .ptr, .is_ptr = true }, .size = try ctx.constI64(@intCast(bytes.len)) };
            },
            else => {},
        },
        else => {},
    }

    if (ctx.derivedTypeNameForExpr(expr)) |derived_name| {
        if (!isBuiltinIsoCPointerType(derived_name)) {
            const layout = ctx.findDerivedTypeLayout(derived_name) orelse return error.UnknownSymbol;
            const value = try callValue(ctx, builder, expr);
            return .{
                .ptr = .{ .name = value.name, .ty = .ptr, .is_ptr = true },
                .size = try ctx.constI64(@intCast(layout.size)),
            };
        }
    }

    const value = try callValue(ctx, builder, expr);
    const alloc_ty = if (value.ty == .i1) ctx.defaultIntegerIRType() else value.ty;
    const tmp = try ctx.nextTemp();
    try builder.alloca(tmp, alloc_ty);
    const ptr = ValueRef{ .name = tmp, .ty = .ptr, .is_ptr = true };
    const stored = if (alloc_ty == value.ty) value else try casting.coerce(ctx, builder, value, alloc_ty);
    try builder.store(stored, ptr);
    return .{
        .ptr = ptr,
        .size = try ctx.constI64(@intCast(byteSizeForIRType(alloc_ty))),
    };
}

fn callValue(ctx: *Context, builder: anytype, expr: *Expr) EmitError!ValueRef {
    return dispatch.emitExpr(ctx, builder, expr);
}

fn allocaByteBuffer(ctx: *Context, builder: anytype, size: usize) EmitError!ValueRef {
    const name = try ctx.nextTemp();
    if (size <= 1) {
        try builder.alloca(name, .i8);
    } else {
        try builder.allocaArray(name, .i8, size);
    }
    return .{ .name = name, .ty = .ptr, .is_ptr = true };
}

fn zeroByteBuffer(ctx: *Context, builder: anytype, ptr: ValueRef, size: ValueRef) EmitError!void {
    const memset_name = try ctx.ensureDeclRaw("llvm.memset.p0.i64", .void, &[_]IRType{ .ptr, .i8, .i64, .i1 }, false);
    try builder.callTyped(null, .void, memset_name, &.{ ptr, .{ .name = "0", .ty = .i8, .is_ptr = false }, size, .{ .name = "false", .ty = .i1, .is_ptr = false } });
}

const emitMemcpyBytes = memory_intrinsics.emitMemcpyBytes;

fn emitTransferMinI64(ctx: *Context, builder: anytype, lhs: ValueRef, rhs: ValueRef) EmitError!ValueRef {
    const cmp_name = try ctx.nextTemp();
    try builder.compare(cmp_name, "icmp", "ule", .i64, lhs, rhs);
    const cmp = ValueRef{ .name = cmp_name, .ty = .i1, .is_ptr = false };
    const min_name = try ctx.nextTemp();
    try builder.select(min_name, .i64, cmp, lhs, rhs);
    return .{ .name = min_name, .ty = .i64, .is_ptr = false };
}

fn byteSizeForIRType(ty: IRType) usize {
    return switch (ty) {
        .i1 => 1,
        .i8 => 1,
        .i32 => 4,
        .i64 => 8,
        .f32 => 4,
        .f64 => 8,
        .v2f32 => 8,
        .complex_f32 => 8,
        .complex_f64 => 16,
        .ptr => @sizeOf(usize),
        .void => 0,
    };
}

fn transferConstResolver(ctx: *Context) evaluator.ConstResolver {
    return .{
        .ctx = ctx,
        .resolveFn = resolveTransferConstValue,
        .componentConstFn = resolveTransferComponentConstValue,
    };
}

fn resolveTransferConstValue(raw_ctx: *anyopaque, name: []const u8) ?ast.sema.ConstValue {
    const ctx: *Context = @ptrCast(@alignCast(raw_ctx));
    const sym = ctx.findSymbol(name) orelse return null;
    return sym.const_value;
}

fn resolveTransferComponentConstValue(raw_ctx: *anyopaque, base: *const Expr, name: []const u8) ?ast.sema.ConstValue {
    const ctx: *Context = @ptrCast(@alignCast(raw_ctx));
    return const_components.resolveDerivedComponentConstValue(ctx, transferConstResolver(ctx), base, name);
}

fn emitConstTransferByteBuffer(ctx: *Context, builder: anytype, bytes: []const u8) EmitError!ValueRef {
    const ptr = try allocaByteBuffer(ctx, builder, if (bytes.len == 0) 1 else bytes.len);
    for (bytes, 0..) |byte, idx| {
        const elem_ptr = if (idx == 0) ptr else blk: {
            const elem_ptr_name = try ctx.nextTemp();
            try builder.gep(elem_ptr_name, .i8, ptr, try ctx.constI64(@intCast(idx)));
            break :blk ValueRef{ .name = elem_ptr_name, .ty = .ptr, .is_ptr = true };
        };
        try builder.store(.{ .name = std.fmt.allocPrint(ctx.allocator, "{d}", .{byte}) catch "0", .ty = .i8, .is_ptr = false }, elem_ptr);
    }
    return ptr;
}

fn integerLiteralIRType(ctx: *Context, text: []const u8) IRType {
    const suffix = literalKindSuffix(text) orelse return ctx.defaultIntegerIRType();
    if (suffix.len == 0) return ctx.defaultIntegerIRType();

    var all_digits = true;
    for (suffix) |ch| {
        if (!std.ascii.isDigit(ch)) {
            all_digits = false;
            break;
        }
    }
    if (all_digits) {
        const kind_value = std.fmt.parseInt(i64, suffix, 10) catch return ctx.defaultIntegerIRType();
        return if (kind_value >= 8) .i64 else .i32;
    }
    if (containsIgnoreCase(suffix, "intptr") or
        containsIgnoreCase(suffix, "int64") or
        containsIgnoreCase(suffix, "size_t"))
    {
        return .i64;
    }
    return ctx.defaultIntegerIRType();
}

fn literalKindSuffix(text: []const u8) ?[]const u8 {
    const idx = std.mem.lastIndexOfScalar(u8, text, '_') orelse return null;
    if (idx + 1 >= text.len) return null;
    return text[idx + 1 ..];
}

fn isBuiltinIsoCPointerType(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "c_ptr") or std.ascii.eqlIgnoreCase(name, "c_funptr");
}

fn containsIgnoreCase(haystack: []const u8, needle: []const u8) bool {
    if (needle.len == 0) return true;
    if (haystack.len < needle.len) return false;
    var start: usize = 0;
    while (start + needle.len <= haystack.len) : (start += 1) {
        if (std.ascii.eqlIgnoreCase(haystack[start .. start + needle.len], needle)) return true;
    }
    return false;
}
