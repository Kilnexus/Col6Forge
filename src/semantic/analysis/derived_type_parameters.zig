const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const constants = @import("resolve_const.zig");
const resolve_expr = @import("resolve_expr.zig");
const symbols_mod = @import("resolve_symbols.zig");

pub fn definitionsForRegistration(
    self: *context.Context,
    derived: ast.DerivedTypeDef,
) ![]const ast.DerivedTypeParameter {
    const parent_name = derived.parent_name orelse return derived.parameters;
    const parent = symbols_mod.lookupDerivedType(self, parent_name) orelse return derived.parameters;
    if (parent.parameters.len == 0) return derived.parameters;
    const parameters = try self.arena.alloc(ast.DerivedTypeParameter, parent.parameters.len + derived.parameters.len);
    @memcpy(parameters[0..parent.parameters.len], parent.parameters);
    @memcpy(parameters[parent.parameters.len..], derived.parameters);
    return parameters;
}

pub fn validateDefinition(self: *context.Context, derived: ast.DerivedTypeDef) ?anyerror {
    if (!derived.parameter_list_present) return null;

    var header_issue: enum { none, missing, duplicate, empty } = if (derived.parameters.len == 0) .empty else .none;
    for (derived.parameters, 0..) |parameter, parameter_idx| {
        if (parameter.attribute == null or parameter.type_kind != .integer or parameter.dims.len != 0) {
            if (header_issue == .none) header_issue = .missing;
        }
        for (derived.parameters[0..parameter_idx]) |prior| {
            if (std.ascii.eqlIgnoreCase(prior.name, parameter.name)) {
                header_issue = .duplicate;
                break;
            }
        }
    }

    var first_error: ?anyerror = null;
    for (derived.components, 0..) |component, component_idx| {
        const source = componentSource(self, derived, component_idx);
        if (component.kind_parameter or component.len_parameter) {
            if (component.public or component.private) {
                setSourceDiagnostic(self, source, "PUBLIC attribute on a type parameter is not allowed");
                setSourceDiagnostic(self, source, "A type parameter must come before a PRIVATE statement");
                if (first_error == null) first_error = error.DuplicateDeclaration;
            }
        }
        for (component.items) |item| {
            const header_count = parameterNameCount(derived.parameters, item.name);
            if (!component.kind_parameter and !component.len_parameter) {
                if (header_count != 0) {
                    setSourceDiagnostic(self, source, "has neither the KIND nor LEN attribute");
                    if (first_error == null) first_error = error.UnexpectedTypeDecl;
                }
                continue;
            }

            if (header_count == 0) {
                setSourceDiagnostic(self, source, "does not not appear in the type parameter list");
                if (first_error == null) first_error = error.UnexpectedTypeDecl;
                continue;
            }
            if (header_count > 1) {
                setSourceDiagnostic(self, source, "already declared");
                if (first_error == null) first_error = error.DuplicateDeclaration;
                continue;
            }
            if (component.kind_parameter and component.len_parameter) {
                setSourceDiagnostic(self, source, "KIND attribute conflicts with LEN attribute");
                if (first_error == null) first_error = error.DuplicateDeclaration;
                continue;
            }
            if (item.init) |initializer| {
                if (initializer.* == .literal and initializer.literal.kind == .hollerith) {
                    setSourceDiagnostic(self, source, "Initialization of structure component with a HOLLERITH constant");
                    const message = std.fmt.allocPrint(
                        self.arena,
                        "Parameterized type '{s}' does not have a component corresponding to parameter '{s}'",
                        .{ derived.name, item.name },
                    ) catch "does not have a component corresponding to parameter";
                    setSourceDiagnostic(self, derived.source, message);
                    if (first_error == null) first_error = error.UnexpectedTypeDecl;
                    continue;
                }
            }
            if (component.private or component.allocatable or component.pointer or
                (item.dims.len != 0 and hasEarlierParameterDecl(derived, component_idx, item.name)))
            {
                setSourceDiagnostic(self, source, "type parameter attribute conflicts with another attribute");
                if (first_error == null) first_error = error.DuplicateDeclaration;
                continue;
            }
            if (component.type_kind != .integer) {
                setSourceDiagnostic(self, source, "type parameter must be INTEGER");
                if (first_error == null) first_error = error.UnexpectedTypeDecl;
                continue;
            }
            if (item.dims.len != 0) {
                setSourceDiagnostic(self, source, "type parameter must be a scalar");
                if (first_error == null) first_error = error.UnexpectedTypeDecl;
            }
        }

        if (component.kind_selector) |selector| {
            if (selector.* == .identifier and invalidParameterName(derived.parameters, selector.identifier)) {
                setSourceDiagnostic(self, source, "has not been declared");
                if (first_error == null) first_error = error.UnexpectedTypeDecl;
            }
            if (selector.* == .call_or_subscript and selector.call_or_subscript.args.len == 0) {
                if (symbols_mod.lookupDerivedType(self, selector.call_or_subscript.name)) |selected_type| {
                    if (selected_type.parameters.len != 0) {
                        setSourceDiagnostic(self, source, "empty type specification");
                        if (first_error == null) first_error = error.UnexpectedTypeDecl;
                    }
                }
            }
        }
    }

    switch (header_issue) {
        .none => {},
        .empty => {
            setCurrentDiagnostic(self, "A type parameter list is required");
            if (first_error == null) first_error = error.UnexpectedTypeDecl;
        },
        .duplicate => {
            setCurrentDiagnostic(self, "Duplicate name in type parameter list");
            if (first_error == null) first_error = error.DuplicateDeclaration;
        },
        .missing => {
            setCurrentDiagnostic(self, "type parameter does not have a component");
            if (first_error == null) first_error = error.UnexpectedTypeDecl;
        },
    }
    return first_error;
}

