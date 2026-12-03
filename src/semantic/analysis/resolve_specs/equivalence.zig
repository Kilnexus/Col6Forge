const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const case_insensitive = @import("../../../common/case_insensitive.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const constants = @import("../resolve_const.zig");
const helpers = @import("helpers.zig");

const ResolvedRefKind = symbols.ResolvedRefKind;
pub const EquivalenceDesignator = struct {
    name: []const u8,
    symbol_idx: usize,
    type_spec: symbols.TypeSpec,
    byte_offset: i64,
};

pub const EquivalenceDesignatorKey = struct {
    symbol_idx: usize,
    byte_offset: i64,
};

pub fn equivalenceDesignator(self: *context.Context, expr_node: *ast.Expr) !EquivalenceDesignator {
    switch (expr_node.*) {
        .identifier => |name| {
            const idx = symbolIndexForResolvedExpr(self, expr_node) orelse
                (symbols_mod.findSymbolIndex(self, name) orelse return error.InvalidEquivalence);
            const sym = self.symbols.items[idx];
            return .{
                .name = name,
                .symbol_idx = idx,
                .type_spec = sym.type_spec,
                .byte_offset = 0,
            };
        },
        .substring => |sub| {
            const idx = symbolIndexForResolvedExpr(self, expr_node) orelse
                (symbols_mod.findSymbolIndex(self, sub.name) orelse return error.InvalidEquivalence);
            const sym = self.symbols.items[idx];
            if (!sym.isCharacter()) return error.InvalidEquivalence;
            const base_offset = (try designatorArrayByteOffset(self, sym, sub.args)) orelse return error.InvalidEquivalence;
            const substring_offset = (try substringStartByteOffset(self, sym, sub.start, sub.end)) orelse return error.InvalidEquivalence;
            const total_offset = addNoOverflow(base_offset, substring_offset) orelse return error.InvalidEquivalence;
            return .{
                .name = sub.name,
                .symbol_idx = idx,
                .type_spec = sym.type_spec,
                .byte_offset = total_offset,
            };
        },
        .call_or_subscript => |call| {
            const idx = symbolIndexForResolvedExpr(self, expr_node) orelse
                (symbols_mod.findSymbolIndex(self, call.name) orelse return error.InvalidEquivalence);
            const sym = self.symbols.items[idx];
            const kind: ResolvedRefKind = resolvedKindFor(self, expr_node) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind != .subscript) {
                if (call.args.len != 0 and subscriptUsesVariable(self, call.args)) {
                    const source = self.current_decl_source orelse ast.DeclSource{};
                    self.setDiagnostic(
                        if (source.line == 0) 1 else source.line,
                        if (source.column == 0) 1 else source.column,
                        catalog.semantic.invalid_equivalence.code,
                        "Subscript in EQUIVALENCE statement at (1) is a variable; a constant subscript is required",
                        source.text,
                    );
                }
                return error.InvalidEquivalence;
            }
            const byte_offset = (try designatorArrayByteOffset(self, sym, call.args)) orelse {
                if (subscriptUsesVariable(self, call.args)) {
                    const source = self.current_decl_source orelse ast.DeclSource{};
                    self.setDiagnostic(
                        if (source.line == 0) 1 else source.line,
                        if (source.column == 0) 1 else source.column,
                        catalog.semantic.invalid_equivalence.code,
                        "Subscript in EQUIVALENCE statement at (1) is a variable; a constant subscript is required",
                        source.text,
                    );
                }
                return error.InvalidEquivalence;
            };
            return .{
                .name = call.name,
                .symbol_idx = idx,
                .type_spec = sym.type_spec,
                .byte_offset = byte_offset,
            };
        },
        else => return error.InvalidEquivalence,
    }
}

fn resolvedKindFor(self: *const context.Context, expr_node: *ast.Expr) ?ResolvedRefKind {
    return self.ref_kind_index.get(@intFromPtr(expr_node));
}

fn symbolIndexForResolvedExpr(self: *const context.Context, expr_node: *ast.Expr) ?usize {
    return self.ref_symbol_index.get(@intFromPtr(expr_node));
}

pub fn equivalenceTypeCompatible(a: symbols.TypeSpec, b: symbols.TypeSpec) bool {
    if (a.lowered_kind == b.lowered_kind) return true;
    if (isNumeric(a.lowered_kind) and isNumeric(b.lowered_kind)) return true;
    return false;
}

fn isNumeric(kind: ast.TypeKind) bool {
    return switch (kind) {
        .integer, .real, .double_precision, .complex, .complex_double => true,
        else => false,
    };
}

