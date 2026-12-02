const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const decl_queries = @import("../../ast/decl_queries.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");
const constants = @import("resolve_const.zig");
const resolve_expr = @import("resolve_expr.zig");
const assumed_size = @import("assumed_size.zig");
const decl_scan = @import("decl_scan.zig");
const static_shapes = @import("check_statements/static_shapes.zig");
const reshape_intrinsic = @import("check_statements/procedure_calls/support/reshape_intrinsic.zig");
const initializer_array_limits = @import("initializer_array_limits.zig");
const initializer_type_compatibility = @import("initializer_type_compatibility.zig");
const subscript_bounds = @import("subscript_bounds.zig");

pub fn validateDeclaratorInitializer(self: *context.Context, target_name: []const u8, init_expr: ?*ast.Expr) !void {
    const expr = init_expr orelse return;
    if (symbols_mod.findSymbolIndex(self, target_name)) |symbol_idx| {
        if (self.symbols.items[symbol_idx].storage == .dummy) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Dummy '{s}' at (1) cannot have an initializer",
                .{target_name},
            ) catch "Dummy at (1) cannot have an initializer";
            emitDeclInitializerDiagnostic(self, message);
            return error.InvalidInitializer;
        }
    }
    if (findSizeWithDimOnAssumedSize(self, expr)) {
        emitDeclInitializerDiagnostic(self, "Assumed size array at (1) must be a whole array without DIM");
        return error.InvalidInitializer;
    }
    try initializer_array_limits.validate(self, target_name, expr);
    try subscript_bounds.validateExpr(self, expr);
    if (assumed_size.exprHasAssumedSizeArray(self, expr)) {
        emitDeclInitializerDiagnostic(self, "Assumed size array at (1) cannot appear in an initialization expression");
        return error.InvalidInitializer;
    }
    try validateArrayConstructorTypeSelector(self, expr);
    if (invalidInitializationExpressionMessage(self, expr)) |message| {
        const decl_source = self.current_decl_source orelse ast.DeclSource{};
        self.setDiagnostic(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.parameter_not_constant.code,
            message,
            decl_source.text,
        );
        return error.ParameterNotConstant;
    }
    if (findDisallowedInitializationIntrinsic(expr)) |intrinsic_name| {
        const decl_source = self.current_decl_source orelse ast.DeclSource{};
        const line = if (decl_source.line == 0) 1 else decl_source.line;
        const column = if (decl_source.column == 0) 1 else decl_source.column;
        const message = std.fmt.allocPrint(
            self.arena,
            "Intrinsic function '{s}' is not permitted in an initialization expression",
            .{intrinsic_name},
        ) catch "Intrinsic function is not permitted in an initialization expression";
        self.setDiagnostic(
            line,
            column,
            catalog.semantic.parameter_not_constant.code,
            message,
            decl_source.text,
        );
        return error.ParameterNotConstant;
    }
    try validateInvalidDerivedArrayConstructorInitializer(self, expr);
    try validateAllocatableComponentConstructorInitializer(self, expr);
    try validateRestrictedInitializationInquiry(self, expr);
    try initializer_type_compatibility.validate(self, target_name, expr);
}

pub fn validateArrayInitializerShape(
    self: *context.Context,
    sym: symbols.Symbol,
    init_expr: ?*ast.Expr,
) !void {
    const expr = init_expr orelse return;
    if (sym.dims.len == 0) return;
    if (expr.* == .call_or_subscript) {
        try reshape_intrinsic.checkExprArgs(self, expr.call_or_subscript.name, expr.call_or_subscript.args);
    }
    const target_shape = static_shapes.staticShapeForDims(self, sym.dims) orelse return;
    const value_shape = static_shapes.staticShapeForExpr(self, expr) orelse return;
    if (sameShape(target_shape, value_shape)) return;
    emitDeclInitializerDiagnostic(self, "Different shape for array assignment");
    return error.AssignmentTypeMismatch;
}

fn sameShape(lhs: []const i64, rhs: []const i64) bool {
    if (lhs.len != rhs.len) return false;
    for (lhs, rhs) |left, right| {
        if (left != right) return false;
    }
    return true;
}

