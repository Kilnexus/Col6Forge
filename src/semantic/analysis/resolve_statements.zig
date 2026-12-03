const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const decl_queries = @import("../../ast/decl_queries.zig");
const case_insensitive = @import("../../common/case_insensitive.zig");
const catalog = @import("../../common/error_catalog.zig");
const iso_fortran_env = @import("../../common/iso_fortran_env.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const decl_scan = @import("decl_scan.zig");
const decls = @import("resolve_decls.zig");
const common_entity_queries = @import("common_entity_queries.zig");
const iso_c_binding_constants = @import("iso_c_binding_constants.zig");
const select_type_char_clause = @import("select_type_char_clause.zig");
const expressions = @import("resolve_expr.zig");
const symbols_mod = @import("resolve_symbols.zig");
const procedure_interfaces = @import("check_statements/procedure_interfaces.zig");
const use_imports = @import("use_imports.zig");

const installUseImports = use_imports.installUseImports;

const ResolveError = expressions.ResolveError;

pub fn resolveStmt(self: *context.Context, stmt: ast.Stmt) ResolveError!void {
    const prev_stmt = self.current_stmt;
    const prev_source = self.current_source;
    self.setCurrentStmt(stmt);
    defer self.current_stmt = prev_stmt;
    defer self.current_source = prev_source;
    return resolveStmtNode(self, stmt.node);
}

pub fn resolveStmtNode(self: *context.Context, node: ast.StmtNode) ResolveError!void {
    switch (node) {
        .assignment => |assign| {
            if (assign.target.* == .identifier and
                symbols_mod.findSymbolIndex(self, assign.target.identifier) == null and
                symbols_mod.lookupHostAssociatedParameter(self, assign.target.identifier) == null and
                !symbols_mod.knownProcedureIsLexicallyVisible(self, assign.target.identifier) and
                symbols_mod.lookupKnownProcedureSig(self, assign.target.identifier) != null)
            {
                _ = try symbols_mod.ensureDeclaredSymbol(self, assign.target.identifier);
            }
            try expressions.resolveExpr(self, assign.target);
            try expressions.resolveExpr(self, assign.value);
        },
        .pointer_assignment => |assign| {
            if (!pointerAssignmentTargetUsesAbstractInterfaceName(self, assign.target)) {
                try expressions.resolveExpr(self, assign.target);
            }
            try expressions.resolveExpr(self, assign.value);
        },
        .nullify => |nullify| {
            for (nullify.items) |item| {
                try expressions.resolveExpr(self, item);
            }
        },
        .associate_block => |associate| {
            try resolveAssociateBlock(self, associate);
        },
        .select_type_block => |select_type| {
            try resolveSelectTypeBlock(self, select_type);
        },
        .orphan_select_type_clause => {},
        .assign_label => |assign| {
            _ = try symbols_mod.ensureSymbol(self, assign.target);
        },
        .use_stmt => |use_stmt| {
            if (!self.use_imports_preinstalled) {
                try installUseImports(self, use_stmt);
            }
        },
        .call => |call| {
            self.setCurrentSource(if (call.source.line != 0) call.source else null);
            if (call.binding_base) |base| {
                try expressions.resolveExpr(self, base);
                for (call.args) |arg| {
                    switch (arg) {
                        .expr => |actual| try expressions.resolveExpr(self, actual.value),
                        .alt_return => {},
                    }
                }
                return;
            }
            if (common_entity_queries.currentUnitDeclaresCommonEntity(self.unit, call.name)) {
                const source = if (call.source.line != 0) call.source else ast.SourceRef{};
                self.setDiagnosticStructured(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.duplicate_declaration.code,
                    "PROCEDURE attribute conflicts with COMMON attribute",
                    source.text,
                    "invalid procedure reference here",
                    &.{.{ .text = "A COMMON block entity cannot be referenced as a procedure." }},
                    &.{.{ .text = "Rename the COMMON entity or stop using it as a procedure target." }},
                    &.{},
                );
                return error.DuplicateDeclaration;
            }
            const idx = try symbols_mod.ensureSymbol(self, call.name);
            if (decl_scan.implicitNoneExternalActive(self) and !callTargetIsExplicitlyDeclared(self, call.name)) {
                return emitImplicitNoneExternalCallDiagnostic(self, call);
            }
            const target_sym = self.symbols.items[idx];
            if (target_sym.type_explicit and
                target_sym.kind == .variable and
                target_sym.storage != .dummy and
                !target_sym.is_intrinsic)
            {
                const source = if (call.source.line != 0) call.source else ast.SourceRef{};
                self.setDiagnostic(
                    if (source.line == 0) 1 else source.line,
                    if (source.column == 0) 1 else source.column,
                    catalog.semantic.invalid_argument_count.code,
                    "has a type, which is not consistent with the CALL",
                    source.text,
                );
                return error.InvalidArgumentCount;
            }
            if (shouldMarkCallTargetAsExternal(self.symbols.items[idx])) {
                self.symbols.items[idx].is_external = true;
            }
            for (call.args) |arg| {
                switch (arg) {
                    .expr => |actual| try expressions.resolveExpr(self, actual.value),
                    .alt_return => {},
                }
            }
        },
        .write => |write| {
            try expressions.resolveExpr(self, write.unit);
            try resolveFormatSpecExpr(self, write.format);
            if (write.rec) |rec| {
                try expressions.resolveExpr(self, rec);
            }
            for (write.args) |arg| {
                try expressions.resolveExpr(self, arg);
            }
            for (write.controls) |ctrl| {
                self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                try expressions.resolveExpr(self, ctrl.value);
            }
        },
        .read => |read| {
            try expressions.resolveExpr(self, read.unit);
            try resolveFormatSpecExpr(self, read.format);
            if (read.rec) |rec| {
                try expressions.resolveExpr(self, rec);
            }
            for (read.args) |arg| {
                try expressions.resolveExpr(self, arg);
            }
            for (read.controls) |ctrl| {
                self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                try expressions.resolveExpr(self, ctrl.value);
            }
        },
        .flush, .wait => {},
        .rewind => |rewind| {
            try expressions.resolveExpr(self, rewind.unit);
        },
        .backspace => |backspace| {
            try expressions.resolveExpr(self, backspace.unit);
        },
        .endfile => |endfile| {
            try expressions.resolveExpr(self, endfile.unit);
        },
        .open => |open_stmt| {
            try expressions.resolveExpr(self, open_stmt.unit);
            if (open_stmt.recl) |recl| {
                try expressions.resolveExpr(self, recl);
            }
            if (open_stmt.file) |file_expr| {
                try expressions.resolveExpr(self, file_expr);
            }
            if (open_stmt.access) |access| {
                try expressions.resolveExpr(self, access);
            }
            if (open_stmt.form) |form| {
                try expressions.resolveExpr(self, form);
            }
            if (open_stmt.blank) |blank| {
                try expressions.resolveExpr(self, blank);
            }
            if (open_stmt.status) |status| {
                try expressions.resolveExpr(self, status);
            }
            for (open_stmt.controls) |ctrl| {
                self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                try expressions.resolveExpr(self, ctrl.value);
            }
        },
        .inquire => |inq| {
            for (inq.controls) |ctrl| {
                self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                try expressions.resolveExpr(self, ctrl.value);
            }
        },
        .close => |cls| {
            for (cls.controls) |ctrl| {
                self.setCurrentSource(if (ctrl.source.line != 0) ctrl.source else self.sourceForExpr(ctrl.value));
                try expressions.resolveExpr(self, ctrl.value);
            }
        },
        .allocate => |allocate| {
            if (allocate.type_spec) |type_spec| {
                if (type_spec.kind_selector) |kind_selector| {
                    try expressions.resolveExpr(self, kind_selector);
                }
                if (type_spec.char_len) |char_len| {
                    try expressions.resolveExpr(self, char_len);
                }
            }
            for (allocate.items) |item| {
                self.setCurrentSource(if (item.source.line != 0) item.source else null);
                try expressions.resolveExpr(self, item.target);
                for (item.dims) |dim| {
                    try expressions.resolveExpr(self, dim);
                }
            }
            for (allocate.options) |option| {
                self.setCurrentSource(if (option.source.line != 0) option.source else self.sourceForExpr(option.value));
                try expressions.resolveExpr(self, option.value);
            }
        },
        .deallocate => |deallocate| {
            for (deallocate.items) |item| {
                self.setCurrentSource(if (item.source.line != 0) item.source else self.sourceForExpr(item.target));
                try expressions.resolveExpr(self, item.target);
            }
            for (deallocate.options) |option| {
                self.setCurrentSource(if (option.source.line != 0) option.source else self.sourceForExpr(option.value));
                try expressions.resolveExpr(self, option.value);
            }
        },
        .data => |data| {
            for (data.inits) |data_init| {
                try expressions.resolveExpr(self, data_init.target);
                try expressions.resolveExpr(self, data_init.value);
            }
        },
        .format => {},
        .arith_if => |arith| {
            try expressions.resolveExpr(self, arith.condition);
        },
        .pause => {},
        .stop => |stop| {
            if (stop.code) |code| {
                try expressions.resolveExpr(self, code);
                const spec = expressions.exprTypeSpec(self, code) catch null;
                if (spec) |s| {
                    if (s.lowered_kind != .integer and s.lowered_kind != .character) {
                        self.setDiagnostic(
                            if (self.current_stmt) |current| (if (current.source_line == 0) 1 else current.source_line) else 1,
                            if (self.current_stmt) |current| (if (current.source_column == 0) 1 else current.source_column) else 1,
                            catalog.semantic.assignment_type_mismatch.code,
                            "STOP code must be a scalar INTEGER or CHARACTER value",
                            if (self.current_stmt) |current| current.source_text else "",
                        );
                        if (!self.usesExplicitDiagnosticBag()) return error.AssignmentTypeMismatch;
                    }
                }
            }
        },
        .do_loop => |loop| {
            _ = try symbols_mod.ensureSymbol(self, loop.var_name);
            try expressions.resolveExpr(self, loop.start);
            try expressions.resolveExpr(self, loop.end);
            if (loop.step) |step| try expressions.resolveExpr(self, step);
        },
        .do_while => |loop| {
            try expressions.resolveExpr(self, loop.condition);
        },
        .do_infinite => {},
        .goto => {},
        .computed_goto => |gt| {
            try expressions.resolveExpr(self, gt.selector);
        },
        .assigned_goto => |gt| {
            _ = try symbols_mod.ensureSymbol(self, gt.var_name);
        },
        .if_single => |ifs| {
            try expressions.resolveExpr(self, ifs.condition);
            try resolveStmtNode(self, ifs.stmt.*);
        },
        .if_block => |ifb| {
            try expressions.resolveExpr(self, ifb.condition);
            for (ifb.then_stmts) |inner| try resolveStmt(self, inner);
            for (ifb.else_stmts) |inner| try resolveStmt(self, inner);
        },
        .where_stmt => |where| {
            try expressions.resolveExpr(self, where.mask);
            try expressions.resolveExpr(self, where.target);
            try expressions.resolveExpr(self, where.value);
        },
        .ret => |ret| {
            if (ret.value) |value| {
                try expressions.resolveExpr(self, value);
            }
        },
        .cont => {},
        .entry => |entry| {
            const entry_idx = try symbols_mod.ensureSymbol(self, entry.name);
            self.symbols.items[entry_idx].kind = switch (self.unit.kind) {
                .module => .subroutine,
                .subroutine => .subroutine,
                .function => .function,
                else => .subroutine,
            };
            for (entry.args) |arg_name| {
                const arg_idx = try symbols_mod.ensureSymbol(self, arg_name);
                self.symbols.items[arg_idx].storage = .dummy;
            }
        },
    }
}

fn pointerAssignmentTargetUsesAbstractInterfaceName(self: *context.Context, expr: *ast.Expr) bool {
    return switch (expr.*) {
        .identifier => |name| procedure_interfaces.abstractInterfaceNameBlocksVariableUse(self, name),
        else => false,
    };
}

fn resolveFormatSpecExpr(self: *context.Context, format_spec: ast.FormatSpec) ResolveError!void {
    switch (format_spec) {
        .expr => |fmt_expr| try expressions.resolveExpr(self, fmt_expr),
        else => {},
    }
}

fn resolveAssociateBlock(self: *context.Context, associate: ast.AssociateBlock) ResolveError!void {
    var first_err: ?anyerror = null;
    const binding_ok = try self.arena.alloc(bool, associate.bindings.len);
    for (associate.bindings, 0..) |binding, idx| {
        var ok = true;
        expressions.resolveExpr(self, binding.selector) catch |err| {
            ok = false;
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            self.recordSemanticError(err);
        };
        binding_ok[idx] = ok;
    }
    _ = try self.pushScope(.block);
    defer self.popScope();
    for (associate.bindings, 0..) |binding, idx| {
        const spec = expressions.exprTypeSpec(self, binding.selector) catch |err| blk: {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            self.recordSemanticError(err);
            break :blk symbols.TypeSpec.fromResolvedKind(.integer, .integer, null);
        };
        const rank = expressions.exprRank(self, binding.selector);
        _ = symbols_mod.installAliasSymbol(
            self,
            binding.name,
            spec,
            if (rank >= syntacticSectionRank(binding.selector)) rank else syntacticSectionRank(binding.selector),
            binding_ok[idx] and associateSelectorMayBeVariable(binding.selector),
            symbols_mod.aliasAttrsForSelector(self, binding.selector),
        ) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            self.recordSemanticError(err);
            continue;
        };
    }
    for (associate.stmts) |inner| {
        resolveStmt(self, inner) catch |err| {
            if (!self.usesExplicitDiagnosticBag()) return err;
            if (first_err == null) first_err = err;
            self.recordSemanticError(err);
        };
    }
    if (first_err) |err| return err;
}

