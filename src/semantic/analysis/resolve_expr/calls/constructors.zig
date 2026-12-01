const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const catalog = @import("../../../../common/error_catalog.zig");
const symbols = @import("../../../symbol/mod.zig");
const context = @import("../../context.zig");
const symbols_mod = @import("../../resolve_symbols.zig");

pub fn structureConstructorTypeSpec(
    self: *context.Context,
    name: []const u8,
    sym: symbols.Symbol,
) ?symbols.TypeSpec {
    const info = symbols_mod.lookupDerivedType(self, name) orelse return null;
    const local_derived_shadow = sym.is_host_associated and symbols_mod.hasLocalDerivedType(self, name);
    if (sym.is_intrinsic or (!local_derived_shadow and sym.is_external) or sym.dims.len != 0) return null;
    if (symbols_mod.lookupKnownProcedureSig(self, name) != null) return null;
    if (!local_derived_shadow and sym.type_explicit and sym.loweredKind() != .derived) return null;
    return symbols.TypeSpec.fromDerived(info.name);
}

pub fn validateStructureConstructorActuals(
    self: *context.Context,
    name: []const u8,
    args: []*ast.Expr,
    ctor_spec: symbols.TypeSpec,
    comptime deps: anytype,
) anyerror!void {
    const type_name = ctor_spec.derived_type_name orelse return error.InvalidArgumentCount;
    const components = try collectStructureConstructorComponents(self, type_name);
    const supplied = try self.arena.alloc(bool, components.len);
    @memset(supplied, false);
    var actual_components = std.array_list.Managed(context.Context.DerivedTypeInfo.ComponentInfo).init(self.arena);
    var positional_idx: usize = 0;
    var saw_keyword = false;
    for (args) |arg| {
        const keyword = ast.assignmentKeywordBefore(self.sourceForExpr(arg) orelse .{});
        const component_idx = if (keyword) |keyword_name| blk: {
            saw_keyword = true;
            break :blk findComponentIndex(components, keyword_name) orelse return error.InvalidArgumentCount;
        } else blk: {
            if (saw_keyword) {
                const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_argument_count.code,
                    "Missing keyword name in structure constructor",
                    source.text,
                );
                return error.InvalidArgumentCount;
            }
            while (positional_idx < components.len and supplied[positional_idx]) positional_idx += 1;
            if (positional_idx >= components.len) return error.InvalidArgumentCount;
            defer positional_idx += 1;
            break :blk positional_idx;
        };
        if (supplied[component_idx]) return error.InvalidArgumentCount;
        supplied[component_idx] = true;
        const component = components[component_idx];
        try actual_components.append(component);
        if (symbols_mod.componentAccessibleFromCurrentUnit(self, type_name, component)) continue;
        const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
        const message = std.fmt.allocPrint(
            self.arena,
            "'{s}' is a PRIVATE component of '{s}'",
            .{ component.name, type_name },
        ) catch "is a PRIVATE component";
        self.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.invalid_component_reference.code,
            message,
            source.text,
        );
        return error.InvalidArgumentCount;
    }
    for (components, supplied) |component, was_supplied| {
        if (was_supplied or component.has_default_initializer or component.allocatable) continue;
        return error.InvalidArgumentCount;
    }
    for (args, 0..) |arg, idx| {
        const actual_spec = try deps.exprTypeSpecCached(self, arg);
        const component = actual_components.items[idx];
        if (component.pointer and component.dims.len != (constructorActualRank(self, arg) orelse 0)) {
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.invalid_argument_type.code,
                "The rank of the element in the structure constructor does not match the component rank",
                source.text,
            );
            return error.ArgumentTypeMismatch;
        }
        if (component.pointer and !component.procedure and constructorActualHasVectorSubscript(self, arg)) {
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.invalid_argument_type.code,
                "Actual argument for a pointer component at (1) has a vector subscript",
                source.text,
            );
            return error.ArgumentTypeMismatch;
        }
        if (component.pointer and !component.procedure and !constructorPointerComponentActualOk(self, arg)) {
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Actual argument for component '{s}' at (1) should be a POINTER or a TARGET",
                .{component.name},
            ) catch "should be a POINTER or a TARGET";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.invalid_argument_type.code,
                message,
                source.text,
            );
            return error.ArgumentTypeMismatch;
        }
        if (component.pointer and !component.procedure and self.unit.pure and
            constructorPointerComponentActualIsTargetOnly(self, arg))
        {
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.invalid_argument_type.code,
                "Invalid expression in the structure constructor at (1)",
                source.text,
            );
            return error.ArgumentTypeMismatch;
        }
        if (component.dims.len == 0 and (constructorActualRank(self, arg) orelse 0) != 0) {
            const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.invalid_argument_type.code,
                "rank of the element in the structure constructor at (1) does not match the component",
                source.text,
            );
            return error.ArgumentTypeMismatch;
        }
        try rejectCharacterPointerLengthMismatch(self, arg, component, actual_spec);
        if (!deps.dummyArgTypeCompatible(self, component.type_spec, actual_spec)) {
            _ = name;
            return error.ArgumentTypeMismatch;
        }
    }
}