pub fn validateExternalProcedureInitializer(
    self: *context.Context,
    item: ast.Declarator,
) !void {
    if (item.init == null) return;
    emitDeclInitializerDiagnostic(self, "may not have an initializer");
    return error.DuplicateDeclaration;
}

pub fn validateDataPointerInitializer(
    self: *context.Context,
    decl: ast.TypeDecl,
    target_spec: symbols.TypeSpec,
    item: ast.Declarator,
    entity_storage: ?symbols.StorageClass,
) !void {
    if (!decl.pointer) return;
    const init_expr = item.init orelse return;
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    if (std.mem.indexOf(u8, decl_source.text, "=>") == null) return;
    if (entity_storage) |storage| {
        if (storage == .dummy) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Dummy '{s}' at (1) cannot have an initializer",
                .{item.name},
            ) catch "Dummy at (1) cannot have an initializer";
            emitDeclInitializerDiagnostic(self, message);
            return error.InvalidInitializer;
        }
        if (storage == .local and self.unit.pure) {
            emitDeclInitializerDiagnostic(self, "Pointer initialization is not allowed in a PURE procedure");
            return error.InvalidInitializer;
        }
    }
    if (try validateNullPointerInitializer(self, init_expr)) return;

    const target = pointerInitializerTargetInfo(self, init_expr) orelse {
        emitDeclInitializerDiagnostic(self, "Error in pointer initialization");
        return error.AssignmentTypeMismatch;
    };
    if (!target.exists) {
        emitDeclInitializerDiagnostic(self, "has no IMPLICIT type");
        return error.UnknownSymbol;
    }
    if (target.allocatable) {
        emitDeclInitializerDiagnostic(self, "must not be ALLOCATABLE");
        return error.AssignmentTypeMismatch;
    }
    if (!target.target or target.pointer) {
        emitDeclInitializerDiagnostic(self, "Different types in pointer assignment");
        emitDeclInitializerDiagnostic(self, "Pointer assignment target in initialization expression does not have the TARGET attribute");
        return error.AssignmentTypeMismatch;
    }
    if (pointerInitializerNeedsSave(self, target.name)) {
        emitDeclInitializerDiagnostic(self, "Pointer initialization target must have the SAVE attribute");
        return error.AssignmentTypeMismatch;
    }
    if (target.rank != item.dims.len) {
        emitDeclInitializerDiagnostic(self, "Different ranks in pointer assignment");
        return error.AssignmentTypeMismatch;
    }
    if (target.type_spec.lowered_kind != target_spec.lowered_kind) {
        emitDeclInitializerDiagnostic(self, "Different types in pointer assignment");
        return error.AssignmentTypeMismatch;
    }
}

pub fn validateProcedurePointerInitializer(
    self: *context.Context,
    decl: ast.ProcedureDecl,
    item: ast.Declarator,
) !void {
    if (!decl.pointer) return;
    const init_expr = item.init orelse return;
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    if (std.mem.indexOf(u8, decl_source.text, "=>") == null) return;
    if (try validateNullPointerInitializer(self, init_expr)) return;

    if (init_expr.* == .identifier) {
        const name = init_expr.identifier;
        if (symbols_mod.findSymbolIndex(self, name)) |idx| {
            if (self.symbols.items[idx].is_pointer) {
                emitDeclInitializerDiagnostic(self, "may not be a procedure pointer");
                return error.AssignmentTypeMismatch;
            }
        }
    }
    if (self.unit.kind == .subroutine or self.unit.kind == .function) {
        emitDeclInitializerDiagnostic(self, "invalid in procedure pointer initialization");
        return error.AssignmentTypeMismatch;
    }
}

