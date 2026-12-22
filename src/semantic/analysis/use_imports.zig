//! USE-import binding for the current program unit.
//!
//! Split out of `resolve_statements.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const decl_queries = @import("../../ast/decl_queries.zig");
const case_insensitive = @import("../../common/case_insensitive.zig");
const catalog = @import("../../common/error_catalog.zig");
const iso_fortran_env = @import("../../common/iso_fortran_env.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const constants = @import("resolve_const.zig");
const decls = @import("resolve_decls.zig");
const iso_c_binding_constants = @import("iso_c_binding_constants.zig");
const expressions = @import("resolve_expr.zig");
const symbols_mod = @import("resolve_symbols.zig");

const ResolveError = expressions.ResolveError;

/// Bind the USE statements of the current unit before declaration resolution.
///
/// A module's specification part is represented by declarations, so its USE
/// statements never reach `unit.stmts`: they only exist in `unit.use_imports`.
/// Binding them here makes intrinsic-module constants such as
/// `use iso_fortran_env, only: wp => real64` real module entities that are
/// exported, visible to contained procedures through host association, and
/// importable from other program units.
pub fn preinstallUseImports(self: *context.Context) !void {
    if (self.use_imports_preinstalled) return;
    for (self.unit.stmts) |stmt| {
        if (stmt.node != .use_stmt) continue;
        try installUseImports(self, stmt.node.use_stmt);
    }
    if (self.unit.kind == .module and !useStatementsInStmts(self.unit)) {
        for (self.unit.use_imports) |use_stmt| {
            try installUseImports(self, use_stmt);
        }
    }
    self.use_imports_preinstalled = true;
}

fn useStatementsInStmts(unit: ast.ProgramUnit) bool {
    for (unit.stmts) |stmt| {
        if (stmt.node == .use_stmt) return true;
    }
    return false;
}

pub fn installUseImports(self: *context.Context, use_stmt: ast.UseStmt) ResolveError!void {
    if (use_stmt.module_nature != .non_intrinsic and isIsoCBindingModule(use_stmt.module_name)) {
        try installIsoCBindingImports(self, use_stmt);
        if (use_stmt.has_only) return;
    }

    if (use_stmt.has_only and use_stmt.only_items.len == 0) return;

    if (!use_stmt.has_only and (symbols_mod.findBuiltinModuleConstant(self, use_stmt.module_name, self.unit.name) != null or
        isIsoEnvironmentKindArrayName(use_stmt.module_name, self.unit.name)))
    {
        const message = std.fmt.allocPrint(
            self.arena,
            "Symbol '{s}' at (1) is already declared at (2)",
            .{self.unit.name},
        ) catch "already declared at";
        self.setDiagnostic(
            if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
            if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
            catalog.semantic.duplicate_declaration.code,
            message,
            use_stmt.source.text,
        );
        self.setDiagnostic(
            if (self.unit.source.line == 0) 1 else self.unit.source.line,
            if (self.unit.source.column == 0) 1 else self.unit.source.column,
            catalog.semantic.duplicate_declaration.code,
            message,
            self.unit.source.text,
        );
        return error.DuplicateDeclaration;
    }

    if (!use_stmt.has_only and use_stmt.only_items.len == 0) {
        try bindKnownModuleUseImports(self, use_stmt.module_name);
        return;
    }

    // Intrinsic-module constants are bound by name regardless of how the USE
    // nature was spelled; the module name is the authority.
    const may_have_builtin_consts = isIsoFortranEnvModule(use_stmt.module_name);
    for (use_stmt.only_items) |item| {
        if (item.generic_spec) continue;
        if (std.ascii.eqlIgnoreCase(item.local_name, self.unit.name) and
            std.ascii.eqlIgnoreCase(item.remote_name, self.unit.name))
        {
            const message = std.fmt.allocPrint(
                self.arena,
                "Symbol '{s}' at (1) conflicts with the program unit name declared at (2)",
                .{item.local_name},
            ) catch "conflicts with the program unit name";
            self.setDiagnostic(
                if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
                if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
                catalog.semantic.duplicate_declaration.code,
                message,
                use_stmt.source.text,
            );
            self.setDiagnostic(
                if (self.unit.source.line == 0) 1 else self.unit.source.line,
                if (self.unit.source.column == 0) 1 else self.unit.source.column,
                catalog.semantic.duplicate_declaration.code,
                message,
                self.unit.source.text,
            );
            continue;
        }
        if (useImportConflictsWithCurrentUnit(self, item.local_name)) {
            emitUseImportConflictDiagnostic(self, use_stmt, item);
            return error.DuplicateDeclaration;
        }
        if (self.unit.pure and useImportIsEquivalenceObject(self, item.local_name)) {
            const message = std.fmt.allocPrint(
                self.arena,
                "Variable '{s}' at (1) cannot be an EQUIVALENCE object",
                .{item.local_name},
            ) catch "Variable at (1) cannot be an EQUIVALENCE object";
            self.setDiagnostic(
                if (use_stmt.source.line == 0) 1 else use_stmt.source.line,
                if (use_stmt.source.column == 0) 1 else use_stmt.source.column,
                catalog.semantic.use_associated_equivalence_object.code,
                message,
                use_stmt.source.text,
            );
            return error.InvalidEquivalence;
        }
        if (may_have_builtin_consts) {
            if (isUnsignedEnvKindName(item.remote_name) and !self.unsigned_enabled) {
                const source = use_stmt.source;
                const message = std.fmt.allocPrint(
                    self.arena,
                    "Symbol '{s}' is not in the selected standard (F2018)",
                    .{item.remote_name},
                ) catch "is not in the selected standard";
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.unexpected_type_decl.code,
                    message,
                    source.text,
                );
                return error.UnexpectedTypeDecl;
            }
            if (symbols_mod.findBuiltinModuleConstant(self, use_stmt.module_name, item.remote_name)) |builtin| {
                if (unitAlreadyHasImportedUseDecl(self, use_stmt.module_name, item.local_name)) continue;
                try bindBuiltinUseImport(self, item.local_name, builtin);
                continue;
            }
        }
        try bindKnownUseImportFromModule(self, use_stmt.module_name, item.local_name, item.remote_name);
    }
}

