//! Initialization-expression validation helpers.
//!
//! Split out of `resolve_decls_initializers.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const decl_queries = @import("../../ast/decl_queries.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const constants = @import("resolve_const.zig");
const assumed_size = @import("assumed_size.zig");

pub fn invalidInitializationExpressionMessage(self: *context.Context, expr: *ast.Expr) ?[]const u8 {
    return invalidInitializationExpressionMessageScoped(self, expr, null);
}

pub fn invalidInitializationExpressionMessageScoped(
    self: *context.Context,
    expr: *ast.Expr,
    scope: ?*const InitializationExprScope,
) ?[]const u8 {
    return switch (expr.*) {
        .identifier => |name| if (initializationNameIsConstant(self, name, scope)) null else nonconstantInitializerMessage(self),
        .call_or_subscript => |call| blk: {
            if (std.ascii.eqlIgnoreCase(call.name, "index") and callHasNonParameterVariableArg(self, call.args)) {
                break :blk "has not been declared or is a variable";
            }
            if (std.ascii.eqlIgnoreCase(call.name, "size") and call.args.len >= 1 and exprNamesAssumedShapeDummy(self, call.args[0])) {
                break :blk "Assumed-shape array";
            }
            if (std.ascii.eqlIgnoreCase(call.name, "len") and call.args.len >= 1 and exprNamesAssumedCharacterDummy(self, call.args[0])) {
                break :blk "Assumed or deferred character length variable";
            }
            for (call.args, 0..) |arg, arg_idx| {
                if (arg_idx == 0 and isRestrictedInitializationInquiry(call.name)) continue;
                if (invalidInitializationExpressionMessageScoped(self, arg, scope)) |message| break :blk message;
            }
            break :blk null;
        },
        .unary => |un| invalidInitializationExpressionMessageScoped(self, un.expr, scope),
        .binary => |bin| invalidInitializationExpressionMessageScoped(self, bin.left, scope) orelse invalidInitializationExpressionMessageScoped(self, bin.right, scope),
        .component => |comp| invalidInitializationExpressionMessageScoped(self, comp.base, scope),
        .substring => |sub| blk: {
            for (sub.args) |arg| {
                if (invalidInitializationExpressionMessageScoped(self, arg, scope)) |message| break :blk message;
            }
            if (sub.start) |start| {
                if (invalidInitializationExpressionMessageScoped(self, start, scope)) |message| break :blk message;
            }
            if (sub.end) |end| {
                if (invalidInitializationExpressionMessageScoped(self, end, scope)) |message| break :blk message;
            }
            break :blk null;
        },
        .dim_range => |range| blk: {
            if (invalidInitializationExpressionMessageScoped(self, range.upper, scope)) |message| break :blk message;
            if (range.lower) |lower| if (invalidInitializationExpressionMessageScoped(self, lower, scope)) |message| break :blk message;
            if (range.stride) |stride| {
                if (invalidInitializationExpressionMessageScoped(self, stride, scope)) |message| break :blk message;
                const value = (constants.evalConst(self, stride) catch null) orelse break :blk null;
                if (value == .integer and value.integer == 0) break :blk "Illegal stride of zero";
            }
            break :blk null;
        },
        .array_constructor => |ctor| blk: {
            if (ctor.type_spec) |type_spec| {
                if (type_spec.kind_selector) |selector| {
                    if (invalidInitializationExpressionMessageScoped(self, selector, scope) != null) {
                        break :blk "Cannot initialize parameter array at (1) with variable length elements";
                    }
                }
            }
            for (ctor.items) |item| {
                if (invalidInitializationExpressionMessageScoped(self, item, scope)) |message| break :blk message;
            }
            break :blk null;
        },
        .complex_literal => |lit| invalidInitializationExpressionMessageScoped(self, lit.real, scope) orelse invalidInitializationExpressionMessageScoped(self, lit.imag, scope),
        .implied_do => |ido| blk: {
            if (invalidInitializationExpressionMessageScoped(self, ido.start, scope)) |message| break :blk message;
            if (invalidInitializationExpressionMessageScoped(self, ido.end, scope)) |message| break :blk message;
            if (ido.step) |step| {
                if (invalidInitializationExpressionMessageScoped(self, step, scope)) |message| break :blk message;
            }
            const item_scope = InitializationExprScope{ .name = ido.var_name, .parent = scope };
            for (ido.items) |item| {
                if (invalidInitializationExpressionMessageScoped(self, item, &item_scope)) |message| break :blk message;
            }
            break :blk null;
        },
        else => null,
    };
}