pub fn validateOldStyleInitializer(
    self: *context.Context,
    item: ast.Declarator,
    sym: symbols.Symbol,
) !void {
    const source = self.current_decl_source orelse return;
    const initializer = oldStyleInitializerText(source.text, item.name) orelse return;
    if (sym.storage == .dummy) {
        emitDeclInitializerDiagnostic(self, "DATA attribute conflicts with DUMMY attribute");
        return error.DuplicateDeclaration;
    }
    // Initialization gives the entity the SAVE attribute, which a PURE
    // procedure cannot have (F2018 C1594).
    if (self.unit.pure) {
        emitDeclInitializerDiagnostic(self, "Initialization at (1) in PURE procedure");
        return error.InvalidInitializer;
    }
    const element_count = declaratorElementCount(self, item) orelse return;
    const value_count = oldStyleInitializerValueCount(initializer);
    if (value_count < element_count) {
        emitDeclInitializerDiagnostic(self, "more variables than values");
        return error.InvalidArgumentCount;
    }
}

pub fn validateDerivedOldStyleComponentInitializer(self: *context.Context, source: ast.DeclSource) ?anyerror {
    const slash = std.mem.indexOfScalar(u8, source.text, '/') orelse return null;
    if (std.mem.indexOfScalar(u8, source.text[0..slash], '=') != null) return null;
    self.setCurrentDeclSource(source);
    emitDeclInitializerDiagnostic(self, "Invalid old style initialization for derived type component");
    return error.DuplicateDeclaration;
}

pub fn validateCharacterArrayConstructorInitializer(
    self: *context.Context,
    sym: symbols.Symbol,
    init_expr: ?*ast.Expr,
) !void {
    const expr = init_expr orelse return;
    if (!sym.isCharacter() or sym.dims.len == 0) return;
    const ctor = switch (expr.*) {
        .array_constructor => |ctor| ctor,
        else => return,
    };
    if (ctor.type_spec != null) return;
    var expected_len: ?usize = null;
    for (ctor.items) |item| {
        const item_len = characterExprLogicalLen(self, item) orelse return;
        if (expected_len == null) {
            expected_len = item_len;
            continue;
        }
        if (expected_len.? != item_len) {
            const decl_source = self.current_decl_source orelse ast.DeclSource{};
            self.setDiagnostic(
                if (decl_source.line == 0) 1 else decl_source.line,
                if (decl_source.column == 0) 1 else decl_source.column,
                catalog.semantic.invalid_argument_count.code,
                "Different CHARACTER lengths in array constructor",
                decl_source.text,
            );
            return error.InvalidArgumentCount;
        }
    }
}

fn validateArrayConstructorTypeSelector(self: *context.Context, expr: *ast.Expr) !void {
    if (expr.* != .array_constructor) return;
    const type_spec = expr.array_constructor.type_spec orelse return;
    const selector = type_spec.kind_selector orelse return;
    try resolve_expr.resolveExpr(self, selector);
    const selector_spec = try resolve_expr.exprTypeSpec(self, selector);
    const missing_explicit_type = if (selector.* == .identifier and decl_scan.implicitNoneActive(self)) blk: {
        const idx = symbols_mod.findSymbolIndex(self, selector.identifier) orelse break :blk true;
        const sym = self.symbols.items[idx];
        break :blk !sym.type_explicit and !sym.is_host_associated;
    } else false;
    if (selector_spec.lowered_kind == .integer and !missing_explicit_type) return;
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.semantic.assignment_type_mismatch.code,
        "Scalar INTEGER expression expected",
        decl_source.text,
    );
    return error.InvalidArgumentCount;
}

const PointerInitializerTargetInfo = struct {
    name: []const u8,
    exists: bool = true,
    type_spec: symbols.TypeSpec = symbols.TypeSpec.fromKind(.real),
    rank: usize = 0,
    target: bool = false,
    pointer: bool = false,
    allocatable: bool = false,
};

fn pointerInitializerTargetInfo(self: *context.Context, expr: *ast.Expr) ?PointerInitializerTargetInfo {
    return switch (expr.*) {
        .identifier => |name| identifierPointerTargetInfo(self, name),
        .component => |comp| componentPointerTargetInfo(self, comp),
        else => null,
    };
}

fn identifierPointerTargetInfo(self: *context.Context, name: []const u8) PointerInitializerTargetInfo {
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return .{ .name = name, .exists = false };
    const sym = self.symbols.items[idx];
    return .{
        .name = name,
        .type_spec = sym.type_spec,
        .rank = sym.dims.len,
        .target = sym.is_target,
        .pointer = sym.is_pointer,
        .allocatable = sym.is_allocatable,
    };
}

