const std = @import("std");
const input = @import("../../input.zig");
const evaluator = @import("../../../semantic/evaluator.zig");
const ir = @import("../../ir.zig");
const llvm_types = @import("../types.zig");
const storage_model = input.sema.storage_model;
const case_insensitive = @import("../../../common/case_insensitive.zig");

pub const CaseInsensitiveStringContext = case_insensitive.StringContext;

fn CaseInsensitiveStringHashMap(comptime V: type) type {
    return case_insensitive.HashMap(V);
}

pub const CommonItem = struct {
    name: []const u8,
    offset: usize,
    ty: ir.IRType,
    size: usize,
};

pub const CommonBlockLayout = struct {
    key: []const u8,
    global_name: []const u8,
    size: usize,
    alignment: usize,
    items: []CommonItem,

    pub fn deinit(self: *CommonBlockLayout, allocator: std.mem.Allocator) void {
        allocator.free(self.key);
        allocator.free(self.global_name);
        allocator.free(self.items);
    }
};

pub const CommonBlockInfo = struct {
    global_name: []const u8,
    size: usize,
    alignment: usize,
    items: []const CommonItem,
};

pub const CommonLayoutOptions = struct {
    align_items: bool = true,
    target_layout: input.sema.TargetLayout = .{},
};

pub fn buildUnitCommonLayouts(allocator: std.mem.Allocator, unit: input.ProgramUnit, sem: *const input.sema.SemanticUnit) ![]CommonBlockLayout {
    return buildUnitCommonLayoutsWithOptions(allocator, unit, sem, .{});
}

pub fn buildUnitCommonLayoutsWithOptions(
    allocator: std.mem.Allocator,
    unit: input.ProgramUnit,
    sem: *const input.sema.SemanticUnit,
    options: CommonLayoutOptions,
) ![]CommonBlockLayout {
    const common_blocks = try storage_model.buildUnitCommonBlocks(allocator, unit, sem);
    defer storage_model.deinitCommonBlocks(allocator, common_blocks);

    var symbol_lookup = try SymbolLookup.init(allocator, sem);
    defer symbol_lookup.deinit();

    var layouts = std.array_list.Managed(CommonBlockLayout).init(allocator);
    errdefer {
        for (layouts.items) |*layout| layout.deinit(allocator);
        layouts.deinit();
    }
    for (common_blocks) |block| {
        var items = std.array_list.Managed(CommonItem).init(allocator);
        errdefer items.deinit();
        var offset: usize = 0;
        var max_align: usize = 1;

        for (block.items) |storage_item| {
            const sym = findSymbol(sem, storage_item.name, &symbol_lookup) orelse return error.UnknownSymbol;
            if (sym.storage != .common) return error.InvalidCommonSymbol;
            const ty = if (sym.isCharacter())
                ir.IRType.i8
            else if (sym.loweredKind() == .logical)
                llvm_types.defaultIntegerType(options.target_layout)
            else
                typeSpecStorageIRType(sym.type_spec, options.target_layout);
            const sa = if (sym.isCharacter())
                SizeAlign{ .size = try requireConstantCharacterLen(sym), .alignment = 1 }
            else
                try sizeAlign(ty);
            const elem_count = try arrayElementCountWithLookup(sem, sym.dims, &symbol_lookup);
            const item_size_result = @mulWithOverflow(sa.size, elem_count);
            if (item_size_result[1] != 0) return error.ArraySizeOverflow;
            const item_size = item_size_result[0];
            if (options.align_items) {
                offset = alignForward(offset, sa.alignment);
            }
            try items.append(.{ .name = storage_item.name, .offset = offset, .ty = ty, .size = item_size });
            offset += item_size;
            if (sa.alignment > max_align) max_align = sa.alignment;
        }

        const total = if (options.align_items) alignForward(offset, max_align) else offset;
        const layout_key = try allocator.dupe(u8, block.key);
        const global_name = try commonGlobalName(allocator, block.key);
        try layouts.append(.{
            .key = layout_key,
            .global_name = global_name,
            .size = total,
            .alignment = if (options.align_items) max_align else 1,
            .items = try items.toOwnedSlice(),
        });
    }

    return layouts.toOwnedSlice();
}

pub fn commonGlobalName(allocator: std.mem.Allocator, key: []const u8) ![]const u8 {
    if (key.len == 0) {
        return std.fmt.allocPrint(allocator, "__BLNK__", .{});
    }
    return std.fmt.allocPrint(allocator, "{s}_", .{key});
}