fn installIsoCBindingImports(self: *context.Context, use_stmt: ast.UseStmt) ResolveError!void {
    const c_ptr_local = localIsoCBindingName(use_stmt, "c_ptr");
    const c_funptr_local = localIsoCBindingName(use_stmt, "c_funptr");

    if (use_stmt.has_only) {
        for (use_stmt.only_items) |item| {
            if (item.generic_spec) continue;
            if (unitAlreadyHasImportedUseDecl(self, use_stmt.module_name, item.local_name)) continue;
            if (try bindIsoCBindingBuiltin(self, item.local_name, item.remote_name, c_ptr_local, c_funptr_local)) continue;
            try bindKnownUseImport(self, item.local_name, item.remote_name);
        }
        return;
    }

    for (&[_][]const u8{ "c_ptr", "c_funptr" }) |remote_name| {
        if (isRenamedUseImport(self, use_stmt.module_name, remote_name)) continue;
        if (unitAlreadyHasImportedUseDecl(self, use_stmt.module_name, remote_name)) continue;
        _ = try bindIsoCBindingBuiltin(self, remote_name, remote_name, c_ptr_local, c_funptr_local);
    }
    for (iso_c_binding_constants.constant_names) |remote_name| {
        if (isRenamedUseImport(self, use_stmt.module_name, remote_name)) continue;
        if (unitAlreadyHasImportedUseDecl(self, use_stmt.module_name, remote_name)) continue;
        _ = try bindIsoCBindingBuiltin(self, remote_name, remote_name, c_ptr_local, c_funptr_local);
    }
    for (use_stmt.only_items) |item| {
        if (item.generic_spec) continue;
        if (unitAlreadyHasImportedUseDecl(self, use_stmt.module_name, item.local_name)) continue;
        if (try bindIsoCBindingBuiltin(self, item.local_name, item.remote_name, c_ptr_local, c_funptr_local)) continue;
        try bindKnownUseImport(self, item.local_name, item.remote_name);
    }
}