fn initializationNameIsConstant(
    self: *context.Context,
    name: []const u8,
    scope: ?*const InitializationExprScope,
) bool {
    var current = scope;
    while (current) |item_scope| : (current = item_scope.parent) {
        if (std.ascii.eqlIgnoreCase(item_scope.name, name)) return true;
    }
    if (symbols_mod.findSymbolIndex(self, name)) |idx| {
        if (self.symbols.items[idx].kind == .parameter) return true;
    }
    if (enclosingDerivedTypeParameterName(self, name)) return true;
    for (self.unit.decls) |decl| {
        if (decl != .type_decl or (!decl.type_decl.parameter and !decl.type_decl.intrinsic_named_constant)) continue;
        if (decl_queries.exportsName(decl, name)) return true;
    }
    return false;
}

fn enclosingDerivedTypeParameterName(self: *context.Context, name: []const u8) bool {
    const source = self.current_decl_source orelse return false;
    for (self.unit.decls) |decl| {
        if (decl != .derived_type_def) continue;
        const derived = decl.derived_type_def;
        for (derived.component_sources) |component_source| {
            if (component_source.line != source.line or component_source.column != source.column or
                component_source.text.ptr != source.text.ptr or component_source.text.len != source.text.len) continue;
            for (derived.parameters) |parameter| {
                if (std.ascii.eqlIgnoreCase(parameter.name, name)) return true;
            }
        }
    }
    return false;
}

fn nonconstantInitializerMessage(self: *context.Context) []const u8 {
    const source = self.current_decl_source orelse return "Expecting constant expression";
    const target_name = declarationTargetNameFromSource(source.text) orelse return "Expecting constant expression";
    const idx = symbols_mod.findSymbolIndex(self, target_name) orelse return "Expecting constant expression";
    if (self.symbols.items[idx].isCharacter()) return "CHARACTER length must be a constant";
    return "Expecting constant expression";
}

fn callHasNonParameterVariableArg(self: *context.Context, args: []const *ast.Expr) bool {
    for (args) |arg| {
        const name = exprIdentifierName(arg) orelse continue;
        const idx = symbols_mod.findSymbolIndex(self, name) orelse return true;
        if (self.symbols.items[idx].kind != .parameter) return true;
    }
    return false;
}

fn exprNamesAssumedShapeDummy(self: *context.Context, expr: *ast.Expr) bool {
    const name = exprIdentifierName(expr) orelse return false;
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.storage != .dummy) return false;
    for (sym.dims) |dim| {
        if (dim.* == .dim_range and dim.dim_range.assumed_shape) return true;
    }
    return false;
}

fn exprNamesAssumedCharacterDummy(self: *context.Context, expr: *ast.Expr) bool {
    const name = exprIdentifierName(expr) orelse return false;
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.storage != .dummy or sym.type_spec.lowered_kind != .character) return false;
    return sym.type_spec.char_len_kind == .assumed or sym.type_spec.char_len_kind == .deferred;
}

fn exprIdentifierName(expr: *ast.Expr) ?[]const u8 {
    return switch (expr.*) {
        .identifier => |name| name,
        else => null,
    };
}

pub fn validateRestrictedInitializationInquiry(self: *context.Context, init_expr: ?*ast.Expr) !void {
    const expr = init_expr orelse return;
    const intrinsic_name = findNonReducingInitializationInquiry(self, expr) orelse return;
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    const line = if (decl_source.line == 0) 1 else decl_source.line;
    const column = if (decl_source.column == 0) 1 else decl_source.column;
    const message = std.fmt.allocPrint(
        self.arena,
        "Intrinsic inquiry '{s}' does not reduce to a constant expression in this initialization expression",
        .{intrinsic_name},
    ) catch "Initialization expression does not reduce to a constant expression";
    self.setDiagnostic(
        line,
        column,
        catalog.semantic.parameter_not_constant.code,
        message,
        decl_source.text,
    );
    return error.ParameterNotConstant;
}