const SizeAlign = struct {
    size: usize,
    alignment: usize,
};

pub fn constantCharacterLen(sym: input.sema.Symbol) ?usize {
    if (!sym.isCharacter()) return null;
    return switch (sym.effectiveCharLenKind()) {
        .constant => sym.effectiveCharLen(),
        // Backward-compat/default CHARACTER semantics:
        // no explicit LEN means LEN=1 in fixed-form code paths.
        .none => sym.effectiveCharLen() orelse 1,
        .assumed, .deferred => null,
    };
}

pub fn requireConstantCharacterLen(sym: input.sema.Symbol) !usize {
    return constantCharacterLen(sym) orelse error.NonConstantCharacterLength;
}

pub fn symbolCharacterLenOrOne(sym: input.sema.Symbol) usize {
    return sym.effectiveCharLen() orelse 1;
}

pub fn symbolElementIRType(sym: input.sema.Symbol, target_layout: input.sema.TargetLayout) ir.IRType {
    if (sym.is_pointer) {
        return if (sym.isCharacter())
            .i8
        else if (sym.loweredKind() == .logical)
            llvm_types.defaultIntegerType(target_layout)
        else
            typeSpecStorageIRType(sym.type_spec, target_layout);
    }
    return symbolStorageIRType(sym, target_layout);
}

pub fn symbolStorageIRType(sym: input.sema.Symbol, target_layout: input.sema.TargetLayout) ir.IRType {
    if (sym.is_pointer) return .ptr;
    return if (sym.isCharacter())
        .i8
    else if (sym.loweredKind() == .logical)
        llvm_types.defaultIntegerType(target_layout)
    else
        typeSpecStorageIRType(sym.type_spec, target_layout);
}

pub fn typeSpecStorageIRType(spec: input.sema.TypeSpec, target_layout: input.sema.TargetLayout) ir.IRType {
    if (spec.unsigned) return llvm_types.typeFromKindWithLayout(spec.lowered_kind, target_layout);
    if (spec.lowered_kind == .integer) {
        if (spec.kind_value) |kind_value| {
            return if (kind_value >= 8) .i64 else .i32;
        }
    }
    return llvm_types.typeFromKindWithLayout(spec.lowered_kind, target_layout);
}

/// A scalar ALLOCATABLE stores its current data pointer directly in the local
/// entry (`installManagedPtrSlot`), so that entry is the object address and is
/// not a slot holding the address. Scalars that are POINTER keep a slot.
pub fn localHoldsDataPointer(sym: input.sema.Symbol) bool {
    return sym.is_allocatable and sym.dims.len == 0;
}

pub fn isIsoCNullPointerNamedConstant(sym: input.sema.Symbol, name: []const u8) bool {
    if (sym.loweredKind() != .derived) return false;
    const derived_name = sym.type_spec.derived_type_name orelse return false;
    return (isIsoCNullPointerName(name) and std.ascii.eqlIgnoreCase(derived_name, "c_ptr")) or
        (isIsoCNullFunPointerName(name) and std.ascii.eqlIgnoreCase(derived_name, "c_funptr"));
}

pub fn isIsoCNullPointerName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "c_null_ptr");
}

pub fn isIsoCNullFunPointerName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "c_null_funptr");
}

pub fn isIsoCNullCharName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "c_null_char");
}

fn sizeAlign(ty: ir.IRType) !SizeAlign {
    return switch (ty) {
        .i1 => .{ .size = 1, .alignment = 1 },
        .i8 => .{ .size = 1, .alignment = 1 },
        .i32 => .{ .size = 4, .alignment = 4 },
        .i64 => .{ .size = 8, .alignment = 8 },
        .f32 => .{ .size = 4, .alignment = 4 },
        .f64 => .{ .size = 8, .alignment = 8 },
        .v2f32 => .{ .size = 8, .alignment = 8 },
        .complex_f32 => .{ .size = 8, .alignment = 4 },
        .complex_f64 => .{ .size = 16, .alignment = 8 },
        .ptr => .{ .size = @sizeOf(usize), .alignment = @alignOf(usize) },
        .void => error.UnsupportedCommonType,
    };
}

fn alignForward(value: usize, alignment: usize) usize {
    if (alignment <= 1) return value;
    return (value + alignment - 1) & ~(alignment - 1);
}

