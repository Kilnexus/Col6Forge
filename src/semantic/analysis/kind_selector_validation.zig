const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const decl_scan = @import("decl_scan.zig");
const intrinsic_signature = @import("../intrinsic_signature.zig");
const literal_utils = @import("../evaluator/literals.zig");
const symbols = @import("../symbol/mod.zig");
const symbols_mod = @import("resolve_symbols.zig");

pub fn requireNamedConstant(self: *context.Context, selector: *ast.Expr) !void {
    const name = switch (selector.*) {
        .identifier => |name| name,
        else => return,
    };
    var is_variable = false;
    if (symbols_mod.findSymbolIndex(self, name)) |idx| {
        const symbol = self.symbols.items[idx];
        // The constant value may not be evaluated yet when a derived type
        // component is registered; the declaration itself is enough to accept
        // the selector name.
        if (symbol.kind == .parameter) return;
        if (symbol.type_explicit or symbol.storage == .dummy) is_variable = true;
    }
    if (symbols_mod.lookupHostAssociatedParameter(self, name)) |symbol| {
        if (symbol.kind == .parameter and symbol.const_value != null) return;
    }
    // Kind/character constants provided by intrinsic modules (iso_fortran_env,
    // iso_c_binding) are not symbols in the current scope.
    if (symbols_mod.findBuiltinConstant(self, name) != null) return;
    if (symbols_mod.lookupUseAssociatedBuiltinConstant(self, name) != null) return;
    if (decl_scan.priorParameterInitializer(self, name) != null) return;
    if (isTypeParameterName(self, name)) return;
    const source = self.current_decl_source orelse ast.DeclSource{};
    const message = if (is_variable)
        std.fmt.allocPrint(
            self.arena,
            "Symbol '{s}' at (1) has not been declared or is a variable, which does not reduce to a constant expression",
            .{name},
        ) catch "has not been declared or is a variable"
    else
        std.fmt.allocPrint(
            self.arena,
            "Parameter '{s}' at (1) has not been declared",
            .{name},
        ) catch "Parameter at (1) has not been declared";
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

pub fn isTypeParameterName(self: *context.Context, name: []const u8) bool {
    for (self.current_type_parameters) |parameter| {
        if (std.ascii.eqlIgnoreCase(parameter.name, name)) return true;
    }
    return false;
}

pub fn requireIntegerValue(self: *context.Context, value: ?symbols.ConstValue) !void {
    const resolved = value orelse return;
    if (resolved == .integer) return;
    const source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        "Kind selector must be of INTEGER type",
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

pub fn requireIntegerIntrinsicResult(self: *context.Context, selector: *ast.Expr) !void {
    const call = switch (selector.*) {
        .call_or_subscript => |call| call,
        else => return,
    };
    const integer = symbols.TypeSpec.fromResolvedKind(.integer, .integer, null);
    const result = try intrinsic_signature.inferResultType(call.name, integer, &.{});
    if (result.lowered_kind == .integer) return;
    const source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        "Kind selector must be of INTEGER type",
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

pub fn requireLiteralKindConstant(self: *context.Context, expr: *ast.Expr) !void {
    const lit = switch (expr.*) {
        .literal => |lit| lit,
        else => return,
    };
    if (lit.kind != .integer and lit.kind != .real and lit.kind != .logical) return;
    const suffix = literal_utils.literalKindSuffix(lit.text) orelse return;
    if (suffix.len == 0 or std.ascii.isDigit(suffix[0])) return;

    if (symbols_mod.findSymbolIndex(self, suffix)) |idx| {
        const symbol = self.symbols.items[idx];
        if (symbol.kind == .parameter and symbol.const_value != null) return;
    }
    if (symbols_mod.lookupHostAssociatedParameter(self, suffix)) |symbol| {
        if (symbol.kind == .parameter and symbol.const_value != null) return;
    }
    if (decl_scan.priorParameterInitializer(self, suffix) != null) return;
    if (symbols_mod.findBuiltinConstant(self, suffix)) |builtin| {
        if (builtin.value == .integer) return;
    }
    if (symbols_mod.lookupUseAssociatedBuiltinConstant(self, suffix)) |builtin| {
        if (builtin.value == .integer) return;
    }

    const source = self.sourceForExpr(expr) orelse self.current_source orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        "Missing kind-parameter",
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

pub fn requireLiteralKindConstants(self: *context.Context, expr: *ast.Expr) !void {
    switch (expr.*) {
        .identifier => {},
        .literal => try requireLiteralKindConstant(self, expr),
        .array_constructor => |ctor| {
            if (ctor.type_spec) |type_spec| if (type_spec.kind_selector) |selector| try requireLiteralKindConstants(self, selector);
            for (ctor.items) |item| try requireLiteralKindConstants(self, item);
        },
        .call_or_subscript => |call| for (call.args) |arg| try requireLiteralKindConstants(self, arg),
        .substring => |substring| {
            for (substring.args) |arg| try requireLiteralKindConstants(self, arg);
            if (substring.start) |start| try requireLiteralKindConstants(self, start);
            if (substring.end) |end| try requireLiteralKindConstants(self, end);
        },
        .component => |component| {
            try requireLiteralKindConstants(self, component.base);
            for (component.args) |arg| try requireLiteralKindConstants(self, arg);
        },
        .dim_range => |range| {
            if (range.lower) |lower| try requireLiteralKindConstants(self, lower);
            try requireLiteralKindConstants(self, range.upper);
            if (range.stride) |stride| try requireLiteralKindConstants(self, stride);
        },
        .unary => |unary| try requireLiteralKindConstants(self, unary.expr),
        .binary => |binary| {
            try requireLiteralKindConstants(self, binary.left);
            try requireLiteralKindConstants(self, binary.right);
        },
        .complex_literal => |complex| {
            try requireLiteralKindConstants(self, complex.real);
            try requireLiteralKindConstants(self, complex.imag);
        },
        .implied_do => |implied| {
            for (implied.items) |item| try requireLiteralKindConstants(self, item);
            try requireLiteralKindConstants(self, implied.start);
            try requireLiteralKindConstants(self, implied.end);
            if (implied.step) |step| try requireLiteralKindConstants(self, step);
        },
    }
}
