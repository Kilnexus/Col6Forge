const std = @import("std");
const ast = @import("../../../input.zig");
const llvm_types = @import("../../types.zig");
const common = @import("../../codegen/common.zig");
const context = @import("../../codegen/context/mod.zig");
const expr = @import("../../codegen/expression/mod.zig");
const utils = @import("../../codegen/utils.zig");

const Context = context.Context;
const ValueRef = context.ValueRef;

const EmitError = anyerror;

const io_utils = @import("utils.zig");
const array_helpers = @import("array_helpers.zig");
const implied_helpers = @import("implied_helpers.zig");
const expansion = @import("expansion.zig");
const stream_chunks = @import("stream_chunks.zig");
const typed_slices = @import("typed_slices.zig");

const charLenForExpr = io_utils.charLenForExpr;
const emitStackValue = io_utils.emitStackValue;
const emitStackIoScalarValue = io_utils.emitStackIoScalarValue;
const emitImpliedFinalCount = io_utils.emitImpliedFinalCount;
const emitImpliedBasePtr = io_utils.emitImpliedBasePtr;
const evalConstIntSem = io_utils.evalConstIntSem;
const intLiteralValue = io_utils.intLiteralValue;
const defaultIntegerKind = io_utils.defaultIntegerKind;
const scalarRuntimeKind = io_utils.scalarRuntimeKind;
const scalarByteSize = io_utils.scalarByteSize;
const coerceRuntimeI32 = io_utils.coerceRuntimeI32;
const ioScalarStorageIRType = io_utils.ioScalarStorageIRType;
const blockTransferKindForSymbol = io_utils.blockTransferKindForSymbol;
const expandIoArgs = expansion.expandIoArgs;
const emitChunkedStream = stream_chunks.emitChunkedStream;
const impliedLoopDim = implied_helpers.impliedLoopDim;
const impliedStrideForDim = implied_helpers.impliedStrideForDims;
const impliedStrideForSymbolDim = implied_helpers.impliedStrideForSymbolDim;
const max_packed_array_elems: usize = 4096;

const UnformattedArgs = struct {
    ptrs: std.array_list.Managed(ValueRef),
    kinds: std.array_list.Managed(u8),
    lens: std.array_list.Managed(i32),

    fn init(allocator: std.mem.Allocator) UnformattedArgs {
        return .{
            .ptrs = std.array_list.Managed(ValueRef).init(allocator),
            .kinds = std.array_list.Managed(u8).init(allocator),
            .lens = std.array_list.Managed(i32).init(allocator),
        };
    }

    pub fn deinit(self: *UnformattedArgs) void {
        self.ptrs.deinit();
        self.kinds.deinit();
        self.lens.deinit();
    }
};

fn kindForScalarType(ctx: *Context, ty: utils.IRType) EmitError!u8 {
    return scalarRuntimeKind(ctx, ty);
}

fn appendArg(args: *UnformattedArgs, ptr: ValueRef, kind: u8, len: i32) EmitError!void {
    try args.ptrs.append(ptr);
    try args.kinds.append(kind);
    try args.lens.append(len);
}