fn bindIsoCBindingBuiltin(
    self: *context.Context,
    local_name: []const u8,
    remote_name: []const u8,
    c_ptr_local: []const u8,
    c_funptr_local: []const u8,
) ResolveError!bool {
    if (std.ascii.eqlIgnoreCase(remote_name, "c_ptr")) {
        try bindIsoCBindingDerivedType(self, local_name);
        return true;
    }
    if (std.ascii.eqlIgnoreCase(remote_name, "c_funptr")) {
        try bindIsoCBindingDerivedType(self, local_name);
        return true;
    }
    if (std.ascii.eqlIgnoreCase(remote_name, "c_null_ptr")) {
        try bindIsoCBindingNamedConstant(self, local_name, symbols.TypeSpec.fromDerived(c_ptr_local), try zeroHandleConstValue(self));
        return true;
    }
    if (std.ascii.eqlIgnoreCase(remote_name, "c_null_funptr")) {
        try bindIsoCBindingNamedConstant(self, local_name, symbols.TypeSpec.fromDerived(c_funptr_local), try zeroHandleConstValue(self));
        return true;
    }
    if (iso_c_binding_constants.builtinConstant(remote_name)) |builtin| {
        try bindBuiltinUseImport(self, local_name, builtin);
        return true;
    }
    return false;
}

fn bindIsoCBindingDerivedType(self: *context.Context, local_name: []const u8) ResolveError!void {
    try symbols_mod.registerDerivedType(self, .{
        .name = local_name,
        .bind_c = true,
    });
}

fn bindIsoCBindingNamedConstant(
    self: *context.Context,
    local_name: []const u8,
    type_spec: symbols.TypeSpec,
    const_value: ?symbols.ConstValue,
) ResolveError!void {
    const idx = try symbols_mod.ensureSymbol(self, local_name);
    const sym = &self.symbols.items[idx];
    sym.name = local_name;
    sym.applyTypeSpec(type_spec);
    sym.dims = &.{};
    sym.kind = .parameter;
    sym.storage = .local;
    sym.const_value = const_value;
    sym.type_explicit = true;
}

fn zeroHandleConstValue(self: *context.Context) !symbols.ConstValue {
    const bytes = try self.arena.alloc(u8, @sizeOf(usize));
    @memset(bytes, 0);
    return .{ .string = bytes };
}

fn localIsoCBindingName(use_stmt: ast.UseStmt, remote_name: []const u8) []const u8 {
    for (use_stmt.only_items) |item| {
        if (item.generic_spec) continue;
        if (std.ascii.eqlIgnoreCase(item.remote_name, remote_name)) return item.local_name;
    }
    return remote_name;
}

fn isRenamedUseImport(self: *context.Context, module_name: []const u8, remote_name: []const u8) bool {
    for (self.unit.stmts) |stmt| {
        if (stmt.node != .use_stmt) continue;
        const use_stmt = stmt.node.use_stmt;
        if (!std.ascii.eqlIgnoreCase(use_stmt.module_name, module_name)) continue;
        for (use_stmt.only_items) |item| {
            if (item.generic_spec) continue;
            if (!std.ascii.eqlIgnoreCase(item.remote_name, remote_name)) continue;
            if (!std.ascii.eqlIgnoreCase(item.local_name, remote_name)) return true;
        }
    }
    return false;
}

fn unitAlreadyHasImportedUseDecl(self: *context.Context, module_name: []const u8, local_name: []const u8) bool {
    for (self.unit.decls, 0..) |decl_node, idx| {
        const decl_source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else ast.DeclSource{};
        const owner_name = decl_source.owner_name orelse continue;
        if (!std.ascii.eqlIgnoreCase(owner_name, module_name)) continue;
        if (decl_queries.exportsName(decl_node, local_name)) return true;
    }
    return false;
}

