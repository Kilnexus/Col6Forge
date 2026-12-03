const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const decls = @import("resolve_decls.zig");
const decl_diag = @import("resolve_decls_diag_helpers.zig");
const symbols_mod = @import("resolve_symbols.zig");
const constants = @import("resolve_const.zig");
const array_dim_queries = @import("array_dim_queries.zig");
const deferred_shape = @import("deferred_shape.zig");
const initializer_type_compatibility = @import("initializer_type_compatibility.zig");
const evaluator = @import("../evaluator.zig");
const dtio = @import("resolve_units_dtio.zig");

fn lenParameterDependentInitializer(derived: ast.DerivedTypeDef, item: ast.Declarator) bool {
    for (derived.components) |component| {
        if (!component.len_parameter) continue;
        for (component.items) |parameter_item| {
            if (declaratorMentionsName(item, parameter_item.name)) return true;
        }
    }
    return false;
}

fn declaratorMentionsName(item: ast.Declarator, name: []const u8) bool {
    if (item.char_len) |len_expr| {
        if (exprMentionsName(len_expr, name)) return true;
    }
    for (item.dims) |dim| {
        if (exprMentionsName(dim, name)) return true;
    }
    return false;
}

fn exprMentionsName(expr_node: *ast.Expr, name: []const u8) bool {
    return switch (expr_node.*) {
        .identifier => |ident| std.ascii.eqlIgnoreCase(ident, name),
        .literal, .complex_literal => false,
        .call_or_subscript => |call| anyExprMentionsName(call.args, name),
        .substring => |sub| blk: {
            if (anyExprMentionsName(sub.args, name)) break :blk true;
            if (sub.start) |start| {
                if (exprMentionsName(start, name)) break :blk true;
            }
            if (sub.end) |end| {
                if (exprMentionsName(end, name)) break :blk true;
            }
            break :blk false;
        },
        .component => |comp| exprMentionsName(comp.base, name) or anyExprMentionsName(comp.args, name),
        .dim_range => |range| blk: {
            if (range.lower) |lower| {
                if (exprMentionsName(lower, name)) break :blk true;
            }
            if (exprMentionsName(range.upper, name)) break :blk true;
            if (range.stride) |stride| {
                if (exprMentionsName(stride, name)) break :blk true;
            }
            break :blk false;
        },
        .unary => |un| exprMentionsName(un.expr, name),
        .binary => |bin| exprMentionsName(bin.left, name) or exprMentionsName(bin.right, name),
        .array_constructor => |ctor| anyExprMentionsName(ctor.items, name),
        .implied_do => |imp| blk: {
            if (anyExprMentionsName(imp.items, name)) break :blk true;
            if (exprMentionsName(imp.start, name)) break :blk true;
            if (exprMentionsName(imp.end, name)) break :blk true;
            if (imp.step) |step| {
                if (exprMentionsName(step, name)) break :blk true;
            }
            break :blk false;
        },
    };
}

fn anyExprMentionsName(items: []*ast.Expr, name: []const u8) bool {
    for (items) |item| {
        if (exprMentionsName(item, name)) return true;
    }
    return false;
}