fn appendArrayArgs(ctx: *Context, builder: anytype, args: *UnformattedArgs, sym: anytype) EmitError!void {
    const elem_count = ctx.arrayElemCountForSymbol(sym) catch return error.ArrayDimNotConstant;
    if (elem_count > max_packed_array_elems) return error.ArrayArgTooLargeForPackedIo;
    const base_ptr = try ctx.getPointer(sym.name);
    const elem_ty = common.symbolElementIRType(sym, ctx.options.target_layout);
    const char_len = common.symbolCharacterLenOrOne(sym);

    var idx: usize = 0;
    while (idx < elem_count) : (idx += 1) {
        var offset_val = try ctx.constI32(@intCast(idx));
        if (sym.isCharacter() and char_len > 1) {
            const scale = try ctx.constI32(@intCast(char_len));
            const mul_tmp = try ctx.nextTemp();
            try builder.binary(mul_tmp, "mul", .i32, offset_val, scale);
            offset_val = .{ .name = mul_tmp, .ty = .i32, .is_ptr = false };
        }
        const ptr_name = try ctx.nextTemp();
        try builder.gep(ptr_name, elem_ty, base_ptr, offset_val);
        const ptr = ValueRef{ .name = ptr_name, .ty = .ptr, .is_ptr = true };

        if (sym.isCharacter()) {
            if (char_len > std.math.maxInt(i32)) return error.IntegerOverflow;
            try appendArg(args, ptr, 's', @intCast(char_len));
        } else {
            const kind = try kindForScalarType(ctx, elem_ty);
            try appendArg(args, ptr, kind, 0);
        }
    }
}

fn buildUnformattedWriteArgs(ctx: *Context, builder: anytype, expanded_args: []*ast.Expr) EmitError!UnformattedArgs {
    var out = UnformattedArgs.init(ctx.allocator);
    errdefer out.deinit();

    for (expanded_args) |arg| {
        if (arg.* == .identifier) {
            const sym = ctx.findSymbol(arg.identifier) orelse return error.UnknownSymbol;
            if (sym.dims.len > 0) {
                try appendArrayArgs(ctx, builder, &out, sym);
                continue;
            }
        }

        const source_ptr = expr.emitLValue(ctx, builder, arg) catch null;
        const value = try expr.emitExpr(ctx, builder, arg);
        if (value.ty == .ptr) {
            const len = charLenForExpr(ctx, arg) orelse 1;
            if (len > std.math.maxInt(i32)) return error.IntegerOverflow;
            try appendArg(&out, .{ .name = value.name, .ty = .ptr, .is_ptr = true }, 's', @intCast(len));
            continue;
        }
        if (source_ptr) |ptr| {
            const kind = try kindForScalarType(ctx, value.ty);
            try appendArg(&out, ptr, kind, 0);
            continue;
        }

        const kind = try kindForScalarType(ctx, value.ty);
        const ptr = try emitStackIoScalarValue(ctx, builder, value);
        try appendArg(&out, ptr, kind, 0);
    }

    return out;
}

fn buildUnformattedReadArgs(ctx: *Context, builder: anytype, expanded_args: []*ast.Expr) EmitError!UnformattedArgs {
    var out = UnformattedArgs.init(ctx.allocator);
    errdefer out.deinit();

    for (expanded_args) |arg| {
        if (arg.* == .identifier) {
            const sym = ctx.findSymbol(arg.identifier) orelse return error.UnknownSymbol;
            if (sym.dims.len > 0) {
                try appendArrayArgs(ctx, builder, &out, sym);
                continue;
            }
        }

        const ptr = try expr.emitLValue(ctx, builder, arg);
        const ty = try expr.exprType(ctx, arg);
        if (ty == .ptr) {
            const len = charLenForExpr(ctx, arg) orelse 1;
            if (len > std.math.maxInt(i32)) return error.IntegerOverflow;
            try appendArg(&out, ptr, 's', @intCast(len));
            continue;
        }

        const kind = try kindForScalarType(ctx, ty);
        try appendArg(&out, ptr, kind, 0);
    }

    return out;
}

fn packUnformattedArgs(
    ctx: *Context,
    builder: anytype,
    args: *UnformattedArgs,
) EmitError!io_utils.PackedIoArgs {
    return io_utils.packIoArgs(ctx, builder, args);
}

const emitArrayElemCountI32 = array_helpers.emitArrayElemCountI32;

const BlockTransfer = struct {
    kind: u8,
    elem_len: i32,
    count: ValueRef,
    stride: ValueRef,
    base_ptr: ValueRef,
};