pub fn resolveInstance(
    self: *context.Context,
    name: []const u8,
    actuals: []const ast.DerivedTypeParameterActual,
    actuals_present: bool,
) !symbols.TypeSpec {
    const derived = symbols_mod.lookupDerivedType(self, name) orelse return symbols.TypeSpec.fromDerived(name);
    var spec = symbols.TypeSpec.fromDerived(name);

    if (derived.parameters.len == 0) {
        if (actuals_present) {
            setCurrentDiagnostic(self, "derived type is not parameterized");
            return error.UnexpectedTypeDecl;
        }
        return spec;
    }
    if (actuals_present and actuals.len == 0) {
        setCurrentDiagnostic(self, "empty type specification");
        return error.UnexpectedTypeDecl;
    }
    for (derived.parameters) |parameter| {
        if (parameter.attribute == null) {
            setCurrentDiagnostic(self, "Invalid character in name for derived type parameter");
            return error.UnexpectedTypeDecl;
        }
    }

    const slots = try self.arena.alloc(?usize, derived.parameters.len);
    @memset(slots, null);
    var positional_index: usize = 0;
    for (actuals, 0..) |actual, actual_idx| {
        const parameter_idx = if (actual.keyword) |keyword|
            findParameter(derived.parameters, keyword) orelse {
                setCurrentDiagnostic(self, "unknown derived type parameter keyword");
                return error.UnexpectedTypeDecl;
            }
        else blk: {
            while (positional_index < slots.len and slots[positional_index] != null) : (positional_index += 1) {}
            if (positional_index >= slots.len) {
                setCurrentDiagnostic(self, "derived type contains too many parameter values");
                return error.UnexpectedTypeDecl;
            }
            const idx = positional_index;
            positional_index += 1;
            break :blk idx;
        };
        if (slots[parameter_idx] != null) {
            setCurrentDiagnostic(self, "derived type parameter is already specified");
            return error.DuplicateDeclaration;
        }
        slots[parameter_idx] = actual_idx;
    }

    const resolved = try self.arena.alloc(symbols.DerivedTypeParameterValue, derived.parameters.len);
    for (derived.parameters, 0..) |parameter, parameter_idx| {
        const attribute = parameter.attribute orelse return spec;
        if (slots[parameter_idx]) |actual_idx| {
            const actual = actuals[actual_idx];
            resolved[parameter_idx] = .{
                .name = parameter.name,
                .attribute = attribute,
                .state = switch (actual.kind) {
                    .explicit => .explicit,
                    .assumed => .assumed,
                    .deferred => .deferred,
                },
                .expr = actual.value,
            };
            if (actual.kind == .explicit) {
                resolved[parameter_idx].value = try resolveIntegerActual(self, actual.value orelse return error.UnexpectedTypeDecl);
            }
        } else if (parameter.default_value) |default_value| {
            resolved[parameter_idx] = .{
                .name = parameter.name,
                .attribute = attribute,
                .state = .defaulted,
                .value = evalInteger(self, default_value),
                .expr = default_value,
            };
        } else {
            if (actuals_present) {
                setCurrentDiagnostic(self, "derived type does not contain enough parameter values");
                return error.UnexpectedTypeDecl;
            }
            resolved[parameter_idx] = .{
                .name = parameter.name,
                .attribute = attribute,
                .state = .omitted,
            };
        }
    }

    try validateComponentKindUses(self, derived, resolved);
    spec = spec.withDerivedTypeParameters(resolved);
    return spec;
}

pub fn resolveInstanceForSpec(
    self: *context.Context,
    base: symbols.TypeSpec,
    name: ?[]const u8,
    actuals: []const ast.DerivedTypeParameterActual,
    actuals_present: bool,
) !symbols.TypeSpec {
    if (base.lowered_kind != .derived or name == null) return base;
    return (try resolveInstance(self, name.?, actuals, actuals_present))
        .withPolymorphic(base.polymorphic)
        .withAssumedType(base.assumed_type);
}