fn componentPointerTargetInfo(self: *context.Context, comp: ast.ComponentExpr) ?PointerInitializerTargetInfo {
    const base_name = switch (comp.base.*) {
        .identifier => |name| name,
        else => return null,
    };
    const base_idx = symbols_mod.findSymbolIndex(self, base_name) orelse return .{ .name = base_name, .exists = false };
    const base_sym = self.symbols.items[base_idx];
    const derived_name = base_sym.type_spec.derived_type_name orelse return null;
    const component = symbols_mod.lookupDerivedComponent(self, derived_name, comp.name) orelse return null;
    return .{
        .name = base_name,
        .type_spec = component.type_spec,
        .rank = component.dims.len,
        .target = base_sym.is_target and !component.pointer,
        .pointer = component.pointer,
        .allocatable = base_sym.is_allocatable or component.allocatable,
    };
}

fn pointerInitializerNeedsSave(self: *context.Context, name: []const u8) bool {
    if (self.unit.kind == .module or self.unit.kind == .program) return false;
    if (declarationHasSaveAttribute(self.unit, name)) return false;
    return true;
}

fn declarationHasSaveAttribute(unit: ast.ProgramUnit, name: []const u8) bool {
    for (unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.save) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .save => |save_decl| {
                if (save_decl.save_all) return true;
                for (save_decl.items) |save_item| {
                    switch (save_item) {
                        .name => |save_name| if (std.ascii.eqlIgnoreCase(save_name, name)) return true,
                        else => {},
                    }
                }
            },
            else => {},
        }
    }
    return false;
}

fn emitDeclInitializerDiagnostic(self: *context.Context, message: []const u8) void {
    const decl_source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        decl_source.text,
    );
}

fn oldStyleInitializerText(line: []const u8, name: []const u8) ?[]const u8 {
    const name_pos = findDeclaratorName(line, name) orelse return null;
    var cursor = name_pos + name.len;
    while (cursor < line.len and (line[cursor] == ' ' or line[cursor] == '\t')) cursor += 1;
    // The initializer belongs to this declarator only when `/` follows the
    // name (or its dimension list). A later entity's `/value/` must not be
    // attributed to every earlier name in the statement.
    if (cursor < line.len and line[cursor] == '(') {
        const close = std.mem.indexOfScalarPos(u8, line, cursor, ')') orelse return null;
        cursor = close + 1;
        while (cursor < line.len and (line[cursor] == ' ' or line[cursor] == '\t')) cursor += 1;
    }
    if (cursor >= line.len or line[cursor] != '/') return null;
    const rest = line[cursor + 1 ..];
    const last_slash_rel = std.mem.indexOfScalar(u8, rest, '/') orelse return null;
    return std.mem.trim(u8, rest[0..last_slash_rel], " \t");
}

fn findDeclaratorName(line: []const u8, name: []const u8) ?usize {
    if (name.len == 0) return null;
    var pos: usize = 0;
    while (pos + name.len <= line.len) : (pos += 1) {
        if (!std.ascii.eqlIgnoreCase(line[pos .. pos + name.len], name)) continue;
        const end = pos + name.len;
        const before_ok = pos == 0 or !isIdentifierChar(line[pos - 1]);
        const after_ok = end >= line.len or !isIdentifierChar(line[end]);
        if (before_ok and after_ok) return pos;
    }
    return null;
}

fn isIdentifierChar(ch: u8) bool {
    return std.ascii.isAlphanumeric(ch) or ch == '_';
}

test "oldStyleInitializerText only attributes the initializer that owns the name" {
    const testing = std.testing;
    const line = "      complex *16 z,zinv,ztmp/1.0/";
    try testing.expectEqual(@as(?[]const u8, null), oldStyleInitializerText(line, "z"));
    try testing.expectEqual(@as(?[]const u8, null), oldStyleInitializerText(line, "zinv"));
    try testing.expectEqualStrings("1.0", oldStyleInitializerText(line, "ztmp").?);
}