const SymbolLookup = struct {
    map: CaseInsensitiveStringHashMap(usize),

    fn init(allocator: std.mem.Allocator, sem: *const input.sema.SemanticUnit) !SymbolLookup {
        var map = CaseInsensitiveStringHashMap(usize).initContext(allocator, .{});
        errdefer map.deinit();
        for (sem.symbols, 0..) |sym, idx| {
            if (!map.contains(sym.name)) {
                try map.put(sym.name, idx);
            }
        }
        return .{ .map = map };
    }

    fn deinit(self: *SymbolLookup) void {
        self.map.deinit();
    }
};

fn findSymbol(sem: *const input.sema.SemanticUnit, name: []const u8, lookup: ?*const SymbolLookup) ?input.sema.Symbol {
    if (lookup) |idx_lookup| {
        const idx = idx_lookup.map.get(name) orelse return null;
        return sem.symbols[idx];
    }
    for (sem.symbols) |sym| {
        if (std.ascii.eqlIgnoreCase(sym.name, name)) return sym;
    }
    return null;
}

pub fn arrayElementCount(sem: *const input.sema.SemanticUnit, dims: []*input.Expr) !usize {
    return arrayElementCountWithLookup(sem, dims, null);
}

fn arrayElementCountWithLookup(
    sem: *const input.sema.SemanticUnit,
    dims: []*input.Expr,
    lookup: ?*const SymbolLookup,
) !usize {
    if (dims.len == 0) return 1;
    var total: usize = 1;
    for (dims) |dim| {
        const value = (dimSizeValue(sem, dim, lookup) catch |err| switch (err) {
            error.NumberTooLong => return error.ArraySizeOverflow,
            else => return err,
        }) orelse return error.ArrayDimNotConstant;
        const dim_u: usize = @intCast(@max(value, 0));
        const mul = @mulWithOverflow(total, dim_u);
        if (mul[1] != 0) return error.ArraySizeOverflow;
        total = mul[0];
    }
    return total;
}

fn makeTestSymbol(
    name: []const u8,
    spec: input.sema.TypeSpec,
    dims: []*input.Expr,
    storage: input.sema.StorageClass,
) input.sema.Symbol {
    var sym = input.sema.Symbol.init(name, spec, dims, .variable, storage);
    sym.type_explicit = true;
    return sym;
}

fn dimSizeValue(sem: *const input.sema.SemanticUnit, dim: *input.Expr, lookup: ?*const SymbolLookup) !?i64 {
    switch (dim.*) {
        .literal => |lit| {
            if (lit.kind == .assumed_size) return null;
            return evalConstInt(sem, dim, lookup);
        },
        .dim_range => |range| {
            if (range.stride != null) return null;
            if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) {
                return null;
            }
            const upper = (evalConstInt(sem, range.upper, lookup) catch |err| switch (err) {
                error.NumberTooLong => return error.ArraySizeOverflow,
                else => return err,
            }) orelse return null;
            const lower = if (range.lower) |lower_expr|
                (evalConstInt(sem, lower_expr, lookup) catch |err| switch (err) {
                    error.NumberTooLong => return error.ArraySizeOverflow,
                    else => return err,
                }) orelse return null
            else
                1;
            if (upper < lower) return 0;
            const diff = @subWithOverflow(upper, lower);
            if (diff[1] != 0) return error.ArraySizeOverflow;
            const extent = @addWithOverflow(diff[0], @as(i64, 1));
            if (extent[1] != 0) return error.ArraySizeOverflow;
            return extent[0];
        },
        else => return evalConstInt(sem, dim, lookup),
    }
}

const ConstResolveCtx = struct {
    sem: *const input.sema.SemanticUnit,
    lookup: ?*const SymbolLookup,
};

fn evalConstInt(sem: *const input.sema.SemanticUnit, expr: *input.Expr, lookup: ?*const SymbolLookup) !?i64 {
    var resolve_ctx = ConstResolveCtx{ .sem = sem, .lookup = lookup };
    const resolver = evaluator.ConstResolver{
        .ctx = @ptrCast(&resolve_ctx),
        .resolveFn = resolveConstValue,
    };
    const value = try evaluator.evalConst(expr, resolver);
    return switch (value orelse return null) {
        .integer => |v| v,
        .real => null,
        .complex => null,
        .logical => null,
        .string => null,
    };
}

