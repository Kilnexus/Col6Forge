const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const static_shapes = @import("check_statements/static_shapes.zig");
const resolve_symbols = @import("resolve_symbols.zig");
const decl_scan = @import("decl_scan.zig");

pub fn validate(self: *context.Context, target_name: []const u8, expr: *ast.Expr) !void {
    if (containsInvalidParameter(self, expr)) {
        const source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.parser.unexpected_token.code,
            "Syntax error in argument",
            source.text,
        );
        return error.UnexpectedToken;
    }
    if (!containsOversizedConstructor(self, expr)) return;
    if (resolve_symbols.findSymbolIndex(self, target_name)) |idx| {
        self.symbols.items[idx].type_explicit = false;
        self.symbols.items[idx].initializer_invalid = true;
    }
    const source = self.current_decl_source orelse ast.DeclSource{};
    const message = std.fmt.allocPrint(
        self.arena,
        "number of elements in array constructor at (1) requires an increase of the allowed {d} upper limit; use '-fmax-array-constructor='",
        .{self.max_array_constructor_elements},
    ) catch "number of elements in array constructor at (1) requires an increase of the allowed upper limit";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.invalid_argument_count.code,
        message,
        source.text,
    );
    if (decl_scan.implicitNoneActive(self)) {
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            std.fmt.allocPrint(self.arena, "Symbol '{s}' has no IMPLICIT type", .{target_name}) catch "has no IMPLICIT type",
            source.text,
        );
    }
    return error.InvalidArgumentCount;
}

fn containsInvalidParameter(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| invalidParameter(self, name),
        .call_or_subscript => |call| invalidParameter(self, call.name) or anyInvalidParameter(self, call.args),
        .array_constructor => |ctor| anyInvalidParameter(self, ctor.items),
        .unary => |unary| containsInvalidParameter(self, unary.expr),
        .binary => |binary| containsInvalidParameter(self, binary.left) or containsInvalidParameter(self, binary.right),
        .component => |component| containsInvalidParameter(self, component.base) or anyInvalidParameter(self, component.args),
        .substring => |substring| invalidParameter(self, substring.name) or anyInvalidParameter(self, substring.args) or
            (substring.start != null and containsInvalidParameter(self, substring.start.?)) or
            (substring.end != null and containsInvalidParameter(self, substring.end.?)),
        .dim_range => |range| containsInvalidParameter(self, range.upper) or
            (range.lower != null and containsInvalidParameter(self, range.lower.?)) or
            (range.stride != null and containsInvalidParameter(self, range.stride.?)),
        .complex_literal => |literal| containsInvalidParameter(self, literal.real) or containsInvalidParameter(self, literal.imag),
        .implied_do => |implied| anyInvalidParameter(self, implied.items) or
            containsInvalidParameter(self, implied.start) or
            containsInvalidParameter(self, implied.end) or
            (implied.step != null and containsInvalidParameter(self, implied.step.?)),
        else => false,
    };
}

fn anyInvalidParameter(self: *context.Context, exprs: []const *ast.Expr) bool {
    for (exprs) |expr| {
        if (containsInvalidParameter(self, expr)) return true;
    }
    return false;
}

fn invalidParameter(self: *context.Context, name: []const u8) bool {
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    return sym.kind == .parameter and sym.initializer_invalid;
}

fn containsOversizedConstructor(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .array_constructor => |ctor| blk: {
            const count = static_shapes.staticElementCountForExpr(self, expr) orelse 0;
            if (count > self.max_array_constructor_elements) break :blk true;
            for (ctor.items) |item| {
                if (containsOversizedConstructor(self, item)) break :blk true;
            }
            break :blk false;
        },
        .call_or_subscript => |call| anyOversized(self, call.args),
        .unary => |unary| containsOversizedConstructor(self, unary.expr),
        .binary => |binary| containsOversizedConstructor(self, binary.left) or containsOversizedConstructor(self, binary.right),
        .component => |component| containsOversizedConstructor(self, component.base) or anyOversized(self, component.args),
        .substring => |substring| anyOversized(self, substring.args) or
            (substring.start != null and containsOversizedConstructor(self, substring.start.?)) or
            (substring.end != null and containsOversizedConstructor(self, substring.end.?)),
        .dim_range => |range| containsOversizedConstructor(self, range.upper) or
            (range.lower != null and containsOversizedConstructor(self, range.lower.?)) or
            (range.stride != null and containsOversizedConstructor(self, range.stride.?)),
        .complex_literal => |literal| containsOversizedConstructor(self, literal.real) or containsOversizedConstructor(self, literal.imag),
        .implied_do => |implied| anyOversized(self, implied.items) or
            containsOversizedConstructor(self, implied.start) or
            containsOversizedConstructor(self, implied.end) or
            (implied.step != null and containsOversizedConstructor(self, implied.step.?)),
        else => false,
    };
}

fn anyOversized(self: *context.Context, exprs: []const *ast.Expr) bool {
    for (exprs) |expr| {
        if (containsOversizedConstructor(self, expr)) return true;
    }
    return false;
}
