const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const resolve_const = @import("../resolve_const.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");
const symbols = @import("../../symbol/mod.zig");
const assumed_size = @import("../assumed_size.zig");
const equivalence = @import("../resolve_specs/equivalence.zig");
const literal_utils = @import("../../evaluator/literals.zig");

pub const CheckError = anyerror;

pub fn checkDataInit(self: *context.Context, init: ast.DataInit) CheckError!void {
    if (init.value.* == .literal and init.value.literal.kind == .string and
        literal_utils.parseBozDigits(init.value.literal.text) != null)
    {
        // BOZ literal constants are not allowed as DATA values.
        return emitDataTargetDiagnostic(self, init.value, "Hexadecimal constant");
    }
    if (exprContainsComponentReference(init.value) and assumed_size.exprReferencesInvalidDimensions(self, init.value)) {
        return emitDataTargetDiagnostic(self, init.value, "Syntax error in DATA statement; a data value shall not be a component reference");
    }
    if (dataTargetHasCoindex(init.target)) {
        return emitDataTargetDiagnostic(self, init.target, "cannot have a coindex");
    }
    if (isNullPointerInit(init.value)) {
        // DATA ptr /NULL()/ is the standard way to null-initialize a pointer.
        var pointer_target = false;
        if (dataTargetComponent(self, init.target)) |component| {
            if (component.pointer) pointer_target = true;
        }
        if (rootDataTargetName(init.target)) |name| {
            if (resolve_symbols.findSymbolIndex(self, name)) |idx| {
                if (self.symbols.items[idx].is_pointer) pointer_target = true;
            }
        }
        if (pointer_target) {
            // A pointer array may only be null-initialized as a whole object;
            // a section/element reference is "not a full array".
            if (init.target.* == .call_or_subscript) {
                const target_call = init.target.call_or_subscript;
                if (resolve_symbols.findSymbolIndex(self, target_call.name)) |idx| {
                    const sym = self.symbols.items[idx];
                    var full = target_call.args.len == 0 or target_call.args.len == sym.dims.len;
                    if (full and target_call.args.len != 0) {
                        for (target_call.args) |arg| {
                            if (arg.* != .dim_range) {
                                full = false;
                                break;
                            }
                        }
                    }
                    if (!full) return emitDataTargetDiagnostic(self, init.target, "must be a full array");
                }
            }
            return;
        }
    }
    if (dataTargetComponent(self, init.target)) |component| {
        if (component.pointer) return emitDataTargetDiagnostic(self, init.target, "has the pointer attribute");
        if (component.allocatable) return emitDataTargetDiagnostic(self, init.target, "cannot have the ALLOCATABLE attribute");
    }
    const name = rootDataTargetName(init.target) orelse return;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return;
    const sym = self.symbols.items[idx];
    if (self.unit.kind == .block_data and !dataTargetInCommon(self, name, sym)) {
        return emitDataTargetDiagnostic(self, init.target, "must be in COMMON");
    }

    if (declaratorHasInitializer(self, name)) return emitDataTargetDiagnostic(self, init.target, "already is initialized");
    if (sym.is_allocatable) return emitDataTargetDiagnostic(self, init.target, "Cannot change attributes: conflicts with ALLOCATABLE");
    if (sym.is_pointer) return emitDataTargetDiagnostic(self, init.target, "part-ref with pointer attribute is not rightmost part-ref of data-stmt-object");
    if (sym.storage == .dummy) return emitDataTargetDiagnostic(self, init.target, "conflicts with DUMMY attribute");
    if (sym.is_host_associated) {
        const message = if (self.unit.kind == .function) "Host associated variable" else "Cannot change attributes";
        return emitDataTargetDiagnostic(self, init.target, message);
    }
    if (sym.type_explicit and !declaratorIsLocal(self, name)) return emitDataTargetDiagnostic(self, init.target, "Cannot change attributes");
    if (self.unit.kind == .function) {
        if (self.unit.result_name) |result_name| {
            if (std.ascii.eqlIgnoreCase(name, result_name)) return emitDataTargetDiagnostic(self, init.target, "conflicts with RESULT");
        } else if (std.ascii.eqlIgnoreCase(name, self.unit.name)) {
            return emitDataTargetDiagnostic(self, init.target, "conflicts with FUNCTION");
        }
    }
    if (dataTargetHasNonconstantArrayReference(self, init.target) or dataTargetHasNonconstantArrayBounds(self, init.target)) {
        return emitDataTargetDiagnostic(self, init.target, "non-constant array in DATA");
    }
    if ((try resolve_const.evalConst(self, init.value)) == null) {
        if (exprContainsComponentReference(init.value)) {
            return emitDataTargetDiagnostic(self, init.value, "Syntax error in DATA statement; a data value shall not be a non-constant component reference");
        }
        return emitDataTargetDiagnostic(self, init.value, "non-constant initialization");
    }
}