test "oldStyleInitializerText handles boundaries, dimensions and spaces" {
    const testing = std.testing;
    try testing.expectEqualStrings("10", oldStyleInitializerText("integer i / 10 /", "i").?);
    try testing.expectEqualStrings("1,2,3", oldStyleInitializerText("real :: a(3)/1,2,3/", "a").?);
    try testing.expectEqualStrings("1.0", oldStyleInitializerText("COMPLEX *16 ZTMP/1.0/", "ztmp").?);
    try testing.expectEqual(@as(?[]const u8, null), oldStyleInitializerText("integer zz, z", "z"));
    try testing.expectEqual(@as(?[]const u8, null), oldStyleInitializerText("real x = 1.0, y", "y"));
}

fn oldStyleInitializerValueCount(text: []const u8) usize {
    const trimmed = std.mem.trim(u8, text, " \t");
    if (trimmed.len == 0) return 0;
    var count: usize = 1;
    for (trimmed) |ch| {
        if (ch == ',') count += 1;
    }
    return count;
}

fn declaratorElementCount(self: *context.Context, item: ast.Declarator) ?usize {
    if (item.dims.len == 0) return 1;
    var total: usize = 1;
    for (item.dims) |dim| {
        const extent = dimensionElementCount(self, dim) orelse return null;
        total = std.math.mul(usize, total, extent) catch return null;
    }
    return total;
}

fn dimensionElementCount(self: *context.Context, dim: *ast.Expr) ?usize {
    if (dim.* == .dim_range) {
        const range = dim.dim_range;
        const upper = constInteger(self, range.upper) orelse return null;
        const lower = if (range.lower) |lower_expr| constInteger(self, lower_expr) orelse return null else 1;
        if (upper < lower) return 0;
        return @intCast(upper - lower + 1);
    }
    const value = constInteger(self, dim) orelse return null;
    if (value < 0) return null;
    return @intCast(value);
}

fn constInteger(self: *context.Context, expr: *ast.Expr) ?i64 {
    const value = constants.evalConst(self, expr) catch return null;
    return switch (value orelse return null) {
        .integer => |v| v,
        else => null,
    };
}

const InitializationExprScope = struct {
    name: []const u8,
    parent: ?*const InitializationExprScope,
};

fn invalidInitializationExpressionMessage(self: *context.Context, expr: *ast.Expr) ?[]const u8 {
    return invalidInitializationExpressionMessageScoped(self, expr, null);
}