pub fn buildDerivedComponentInfo(
    ctx: *context.Context,
    derived: ast.DerivedTypeDef,
) ![]const context.Context.DerivedTypeInfo.ComponentInfo {
    var components = std.array_list.Managed(context.Context.DerivedTypeInfo.ComponentInfo).init(ctx.arena);
    const prior_decl_source = ctx.current_decl_source;
    const prior_type_parameters = ctx.current_type_parameters;
    ctx.current_type_parameters = derived.parameters;
    defer ctx.current_type_parameters = prior_type_parameters;
    for (derived.components, 0..) |type_decl, component_idx| {
        const component_source = if (derived.component_sources.len > 0 and component_idx < derived.component_sources.len)
            derived.component_sources[component_idx]
        else
            ctx.current_decl_source;
        ctx.setCurrentDeclSource(component_source);
        for (type_decl.items) |item| {
            if (!type_decl.pointer) try decls.validateDeclaratorInitializer(ctx, item.name, item.init);
            if (item.init != null and lenParameterDependentInitializer(derived, item)) {
                const source = ctx.current_decl_source orelse ast.DeclSource{};
                const message = std.fmt.allocPrint(
                    ctx.arena,
                    "Component '{s}' at (1) is not compatible with a default initializer",
                    .{item.name},
                ) catch "is not compatible with a default initializer";
                ctx.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.duplicate_declaration.code,
                    message,
                    source.text,
                );
                return error.InvalidInitializer;
            }
            if (!type_decl.allocatable and !type_decl.pointer and item.dims.len != 0 and deferred_shape.hasDeferredShape(item.dims)) {
                const source = ctx.current_decl_source orelse ast.DeclSource{};
                ctx.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.duplicate_declaration.code,
                    "Array component must have an explicit shape",
                    source.text,
                );
                if (!ctx.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                continue;
            }
            if ((type_decl.allocatable or type_decl.pointer) and item.dims.len != 0 and !deferred_shape.hasDeferredShape(item.dims)) {
                emitDescriptorComponentShapeDiagnostic(ctx, if (type_decl.allocatable) "ALLOCATABLE" else "POINTER");
                if (!ctx.usesExplicitDiagnosticBag()) return error.DuplicateDeclaration;
                continue;
            }
            var spec = if (type_decl.type_kind == .derived) blk: {
                if (type_decl.derived_type_name) |name| {
                    break :blk symbols.TypeSpec.fromDerived(name);
                } else if (type_decl.polymorphic) {
                    break :blk symbols.TypeSpec.fromKind(.derived).withPolymorphic(true);
                } else {
                    return error.UnexpectedTypeDecl;
                }
            } else decls.resolvedDeclTypeSpec(
                ctx,
                type_decl.type_kind,
                type_decl.derived_type_name,
                type_decl.kind_selector,
                type_decl.polymorphic,
                type_decl.assumed_type,
            ) catch |err| blk: {
                // An imported prelude declaration is re-registered in the
                // consumer unit, where private parameters of the defining
                // module are not visible. Fall back to the base kind instead
                // of rejecting the imported type.
                if (!derived.imported) return err;
                break :blk symbols.TypeSpec.fromResolvedKind(type_decl.type_kind, type_decl.type_kind, null);
            };
            spec = spec.withPolymorphic(type_decl.polymorphic);
            if (!type_decl.pointer) try initializer_type_compatibility.validateKnownType(ctx, spec, item.dims.len, item.init);
            if (spec.lowered_kind == .derived and spec.polymorphic and !type_decl.allocatable and !type_decl.pointer) {
                if (!ctx.usesExplicitDiagnosticBag()) return error.InvalidUnlimitedPolymorphicEntity;
                continue;
            }
            if (spec.lowered_kind == .character) {
                if (item.char_len_deferred and !type_decl.allocatable and !type_decl.pointer) {
                    const source = ctx.current_decl_source orelse ast.DeclSource{};
                    const message = std.fmt.allocPrint(
                        ctx.arena,
                        "Deferred-length character component '{s}' at (1) must be a POINTER or ALLOCATABLE",
                        .{item.name},
                    ) catch "Deferred-length character component must be a POINTER or ALLOCATABLE";
                    ctx.setDiagnosticDetailed(
                        if (source.line == 0) 1 else source.line,
                        if (source.column == 0) 1 else source.column,
                        catalog.semantic.invalid_char_len.code,
                        message,
                        source.text,
                        &.{.{ .text = "F2018 C451: a deferred-length character component must have the ALLOCATABLE or POINTER attribute." }},
                        &.{.{ .text = "Add ALLOCATABLE or POINTER, or use a constant character length." }},
                    );
                    if (!ctx.usesExplicitDiagnosticBag()) return error.InvalidCharLen;
                    continue;
                }
                if (item.char_len_deferred) {
                    spec = spec.withCharacterLength(.deferred, null);
                } else if (item.char_len != null) {
                    const length = blk: {
                        const resolved = resolveDerivedCharacterComponentLen(ctx, item.char_len.?, item.init != null) catch |err| {
                            if (!ctx.usesExplicitDiagnosticBag() or err != error.InvalidCharLen) return err;
                            // Keep derived-type registration alive in recovery mode so later
                            // declarator initializer diagnostics can still be emitted.
                            break :blk 0;
                        };
                        break :blk resolved;
                    };
                    spec = spec.withCharacterLength(.constant, length);
                } else {
                    spec = spec.withCharacterLength(.constant, 1);
                }
            }
            try components.append(.{
                .name = item.name,
                .source = component_source orelse ast.DeclSource{},
                .type_spec = spec,
                .dims = item.dims,
                .pointer = type_decl.pointer,
                .allocatable = type_decl.allocatable,
                .private = type_decl.private,
                .has_default_initializer = item.init != null,
            });
        }
        ctx.setCurrentDeclSource(prior_decl_source);
    }
    for (derived.procedure_components, 0..) |procedure_decl, component_idx| {
        const component_source = if (derived.procedure_component_sources.len > 0 and component_idx < derived.procedure_component_sources.len)
            derived.procedure_component_sources[component_idx]
        else
            ctx.current_decl_source;
        ctx.setCurrentDeclSource(component_source);
        for (procedure_decl.items) |item| {
            const sig = try resolveDerivedProcedureComponentSig(ctx, derived.name, procedure_decl);
            const spec = try resolveDerivedProcedureComponentTypeSpec(ctx, derived.name, procedure_decl, item.name, sig);
            try components.append(.{
                .name = item.name,
                .type_spec = spec,
                .dims = &.{},
                .pointer = procedure_decl.pointer,
                .allocatable = false,
                .private = procedure_decl.private,
                .procedure = true,
                .procedure_sig = sig,
                .procedure_kind = derivedProcedureComponentKind(ctx, procedure_decl, sig),
                .procedure_has_explicit_interface = derivedProcedureComponentHasExplicitInterface(procedure_decl, sig),
                .procedure_nopass = procedure_decl.nopass,
                .procedure_pass_name = procedure_decl.pass_name,
                .interface_name = switch (procedure_decl.interface) {
                    .name => |interface_name| interface_name,
                    else => null,
                },
            });
        }
        ctx.setCurrentDeclSource(prior_decl_source);
    }
    return try components.toOwnedSlice();
}