fn resolveConstValue(ctx: *anyopaque, name: []const u8) ?input.sema.ConstValue {
    const resolve_ctx: *const ConstResolveCtx = @ptrCast(@alignCast(ctx));
    const sym = findSymbol(resolve_ctx.sem, name, resolve_ctx.lookup) orelse return null;
    return sym.const_value;
}

test "buildUnitCommonLayouts computes offsets and alignment" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const a = arena.allocator();

    const empty_exprs = try a.alloc(*input.Expr, 0);
    const decl_items = try a.alloc(input.Declarator, 2);
    decl_items[0] = .{ .name = "A", .dims = empty_exprs, .char_len = null };
    decl_items[1] = .{ .name = "B", .dims = empty_exprs, .char_len = null };
    const blocks = try a.alloc(input.CommonBlock, 1);
    blocks[0] = .{ .name = "BLK", .items = decl_items };
    const decls = try a.alloc(input.Decl, 1);
    decls[0] = .{ .common = .{ .blocks = blocks } };

    const unit = input.ProgramUnit{
        .kind = .subroutine,
        .name = "UNIT",
        .args = &[_][]const u8{},
        .decls = decls,
        .stmts = try a.alloc(input.Stmt, 0),
    };

    const symbols = try a.alloc(input.sema.Symbol, 2);
    symbols[0] = makeTestSymbol("A", input.sema.TypeSpec.fromResolvedKind(.integer, .integer, null), empty_exprs, .common);
    symbols[1] = makeTestSymbol("B", input.sema.TypeSpec.fromResolvedKind(.real, .real, null), empty_exprs, .common);
    const sem_unit = input.sema.SemanticUnit{
        .name = "UNIT",
        .kind = .subroutine,
        .symbols = symbols,
        .implicit_rules = try a.alloc(input.sema.ImplicitRule, 0),
        .resolved_refs = try a.alloc(input.sema.ResolvedRef, 0),
    };

    const layouts = try buildUnitCommonLayouts(a, unit, &sem_unit);
    try testing.expectEqual(@as(usize, 1), layouts.len);
    const layout = layouts[0];
    try testing.expectEqualStrings("blk", layout.key);
    try testing.expectEqualStrings("blk_", layout.global_name);
    try testing.expectEqual(@as(usize, 8), layout.size);
    try testing.expectEqual(@as(usize, 4), layout.alignment);
    try testing.expectEqual(@as(usize, 2), layout.items.len);
    try testing.expectEqualStrings("A", layout.items[0].name);
    try testing.expectEqual(@as(usize, 0), layout.items[0].offset);
    try testing.expectEqualStrings("B", layout.items[1].name);
    try testing.expectEqual(@as(usize, 4), layout.items[1].offset);
}

test "buildUnitCommonLayouts widens INTEGER storage with target layout" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const a = arena.allocator();

    const empty_exprs = try a.alloc(*input.Expr, 0);
    const decl_items = try a.alloc(input.Declarator, 2);
    decl_items[0] = .{ .name = "A", .dims = empty_exprs, .char_len = null };
    decl_items[1] = .{ .name = "B", .dims = empty_exprs, .char_len = null };
    const blocks = try a.alloc(input.CommonBlock, 1);
    blocks[0] = .{ .name = "BLK", .items = decl_items };
    const decls = try a.alloc(input.Decl, 1);
    decls[0] = .{ .common = .{ .blocks = blocks } };

    const unit = input.ProgramUnit{
        .kind = .subroutine,
        .name = "UNIT",
        .args = &[_][]const u8{},
        .decls = decls,
        .stmts = try a.alloc(input.Stmt, 0),
    };

    const symbols = try a.alloc(input.sema.Symbol, 2);
    symbols[0] = makeTestSymbol("A", input.sema.TypeSpec.fromResolvedKind(.integer, .integer, null), empty_exprs, .common);
    symbols[1] = makeTestSymbol("B", input.sema.TypeSpec.fromResolvedKind(.real, .real, null), empty_exprs, .common);
    const sem_unit = input.sema.SemanticUnit{
        .name = "UNIT",
        .kind = .subroutine,
        .symbols = symbols,
        .implicit_rules = try a.alloc(input.sema.ImplicitRule, 0),
        .resolved_refs = try a.alloc(input.sema.ResolvedRef, 0),
    };

    const layouts = try buildUnitCommonLayoutsWithOptions(a, unit, &sem_unit, .{
        .target_layout = .{ .default_integer_bits = 64 },
    });
    try testing.expectEqual(@as(usize, 1), layouts.len);
    const layout = layouts[0];
    try testing.expectEqual(@as(usize, 16), layout.size);
    try testing.expectEqual(@as(usize, 8), layout.alignment);
    try testing.expectEqual(@as(usize, 8), layout.items[1].offset);
}