fn findNonReducingInitializationInquiry(self: *context.Context, expr: *ast.Expr) ?[]const u8 {
    return switch (expr.*) {
        .call_or_subscript => |call| {
            if (isRestrictedInitializationInquiry(call.name) and call.args.len >= 1 and
                inquirySubjectNeedsRuntimeBounds(self, call.args[0]))
            {
                return call.name;
            }
            for (call.args) |arg| {
                if (findNonReducingInitializationInquiry(self, arg)) |name| return name;
            }
            return null;
        },
        .unary => |un| findNonReducingInitializationInquiry(self, un.expr),
        .binary => |bin| findNonReducingInitializationInquiry(self, bin.left) orelse findNonReducingInitializationInquiry(self, bin.right),
        .component => |comp| findNonReducingInitializationInquiry(self, comp.base),
        .substring => |sub| blk: {
            for (sub.args) |arg| {
                if (findNonReducingInitializationInquiry(self, arg)) |name| break :blk name;
            }
            if (sub.start) |start| {
                if (findNonReducingInitializationInquiry(self, start)) |name| break :blk name;
            }
            if (sub.end) |end| {
                if (findNonReducingInitializationInquiry(self, end)) |name| break :blk name;
            }
            break :blk null;
        },
        .dim_range => |range| blk: {
            if (range.lower) |lower| {
                if (findNonReducingInitializationInquiry(self, lower)) |name| break :blk name;
            }
            if (findNonReducingInitializationInquiry(self, range.upper)) |name| break :blk name;
            if (range.stride) |stride| {
                if (findNonReducingInitializationInquiry(self, stride)) |name| break :blk name;
            }
            break :blk null;
        },
        .array_constructor => |ctor| blk: {
            for (ctor.items) |item| {
                if (findNonReducingInitializationInquiry(self, item)) |name| break :blk name;
            }
            break :blk null;
        },
        .complex_literal => |lit| findNonReducingInitializationInquiry(self, lit.real) orelse findNonReducingInitializationInquiry(self, lit.imag),
        .implied_do => |ido| blk: {
            for (ido.items) |item| {
                if (findNonReducingInitializationInquiry(self, item)) |name| break :blk name;
            }
            if (findNonReducingInitializationInquiry(self, ido.start)) |name| break :blk name;
            if (findNonReducingInitializationInquiry(self, ido.end)) |name| break :blk name;
            if (ido.step) |step| {
                if (findNonReducingInitializationInquiry(self, step)) |name| break :blk name;
            }
            break :blk null;
        },
        else => null,
    };
}

fn isRestrictedInitializationInquiry(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "lbound") or
        std.ascii.eqlIgnoreCase(name, "ubound") or
        std.ascii.eqlIgnoreCase(name, "shape") or
        std.ascii.eqlIgnoreCase(name, "size");
}

fn inquirySubjectNeedsRuntimeBounds(self: *context.Context, expr: *ast.Expr) bool {
    if (exprNamesAssumedShapeDummy(self, expr)) return true;
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_allocatable or sym.is_pointer;
        },
        else => false,
    };
}

pub fn findDisallowedInitializationIntrinsic(expr: *ast.Expr) ?[]const u8 {
    return switch (expr.*) {
        .call_or_subscript => |call| {
            if (std.ascii.eqlIgnoreCase(call.name, "c_loc") or std.ascii.eqlIgnoreCase(call.name, "c_funloc")) {
                return call.name;
            }
            for (call.args) |arg| {
                if (findDisallowedInitializationIntrinsic(arg)) |name| return name;
            }
            return null;
        },
        .unary => |un| findDisallowedInitializationIntrinsic(un.expr),
        .binary => |bin| findDisallowedInitializationIntrinsic(bin.left) orelse findDisallowedInitializationIntrinsic(bin.right),
        .component => |comp| findDisallowedInitializationIntrinsic(comp.base),
        .substring => |sub| blk: {
            for (sub.args) |arg| {
                if (findDisallowedInitializationIntrinsic(arg)) |name| break :blk name;
            }
            if (sub.start) |start| {
                if (findDisallowedInitializationIntrinsic(start)) |name| break :blk name;
            }
            if (sub.end) |end| {
                if (findDisallowedInitializationIntrinsic(end)) |name| break :blk name;
            }
            break :blk null;
        },
        .dim_range => |range| blk: {
            if (range.lower) |lower| {
                if (findDisallowedInitializationIntrinsic(lower)) |name| break :blk name;
            }
            if (findDisallowedInitializationIntrinsic(range.upper)) |name| break :blk name;
            if (range.stride) |stride| {
                if (findDisallowedInitializationIntrinsic(stride)) |name| break :blk name;
            }
            break :blk null;
        },
        .array_constructor => |ctor| blk: {
            for (ctor.items) |item| {
                if (findDisallowedInitializationIntrinsic(item)) |name| break :blk name;
            }
            break :blk null;
        },
        .complex_literal => |lit| findDisallowedInitializationIntrinsic(lit.real) orelse findDisallowedInitializationIntrinsic(lit.imag),
        .implied_do => |ido| blk: {
            for (ido.items) |item| {
                if (findDisallowedInitializationIntrinsic(item)) |name| break :blk name;
            }
            if (findDisallowedInitializationIntrinsic(ido.start)) |name| break :blk name;
            if (findDisallowedInitializationIntrinsic(ido.end)) |name| break :blk name;
            if (ido.step) |step| {
                if (findDisallowedInitializationIntrinsic(step)) |name| break :blk name;
            }
            break :blk null;
        },
        else => null,
    };
}