fn emitDescriptorComponentShapeDiagnostic(ctx: *context.Context, attr_name: []const u8) void {
    const decl_source = ctx.current_decl_source orelse ast.DeclSource{};
    const message = std.fmt.allocPrint(
        ctx.arena,
        "{s} array must have a deferred shape or assumed rank",
        .{attr_name},
    ) catch "array must have a deferred shape or assumed rank";
    ctx.setDiagnosticDetailed(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        decl_source.text,
        &.{.{ .text = "A POINTER or ALLOCATABLE component may not use explicit shape bounds." }},
        &.{.{ .text = "Use ':' or assumed-rank form for each descriptor array dimension." }},
    );
}

fn resolveDerivedProcedureComponentSig(
    ctx: *context.Context,
    enclosing_derived_name: []const u8,
    procedure_decl: ast.ProcedureDecl,
) !?context.Context.ProcedureSig {
    return switch (procedure_decl.interface) {
        .none => null,
        .name => |interface_name| symbols_mod.lookupKnownProcedureSig(ctx, interface_name),
        .type_spec => |type_spec| .{
            .kind = .function,
            .arg_count = 0,
            .args = &.{},
            .result_type_spec = try resolveDerivedProcedureTypeSpec(ctx, enclosing_derived_name, type_spec),
        },
    };
}

fn resolveDerivedProcedureComponentTypeSpec(
    ctx: *context.Context,
    enclosing_derived_name: []const u8,
    procedure_decl: ast.ProcedureDecl,
    item_name: []const u8,
    sig: ?context.Context.ProcedureSig,
) !symbols.TypeSpec {
    if (sig) |resolved_sig| {
        if (resolved_sig.result_type_spec) |result_spec| return result_spec;
    }
    return switch (procedure_decl.interface) {
        .type_spec => |type_spec| try resolveDerivedProcedureTypeSpec(ctx, enclosing_derived_name, type_spec),
        else => symbols_mod.implicitTypeSpec(ctx, item_name),
    };
}