fn bindKnownUseImport(self: *context.Context, local_name: []const u8, remote_name: []const u8) ResolveError!void {
    if (symbols_mod.lookupKnownProcedureSig(self, remote_name)) |sig| {
        const idx = try symbols_mod.ensureSymbol(self, local_name);
        const sym = &self.symbols.items[idx];
        sym.name = local_name;
        sym.is_external = true;
        sym.is_pointer = sig.is_pointer;
        sym.kind = switch (sig.kind) {
            .module => sym.kind,
            .function => .function,
            .subroutine => .subroutine,
            else => sym.kind,
        };
        if (sig.kind == .function) {
            if (symbols_mod.lookupKnownFunctionResolvedSpec(self, remote_name)) |type_spec| {
                sym.applyTypeSpec(type_spec);
                sym.type_explicit = true;
            }
        }
        return;
    }

    if (symbols_mod.lookupKnownFunctionResolvedSpec(self, remote_name)) |type_spec| {
        const idx = try symbols_mod.ensureSymbol(self, local_name);
        const sym = &self.symbols.items[idx];
        sym.name = local_name;
        sym.is_external = true;
        sym.kind = .function;
        sym.applyTypeSpec(type_spec);
        sym.type_explicit = true;
        return;
    }
}

fn bindKnownUseImportFromModule(
    self: *context.Context,
    module_name: []const u8,
    local_name: []const u8,
    remote_name: []const u8,
) ResolveError!void {
    if (unitAlreadyHasImportedUseDecl(self, module_name, local_name)) return;

    if (symbols_mod.lookupKnownProcedureSigInOwner(self, module_name, remote_name)) |sig| {
        const idx = try symbols_mod.ensureSymbol(self, local_name);
        const sym = &self.symbols.items[idx];
        sym.name = local_name;
        sym.is_external = true;
        sym.is_pointer = sig.is_pointer;
        sym.kind = switch (sig.kind) {
            .module => sym.kind,
            .function => .function,
            .subroutine => .subroutine,
            else => sym.kind,
        };
        if (sig.kind == .function) {
            if (sig.result_type_spec) |type_spec| {
                sym.applyTypeSpec(type_spec);
                sym.type_explicit = true;
            } else if (symbols_mod.lookupKnownFunctionTypeSpecInOwner(self, module_name, remote_name)) |type_spec| {
                sym.applyTypeSpec(type_spec);
                sym.type_explicit = true;
            }
        }
        return;
    }

    if (symbols_mod.lookupKnownFunctionTypeSpecInOwner(self, module_name, remote_name)) |type_spec| {
        const idx = try symbols_mod.ensureSymbol(self, local_name);
        const sym = &self.symbols.items[idx];
        sym.name = local_name;
        sym.is_external = true;
        sym.kind = .function;
        sym.applyTypeSpec(type_spec);
        sym.type_explicit = true;
        return;
    }

    if (!isIsoCBindingModule(module_name)) {
        if (try bindKnownDataUseImportFromModule(self, module_name, local_name, remote_name)) return;
    }

    try bindKnownUseImport(self, local_name, remote_name);
}

