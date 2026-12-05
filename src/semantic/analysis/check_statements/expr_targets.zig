const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const procedure_interfaces = @import("procedure_interfaces.zig");
const procedure_calls = @import("procedure_calls.zig");
const call_resolution = @import("procedure_calls/support/resolution.zig");
const source_shape = @import("source_shape.zig");
const type_bound_generics = @import("../type_bound_generics.zig");
const expr_diagnostics = @import("../expr_diagnostics.zig");

const ResolvedRefKind = symbols.ResolvedRefKind;

pub fn resolvedKindFor(self: *const context.Context, expr: *ast.Expr) ?ResolvedRefKind {
    return self.ref_kind_index.get(@intFromPtr(expr));
}

pub fn symbolIndexForResolvedCall(self: *const context.Context, expr: *ast.Expr) ?usize {
    return self.ref_symbol_index.get(@intFromPtr(expr));
}

pub fn exprUsesNonDefinableAlias(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_alias and !sym.alias_definable;
        },
        .component => |comp| exprUsesNonDefinableAlias(self, comp.base),
        .substring => |sub| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, sub.name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_alias and !sym.alias_definable;
        },
        .call_or_subscript => |call| blk: {
            const idx = symbolIndexForResolvedCall(self, expr) orelse
                (resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false);
            const sym = self.symbols.items[idx];
            const kind: ResolvedRefKind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind != .subscript) break :blk false;
            break :blk sym.is_alias and !sym.alias_definable;
        },
        else => false,
    };
}

pub fn exprRootIsIntentInNonpointerDummy(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| dummyArgIsIntentInNonpointer(self, name),
        .component => |comp| exprRootIsIntentInNonpointerDummy(self, comp.base),
        .substring => |sub| dummyArgIsIntentInNonpointer(self, sub.name),
        .call_or_subscript => |call| blk: {
            const idx = symbolIndexForResolvedCall(self, expr) orelse
                (resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false);
            const sym = self.symbols.items[idx];
            const kind: ResolvedRefKind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind != .subscript) break :blk false;
            break :blk dummyArgIsIntentInNonpointer(self, call.name);
        },
        else => false,
    };
}

pub fn selectorIsDefinableAlias(self: *context.Context, selector: *ast.Expr) bool {
    if (exprUsesNonDefinableAlias(self, selector)) return false;
    if (exprRootIsIntentInNonpointerDummy(self, selector) and !isPointerValuedExpr(self, selector)) return false;
    return true;
}

fn dummyArgIsIntentInNonpointer(self: *context.Context, name: []const u8) bool {
    const sig = resolve_symbols.lookupKnownProcedureSig(self, self.unit.name) orelse return false;
    for (sig.args) |arg| {
        if (!std.ascii.eqlIgnoreCase(arg.name, name)) continue;
        return arg.intent == .in and !arg.pointer;
    }
    return false;
}

pub fn isAssignmentTarget(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk true;
            const sym = self.symbols.items[idx];
            if (sym.kind == .parameter) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Named constant '{s}' in variable definition context; a named constant cannot be used in a variable definition context",
                    .{name},
                ) catch "cannot be used in a variable definition context";
                expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, message) catch {};
                break :blk false;
            }
            if (!sym.is_pointer and dummyIntentIsInDeclaration(self, name)) {
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Dummy argument '{s}' at (1) with INTENT(IN) in variable definition context",
                    .{name},
                ) catch "with INTENT(IN) in variable definition context";
                expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, message) catch {};
                break :blk false;
            }
            if (sym.is_alias and !sym.alias_definable) {
                expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, "cannot be used in a variable definition context") catch {};
                break :blk false;
            }
            if (protectedDefinitionProhibited(self, expr, false)) break :blk emitProtectedDiagnostic(self, expr);
            break :blk true;
        },
        .substring, .component => blk: {
            if (exprUsesNonDefinableAlias(self, expr)) {
                expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, "cannot be used in a variable definition context") catch {};
                break :blk false;
            }
            break :blk if (protectedDefinitionProhibited(self, expr, false)) emitProtectedDiagnostic(self, expr) else true;
        },
        .call_or_subscript => |call| blk: {
            const idx = symbolIndexForResolvedCall(self, expr) orelse
                (resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false);
            const sym = self.symbols.items[idx];
            if (sym.kind == .parameter) {
                expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, "cannot be used in a variable definition context") catch {};
                break :blk false;
            }
            const kind: ResolvedRefKind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind == .call and sym.is_alias) {
                expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, "array reference of a non-array") catch {};
                break :blk false;
            }
            if (protectedDefinitionProhibited(self, expr, false)) break :blk emitProtectedDiagnostic(self, expr);
            break :blk kind == .subscript or kind == .call;
        },
        else => false,
    };
}