fn resolveDerivedProcedureTypeSpec(
    ctx: *context.Context,
    enclosing_derived_name: []const u8,
    type_spec: ast.ProcedureTypeSpec,
) !symbols.TypeSpec {
    if (type_spec.type_kind == .derived) {
        if (type_spec.derived_type_name) |derived_name| {
            if (std.ascii.eqlIgnoreCase(derived_name, enclosing_derived_name)) {
                return symbols.TypeSpec.fromDerived(enclosing_derived_name).withPolymorphic(type_spec.polymorphic).withAssumedType(type_spec.assumed_type);
            }
        }
    }
    return decls.resolvedDeclTypeSpec(
        ctx,
        type_spec.type_kind,
        type_spec.derived_type_name,
        type_spec.kind_selector,
        type_spec.polymorphic,
        type_spec.assumed_type,
    );
}

fn derivedProcedureComponentKind(
    ctx: *context.Context,
    procedure_decl: ast.ProcedureDecl,
    sig: ?context.Context.ProcedureSig,
) ?ast.ProgramUnitKind {
    if (sig) |resolved_sig| return resolved_sig.kind;
    return switch (procedure_decl.interface) {
        .type_spec => .function,
        .none => .subroutine,
        .name => |interface_name| if (symbols_mod.lookupKnownFunctionTypeSpec(ctx, interface_name) != null) .function else .subroutine,
    };
}

fn derivedProcedureComponentHasExplicitInterface(
    procedure_decl: ast.ProcedureDecl,
    sig: ?context.Context.ProcedureSig,
) bool {
    return switch (procedure_decl.interface) {
        .name => sig != null,
        else => false,
    };
}

fn resolveDerivedCharacterComponentLen(ctx: *context.Context, expr: *ast.Expr, has_initializer: bool) !usize {
    if (expr.* == .literal and expr.literal.kind == .assumed_size) {
        const decl_source = ctx.current_decl_source orelse ast.DeclSource{};
        ctx.setDiagnostic(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.invalid_char_len.code,
            "error in data declaration: CHARACTER component length needs to be a constant specification",
            decl_source.text,
        );
        return error.InvalidCharLen;
    }
    if (try evalDerivedComponentConst(ctx, expr)) |value| {
        return switch (value) {
            .integer => |int_val| blk: {
                if (int_val < 0) break :blk error.InvalidCharLen;
                break :blk @as(usize, @intCast(int_val));
            },
            else => blk: {
                decl_diag.emitCharacterLenScalarIntegerDiagnostic(ctx);
                break :blk error.InvalidCharLen;
            },
        };
    }
    if (has_initializer) {
        const decl_source = ctx.current_decl_source orelse return error.InvalidCharLen;
        ctx.setDiagnostic(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.invalid_char_len.code,
            "Expected an initialization expression",
            decl_source.text,
        );
    } else {
        emitDerivedComponentSpecExprDiagnostic(ctx);
    }
    return error.InvalidCharLen;
}

fn evalDerivedComponentConst(ctx: *context.Context, expr: *ast.Expr) !?symbols.ConstValue {
    if (try constants.evalConst(ctx, expr)) |value| return value;
    const resolver = evaluator.ConstResolver{
        .ctx = @ptrCast(ctx),
        .resolveFn = resolveDerivedComponentConstValue,
        .allocator = ctx.arena,
        .internStringFn = internDerivedComponentConstString,
        .arrayExtentFn = resolveDerivedComponentArrayExtent,
        .arrayLowerBoundFn = resolveDerivedComponentArrayLowerBound,
    };
    return evaluator.evalConst(expr, resolver);
}

fn resolveDerivedComponentConstValue(raw_ctx: *anyopaque, name: []const u8) ?symbols.ConstValue {
    const ctx: *context.Context = @ptrCast(@alignCast(raw_ctx));
    if (symbols_mod.findSymbolIndex(ctx, name)) |idx| {
        if (ctx.symbols.items[idx].const_value) |value| return value;
    }
    if (lookupUnitParameterInitializer(ctx, name)) |init_expr| {
        return evalDerivedComponentConst(ctx, init_expr) catch null;
    }
    if (symbols_mod.findBuiltinConstant(ctx, name)) |builtin| return builtin.value;
    return null;
}

fn internDerivedComponentConstString(raw_ctx: *anyopaque, text: []const u8) anyerror![]const u8 {
    const ctx: *context.Context = @ptrCast(@alignCast(raw_ctx));
    return ctx.internConstString(text);
}

