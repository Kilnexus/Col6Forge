const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const symbols = @import("../../symbol/mod.zig");
const evaluator = @import("../../evaluator.zig");

const ConstValue = symbols.ConstValue;

pub fn evalConstTransfer(
    args: []const *ast.Expr,
    resolver: anytype,
    eval_const_fn: anytype,
) !?ConstValue {
    if (args.len < 2 or args.len > 3) return null;
    if (args.len == 3) return null;
    if (ast.sameScalarExpression(args[0], args[1])) return eval_const_fn(args[0], resolver);

    const res = resolver orelse return null;
    const source_value = try eval_const_fn(args[0], resolver);
    const source_spec = res.exprTypeSpec(args[0]) orelse return null;
    const mold_spec = res.exprTypeSpec(args[1]) orelse return null;

    const raw = (try encodeCharacterTransferSourceBytes(args[0], source_value, source_spec, resolver, eval_const_fn, res)) orelse return null;
    return (try decodeTransferResult(res, raw, args[1], mold_spec)) orelse return null;
}

fn encodeCharacterTransferSourceBytes(
    source_expr: *const ast.Expr,
    maybe_source_value: ?ConstValue,
    source_spec: symbols.TypeSpec,
    resolver: anytype,
    eval_const_fn: anytype,
    const_resolver: evaluator.ConstResolver,
) !?[]u8 {
    if (maybe_source_value) |source_value| {
        switch (source_value) {
            .string => |bytes| {
                if (source_spec.lowered_kind == .character) {
                    return encodeCharacterTransferBytes(const_resolver, bytes, source_spec);
                }
                return duplicateRawTransferBytes(const_resolver, bytes);
            },
            .integer => |value| return encodeIntegerTransferBytes(const_resolver, value, source_spec),
            .logical => |value| return encodeIntegerTransferBytes(const_resolver, if (value) 1 else 0, source_spec),
            else => {},
        }
    }

    return switch (source_expr.*) {
        .array_constructor => |ctor| blk: {
            const alloc = const_resolver.allocator orelse break :blk null;
            var out: std.ArrayList(u8) = .empty;
            defer out.deinit(alloc);
            for (ctor.items) |item| {
                const item_value = (try eval_const_fn(item, resolver)) orelse break :blk null;
                const item_text = switch (item_value) {
                    .string => |bytes| bytes,
                    else => break :blk null,
                };
                const item_raw = (try encodeCharacterTransferBytes(const_resolver, item_text, source_spec)) orelse break :blk null;
                try out.appendSlice(alloc, item_raw);
            }
            break :blk try out.toOwnedSlice(alloc);
        },
        else => null,
    };
}

fn decodeTransferResult(
    resolver: evaluator.ConstResolver,
    raw: []const u8,
    mold_expr: *const ast.Expr,
    mold_spec: symbols.TypeSpec,
) !?ConstValue {
    return switch (mold_spec.lowered_kind) {
        .character => .{ .string = (try decodeCharacterTransferBytes(resolver, raw, mold_spec)) orelse return null },
        .integer, .logical => blk: {
            const bytes = transferStorageBytesForExpr(resolver, mold_expr, mold_spec) orelse return null;
            const int_value = decodeIntegerTransferBytes(raw, bytes);
            break :blk if (mold_spec.lowered_kind == .logical)
                .{ .logical = int_value != 0 }
            else
                .{ .integer = int_value };
        },
        .derived => .{ .string = (try decodeDerivedTransferBytes(resolver, raw, mold_expr, mold_spec)) orelse return null },
        .real, .double_precision => blk: {
            // Only literal molds give a reliable storage size here; a mold that
            // names an entity (possibly undeclared) is not a constant.
            if (mold_expr.* != .literal) return null;
            const bytes = transferStorageBytesForExpr(resolver, mold_expr, mold_spec) orelse return null;
            const count = @min(bytes, @min(raw.len, @sizeOf(u64)));
            var accum: u64 = 0;
            var index: usize = 0;
            while (index < count) : (index += 1) {
                accum |= @as(u64, raw[index]) << @intCast(index * 8);
            }
            if (bytes == 4) {
                break :blk .{ .real = .{ .value = @as(f64, @as(f32, @bitCast(@as(u32, @truncate(accum))))) } };
            }
            if (bytes == 8) {
                break :blk .{ .real = .{ .value = @as(f64, @bitCast(accum)), .is_double = true } };
            }
            break :blk null;
        },
        else => null,
    };
}

fn encodeCharacterTransferBytes(
    resolver: evaluator.ConstResolver,
    text: []const u8,
    spec: symbols.TypeSpec,
) !?[]u8 {
    const alloc = resolver.allocator orelse return null;
    const char_len = constantCharacterLen(spec) orelse return null;
    const kind_value = spec.kind_value orelse 1;
    switch (kind_value) {
        1 => {
            const out = try alloc.alloc(u8, char_len);
            @memset(out, ' ');
            const count = @min(out.len, text.len);
            @memcpy(out[0..count], text[0..count]);
            return out;
        },
        4 => {
            const out = try alloc.alloc(u8, char_len * 4);
            var offset: usize = 0;
            var iter = std.unicode.Utf8View.init(text) catch return null;
            var utf8 = iter.iterator();
            var chars_written: usize = 0;
            while (chars_written < char_len) : (chars_written += 1) {
                const codepoint = utf8.nextCodepoint() orelse ' ';
                var buf: [4]u8 = undefined;
                std.mem.writeInt(u32, &buf, codepoint, .little);
                @memcpy(out[offset .. offset + 4], &buf);
                offset += 4;
            }
            return out;
        },
        else => return null,
    }
}