pub fn exprIsUseAssociatedProtected(self: *context.Context, expr: *ast.Expr) bool {
    const name = rootDesignatorName(self, expr) orelse return false;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    return sym.is_protected and !resolve_symbols.ownerAccessibleFromCurrentUnit(self, sym.declaration_owner_name);
}

pub fn protectedDefinitionProhibited(self: *context.Context, expr: *ast.Expr, pointer_association: bool) bool {
    if (!exprIsUseAssociatedProtected(self, expr)) return false;
    return pointer_association or !isPointerTarget(self, expr);
}

fn rootDesignatorName(self: *context.Context, expr: *ast.Expr) ?[]const u8 {
    return switch (expr.*) {
        .identifier => |name| name,
        .component => |comp| rootDesignatorName(self, comp.base),
        .substring => |sub| sub.name,
        .call_or_subscript => |call| blk: {
            const idx = symbolIndexForResolvedCall(self, expr) orelse
                (resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk null);
            const sym = self.symbols.items[idx];
            const kind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            break :blk if (kind == .subscript) call.name else null;
        },
        else => null,
    };
}

fn emitProtectedDiagnostic(self: *context.Context, expr: *ast.Expr) bool {
    expr_diagnostics.emitExprKindDiagnostic(self, expr, .assignment_mismatch, "is PROTECTED") catch {};
    return false;
}

pub fn isPointerTarget(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| blk: {
            const sym = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            break :blk self.symbols.items[sym].is_pointer;
        },
        .component => |comp| blk: {
            if (comp.has_parens) break :blk procedure_calls.isTypeBoundProcedurePointerResult(self, comp);
            const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch break :blk false;
            if (base_spec.lowered_kind != .derived) break :blk false;
            const derived_name = base_spec.derived_type_name orelse break :blk false;
            const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse break :blk false;
            break :blk component.pointer;
        },
        else => false,
    };
}

pub fn isPointerValuedExpr(self: *context.Context, expr: *ast.Expr) bool {
    if (source_shape.wrapsIdentifierInParens(self, expr)) return false;
    return switch (expr.*) {
        .identifier, .component => isPointerTarget(self, expr),
        .call_or_subscript => |call| blk: {
            if (std.ascii.eqlIgnoreCase(call.name, "null")) break :blk true;
            const idx = symbolIndexForResolvedCall(self, expr) orelse
                (resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false);
            const sym = self.symbols.items[idx];
            const kind: ResolvedRefKind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind != .call) break :blk false;
            if (sym.is_pointer) break :blk true;
            if (procedure_interfaces.visibleSingleTargetGenericSig(self, call.name)) |sig| {
                break :blk sig.is_pointer;
            }
            if (resolve_symbols.lookupKnownProcedureSig(self, call.name)) |sig| {
                break :blk sig.is_pointer;
            }
            // A procedure declared with an explicit interface, e.g.
            // "procedure(ptrfunc) :: func_a", is not in the known-sig map
            // under its own name; consult its declarator interface.
            if (call_resolution.lookupProcedureDeclaratorSig(self, call.name)) |sig| {
                break :blk sig.is_pointer;
            }
            break :blk false;
        },
        else => false,
    };
}

pub fn isAddressableDataTargetExpr(self: *context.Context, expr: *ast.Expr) bool {
    if (source_shape.wrapsIdentifierInParens(self, expr)) return false;
    return switch (expr.*) {
        .identifier => |name| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.is_target or sym.is_pointer;
        },
        .component => |comp| blk: {
            const base_spec = resolve_expr.exprTypeSpec(self, comp.base) catch break :blk false;
            if (base_spec.lowered_kind != .derived) break :blk false;
            const derived_name = base_spec.derived_type_name orelse break :blk false;
            const component = resolve_symbols.lookupDerivedComponent(self, derived_name, comp.name) orelse break :blk false;
            if (component.procedure) break :blk false;
            if (component.pointer) break :blk true;
            if (!componentHasDataTargetBase(self, comp.base)) break :blk false;
            if (!comp.has_parens or resolvedKindFor(self, expr) == .subscript) break :blk true;
            break :blk hasTripletSectionArg(comp.args) or !component.procedure;
        },
        .call_or_subscript => |call| blk: {
            const idx = symbolIndexForResolvedCall(self, expr) orelse
                (resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false);
            const sym = self.symbols.items[idx];
            const kind: ResolvedRefKind = resolvedKindFor(self, expr) orelse
                (if (sym.dims.len > 0) ResolvedRefKind.subscript else ResolvedRefKind.call);
            if (kind == .subscript) break :blk sym.is_target or sym.is_pointer;
            if (kind == .call and sym.is_alias and call.args.len != 0) break :blk sym.is_target or sym.is_pointer;
            break :blk hasTripletSectionArg(call.args) and (sym.is_target or sym.is_pointer);
        },
        .substring => |sub| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, sub.name) orelse break :blk false;
            const sym = self.symbols.items[idx];
            break :blk sym.kind == .variable and !sym.is_external and (sym.is_target or sym.is_pointer);
        },
        else => false,
    };
}

