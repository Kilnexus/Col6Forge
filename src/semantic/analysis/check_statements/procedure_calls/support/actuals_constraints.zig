//! Constraint helpers for procedure actual arguments.
//!
//! Split out of `actuals.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const symbols = @import("../../../../symbol/mod.zig");
const intrinsic_signature = @import("../../../../intrinsic_signature.zig");
const context = @import("../../../context.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const assumed_size = @import("../../../assumed_size.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const leaf_helpers = @import("../../leaf_helpers.zig");
const procedure_call_diagnostics = @import("../../procedure_call_diagnostics.zig");
const sequence_association = @import("sequence_association.zig");

const CheckError = anyerror;
const emitProcedureActualCallDiagnostic = procedure_call_diagnostics.emitProcedureActualCallDiagnostic;
const actualHasVectorSubscript = sequence_association.actualHasVectorSubscript;
const actualIsPointerArray = sequence_association.actualIsPointerArray;
const actualIsArraySection = sequence_association.actualIsArraySection;

pub fn intrinsicProcedurePointerSig(
    self: *context.Context,
    name: []const u8,
) ?context.Context.ProcedureSig {
    if (!resolve_symbols.isIntrinsicName(name)) return null;
    const arity = leaf_helpers.lookupIntrinsicArity(self, name) orelse return null;
    const default_result = symbols.TypeSpec.fromResolvedKind(.real, .real, null);
    const result_spec = resolve_symbols.lookupKnownFunctionResolvedSpec(self, name) orelse
        (intrinsic_signature.inferResultType(name, default_result, &.{}) catch return null);
    return .{
        .kind = .function,
        .arg_count = arity.min,
        .alt_return_count = 0,
        .args = &.{},
        .result_type_spec = result_spec,
    };
}

pub fn checkVolatileAndAsynchronousActualRestrictions(
    self: *context.Context,
    callee_name: ?[]const u8,
    formal: context.Context.ProcedureSig.ArgSig,
    actual_expr: *ast.Expr,
) CheckError!void {
    if (formal.asynchronous and actualHasVectorSubscript(self, actual_expr)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "incompatible asynchronous actual argument");
    }
    if (!formal.volatile_attr or formal.requires_descriptor) return;
    if (actualIsPointerArray(self, actual_expr)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "Pointer-array actual argument");
    }
    if (actualIsAssumedShapeOrRank(self, actual_expr)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "Assumed-shape actual argument");
    }
    if (actualIsArraySection(actual_expr)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "Array-section actual argument");
    }
}

pub fn checkAllocatablePolymorphicActualConstraint(
    self: *context.Context,
    callee_name: ?[]const u8,
    formal: context.Context.ProcedureSig.ArgSig,
    actual_expr: *ast.Expr,
    actual_spec: symbols.TypeSpec,
) CheckError!void {
    if (!formal.allocatable or !formal.type_spec.polymorphic) return;
    if (formal.type_spec.lowered_kind != .derived or actual_spec.lowered_kind != .derived) return;

    if (!actual_spec.polymorphic) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "must be polymorphic");
    }
    if (!exprIsAllocatableActual(self, actual_expr)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "must be ALLOCATABLE");
    }

    const formal_name = formal.type_spec.derived_type_name orelse return;
    const actual_name = actual_spec.derived_type_name orelse return;
    if (!std.ascii.eqlIgnoreCase(formal_name, actual_name)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "must have the same declared type");
    }
}

pub fn checkAssumedRankDummyActualConstraints(
    self: *context.Context,
    callee_name: ?[]const u8,
    formal: context.Context.ProcedureSig.ArgSig,
    actual_expr: *ast.Expr,
    actual_spec: symbols.TypeSpec,
) CheckError!void {
    if (actual_spec.assumed_type and !actualIsAssumedShapeOrRank(self, actual_expr)) {
        const message = std.fmt.allocPrint(
            self.arena,
            "Assumed-type actual argument at (1) corresponding to assumed-rank dummy argument '{s}' must be assumed-shape or assumed-rank",
            .{formal.name},
        ) catch "Assumed-type actual argument corresponding to assumed-rank dummy must be assumed-shape or assumed-rank";
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, message);
    }
    if (formal.intent != .out) return;
    if (!actualIsAssumedSizeOrRestrictedAssumedRank(self, actual_expr)) return;
    if (actual_spec.polymorphic or derivedTypeNeedsIntentOutAssumedRankProtection(self, actual_spec)) {
        return emitProcedureActualCallDiagnostic(self, callee_name, formal.name, actual_expr, error.InvalidArgumentCount, "Assumed-rank actual argument is not permitted for this INTENT(OUT) dummy");
    }
}