pub fn findSizeWithDimOnAssumedSize(self: *context.Context, expr: *ast.Expr) bool {
    switch (expr.*) {
        .call_or_subscript => |call| {
            if (std.ascii.eqlIgnoreCase(call.name, "size") and call.args.len >= 2) {
                if (call.args[0].* == .identifier) {
                    if (symbols_mod.findSymbolIndex(self, call.args[0].identifier)) |idx| {
                        const sym = self.symbols.items[idx];
                        if (sym.dims.len != 0) {
                            const last = sym.dims[sym.dims.len - 1];
                            if (last.* == .literal and last.literal.kind == .assumed_size) return true;
                        }
                    }
                }
            }
            for (call.args) |arg| if (findSizeWithDimOnAssumedSize(self, arg)) return true;
            return false;
        },
        .unary => |un| return findSizeWithDimOnAssumedSize(self, un.expr),
        .binary => |bin| return findSizeWithDimOnAssumedSize(self, bin.left) or findSizeWithDimOnAssumedSize(self, bin.right),
        .component => |comp| {
            if (findSizeWithDimOnAssumedSize(self, comp.base)) return true;
            for (comp.args) |arg| if (findSizeWithDimOnAssumedSize(self, arg)) return true;
            return false;
        },
        .substring => |sub| {
            if (sub.start) |e| if (findSizeWithDimOnAssumedSize(self, e)) return true;
            if (sub.end) |e| if (findSizeWithDimOnAssumedSize(self, e)) return true;
            for (sub.args) |arg| if (findSizeWithDimOnAssumedSize(self, arg)) return true;
            return false;
        },
        .dim_range => |range| {
            if (range.lower) |e| if (findSizeWithDimOnAssumedSize(self, e)) return true;
            if (findSizeWithDimOnAssumedSize(self, range.upper)) return true;
            if (range.stride) |e| if (findSizeWithDimOnAssumedSize(self, e)) return true;
            return false;
        },
        .array_constructor => |ctor| {
            for (ctor.items) |item| if (findSizeWithDimOnAssumedSize(self, item)) return true;
            return false;
        },
        .implied_do => |ido| {
            for (ido.items) |item| if (findSizeWithDimOnAssumedSize(self, item)) return true;
            if (findSizeWithDimOnAssumedSize(self, ido.start)) return true;
            if (findSizeWithDimOnAssumedSize(self, ido.end)) return true;
            if (ido.step) |e| if (findSizeWithDimOnAssumedSize(self, e)) return true;
            return false;
        },
        else => return false,
    }
}

pub fn declarationTargetNameFromSource(text: []const u8) ?[]const u8 {
    const dbl_colon = std.mem.indexOf(u8, text, "::") orelse return null;
    const after = std.mem.trimStart(u8, text[dbl_colon + 2 ..], " \t");
    if (after.len == 0) return null;
    var end: usize = 0;
    while (end < after.len) : (end += 1) {
        const ch = after[end];
        if (!(std.ascii.isAlphanumeric(ch) or ch == '_')) break;
    }
    if (end == 0) return null;
    return after[0..end];
}

const InitializationExprScope = struct {
    name: []const u8,
    parent: ?*const InitializationExprScope,
};