fn bindKnownDataUseImportFromModule(
    self: *context.Context,
    module_name: []const u8,
    local_name: []const u8,
    remote_name: []const u8,
) ResolveError!bool {
    for (self.unit.decls, 0..) |decl_node, decl_idx| {
        const decl_source = if (decl_idx < self.unit.decl_sources.len) self.unit.decl_sources[decl_idx] else ast.DeclSource{};
        const owner_name = decl_source.owner_name orelse continue;
        if (!std.ascii.eqlIgnoreCase(owner_name, module_name)) continue;
        switch (decl_node) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, remote_name)) continue;
                    const prev_decl_idx = self.current_decl_index;
                    const prev_decl_source = self.current_decl_source;
                    self.setCurrentDeclIndex(decl_idx);
                    self.setCurrentDeclSource(decl_source);
                    defer self.setCurrentDeclIndex(prev_decl_idx);
                    defer self.setCurrentDeclSource(prev_decl_source);

                    var local_item = item;
                    local_item.name = local_name;
                    const resolved_type = try decls.resolvedDeclTypeSpec(
                        self,
                        type_decl.type_kind,
                        type_decl.derived_type_name,
                        type_decl.kind_selector,
                        type_decl.polymorphic,
                        type_decl.assumed_type,
                    );
                    try decls.applyDeclarator(
                        self,
                        resolved_type,
                        local_item,
                        .local,
                        true,
                        type_decl.allocatable,
                        type_decl.pointer,
                        type_decl.target,
                        type_decl.contiguous,
                        false,
                    );
                    if (symbols_mod.findSymbolIndex(self, local_name)) |idx| {
                        self.symbols.items[idx].is_host_associated = true;
                        self.symbols.items[idx].host_owner_name = owner_name;
                    }
                    return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn bindKnownModuleUseImports(self: *context.Context, module_name: []const u8) ResolveError!void {
    var seen = std.StringHashMap(void).init(self.arena);
    if (isIsoFortranEnvModule(module_name)) {
        for (iso_fortran_env.integer_constants) |entry| {
            if (unitAlreadyHasImportedUseDecl(self, module_name, entry.name)) continue;
            const builtin = symbols_mod.findBuiltinModuleConstant(self, module_name, entry.name) orelse continue;
            try bindBuiltinUseImport(self, entry.name, builtin);
            const lowered = try case_insensitive.lowerDup(self.arena, entry.name);
            try seen.put(lowered, {});
        }
    }
    for (self.unit.decls, 0..) |decl_node, idx| {
        const decl_source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else ast.DeclSource{};
        const owner_name = decl_source.owner_name orelse continue;
        if (!std.ascii.eqlIgnoreCase(owner_name, module_name)) continue;
        var exported_names = decl_queries.exportedNames(decl_node);
        while (exported_names.next()) |exported_name| {
            const lowered = try case_insensitive.lowerDup(self.arena, exported_name);
            if (seen.contains(lowered)) continue;
            try seen.put(lowered, {});
            try bindKnownUseImportFromModule(self, module_name, exported_name, exported_name);
        }
    }

    var proc_it = self.known_procedure_sigs.iterator();
    while (proc_it.next()) |entry| {
        const key = entry.key_ptr.*;
        const sep = std.mem.lastIndexOf(u8, key, "::") orelse continue;
        if (!std.ascii.eqlIgnoreCase(key[0..sep], module_name)) continue;
        const remote_name = key[sep + 2 ..];
        const lowered = try case_insensitive.lowerDup(self.arena, remote_name);
        if (seen.contains(lowered)) continue;
        try seen.put(lowered, {});
        try bindKnownUseImportFromModule(self, module_name, remote_name, remote_name);
    }

    var fn_it = self.known_function_type_specs.iterator();
    while (fn_it.next()) |entry| {
        const key = entry.key_ptr.*;
        const sep = std.mem.lastIndexOf(u8, key, "::") orelse continue;
        if (!std.ascii.eqlIgnoreCase(key[0..sep], module_name)) continue;
        const remote_name = key[sep + 2 ..];
        const lowered = try case_insensitive.lowerDup(self.arena, remote_name);
        if (seen.contains(lowered)) continue;
        try seen.put(lowered, {});
        try bindKnownUseImportFromModule(self, module_name, remote_name, remote_name);
    }
}

fn bindBuiltinUseImport(
    self: *context.Context,
    local_name: []const u8,
    builtin: context.Context.BuiltinConstant,
) ResolveError!void {
    const idx = try symbols_mod.ensureSymbol(self, local_name);
    const sym = &self.symbols.items[idx];
    sym.name = local_name;
    sym.applyTypeSpec(builtin.type_spec);
    sym.dims = &.{};
    sym.kind = .parameter;
    sym.storage = .local;
    sym.const_value = builtin.value;
    sym.type_explicit = true;
}