fn resolveDerivedComponentArrayExtent(raw_ctx: *anyopaque, name: []const u8, dim: ?usize) ?i64 {
    const ctx: *context.Context = @ptrCast(@alignCast(raw_ctx));
    const idx = symbols_mod.findSymbolIndex(ctx, name) orelse return null;
    const sym = ctx.symbols.items[idx];
    if (sym.dims.len == 0) return null;
    if (dim) |requested_dim| {
        if (requested_dim == 0 or requested_dim > sym.dims.len) return null;
        return evalDerivedComponentDimExtent(ctx, sym.dims[requested_dim - 1]);
    }
    var total: i64 = 1;
    for (sym.dims) |dim_expr| {
        const extent = evalDerivedComponentDimExtent(ctx, dim_expr) orelse return null;
        total = std.math.mul(i64, total, extent) catch return null;
    }
    return total;
}

fn resolveDerivedComponentArrayLowerBound(raw_ctx: *anyopaque, name: []const u8, dim: usize) ?i64 {
    const ctx: *context.Context = @ptrCast(@alignCast(raw_ctx));
    return array_dim_queries.resolveArrayLowerBound(ctx, name, dim, evalDerivedComponentDimLower);
}

fn evalDerivedComponentDimExtent(ctx: *context.Context, expr: *ast.Expr) ?i64 {
    return switch (expr.*) {
        .dim_range => |range| blk: {
            if (range.stride != null) break :blk null;
            const upper_val = evalDerivedComponentConstInt(ctx, range.upper) orelse break :blk null;
            const lower_val = if (range.lower) |lower_expr| evalDerivedComponentConstInt(ctx, lower_expr) orelse break :blk null else 1;
            if (upper_val < lower_val) break :blk 0;
            const diff = std.math.sub(i64, upper_val, lower_val) catch break :blk null;
            break :blk std.math.add(i64, diff, 1) catch null;
        },
        else => evalDerivedComponentConstInt(ctx, expr),
    };
}

fn evalDerivedComponentDimLower(ctx: *context.Context, expr: *ast.Expr) ?i64 {
    return switch (expr.*) {
        .dim_range => |range| if (range.lower) |lower_expr| evalDerivedComponentConstInt(ctx, lower_expr) else 1,
        else => 1,
    };
}

fn evalDerivedComponentConstInt(ctx: *context.Context, expr: *ast.Expr) ?i64 {
    const value = evalDerivedComponentConst(ctx, expr) catch return null;
    return switch (value orelse return null) {
        .integer => |v| v,
        else => null,
    };
}

fn lookupUnitParameterInitializer(ctx: *context.Context, target_name: []const u8) ?*ast.Expr {
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .parameter => |param_decl| {
                for (param_decl.assigns) |assign| {
                    if (std.ascii.eqlIgnoreCase(assign.name, target_name)) return assign.value;
                }
            },
            .type_decl => |type_decl| {
                if (!type_decl.parameter) continue;
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, target_name)) continue;
                    return item.init;
                }
            },
            else => {},
        }
    }
    return null;
}

fn emitDerivedComponentSpecExprDiagnostic(ctx: *context.Context) void {
    const decl_source = ctx.current_decl_source orelse return;
    ctx.setDiagnosticDetailed(
        if (decl_source.line == 0) 1 else decl_source.line,
        if (decl_source.column == 0) 1 else decl_source.column,
        catalog.semantic.invalid_char_len.code,
        "non-constant object in the expression; a specification expression is required",
        decl_source.text,
        &.{.{ .text = "Derived type component bounds and lengths must be specification expressions." }},
        &.{.{ .text = "Replace the runtime-dependent expression with a constant or specification expression visible at the type definition." }},
    );
}