fn dataTargetInCommon(self: *context.Context, name: []const u8, sym: symbols.Symbol) bool {
    if (sym.storage == .common) return true;
    // BLOCK DATA may initialize an EQUIVALENCE object that is itself part of a
    // named COMMON block; the storage class stays local, so look through the
    // equivalence union for a connected COMMON entity.
    for (self.symbols.items) |other| {
        if (other.storage != .common) continue;
        if (equivalence.equivalenceConnected(self, name, other.name)) return true;
    }
    return false;
}

fn isNullPointerInit(expr: *ast.Expr) bool {
    return switch (expr.*) {
        .call_or_subscript => |call| std.ascii.eqlIgnoreCase(call.name, "null") and call.args.len == 0,
        else => false,
    };
}

fn dataTargetHasCoindex(expr: *ast.Expr) bool {
    return switch (expr.*) {
        .call_or_subscript => |call| call.coindexed,
        .component => |comp| comp.coindexed or dataTargetHasCoindex(comp.base),
        else => false,
    };
}

fn dataTargetComponent(
    self: *context.Context,
    expr: *ast.Expr,
) ?context.Context.DerivedTypeInfo.ComponentInfo {
    const component = switch (expr.*) {
        .component => |component| component,
        .implied_do => |implied_do| {
            for (implied_do.items) |item| {
                if (dataTargetComponent(self, item)) |found| return found;
            }
            return null;
        },
        else => return null,
    };
    const base_spec = resolve_expr.exprTypeSpec(self, component.base) catch return null;
    const derived_name = base_spec.derived_type_name orelse return null;
    return resolve_symbols.lookupDerivedComponent(self, derived_name, component.name);
}

fn rootDataTargetName(expr: *ast.Expr) ?[]const u8 {
    return switch (expr.*) {
        .identifier => |name| name,
        .call_or_subscript => |call| call.name,
        .substring => |sub| sub.name,
        .component => |comp| rootDataTargetName(comp.base),
        else => null,
    };
}

fn declaratorHasInitializer(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        for (decl.type_decl.items) |item| {
            if (item.init == null) continue;
            if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
        }
    }
    return false;
}

fn declaratorIsLocal(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        for (decl.type_decl.items) |item| {
            if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
        }
    }
    return false;
}

fn dataTargetHasNonconstantArrayReference(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .call_or_subscript => |call| blk: {
            const idx = resolve_symbols.findSymbolIndex(self, call.name) orelse break :blk false;
            if (self.symbols.items[idx].dims.len == 0) break :blk false;
            for (call.args) |arg| {
                if ((resolve_const.evalConst(self, arg) catch null) == null) break :blk true;
            }
            break :blk false;
        },
        .component => |comp| dataTargetHasNonconstantArrayReference(self, comp.base),
        else => false,
    };
}

fn dataTargetHasNonconstantArrayBounds(self: *context.Context, expr: *ast.Expr) bool {
    const name = rootDataTargetName(expr) orelse return false;
    const idx = resolve_symbols.findSymbolIndex(self, name) orelse return false;
    for (self.symbols.items[idx].dims) |dim| {
        if (dimHasNonconstantBound(self, dim)) return true;
    }
    return false;
}

fn dimHasNonconstantBound(self: *context.Context, dim: *ast.Expr) bool {
    return switch (dim.*) {
        .dim_range => |range| {
            if (range.lower) |lower| {
                if (!exprIsConstant(self, lower)) return true;
            }
            return !exprIsConstant(self, range.upper);
        },
        else => !exprIsConstant(self, dim),
    };
}

fn exprIsConstant(self: *context.Context, expr: *ast.Expr) bool {
    return (resolve_const.evalConst(self, expr) catch null) != null;
}

fn emitDataTargetDiagnostic(self: *context.Context, expr: *ast.Expr, message: []const u8) CheckError {
    const source = self.sourceForExpr(expr) orelse blk: {
        if (self.current_stmt) |stmt| {
            break :blk ast.SourceRef{ .line = stmt.source_line, .column = stmt.source_column, .text = stmt.source_text };
        }
        break :blk ast.SourceRef{};
    };
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        message,
        source.text,
    );
    return error.InvalidArgumentCount;
}

fn exprContainsComponentReference(expr: *ast.Expr) bool {
    return switch (expr.*) {
        .component => true,
        .binary => |bin| exprContainsComponentReference(bin.left) or exprContainsComponentReference(bin.right),
        .unary => |un| exprContainsComponentReference(un.expr),
        .call_or_subscript => |call| blk: {
            for (call.args) |arg| {
                if (exprContainsComponentReference(arg)) break :blk true;
            }
            break :blk false;
        },
        else => false,
    };
}