fn associateSelectorMayBeVariable(selector: *ast.Expr) bool {
    return switch (selector.*) {
        .identifier, .component, .substring, .call_or_subscript => true,
        else => false,
    };
}

fn syntacticSectionRank(expr: *ast.Expr) usize {
    return switch (expr.*) {
        .component => |comp| syntacticSectionRank(comp.base) + sectionRankFromArgs(comp.args),
        .call_or_subscript => |call| sectionRankFromArgs(call.args),
        else => 0,
    };
}

fn sectionRankFromArgs(args: []const *ast.Expr) usize {
    var rank: usize = 0;
    for (args) |arg| {
        if (arg.* == .dim_range) rank += 1;
    }
    return rank;
}

fn resolveSelectTypeBlock(self: *context.Context, select_type: ast.SelectTypeBlock) ResolveError!void {
    try expressions.resolveExpr(self, select_type.selector);
    const selector_spec = try expressions.exprTypeSpec(self, select_type.selector);
    const selector_rank = expressions.exprRank(self, select_type.selector);
    for (select_type.leading_stmts) |inner| try resolveStmt(self, inner);
    for (select_type.clauses) |clause| {
        {
            _ = try self.pushScope(.block);
            defer self.popScope();
            if (selectTypeAliasName(select_type)) |alias_name| {
                const alias_spec = selectTypeClauseAliasSpec(self, selector_spec, clause) catch |err| blk: {
                    if (!self.usesExplicitDiagnosticBag()) return err;
                    break :blk selector_spec;
                };
                _ = try symbols_mod.installAliasSymbol(
                    self,
                    alias_name,
                    alias_spec,
                    selector_rank,
                    true,
                    symbols_mod.aliasAttrsForSelector(self, select_type.selector),
                );
            }
            for (clause.stmts) |inner| try resolveStmt(self, inner);
        }
    }
}

