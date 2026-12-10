const std = @import("std");
const input = @import("../../../../input.zig");
const evaluator = @import("../../../../../semantic/evaluator.zig");
const const_storage = @import("../../../../../semantic/const_storage.zig");
const common = @import("../../common.zig");
const mod = @import("../mod.zig");
const declarator_initializers = @import("declarator_initializers.zig");

const Context = mod.Context;
const resolver_magic: u64 = 0x434F444547454E43; // "CODEGENC"

const ResolverBridge = struct {
    magic: u64 = resolver_magic,
    ctx: *Context,
};

pub const CodegenConstResolver = struct {
    bridge: ResolverBridge,
    resolver: evaluator.ConstResolver,
};

/// Fills `self` in place. The resolver stores a pointer into `self.bridge`, so the
/// storage must not be a temporary that dies when this function returns: a
/// `const resolver = makeCodegenConstResolver(ctx)` copy leaves a dangling
/// pointer, and an optimising build then trips the magic assertion.
pub fn initCodegenConstResolver(self: *CodegenConstResolver, ctx: *Context) void {
    self.bridge = .{ .ctx = ctx };
    self.resolver = .{
        .ctx = @ptrCast(&self.bridge),
        .resolveFn = resolveCodegenConstValue,
        .arrayExtentFn = resolveCodegenArrayExtent,
        .arrayInitializerFn = resolveCodegenArrayInitializer,
        .arrayLowerBoundFn = resolveCodegenArrayLowerBound,
        .componentConstFn = resolveCodegenComponentConstValue,
        .exprTypeSpecFn = resolveCodegenExprTypeSpec,
    };
}

fn unwrapResolverContext(raw_ctx: *anyopaque) *Context {
    const bridge: *ResolverBridge = @ptrCast(@alignCast(raw_ctx));
    std.debug.assert(bridge.magic == resolver_magic);
    return bridge.ctx;
}

pub fn inferConstantCharLen(ctx: *const Context, expr: ?*input.Expr) ?usize {
    const node = expr orelse return 1;
    var resolver: CodegenConstResolver = undefined;
    initCodegenConstResolver(&resolver, @constCast(ctx));
    const value = evaluator.evalConst(node, resolver.resolver) catch return null;
    return switch (value orelse return null) {
        .integer => |int_val| if (int_val < 0) null else std.math.cast(usize, int_val),
        else => null,
    };
}

pub fn evalConstInt(ctx: *Context, expr: *input.Expr) ?i64 {
    var resolver: CodegenConstResolver = undefined;
    initCodegenConstResolver(&resolver, ctx);
    const value = evaluator.evalConst(expr, resolver.resolver) catch return null;
    return switch (value orelse return null) {
        .integer => |integer| integer,
        else => null,
    };
}

pub fn resolveCodegenConstValue(raw_ctx: *anyopaque, name: []const u8) ?input.sema.ConstValue {
    const ctx = unwrapResolverContext(raw_ctx);
    if (ctx.symbolIndexForName(name)) |idx| {
        const sym = ctx.sem.symbols[idx];
        return sym.const_value;
    }
    return null;
}

pub fn resolveCodegenArrayExtent(raw_ctx: *anyopaque, name: []const u8, dim: ?usize) ?i64 {
    const ctx = unwrapResolverContext(raw_ctx);
    const idx = ctx.symbolIndexForName(name) orelse return null;
    const sym = ctx.sem.symbols[idx];
    if (sym.dims.len == 0) return null;
    const dims = if (dim) |dim_index| blk: {
        if (dim_index == 0 or dim_index > sym.dims.len) return null;
        break :blk sym.dims[dim_index - 1 .. dim_index];
    } else sym.dims;
    const extent = common.arrayElementCount(ctx.sem, dims) catch return null;
    return @intCast(extent);
}

fn resolveCodegenArrayInitializer(raw_ctx: *anyopaque, name: []const u8) ?*const input.Expr {
    const ctx = unwrapResolverContext(raw_ctx);
    return declarator_initializers.find(ctx.unit, name);
}

fn resolveCodegenArrayLowerBound(raw_ctx: *anyopaque, name: []const u8, dim: usize) ?i64 {
    const ctx = unwrapResolverContext(raw_ctx);
    const idx = ctx.symbolIndexForName(name) orelse return null;
    const sym = ctx.sem.symbols[idx];
    if (dim == 0 or dim > sym.dims.len) return null;
    const range = switch (sym.dims[dim - 1].*) {
        .dim_range => |range| range,
        else => return 1,
    };
    const lower = range.lower orelse return 1;
    return evalConstInt(ctx, lower);
}

fn resolveCodegenExprTypeSpec(raw_ctx: *anyopaque, expr: *const input.Expr) ?input.sema.TypeSpec {
    const ctx = unwrapResolverContext(raw_ctx);
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = ctx.symbolIndexForName(name) orelse break :blk null;
            break :blk ctx.sem.symbols[idx].type_spec;
        },
        .literal => |lit| switch (lit.kind) {
            .integer => input.sema.TypeSpec.fromResolvedKind(.integer, .integer, null),
            .real => input.sema.TypeSpec.fromResolvedKind(.real, .real, null),
            .logical => input.sema.TypeSpec.fromResolvedKind(.logical, .logical, null),
            .string, .hollerith => input.sema.TypeSpec.fromResolvedKind(.character, .character, null),
            .assumed_size => null,
        },
        else => null,
    };
}

fn resolveCodegenComponentConstValue(raw_ctx: *anyopaque, base: *const input.Expr, name: []const u8) ?input.sema.ConstValue {
    const ctx = unwrapResolverContext(raw_ctx);
    return componentConstValue(ctx, base, name);
}

pub fn componentConstValue(ctx: *Context, base: *const input.Expr, name: []const u8) ?input.sema.ConstValue {
    const base_name = switch (base.*) {
        .identifier => |ident| ident,
        .call_or_subscript => |call| call.name,
        else => return null,
    };
    const idx = ctx.symbolIndexForName(base_name) orelse return null;
    const sym = ctx.sem.symbols[idx];
    if (sym.kind != .parameter) return null;
    if (base.* == .call_or_subscript and base.call_or_subscript.args.len != sym.dims.len) return null;
    const bytes = switch (sym.const_value orelse return null) {
        .string => |raw| raw,
        else => return null,
    };
    const derived_name = sym.type_spec.derived_type_name orelse return null;
    const component = ctx.lookupDerivedComponentLayout(derived_name, name) orelse return null;
    if (component.offset + component.size > bytes.len) return null;
    const raw = bytes[component.offset .. component.offset + component.size];
    if (component.dims.len != 0 or component.pointer or component.allocatable) return .{ .string = raw };
    return const_storage.decodeScalar(component.type_spec, raw);
}