fn findComponentIndex(
    components: []const context.Context.DerivedTypeInfo.ComponentInfo,
    name: []const u8,
) ?usize {
    for (components, 0..) |component, idx| {
        if (std.ascii.eqlIgnoreCase(component.name, name)) return idx;
    }
    return null;
}

fn collectStructureConstructorComponents(
    self: *context.Context,
    type_name: []const u8,
) anyerror![]const context.Context.DerivedTypeInfo.ComponentInfo {
    var components = std.array_list.Managed(context.Context.DerivedTypeInfo.ComponentInfo).init(self.arena);
    try appendStructureConstructorComponents(self, type_name, &components);
    return components.toOwnedSlice();
}

fn appendStructureConstructorComponents(
    self: *context.Context,
    type_name: []const u8,
    out: *std.array_list.Managed(context.Context.DerivedTypeInfo.ComponentInfo),
) anyerror!void {
    const derived = symbols_mod.lookupDerivedType(self, type_name) orelse return error.InvalidArgumentCount;
    if (derived.parent_name) |parent_name| {
        try appendStructureConstructorComponents(self, parent_name, out);
    }
    for (derived.components) |component| {
        try out.append(component);
    }
}

fn constructorActualRank(self: *context.Context, arg: *ast.Expr) ?usize {
    return switch (arg.*) {
        .array_constructor => 1,
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk null;
            break :blk self.symbols.items[idx].dims.len;
        },
        else => null,
    };
}

fn constructorPointerComponentActualOk(self: *context.Context, arg: *ast.Expr) bool {
    const name = switch (arg.*) {
        .identifier => |ident| ident,
        .substring => |sub| sub.name,
        else => return true,
    };
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return true;
    const sym = self.symbols.items[idx];
    return sym.is_pointer or sym.is_target;
}

fn constructorPointerComponentActualIsTargetOnly(self: *context.Context, arg: *ast.Expr) bool {
    const name = switch (arg.*) {
        .identifier => |ident| ident,
        .substring => |sub| sub.name,
        else => return false,
    };
    const idx = symbols_mod.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    return sym.is_target and !sym.is_pointer;
}

fn rejectCharacterPointerLengthMismatch(
    self: *context.Context,
    arg: *ast.Expr,
    component: context.Context.DerivedTypeInfo.ComponentInfo,
    actual_spec: symbols.TypeSpec,
) anyerror!void {
    const component_spec = component.type_spec;
    if (!component.pointer or component_spec.lowered_kind != .character or actual_spec.lowered_kind != .character) return;
    if (component_spec.char_len_kind == .deferred or actual_spec.char_len_kind == .deferred) return;
    const component_len = component_spec.char_len orelse return;
    const actual_len = actual_spec.char_len orelse return;
    if (component_len == actual_len) return;
    const message = std.fmt.allocPrint(
        self.arena,
        "Unequal character lengths ({d}/{d})",
        .{ component_len, actual_len },
    ) catch "Unequal character lengths";
    const source = self.sourceForExpr(arg) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
    return error.ArgumentTypeMismatch;
}

fn constructorActualHasVectorSubscript(self: *context.Context, arg: *ast.Expr) bool {
    if (arg.* != .call_or_subscript) return false;
    for (arg.call_or_subscript.args) |index| {
        if (index.* == .dim_range) continue;
        if ((constructorActualRank(self, index) orelse 0) != 0) return true;
    }
    return false;
}