fn selectTypeAliasName(select_type: ast.SelectTypeBlock) ?[]const u8 {
    if (select_type.associate_name) |name| return name;
    return switch (select_type.selector.*) {
        .identifier => |name| name,
        else => null,
    };
}

fn selectTypeClauseAliasSpec(
    self: *context.Context,
    selector_spec: symbols.TypeSpec,
    clause: ast.SelectTypeClause,
) ResolveError!symbols.TypeSpec {
    switch (clause.kind) {
        .class_default => return selector_spec,
        .type_is => return try selectTypeClauseResolvedSpec(self, clause, false),
        .class_is => return (try selectTypeClauseResolvedSpec(self, clause, true)).withPolymorphic(true),
    }
}

fn selectTypeClauseResolvedSpec(
    self: *context.Context,
    clause: ast.SelectTypeClause,
    polymorphic: bool,
) ResolveError!symbols.TypeSpec {
    const kind = clause.type_kind orelse return error.UnexpectedTypeDecl;
    if (kind == .derived) {
        const name = clause.derived_type_name orelse return error.UnexpectedTypeDecl;
        if (!symbols_mod.hasDerivedType(self, name)) return error.UnexpectedTypeDecl;
        return symbols.TypeSpec.fromDerived(name).withPolymorphic(polymorphic);
    }
    const spec = try decls.resolvedDeclTypeSpec(
        self,
        kind,
        clause.derived_type_name,
        clause.kind_selector,
        polymorphic,
        false,
    );
    if (kind != .character) return spec;
    return try select_type_char_clause.applySelectTypeCharacterClauseLength(self, spec, clause);
}