test "buildUnitCommonLayouts keeps LOGICAL common members integer-sized" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const a = arena.allocator();

    const empty_exprs = try a.alloc(*input.Expr, 0);
    const decl_items = try a.alloc(input.Declarator, 4);
    decl_items[0] = .{ .name = "INFOT", .dims = empty_exprs, .char_len = null };
    decl_items[1] = .{ .name = "NOUT", .dims = empty_exprs, .char_len = null };
    decl_items[2] = .{ .name = "OK", .dims = empty_exprs, .char_len = null };
    decl_items[3] = .{ .name = "LERR", .dims = empty_exprs, .char_len = null };
    const blocks = try a.alloc(input.CommonBlock, 1);
    blocks[0] = .{ .name = "INFOC", .items = decl_items };
    const decls = try a.alloc(input.Decl, 1);
    decls[0] = .{ .common = .{ .blocks = blocks } };

    const unit = input.ProgramUnit{
        .kind = .subroutine,
        .name = "UNIT",
        .args = &[_][]const u8{},
        .decls = decls,
        .stmts = try a.alloc(input.Stmt, 0),
    };

    const symbols = try a.alloc(input.sema.Symbol, 4);
    symbols[0] = makeTestSymbol("INFOT", input.sema.TypeSpec.fromResolvedKind(.integer, .integer, null), empty_exprs, .common);
    symbols[1] = makeTestSymbol("NOUT", input.sema.TypeSpec.fromResolvedKind(.integer, .integer, null), empty_exprs, .common);
    symbols[2] = makeTestSymbol("OK", input.sema.TypeSpec.fromResolvedKind(.logical, .logical, null), empty_exprs, .common);
    symbols[3] = makeTestSymbol("LERR", input.sema.TypeSpec.fromResolvedKind(.logical, .logical, null), empty_exprs, .common);
    const sem_unit = input.sema.SemanticUnit{
        .name = "UNIT",
        .kind = .subroutine,
        .symbols = symbols,
        .implicit_rules = try a.alloc(input.sema.ImplicitRule, 0),
        .resolved_refs = try a.alloc(input.sema.ResolvedRef, 0),
    };

    const layouts = try buildUnitCommonLayouts(a, unit, &sem_unit);
    try testing.expectEqual(@as(usize, 1), layouts.len);
    const layout = layouts[0];
    try testing.expectEqual(@as(usize, 16), layout.size);
    try testing.expectEqual(@as(usize, 4), layout.alignment);
    try testing.expectEqual(@as(usize, 8), layout.items[2].offset);
    try testing.expectEqual(@as(usize, 12), layout.items[3].offset);
}

test "commonGlobalName formats blank blocks" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const blank = try commonGlobalName(allocator, "");
    defer allocator.free(blank);
    try testing.expectEqualStrings("__BLNK__", blank);
}

test "arrayElementCount reports overflow for constant dimension arithmetic" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const a = arena.allocator();

    const max_val = try a.create(input.Expr);
    max_val.* = .{ .literal = .{ .kind = .integer, .text = "9223372036854775807" } };
    const one = try a.create(input.Expr);
    one.* = .{ .literal = .{ .kind = .integer, .text = "1" } };
    const overflow_dim = try a.create(input.Expr);
    overflow_dim.* = .{ .binary = .{ .op = .add, .left = max_val, .right = one } };
    const dims = try a.alloc(*input.Expr, 1);
    dims[0] = overflow_dim;

    const sem_unit = input.sema.SemanticUnit{
        .name = "UNIT",
        .kind = .subroutine,
        .symbols = try a.alloc(input.sema.Symbol, 0),
        .implicit_rules = try a.alloc(input.sema.ImplicitRule, 0),
        .resolved_refs = try a.alloc(input.sema.ResolvedRef, 0),
    };

    try testing.expectError(error.ArraySizeOverflow, arrayElementCount(&sem_unit, dims));
}