fn byteSizeForSymbol(ctx: *Context, sym: anytype) ?i64 {
    return switch (sym.loweredKind()) {
        .integer => scalarByteSize(ctx.defaultIntegerIRType()),
        .real => 4,
        .double_precision, .complex => 8,
        .complex_double => 16,
        .logical => scalarByteSize(ctx.defaultIntegerIRType()),
        .character => @as(i64, @intCast(common.symbolCharacterLenOrOne(sym))),
        .derived => null,
    };
}

fn mulI32ByConst(ctx: *Context, builder: anytype, value: ValueRef, factor: i64) EmitError!ValueRef {
    if (factor == 0) return ctx.constI32(0);
    if (factor == 1) return value;
    const mul_tmp = try ctx.nextTemp();
    try builder.binary(mul_tmp, "mul", .i32, value, try ctx.constI32(factor));
    return .{ .name = mul_tmp, .ty = .i32, .is_ptr = false };
}

fn addI32Values(ctx: *Context, builder: anytype, lhs: ValueRef, rhs: ValueRef) EmitError!ValueRef {
    if (std.mem.eql(u8, lhs.name, "0")) return rhs;
    if (std.mem.eql(u8, rhs.name, "0")) return lhs;
    const add_tmp = try ctx.nextTemp();
    try builder.binary(add_tmp, "add", .i32, lhs, rhs);
    return .{ .name = add_tmp, .ty = .i32, .is_ptr = false };
}

fn emitExpandedArgByteSize(ctx: *Context, builder: anytype, arg: *ast.Expr) EmitError!ValueRef {
    if (arg.* == .identifier) {
        const sym = ctx.findSymbol(arg.identifier) orelse return error.UnknownSymbol;
        if (sym.dims.len > 0) {
            const elem_count = try emitArrayElemCountI32(ctx, builder, sym);
            const elem_size = byteSizeForSymbol(ctx, sym) orelse return error.UnsupportedIntrinsicType;
            return mulI32ByConst(ctx, builder, elem_count, elem_size);
        }
        if (sym.loweredKind() == .logical) {
            const byte_size = scalarByteSize(common.symbolStorageIRType(sym, ctx.options.target_layout)) orelse return error.UnsupportedIntrinsicType;
            return ctx.constI32(byte_size);
        }
    }

    const ty = try expr.exprType(ctx, arg);
    if (ty == .ptr) {
        const char_len = charLenForExpr(ctx, arg) orelse 1;
        return ctx.constI32(@intCast(char_len));
    }
    const storage_ty = (try ioScalarStorageIRType(ctx, arg)) orelse return error.UnsupportedIntrinsicType;
    const byte_size = scalarByteSize(storage_ty) orelse return error.UnsupportedIntrinsicType;
    return ctx.constI32(byte_size);
}

fn emitExpandedArgsByteSize(ctx: *Context, builder: anytype, args: []*ast.Expr) EmitError!ValueRef {
    var total = try ctx.constI32(0);
    for (args) |arg| {
        total = try addI32Values(ctx, builder, total, try emitExpandedArgByteSize(ctx, builder, arg));
    }
    return total;
}

fn emitStaticSliceByteSize(ctx: *Context, builder: anytype, args: []*ast.Expr) EmitError!ValueRef {
    var expanded = try expandIoArgs(ctx, args);
    defer expanded.deinit(ctx.allocator);
    return emitExpandedArgsByteSize(ctx, builder, expanded.items);
}