pub fn unionEquivalence(self: *context.Context, a_name: []const u8, b_name: []const u8, b_minus_a: i64) !bool {
    const a_idx = try ensureEquivalenceNode(self, a_name);
    const b_idx = try ensureEquivalenceNode(self, b_name);
    const a_root = try findEquivalenceRoot(self, a_idx);
    const b_root = try findEquivalenceRoot(self, b_idx);
    const a_to_root = self.equivalence_delta.items[a_idx];
    const b_to_root = self.equivalence_delta.items[b_idx];

    if (a_root == b_root) {
        const current = subNoOverflow(b_to_root, a_to_root) orelse return error.InvalidEquivalence;
        if (current != b_minus_a) return error.InvalidEquivalence;
        return false;
    }

    const b_root_minus_a_root = addNoOverflow(subNoOverflow(b_minus_a, b_to_root) orelse return error.InvalidEquivalence, a_to_root) orelse
        return error.InvalidEquivalence;
    const a_rank = self.equivalence_rank.items[a_root];
    const b_rank = self.equivalence_rank.items[b_root];
    if (a_rank < b_rank) {
        self.equivalence_parent.items[a_root] = b_root;
        self.equivalence_delta.items[a_root] = subNoOverflow(0, b_root_minus_a_root) orelse return error.InvalidEquivalence;
        return true;
    }
    self.equivalence_parent.items[b_root] = a_root;
    self.equivalence_delta.items[b_root] = b_root_minus_a_root;
    if (a_rank == b_rank) self.equivalence_rank.items[a_root] = a_rank + 1;
    return true;
}

pub fn equivalenceConnected(self: *context.Context, a_name: []const u8, b_name: []const u8) bool {
    const a_idx = findEquivalenceNode(self, a_name) orelse return false;
    const b_idx = findEquivalenceNode(self, b_name) orelse return false;
    const a_root = findEquivalenceRoot(self, a_idx) catch return false;
    const b_root = findEquivalenceRoot(self, b_idx) catch return false;
    return a_root == b_root;
}

fn ensureEquivalenceNode(self: *context.Context, name: []const u8) !usize {
    if (findEquivalenceNode(self, name)) |idx| return idx;
    const idx = self.equivalence_parent.items.len;
    try self.equivalence_parent.append(idx);
    try self.equivalence_delta.append(0);
    try self.equivalence_rank.append(0);
    const key = try lowerDup(self.arena, name);
    try self.equivalence_nodes.put(key, idx);
    return idx;
}

fn findEquivalenceNode(self: *const context.Context, name: []const u8) ?usize {
    var key_buf: [512]u8 = undefined;
    if (name.len <= key_buf.len) {
        var i: usize = 0;
        while (i < name.len) : (i += 1) key_buf[i] = std.ascii.toLower(name[i]);
        return self.equivalence_nodes.get(key_buf[0..name.len]);
    }
    const key = lowerDup(self.arena, name) catch return null;
    return self.equivalence_nodes.get(key);
}

fn findEquivalenceRoot(self: *context.Context, idx: usize) !usize {
    const parent = self.equivalence_parent.items[idx];
    if (parent == idx) return idx;
    const root = try findEquivalenceRoot(self, parent);
    const sum = addNoOverflow(self.equivalence_delta.items[idx], self.equivalence_delta.items[parent]) orelse
        return error.InvalidEquivalence;
    self.equivalence_delta.items[idx] = sum;
    self.equivalence_parent.items[idx] = root;
    return root;
}

const lowerDup = case_insensitive.lowerDup;

fn designatorArrayByteOffset(self: *context.Context, sym: symbols.Symbol, args: []*ast.Expr) !?i64 {
    if (sym.dims.len == 0) {
        if (args.len != 0) return null;
        return 0;
    }
    const linear = (try linearSubscriptOffset(self, sym, args)) orelse return null;
    const elem_size = symbolElemByteSize(sym) orelse return null;
    return mulNoOverflow(linear, elem_size);
}

fn substringStartByteOffset(
    self: *context.Context,
    sym: symbols.Symbol,
    start_expr: ?*ast.Expr,
    end_expr: ?*ast.Expr,
) !?i64 {
    if (!sym.isCharacter()) return null;
    const char_len_i64: i64 = @intCast(sym.effectiveCharLen() orelse 1);
    const start = if (start_expr) |expr| (try constIntegerValue(self, expr)) orelse return null else 1;
    const end = if (end_expr) |expr| (try constIntegerValue(self, expr)) orelse return null else char_len_i64;
    if (start < 1 or end < start or end > char_len_i64) return null;
    return start - 1;
}