fn componentHasDataTargetBase(self: *context.Context, expr: *ast.Expr) bool {
    return isPointerValuedExpr(self, expr) or isAddressableDataTargetExpr(self, expr);
}

fn hasTripletSectionArg(args: []const *ast.Expr) bool {
    for (args) |arg| {
        if (arg.* == .dim_range) return true;
    }
    return false;
}

pub fn isAssignmentCompatible(target: ast.TypeKind, value: ast.TypeKind) bool {
    if (target == .derived or value == .derived) return target == .derived and value == .derived;
    if (target == .character or value == .character) return target == .character and value == .character;
    if (target == .logical or value == .logical) return target == .logical and value == .logical;
    return procedure_calls.isNumeric(target) and procedure_calls.isNumeric(value);
}

pub fn isDefinedAssignmentCompatible(
    self: *context.Context,
    target: *ast.Expr,
    value: *ast.Expr,
    comptime deps: anytype,
) bool {
    var match_actuals = [_]*ast.Expr{ target, value };
    if (procedure_interfaces.matchedVisibleGenericSigForExprArgs(self, "assignment(=)", &match_actuals)) |matched_sig| {
        if (matched_sig.kind == .subroutine and matched_sig.arg_count == 2 and matched_sig.alt_return_count == 0 and
            procedure_calls.minimumRequiredProcedureArgs(matched_sig) <= 2)
        {
            return true;
        }
    }
    if (resolve_symbols.lookupKnownProcedureSig(self, "assignment(=)")) |sig| {
        if (sig.kind == .subroutine and sig.arg_count == 2 and sig.alt_return_count == 0 and
            procedure_calls.minimumRequiredProcedureArgs(sig) <= 2)
        {
            var actuals = [_]*ast.Expr{ target, value };
            if (procedureSigMatchesActuals(self, sig, &actuals, deps)) return true;
        }
    }

    var extra_actuals = [_]*ast.Expr{value};
    return (type_bound_generics.lookupTypeBoundGenericSig(
        self,
        "assignment(=)",
        target,
        &extra_actuals,
        .subroutine,
        .{ .dummyArgTypeCompatible = deps.dummyArgTypeCompatible },
    ) catch null) != null;
}

fn procedureSigMatchesActuals(
    self: *context.Context,
    sig: context.Context.ProcedureSig,
    actuals: []const *ast.Expr,
    comptime deps: anytype,
) bool {
    if (sig.args.len == 0) return sig.arg_count == actuals.len;
    if (actuals.len > sig.arg_count) return false;

    var actual_index: usize = 0;
    for (sig.args) |arg| {
        if (actual_index >= actuals.len) return arg.optional;
        const actual_spec = resolve_expr.exprTypeSpec(self, actuals[actual_index]) catch return false;
        if (!deps.dummyArgTypeCompatible(self, arg.type_spec, actual_spec)) return false;
        actual_index += 1;
    }
    return actual_index == actuals.len;
}

fn dummyIntentIsInDeclaration(self: *context.Context, name: []const u8) bool {
    var is_dummy = false;
    for (self.unit.args) |arg_name| {
        if (std.ascii.eqlIgnoreCase(arg_name, name)) {
            is_dummy = true;
            break;
        }
    }
    if (!is_dummy) return false;
    for (self.unit.decls) |decl| {
        switch (decl) {
            .intent => |intent_decl| {
                if (intent_decl.kind != .in) continue;
                for (intent_decl.names) |declared| {
                    if (std.ascii.eqlIgnoreCase(declared, name)) return true;
                }
            },
            .type_decl => |type_decl| {
                const intent_kind = type_decl.intent orelse continue;
                if (intent_kind != .in) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}