fn emitDynamicImpliedDoTransfer(
    ctx: *Context,
    builder: anytype,
    arg: *ast.Expr,
) EmitError!?BlockTransfer {
    if (arg.* != .implied_do) return null;

    const implied = arg.implied_do;
    if (implied.items.len != 1) return null;
    if (implied.items[0].* != .call_or_subscript) return null;

    const call = implied.items[0].call_or_subscript;
    const sym = ctx.findSymbol(call.name) orelse return null;
    if (sym.dims.len == 0 or call.args.len != sym.dims.len) return null;

    const loop_dim = impliedLoopDim(call.args, implied.var_name) orelse return null;
    const step_val: i64 = if (implied.step) |step_expr|
        (try evalConstIntSem(ctx, step_expr)) orelse intLiteralValue(step_expr) orelse return null
    else
        1;
    if (step_val != 1) return null;

    const kind_info = blockTransferKindForSymbol(ctx, sym) orelse return null;
    return .{
        .kind = kind_info.kind,
        .elem_len = kind_info.elem_len,
        .count = try emitImpliedFinalCount(ctx, builder, implied.start, implied.end, implied.step),
        .stride = try impliedStrideForSymbolDim(ctx, builder, sym, loop_dim, null),
        .base_ptr = try emitImpliedBasePtr(ctx, builder, call, loop_dim, implied.start),
    };
}

fn emitRangeSectionTransfer(
    ctx: *Context,
    builder: anytype,
    arg: *ast.Expr,
) EmitError!?BlockTransfer {
    if (arg.* != .call_or_subscript) return null;

    const call = arg.call_or_subscript;
    const sym = ctx.findSymbol(call.name) orelse return null;
    if (sym.dims.len == 0 or call.args.len != sym.dims.len) return null;

    var loop_dim: ?usize = null;
    for (call.args, 0..) |sub_arg, idx| {
        if (sub_arg.* != .dim_range) continue;
        if (loop_dim != null) return null;
        const range = sub_arg.dim_range;
        if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) return null;
        loop_dim = idx;
    }
    const dim = loop_dim orelse return null;
    const range = call.args[dim].dim_range;

    const start_expr = range.lower orelse blk: {
        const one = try ctx.allocator.create(ast.Expr);
        one.* = .{ .literal = .{ .kind = .integer, .text = "1" } };
        break :blk one;
    };
    defer if (range.lower == null) ctx.allocator.destroy(start_expr);

    const kind_info = blockTransferKindForSymbol(ctx, sym) orelse return null;
    return .{
        .kind = kind_info.kind,
        .elem_len = kind_info.elem_len,
        .count = try emitImpliedFinalCount(ctx, builder, start_expr, range.upper, range.stride),
        .stride = try impliedStrideForSymbolDim(ctx, builder, sym, dim, range.stride),
        .base_ptr = try emitImpliedBasePtr(ctx, builder, call, dim, start_expr),
    };
}

fn emitWholeArrayTransfer(
    ctx: *Context,
    builder: anytype,
    arg: *ast.Expr,
) EmitError!?BlockTransfer {
    if (arg.* != .identifier) return null;
    const sym = ctx.findSymbol(arg.identifier) orelse return null;
    if (sym.dims.len == 0) return null;

    const kind_info = blockTransferKindForSymbol(ctx, sym) orelse return null;
    return .{
        .kind = kind_info.kind,
        .elem_len = kind_info.elem_len,
        .count = try emitArrayElemCountI32(ctx, builder, sym),
        .stride = try ctx.constI32(1),
        .base_ptr = try ctx.getPointer(sym.name),
    };
}

fn emitBlockTransferIfPossible(
    ctx: *Context,
    builder: anytype,
    arg: *ast.Expr,
) EmitError!?BlockTransfer {
    if (try emitWholeArrayTransfer(ctx, builder, arg)) |transfer| return transfer;
    if (try emitRangeSectionTransfer(ctx, builder, arg)) |transfer| return transfer;
    return emitDynamicImpliedDoTransfer(ctx, builder, arg);
}

fn blockTransferElementByteSize(ctx: *Context, transfer: BlockTransfer) EmitError!i64 {
    if (transfer.elem_len != 0) return transfer.elem_len;
    return switch (transfer.kind) {
        'i', 'f' => 4,
        'j', 'd', 'c' => 8,
        'z' => 16,
        'l' => scalarByteSize(ctx.defaultIntegerIRType()) orelse return error.UnsupportedIntrinsicType,
        else => error.UnsupportedIntrinsicType,
    };
}

