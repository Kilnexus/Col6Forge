const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const symbols = @import("../../symbol/mod.zig");
const context = @import("../context.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const procedure_context = @import("../procedure_context.zig");
const diagnostics = @import("diagnostics.zig");

pub fn rejectNonPointerFunctionResultAssignment(self: *context.Context, target: *ast.Expr) anyerror!void {
    if (target.* != .call_or_subscript) return;
    const call = target.call_or_subscript;
    for (call.args) |arg| {
        if (arg.* != .identifier) break;
    } else return;
    const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return;
    const sym = self.symbols.items[idx];
    if (sym.dims.len != 0 or sym.is_pointer) return;
    return diagnostics.emitExprConstraint(self, target, "must have the pointer attribute");
}

pub fn shouldRejectNonRecursiveCurrentProcedureCall(self: *context.Context, name: []const u8) bool {
    return procedure_context.shouldRejectNonRecursiveCurrentProcedureReference(self, name);
}

pub fn pureProcedureAssignsImpureVariable(self: *context.Context, target: *ast.Expr) bool {
    return pureProcedureUsesImpureStorage(self, target);
}

pub fn pureProcedureUsesImpurePointerTarget(self: *context.Context, target: *ast.Expr) bool {
    return pureProcedureUsesImpureStorage(self, target);
}

fn pureProcedureUsesImpureStorage(self: *context.Context, target: *ast.Expr) bool {
    if (!self.unit.pure) return false;
    const name = switch (target.*) {
        .identifier => |ident| ident,
        .call_or_subscript => |call| call.name,
        .substring => |sub| sub.name,
        .component => return pureProcedureUsesImpureStorage(self, target.component.base),
        else => return false,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.storage == .common or sym.is_host_associated or sym.declaration_owner_name != null) return true;
    // A VALUE dummy is a definable local copy even in a pure function.
    if (sym.storage == .dummy and dummyHasValueAttribute(self, name)) return false;
    if (self.unit.kind == .function and sym.storage == .dummy) return true;
    return dummyHasIntentIn(self, name);
}

pub fn pureProcedureReadsImpurePointerComponentValue(self: *context.Context, value: *ast.Expr, value_spec: symbols.TypeSpec) bool {
    if (!self.unit.pure) return false;
    if (value_spec.lowered_kind != .derived) return false;
    const derived_name = value_spec.derived_type_name orelse return false;
    if (!derivedTypeHasPointerComponent(self, derived_name)) return false;
    return pureProcedureUsesImpurePointerTarget(self, value);
}

fn derivedTypeHasPointerComponent(self: *context.Context, type_name: []const u8) bool {
    const derived = resolve_symbols.lookupDerivedType(self, type_name) orelse return false;
    for (derived.components) |component| {
        if (component.pointer) return true;
    }
    return false;
}

pub fn pureProcedureUsesImpureDefinedAssignment(self: *context.Context) bool {
    const sig = resolve_symbols.lookupKnownProcedureSig(self, "assignment(=)") orelse return false;
    return !sig.pure;
}

pub fn emitPureVariableDefinitionDiagnostic(self: *context.Context, target: *ast.Expr) anyerror {
    const source = self.sourceForExpr(target) orelse blk: {
        const stmt = self.current_stmt orelse break :blk ast.SourceRef{};
        break :blk ast.SourceRef{
            .line = stmt.source_line,
            .column = stmt.source_column,
            .text = stmt.source_text,
        };
    };
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        "cannot be used in a variable definition context",
        source.text,
    );
    return error.AssignmentTypeMismatch;
}

fn dummyHasIntentIn(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                const intent = type_decl.intent orelse continue;
                if (intent != .in) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .intent => |intent_decl| {
                if (intent_decl.kind != .in) continue;
                for (intent_decl.names) |intent_name| {
                    if (std.ascii.eqlIgnoreCase(intent_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn dummyHasValueAttribute(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.value_attr) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .value => |value_decl| {
                for (value_decl.names) |value_name| {
                    if (std.ascii.eqlIgnoreCase(value_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}