fn resolveIntegerActual(self: *context.Context, expr: *ast.Expr) !?i64 {
    if (expr.* == .identifier) {
        const symbol_idx = symbols_mod.findSymbolIndex(self, expr.identifier) orelse
            try symbols_mod.ensureSymbol(self, expr.identifier);
        if (self.implicit_none and !self.symbols.items[symbol_idx].type_explicit) {
            setCurrentDiagnostic(self, "type parameter must be of INTEGER type and not UNKNOWN");
            return error.UnexpectedTypeDecl;
        }
    }
    const actual_kind = resolve_expr.exprType(self, expr) catch {
        setCurrentDiagnostic(self, "type parameter must be of INTEGER type and not UNKNOWN");
        return error.UnexpectedTypeDecl;
    };
    if (actual_kind != .integer) {
        const message = std.fmt.allocPrint(
            self.arena,
            "type parameter must be of INTEGER type and not {s}",
            .{typeKindName(actual_kind)},
        ) catch "type parameter must be of INTEGER type";
        setCurrentDiagnostic(self, message);
        return error.UnexpectedTypeDecl;
    }
    const value = evalInteger(self, expr);
    if (value == null) {
        setCurrentDiagnostic(self, "Type parameter does not simplify to an INTEGER constant");
        return error.UnexpectedTypeDecl;
    }
    return value;
}

fn evalInteger(self: *context.Context, expr: *ast.Expr) ?i64 {
    const value = constants.evalConst(self, expr) catch return null;
    if (value) |constant| {
        return switch (constant) {
            .integer => |integer| integer,
            else => null,
        };
    }
    return null;
}

fn validateComponentKindUses(
    self: *context.Context,
    derived: context.Context.DerivedTypeInfo,
    parameters: []const symbols.DerivedTypeParameterValue,
) !void {
    for (derived.component_decls) |component| {
        const selector = component.kind_selector orelse continue;
        const parameter_name = switch (selector.*) {
            .identifier => |identifier| identifier,
            else => continue,
        };
        const parameter = findResolvedParameter(parameters, parameter_name) orelse continue;
        if (parameter.attribute != .kind) continue;
        const value = parameter.value orelse continue;
        if (kindValueSupported(component.type_kind, value)) continue;
        const message = std.fmt.allocPrint(
            self.arena,
            "Kind {d} not supported for type {s}",
            .{ value, typeKindName(component.type_kind) },
        ) catch "Kind not supported for type";
        setCurrentDiagnostic(self, message);
        return error.UnexpectedTypeDecl;
    }
}

fn parameterNameCount(parameters: []const ast.DerivedTypeParameter, name: []const u8) usize {
    var count: usize = 0;
    for (parameters) |parameter| {
        if (std.ascii.eqlIgnoreCase(parameter.name, name)) count += 1;
    }
    return count;
}

fn invalidParameterName(parameters: []const ast.DerivedTypeParameter, name: []const u8) bool {
    for (parameters) |parameter| {
        if (std.ascii.eqlIgnoreCase(parameter.name, name)) return parameter.attribute == null;
    }
    return false;
}

fn hasEarlierParameterDecl(derived: ast.DerivedTypeDef, component_idx: usize, name: []const u8) bool {
    for (derived.components[0..component_idx]) |component| {
        if (!component.kind_parameter and !component.len_parameter) continue;
        for (component.items) |item| {
            if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
        }
    }
    return false;
}

fn findParameter(parameters: []const ast.DerivedTypeParameter, name: []const u8) ?usize {
    for (parameters, 0..) |parameter, idx| {
        if (std.ascii.eqlIgnoreCase(parameter.name, name)) return idx;
    }
    return null;
}

fn findResolvedParameter(
    parameters: []const symbols.DerivedTypeParameterValue,
    name: []const u8,
) ?symbols.DerivedTypeParameterValue {
    for (parameters) |parameter| {
        if (std.ascii.eqlIgnoreCase(parameter.name, name)) return parameter;
    }
    return null;
}

fn kindValueSupported(kind: ast.TypeKind, value: i64) bool {
    return switch (kind) {
        .integer, .logical => value == 1 or value == 2 or value == 4 or value == 8,
        .real, .complex => value == 4 or value == 8,
        .character => value == 1 or value == 4,
        else => true,
    };
}

fn typeKindName(kind: ast.TypeKind) []const u8 {
    return switch (kind) {
        .integer => "INTEGER",
        .real, .double_precision => "REAL",
        .complex, .complex_double => "COMPLEX",
        .logical => "LOGICAL",
        .character => "CHARACTER",
        .derived => "DERIVED",
    };
}

fn componentSource(self: *context.Context, derived: ast.DerivedTypeDef, idx: usize) ast.DeclSource {
    if (idx < derived.component_sources.len) return derived.component_sources[idx];
    return self.current_decl_source orelse .{};
}

fn setCurrentDiagnostic(self: *context.Context, message: []const u8) void {
    setSourceDiagnostic(self, self.current_decl_source orelse .{}, message);
}

fn setSourceDiagnostic(self: *context.Context, source: ast.DeclSource, message: []const u8) void {
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        source.text,
    );
}