fn emitUnformattedArgByteSize(ctx: *Context, builder: anytype, arg: *ast.Expr) EmitError!ValueRef {
    if (try emitWholeArrayTransfer(ctx, builder, arg)) |transfer| {
        return mulI32ByConst(ctx, builder, transfer.count, try blockTransferElementByteSize(ctx, transfer));
    }
    if (try emitRangeSectionTransfer(ctx, builder, arg)) |transfer| {
        return mulI32ByConst(ctx, builder, transfer.count, try blockTransferElementByteSize(ctx, transfer));
    }
    if (try emitDynamicImpliedDoTransfer(ctx, builder, arg)) |transfer| {
        return mulI32ByConst(ctx, builder, transfer.count, try blockTransferElementByteSize(ctx, transfer));
    }
    var one_arg = [_]*ast.Expr{arg};
    return emitStaticSliceByteSize(ctx, builder, one_arg[0..]);
}

fn emitUnformattedRecordSize(ctx: *Context, builder: anytype, args: []*ast.Expr) EmitError!ValueRef {
    var total = try ctx.constI32(0);
    for (args) |arg| {
        total = try addI32Values(ctx, builder, total, try emitUnformattedArgByteSize(ctx, builder, arg));
    }
    return total;
}

fn emitUnformattedWriteTypedSlice(
    ctx: *Context,
    builder: anytype,
    state: ValueRef,
    args: []*ast.Expr,
) EmitError!void {
    return typed_slices.emitTypedSlice(ctx, builder, state, args, buildUnformattedWriteArgs, packUnformattedArgs, "col6forge_unformatted_write_stream_typed");
}

fn emitUnformattedReadTypedSlice(
    ctx: *Context,
    builder: anytype,
    state: ValueRef,
    args: []*ast.Expr,
) EmitError!void {
    return typed_slices.emitTypedSlice(ctx, builder, state, args, buildUnformattedReadArgs, packUnformattedArgs, "col6forge_unformatted_read_stream_typed");
}

fn emitUnformattedWriteBlockTransfer(ctx: *Context, builder: anytype, state: ValueRef, transfer: BlockTransfer) EmitError!void {
    const decl = try ctx.ensureDeclRaw("col6forge_unformatted_write_stream_n", .i32, &[_]utils.IRType{ .ptr, .i32, .i32, .i32, .i32, .ptr }, false);
    try builder.callTyped(null, .i32, decl, &.{
        state,
        try ctx.constI32(transfer.kind),
        try ctx.constI32(transfer.elem_len),
        transfer.count,
        transfer.stride,
        transfer.base_ptr,
    });
}

fn emitUnformattedReadBlockTransfer(ctx: *Context, builder: anytype, state: ValueRef, transfer: BlockTransfer) EmitError!void {
    const decl = try ctx.ensureDeclRaw("col6forge_unformatted_read_stream_n", .i32, &[_]utils.IRType{ .ptr, .i32, .i32, .i32, .i32, .ptr }, false);
    try builder.callTyped(null, .i32, decl, &.{
        state,
        try ctx.constI32(transfer.kind),
        try ctx.constI32(transfer.elem_len),
        transfer.count,
        transfer.stride,
        transfer.base_ptr,
    });
}

fn emitUnformattedWriteStream(ctx: *Context, builder: anytype, state: ValueRef, args: []*ast.Expr) EmitError!void {
    try emitChunkedStream(
        ctx,
        builder,
        state,
        args,
        emitBlockTransferIfPossible,
        emitUnformattedWriteTypedSlice,
        emitUnformattedWriteBlockTransfer,
    );
}