fn encodeIntegerTransferBytes(
    resolver: evaluator.ConstResolver,
    value: i64,
    spec: symbols.TypeSpec,
) !?[]u8 {
    const alloc = resolver.allocator orelse return null;
    const bytes = transferStorageBytesForType(spec) orelse return null;
    const out = try alloc.alloc(u8, bytes);
    @memset(out, 0);
    var bits: u64 = @bitCast(value);
    var index: usize = 0;
    while (index < bytes) : (index += 1) {
        out[index] = @truncate(bits & 0xff);
        bits >>= 8;
    }
    return out;
}

fn duplicateRawTransferBytes(
    resolver: evaluator.ConstResolver,
    bytes: []const u8,
) !?[]u8 {
    const alloc = resolver.allocator orelse return null;
    return try alloc.dupe(u8, bytes);
}

fn decodeCharacterTransferBytes(
    resolver: evaluator.ConstResolver,
    raw: []const u8,
    spec: symbols.TypeSpec,
) !?[]const u8 {
    const alloc = resolver.allocator orelse return null;
    const char_len = constantCharacterLen(spec) orelse return null;
    const kind_value = spec.kind_value orelse 1;
    switch (kind_value) {
        1 => {
            const out = try alloc.alloc(u8, char_len);
            @memset(out, 0);
            const count = @min(out.len, raw.len);
            @memcpy(out[0..count], raw[0..count]);
            return out;
        },
        4 => {
            var out: std.ArrayList(u8) = .empty;
            defer out.deinit(alloc);
            var index: usize = 0;
            var chars_read: usize = 0;
            while (chars_read < char_len) : (chars_read += 1) {
                const remaining = raw.len -| index;
                const codepoint = if (remaining >= 4)
                    @as(u32, raw[index]) |
                        (@as(u32, raw[index + 1]) << 8) |
                        (@as(u32, raw[index + 2]) << 16) |
                        (@as(u32, raw[index + 3]) << 24)
                else
                    0;
                if (codepoint > std.math.maxInt(u21)) return null;
                var utf8_buf: [4]u8 = undefined;
                const utf8_len = std.unicode.utf8Encode(@intCast(codepoint), &utf8_buf) catch return null;
                try out.appendSlice(alloc, utf8_buf[0..utf8_len]);
                index += @min(@as(usize, 4), remaining);
            }
            return try out.toOwnedSlice(alloc);
        },
        else => return null,
    }
}

fn decodeDerivedTransferBytes(
    resolver: evaluator.ConstResolver,
    raw: []const u8,
    mold_expr: *const ast.Expr,
    mold_spec: symbols.TypeSpec,
) !?[]const u8 {
    const alloc = resolver.allocator orelse return null;
    const bytes = transferStorageBytesForExpr(resolver, mold_expr, mold_spec) orelse return null;
    const out = try alloc.alloc(u8, bytes);
    @memset(out, 0);
    const count = @min(out.len, raw.len);
    @memcpy(out[0..count], raw[0..count]);
    return out;
}

fn decodeIntegerTransferBytes(raw: []const u8, bytes: usize) i64 {
    var accum: u64 = 0;
    const count = @min(bytes, @min(raw.len, @sizeOf(u64)));
    var index: usize = 0;
    while (index < count) : (index += 1) {
        accum |= @as(u64, raw[index]) << @intCast(index * 8);
    }
    if (bytes < 8 and bytes != 0) {
        const sign_bit = @as(u64, 1) << @intCast(bytes * 8 - 1);
        if ((accum & sign_bit) != 0) {
            accum |= ~(@as(u64, 0)) << @intCast(bytes * 8);
        }
    }
    return @bitCast(accum);
}

fn constantCharacterLen(spec: symbols.TypeSpec) ?usize {
    if (spec.lowered_kind != .character) return null;
    return switch (spec.char_len_kind) {
        .constant => spec.char_len,
        .none => spec.char_len orelse 1,
        .assumed, .deferred => null,
    };
}

fn transferStorageBytesForExpr(
    resolver: evaluator.ConstResolver,
    expr: *const ast.Expr,
    spec: symbols.TypeSpec,
) ?usize {
    if (transferStorageBytesForType(spec)) |bytes| return bytes;
    const measured = resolver.exprMeasure(expr, .sizeof_bytes);
    return std.math.cast(usize, measured orelse return null);
}

fn transferStorageBytesForType(spec: symbols.TypeSpec) ?usize {
    return switch (spec.lowered_kind) {
        .integer, .logical => blk: {
            const kind_value = spec.kind_value orelse 4;
            if (kind_value <= 0) break :blk 4;
            if (kind_value <= 16) break :blk std.math.cast(usize, kind_value) orelse null;
            break :blk std.math.cast(usize, @divExact(kind_value, 8)) orelse null;
        },
        .derived => blk: {
            const name = spec.derived_type_name orelse break :blk null;
            if (std.ascii.eqlIgnoreCase(name, "c_ptr") or std.ascii.eqlIgnoreCase(name, "c_funptr")) {
                break :blk @sizeOf(usize);
            }
            break :blk null;
        },
        else => null,
    };
}