fn linearSubscriptOffset(self: *context.Context, sym: symbols.Symbol, args: []*ast.Expr) !?i64 {
    if (args.len == 0) return null;
    if (args.len != sym.dims.len) return null;

    var offset: i64 = 0;
    var stride: i64 = 1;
    var idx: usize = 0;
    while (idx < args.len) : (idx += 1) {
        const index_value = (try constIntegerValue(self, args[idx])) orelse return null;
        const lower = (try dimensionLowerBound(self, sym.dims[idx])) orelse return null;
        const extent = (try dimensionExtent(self, sym.dims[idx])) orelse return null;
        if (extent <= 0) return null;

        const relative = subNoOverflow(index_value, lower) orelse return null;
        if (relative < 0 or relative >= extent) return null;
        const step = mulNoOverflow(relative, stride) orelse return null;
        offset = addNoOverflow(offset, step) orelse return null;

        if (idx + 1 < args.len) {
            stride = mulNoOverflow(stride, extent) orelse return null;
        }
    }
    return offset;
}

fn dimensionExtent(self: *context.Context, dim: *ast.Expr) !?i64 {
    if (dim.* == .dim_range) {
        const range = dim.dim_range;
        if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) return null;
        const upper = (try constIntegerValue(self, range.upper)) orelse return null;
        const lower = if (range.lower) |lower_expr| (try constIntegerValue(self, lower_expr)) orelse return null else 1;
        const stride = if (range.stride) |stride_expr| (try constIntegerValue(self, stride_expr)) orelse return null else 1;
        return tripletExtent(lower, upper, stride);
    }
    return try constIntegerValue(self, dim);
}

fn dimensionLowerBound(self: *context.Context, dim: *ast.Expr) !?i64 {
    if (dim.* == .dim_range) {
        const range = dim.dim_range;
        if (range.lower) |lower_expr| return try constIntegerValue(self, lower_expr);
        return 1;
    }
    return 1;
}

fn constIntegerValue(self: *context.Context, expr: *ast.Expr) !?i64 {
    const folded = (try constants.evalConst(self, expr)) orelse return null;
    return switch (folded) {
        .integer => |value| value,
        else => null,
    };
}

fn symbolElemByteSize(sym: symbols.Symbol) ?i64 {
    return switch (sym.loweredKind()) {
        .integer => 4,
        .real => 4,
        .double_precision => 8,
        .complex => 8,
        .complex_double => 16,
        .logical => 4,
        .character => @intCast(sym.effectiveCharLen() orelse 1),
        .derived => null,
    };
}

fn addNoOverflow(a: i64, b: i64) ?i64 {
    const result = @addWithOverflow(a, b);
    if (result[1] != 0) return null;
    return result[0];
}

pub fn subNoOverflow(a: i64, b: i64) ?i64 {
    const result = @subWithOverflow(a, b);
    if (result[1] != 0) return null;
    return result[0];
}

fn mulNoOverflow(a: i64, b: i64) ?i64 {
    const result = @mulWithOverflow(a, b);
    if (result[1] != 0) return null;
    return result[0];
}

fn divTruncNoOverflow(a: i64, b: i64) ?i64 {
    if (b == 0) return null;
    if (a == std.math.minInt(i64) and b == -1) return null;
    return @divTrunc(a, b);
}

fn tripletExtent(lower: i64, upper: i64, stride: i64) ?i64 {
    if (stride == 0) return null;
    if (stride > 0 and upper < lower) return 0;
    if (stride < 0 and upper > lower) return 0;
    const delta = subNoOverflow(upper, lower) orelse return null;
    const steps = divTruncNoOverflow(delta, stride) orelse return null;
    return addNoOverflow(steps, 1);
}

fn subscriptUsesVariable(self: *context.Context, args: []const *ast.Expr) bool {
    for (args) |arg| {
        switch (arg.*) {
            .identifier => |name| {
                const idx = symbols_mod.findSymbolIndex(self, name) orelse continue;
                if (self.symbols.items[idx].kind != .parameter) return true;
            },
            .binary => |bin| {
                if (subscriptUsesVariable(self, &.{ bin.left, bin.right })) return true;
            },
            .unary => |un| {
                if (subscriptUsesVariable(self, &.{un.expr})) return true;
            },
            else => {},
        }
    }
    return false;
}