fn emitUnformattedReadStream(ctx: *Context, builder: anytype, state: ValueRef, args: []*ast.Expr) EmitError!void {
    try emitChunkedStream(
        ctx,
        builder,
        state,
        args,
        emitBlockTransferIfPossible,
        emitUnformattedReadTypedSlice,
        emitUnformattedReadBlockTransfer,
    );
}

fn findSingleArrayArg(ctx: *Context, args: []*ast.Expr) ?usize {
    var found: ?usize = null;
    for (args, 0..) |arg, idx| {
        if (arg.* != .identifier) continue;
        const sym = ctx.findSymbol(arg.identifier) orelse continue;
        if (sym.dims.len == 0) continue;
        if (found != null) return null;
        found = idx;
    }
    return found;
}

fn findSingleImpliedDoArg(args: []*ast.Expr) ?usize {
    var found: ?usize = null;
    for (args, 0..) |arg, idx| {
        if (arg.* != .implied_do) continue;
        if (found != null) return null;
        found = idx;
    }
    return found;
}

pub fn emitUnformattedWrite(ctx: *Context, builder: anytype, write: ast.WriteStmt) EmitError!void {
    const unit_value = try expr.emitExpr(ctx, builder, write.unit);
    const unit_i32 = try coerceRuntimeI32(ctx, builder, unit_value);
    const record_size = try emitUnformattedRecordSize(ctx, builder, write.args);
    const begin_decl = try ctx.ensureDeclRaw("col6forge_unformatted_write_stream_begin", .ptr, &[_]utils.IRType{ .i32, .i32 }, false);
    const state_tmp = try ctx.nextTemp();
    try builder.callTyped(state_tmp, .ptr, begin_decl, &.{ unit_i32, record_size });
    const state = ValueRef{ .name = state_tmp, .ty = .ptr, .is_ptr = true };
    try emitUnformattedWriteStream(ctx, builder, state, write.args);
    const finish_decl = try ctx.ensureDeclRaw("col6forge_unformatted_write_stream_finish", .i32, &[_]utils.IRType{.ptr}, false);
    try builder.callTyped(null, .i32, finish_decl, &.{state});
}

fn emitUnformattedReadImpl(ctx: *Context, builder: anytype, read: ast.ReadStmt, needs_status: bool) EmitError!ValueRef {
    const unit_value = try expr.emitExpr(ctx, builder, read.unit);
    const unit_i32 = try coerceRuntimeI32(ctx, builder, unit_value);
    const record_size = try emitUnformattedRecordSize(ctx, builder, read.args);
    const begin_decl = try ctx.ensureDeclRaw("col6forge_unformatted_read_stream_begin", .ptr, &[_]utils.IRType{ .i32, .i32 }, false);
    const state_tmp = try ctx.nextTemp();
    try builder.callTyped(state_tmp, .ptr, begin_decl, &.{ unit_i32, record_size });
    const state = ValueRef{ .name = state_tmp, .ty = .ptr, .is_ptr = true };
    try emitUnformattedReadStream(ctx, builder, state, read.args);
    const finish_decl = try ctx.ensureDeclRaw("col6forge_unformatted_read_stream_finish", .i32, &[_]utils.IRType{.ptr}, false);
    const status_tmp = try ctx.nextTemp();
    try builder.callTyped(status_tmp, .i32, finish_decl, &.{state});
    const status = ValueRef{ .name = status_tmp, .ty = .i32, .is_ptr = false };
    if (needs_status) return status;
    return .{ .name = "0", .ty = .i32, .is_ptr = false };
}

pub fn emitUnformattedReadStatus(ctx: *Context, builder: anytype, read: ast.ReadStmt) EmitError!ValueRef {
    return emitUnformattedReadImpl(ctx, builder, read, true);
}

pub fn emitUnformattedRead(ctx: *Context, builder: anytype, read: ast.ReadStmt) EmitError!void {
    _ = try emitUnformattedReadImpl(ctx, builder, read, false);
}