fn invalidInitializationExpressionMessageScoped(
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

pub fn isoCBindingCharacterKindShorthandType(
    self: *context.Context,
    char_len_expr: ?*ast.Expr,
) !?symbols.TypeSpec {
    const expr_node = char_len_expr orelse return null;
    const name = switch (expr_node.*) {
        .identifier => |ident| ident,
        else => return null,
    };
    if (!std.ascii.eqlIgnoreCase(name, "c_char")) return null;
    const builtin = symbols_mod.findBuiltinModuleConstant(self, "iso_c_binding", name) orelse return null;
    if (builtin.type_spec.lowered_kind != .integer) return null;
    return symbols.TypeSpec.fromResolvedKind(.character, .character, builtin.value.integer).withCharacterLength(.constant, 1);
}

pub fn characterExprLogicalLen(self: *context.Context, expr: *ast.Expr) ?usize {
    return switch (expr.*) {
        .literal => |lit| switch (lit.kind) {
            .string, .hollerith => @import("../evaluator/literals.zig").literalByteLen(lit),
            else => null,
        },
        else => blk: {
            const spec = resolve_expr.exprTypeSpec(self, expr) catch break :blk null;
            if (spec.lowered_kind != .character) break :blk null;
            break :blk switch (spec.char_len_kind) {
                .constant => spec.char_len,
                .none => spec.char_len orelse 1,
                .assumed, .deferred => null,
            };
        },
    };
}

fn validateRestrictedInitializationInquiry(self: *context.Context, init_expr: ?*ast.Expr) !void {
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

fn validateInvalidDerivedArrayConstructorInitializer(self: *context.Context, expr: *ast.Expr) !void {
    const decl_source = self.current_decl_source orelse return;
    if (expr.* != .array_constructor) return;

    const target_name = declarationTargetNameFromSource(decl_source.text) orelse return;
    const idx = symbols_mod.findSymbolIndex(self, target_name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.dims.len == 0) return;
    if (sym.type_spec.lowered_kind != .derived) return;
    const derived_name = sym.type_spec.derived_type_name orelse return;
    if (!derivedTypeHasNonConstantCharacterComponentLen(self, derived_name)) return;

    self.setDiagnostic(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.parser.unexpected_token.code,
        "Syntax error in array constructor",
        decl_source.text,
    );
    return error.UnexpectedToken;
}

fn validateAllocatableComponentConstructorInitializer(self: *context.Context, expr: *ast.Expr) !void {
    const decl_source = self.current_decl_source orelse return;
    const call = switch (expr.*) {
        .call_or_subscript => |call| call,
        else => return,
    };
    const derived = symbols_mod.lookupDerivedType(self, call.name) orelse return;
    var positional_idx: usize = 0;
    for (call.args) |arg| {
        const component = if (ast.assignmentKeywordBefore(self.sourceForExpr(arg) orelse .{})) |keyword| blk: {
            for (derived.components) |candidate| {
                if (std.ascii.eqlIgnoreCase(candidate.name, keyword)) break :blk candidate;
            }
            return;
        } else blk: {
            if (positional_idx >= derived.components.len) return;
            defer positional_idx += 1;
            break :blk derived.components[positional_idx];
        };
        if (!component.allocatable) continue;
        if (isNullInitializerExpr(arg)) continue;
        self.setDiagnostic(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.parameter_not_constant.code,
            "Invalid initialization expression",
            decl_source.text,
        );
        return error.ParameterNotConstant;
    }
}

fn isNullInitializerExpr(expr: *ast.Expr) bool {
    return switch (expr.*) {
        .call_or_subscript => |call| std.ascii.eqlIgnoreCase(call.name, "null"),
        else => false,
    };
}

fn validateNullPointerInitializer(self: *context.Context, expr: *ast.Expr) !bool {
    if (!isNullInitializerExpr(expr)) return false;
    if (expr.call_or_subscript.args.len == 0) return true;
    emitDeclInitializerDiagnostic(self, "NULL() initialization at (1) may not have MOLD");
    return error.InvalidArgumentCount;
}

fn declarationTargetNameFromSource(text: []const u8) ?[]const u8 {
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

fn derivedTypeHasNonConstantCharacterComponentLen(self: *context.Context, derived_name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .derived_type_def) continue;
        if (!std.ascii.eqlIgnoreCase(decl.derived_type_def.name, derived_name)) continue;
        for (decl.derived_type_def.components) |type_decl| {
            if (type_decl.type_kind != .character) continue;
            for (type_decl.items) |item| {
                if (item.char_len_deferred) return true;
                const len_expr = item.char_len orelse continue;
                const value = constants.evalConst(self, len_expr) catch return true;
                switch (value orelse return true) {
                    .integer => {},
                    else => return true,
                }
            }
        }
        return false;
    }
    return false;
}

fn findDisallowedInitializationIntrinsic(expr: *ast.Expr) ?[]const u8 {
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

pub fn validateStructureConstructorComponentSpecs(self: *context.Context, item: ast.Declarator) !void {
    const init = item.init orelse return;
    if (init.* != .call_or_subscript) return;
    const info = symbols_mod.lookupDerivedType(self, init.call_or_subscript.name) orelse return;
    for (info.components) |component| {
        for (component.dims) |dim| {
            const bounds: []const ?*ast.Expr = switch (dim.*) {
                .dim_range => |range| &.{ range.lower, range.upper, range.stride },
                else => &.{dim},
            };
            for (bounds) |bound| {
                const expr = bound orelse continue;
                if (expr.* != .array_constructor) continue;
                const source = self.sourceForExpr(init) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_argument_type.code,
                    "Bad array spec of component in the structure constructor",
                    source.text,
                );
                return error.ArgumentTypeMismatch;
            }
        }
    }
}

fn findSizeWithDimOnAssumedSize(self: *context.Context, expr: *ast.Expr) bool {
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