/// A use-associated variable that belongs to an EQUIVALENCE set may not be
/// imported into a PURE procedure.
fn useImportIsEquivalenceObject(self: *context.Context, name: []const u8) bool {
    for (self.unit.decls) |decl| {
        if (decl != .equivalence) continue;
        for (decl.equivalence.groups) |group| {
            for (group.items) |item| {
                const designator = equivalenceDesignatorName(item) orelse continue;
                if (std.ascii.eqlIgnoreCase(designator, name)) return true;
            }
        }
    }
    return false;
}

fn equivalenceDesignatorName(expr_node: *ast.Expr) ?[]const u8 {
    return switch (expr_node.*) {
        .identifier => |name| name,
        .call_or_subscript => |call| call.name,
        .component => |comp| equivalenceDesignatorName(comp.base),
        else => null,
    };
}

fn isIsoFortranEnvModule(module_name: []const u8) bool {
    const target = "iso_fortran_env";
    if (module_name.len != target.len) return false;
    var buf: [32]u8 = undefined;
    for (module_name, 0..) |ch, i| buf[i] = std.ascii.toLower(ch);
    return std.mem.eql(u8, buf[0..module_name.len], target);
}

fn isIsoCBindingModule(module_name: []const u8) bool {
    const target = "iso_c_binding";
    if (module_name.len != target.len) return false;
    var buf: [32]u8 = undefined;
    for (module_name, 0..) |ch, i| buf[i] = std.ascii.toLower(ch);
    return std.mem.eql(u8, buf[0..module_name.len], target);
}

fn useImportConflictsWithCurrentUnit(self: *context.Context, local_name: []const u8) bool {
    if (self.unit.kind != .subroutine and self.unit.kind != .function) return false;
    if (std.ascii.eqlIgnoreCase(local_name, self.unit.name)) return true;
    if (self.unit.result_name) |result_name| {
        if (std.ascii.eqlIgnoreCase(local_name, result_name)) return true;
    }
    return false;
}

fn emitUseImportConflictDiagnostic(
    self: *context.Context,
    use_stmt: ast.UseStmt,
    item: ast.UseOnlyItem,
) void {
    const source = use_stmt.source;
    const line = if (source.line == 0) 1 else source.line;
    const col = if (source.column == 0) 1 else source.column;
    const conflict = if (std.ascii.eqlIgnoreCase(item.local_name, item.remote_name)) "current program unit" else "rename";
    const message = if (std.ascii.eqlIgnoreCase(conflict, "current program unit") and self.unit.kind == .subroutine)
        std.fmt.allocPrint(
            self.arena,
            "'{s}' at (1) conflicts with the current program unit; this is an unexpected use of subroutine name in an expression",
            .{item.local_name},
        ) catch "conflicts with the current program unit"
    else
        std.fmt.allocPrint(self.arena, "'{s}' at (1) conflicts with the {s}", .{ item.local_name, conflict }) catch "conflicts with the current program unit";
    self.setDiagnostic(
        line,
        col,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
    );
}

fn isUnsignedEnvKindName(name: []const u8) bool {
    const names = [_][]const u8{ "uint8", "uint16", "uint32", "uint64" };
    for (names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) return true;
    }
    return false;
}

fn isIsoEnvironmentKindArrayName(module_name: []const u8, name: []const u8) bool {
    if (!std.ascii.eqlIgnoreCase(module_name, "iso_fortran_env") and
        !std.ascii.eqlIgnoreCase(module_name, "iso_fortran_env")) return false;
    const names = [_][]const u8{ "integer_kinds", "real_kinds", "character_kinds", "logical_kinds" };
    for (names) |candidate| {
        if (std.ascii.eqlIgnoreCase(name, candidate)) return true;
    }
    return false;
}