pub fn buildDerivedBindingInfo(
    ctx: *context.Context,
    derived: ast.DerivedTypeDef,
    decl_source: ast.DeclSource,
) ![]const context.Context.DerivedTypeInfo.BindingInfo {
    var bindings = std.array_list.Managed(context.Context.DerivedTypeInfo.BindingInfo).init(ctx.arena);
    const owner_name = decl_source.owner_name orelse if (ctx.unit.kind == .module) ctx.unit.name else ctx.unit.owner_name;
    const owner_kind = bindingOwnerKind(ctx, decl_source);
    for (derived.bindings) |binding| {
        if (binding.is_generic and binding.implementation_name != null) {
            if (genericBindingAlreadyBound(ctx, derived, binding)) {
                const source = binding.source;
                ctx.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.duplicate_declaration.code,
                    "is already present in the interface",
                    source.text,
                );
                return error.DuplicateDeclaration;
            }
        }
        try dtio.validateDtioBindingArity(ctx, binding);
        try bindings.append(.{
            .name = binding.name,
            .source = binding.source,
            .owner_name = binding.owner_name orelse owner_name,
            .owner_kind = binding.owner_kind orelse owner_kind,
            .is_generic = binding.is_generic,
            .interface_name = binding.interface_name,
            .implementation_name = binding.implementation_name,
            .deferred = binding.deferred,
            .nopass = binding.nopass,
            .pass_name = binding.pass_name,
            .private = binding.private,
            .non_overridable = binding.non_overridable,
        });
    }
    return try bindings.toOwnedSlice();
}

fn bindingOwnerKind(ctx: *context.Context, decl_source: ast.DeclSource) ?ast.LexicalOwnerKind {
    if (decl_source.owner_name != null) return .module;
    if (ctx.unit.kind == .module) return .module;
    if (ctx.unit.owner_name != null) return .procedure;
    return null;
}

fn genericBindingAlreadyBound(ctx: *context.Context, derived: ast.DerivedTypeDef, binding: ast.TypeBoundProcedureBinding) bool {
    const interface_name = binding.interface_name orelse binding.name;
    const is_operator_generic = std.ascii.startsWithIgnoreCase(interface_name, "operator(") or
        std.ascii.startsWithIgnoreCase(interface_name, "assignment(");
    if (!is_operator_generic) return false;
    const implementation = resolvedGenericImplementation(derived, binding) orelse return false;
    for (ctx.unit.decls) |decl| {
        if (decl != .derived_type_def) continue;
        const other = decl.derived_type_def;
        for (other.bindings) |candidate| {
            if (!candidate.is_generic) continue;
            if (candidate.source.line >= binding.source.line) continue;
            const candidate_interface = candidate.interface_name orelse candidate.name;
            if (!operatorNamesSame(interface_name, candidate_interface)) continue;
            const candidate_impl = resolvedGenericImplementation(other, candidate) orelse continue;
            if (std.ascii.eqlIgnoreCase(implementation, candidate_impl)) return true;
        }
    }
    return false;
}

fn resolvedGenericImplementation(derived: ast.DerivedTypeDef, binding: ast.TypeBoundProcedureBinding) ?[]const u8 {
    const target_name = binding.implementation_name orelse return null;
    for (derived.bindings) |candidate| {
        if (candidate.is_generic) continue;
        if (!std.ascii.eqlIgnoreCase(candidate.name, target_name)) continue;
        return candidate.implementation_name orelse candidate.interface_name orelse candidate.name;
    }
    return target_name;
}

fn operatorNamesSame(a: []const u8, b: []const u8) bool {
    if (std.ascii.eqlIgnoreCase(a, b)) return true;
    return std.ascii.eqlIgnoreCase(canonicalOperatorSpelling(a), canonicalOperatorSpelling(b));
}

fn canonicalOperatorSpelling(name: []const u8) []const u8 {
    if (std.ascii.eqlIgnoreCase(name, "operator(==)") or std.ascii.eqlIgnoreCase(name, "operator(.eq.)")) return "operator(==)";
    if (std.ascii.eqlIgnoreCase(name, "operator(/=)") or std.ascii.eqlIgnoreCase(name, "operator(.ne.)")) return "operator(/=)";
    if (std.ascii.eqlIgnoreCase(name, "operator(<)") or std.ascii.eqlIgnoreCase(name, "operator(.lt.)")) return "operator(<)";
    if (std.ascii.eqlIgnoreCase(name, "operator(<=)") or std.ascii.eqlIgnoreCase(name, "operator(.le.)")) return "operator(<=)";
    if (std.ascii.eqlIgnoreCase(name, "operator(>)") or std.ascii.eqlIgnoreCase(name, "operator(.gt.)")) return "operator(>)";
    if (std.ascii.eqlIgnoreCase(name, "operator(>=)") or std.ascii.eqlIgnoreCase(name, "operator(.ge.)")) return "operator(>=)";
    return name;
}