fn shouldMarkCallTargetAsExternal(sym: symbols.Symbol) bool {
    if (sym.is_external or sym.is_intrinsic) return false;
    if (sym.is_pointer) return false;
    if (sym.storage == .dummy) return false;
    if (sym.storage == .common) return false;
    if (sym.kind == .function or sym.kind == .subroutine) return false;
    return true;
}

fn callTargetIsExplicitlyDeclared(self: *context.Context, name: []const u8) bool {
    if (symbols_mod.lookupKnownProcedureSig(self, name) != null) return true;
    if (procedure_interfaces.findVisibleProcedureSource(self, name) != null) return true;
    for (self.unit.decls) |decl| {
        switch (decl) {
            .external => |external_decl| {
                for (external_decl.names) |decl_name| {
                    if (std.ascii.eqlIgnoreCase(decl_name, name)) return true;
                }
            },
            .type_decl => |type_decl| {
                if (!type_decl.external) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .procedure => |procedure_decl| {
                for (procedure_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn emitImplicitNoneExternalCallDiagnostic(
    self: *context.Context,
    call: ast.CallStmt,
) ResolveError {
    const source = if (call.source.line != 0) call.source else ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        "not explicitly declared",
        source.text,
    );
    return error.UnexpectedTypeDecl;
}