fn actualIsAssumedShapeOrRank(self: *context.Context, expr_node: *ast.Expr) bool {
    const sym = rootActualSymbol(self, expr_node) orelse return false;
    return dimsRepresentAssumedRank(sym.dims) or dimsRepresentAssumedShape(sym.dims);
}

pub fn actualIsElementOfAssumedShapeOrPointerArray(self: *context.Context, expr_node: *ast.Expr) bool {
    if (expr_node.* != .call_or_subscript) return false;
    const call = expr_node.call_or_subscript;
    if (call.args.len == 0) return false;
    for (call.args) |arg| {
        if (resolve_expr.exprRank(self, arg) != 0) return false;
    }
    const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse return false;
    const sym = self.symbols.items[idx];
    if (sym.dims.len == 0) return false;
    return sym.is_pointer or dimsRepresentAssumedShape(sym.dims);
}

fn actualIsAssumedSizeOrRestrictedAssumedRank(self: *context.Context, expr_node: *ast.Expr) bool {
    if (assumed_size.exprHasAssumedSizeArray(self, expr_node)) return true;
    const sym = rootActualSymbol(self, expr_node) orelse return false;
    if (!dimsRepresentAssumedRank(sym.dims)) return false;
    return !sym.is_pointer and !sym.is_allocatable;
}

fn rootActualSymbol(self: *context.Context, expr_node: *ast.Expr) ?symbols.Symbol {
    const name = switch (expr_node.*) {
        .identifier => |ident| ident,
        else => return null,
    };
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return null;
    return self.symbols.items[idx];
}

fn dimsRepresentAssumedRank(dims: []const *ast.Expr) bool {
    if (dims.len != 1) return false;
    return switch (dims[0].*) {
        .dim_range => |range| range.from_dotdot,
        else => false,
    };
}

fn dimsRepresentAssumedShape(dims: []const *ast.Expr) bool {
    if (dims.len == 0) return false;
    for (dims) |dim| {
        if (dim.* != .dim_range or !dim.dim_range.assumed_shape) return false;
    }
    return true;
}

fn derivedTypeNeedsIntentOutAssumedRankProtection(self: *context.Context, spec: symbols.TypeSpec) bool {
    if (spec.lowered_kind != .derived) return false;
    const type_name = spec.derived_type_name orelse return false;
    const info = resolve_symbols.lookupDerivedType(self, type_name) orelse return false;
    if (info.final_subroutines.len != 0) return true;
    for (info.components) |component| {
        if (component.allocatable) return true;
    }
    if (assumed_size.derivedTypeHasDefaultInitializer(self, type_name)) return true;
    return false;
}

fn exprIsAllocatableActual(self: *context.Context, expr_node: *ast.Expr) bool {
    return expr_attributes.isAllocatableEntity(self, expr_node);
}

pub fn derivedTypeHasAllocatableOrPointerComponent(info: context.Context.DerivedTypeInfo) bool {
    for (info.components) |component| {
        if (component.allocatable or component.pointer) return true;
    }
    return false;
}

pub fn assumedTypeDummyActualMismatchMessage(self: *context.Context, actual_spec: symbols.TypeSpec) ?[]const u8 {
    if (!actual_spec.polymorphic and actual_spec.lowered_kind != .derived) return null;
    if (actual_spec.lowered_kind == .derived) {
        if (actual_spec.derived_type_name) |derived_name| {
            if (resolve_symbols.lookupDerivedType(self, derived_name)) |info| {
                if (info.parameters.len == 0 and info.bindings.len == 0 and info.final_subroutines.len == 0 and !derivedTypeHasAllocatableOrPointerComponent(info)) {
                    return null;
                }
            } else {
                return null;
            }
        } else {
            return null;
        }
    }
    return "Assumed-type dummy argument is not compatible with an actual argument of a derived type with type parameters, type-bound procedures, final subroutines, or allocatable/pointer components";
}
