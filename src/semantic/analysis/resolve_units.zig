const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const common_diag = @import("../../common/diagnostic.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const decls = @import("resolve_decls.zig");
const decl_diag = @import("resolve_decls_diag_helpers.zig");
const specs = @import("resolve_specs/mod.zig");
const statements = @import("resolve_statements.zig");
const use_imports = @import("use_imports.zig");
const symbols_mod = @import("resolve_symbols.zig");
const rewrite_calls = @import("rewrite_calls.zig");
const resolve_data = @import("resolve_data.zig");
const constants = @import("resolve_const.zig");
const array_dim_queries = @import("array_dim_queries.zig");
const deferred_shape = @import("deferred_shape.zig");
const bind_c_validation = @import("resolve_units_bind_c.zig");
const result_validation = @import("resolve_units_results.zig");
const bind_entities = @import("resolve_specs/bind_entities.zig");
const decl_scan = @import("decl_scan.zig");
const generic_interface_ambiguity = @import("generic_interface_ambiguity.zig");
const duplicate_result_typing = @import("duplicate_result_typing.zig");
const generic_statements = @import("generic_statements.zig");
const scope = @import("../scope.zig");
const evaluator = @import("../evaluator.zig");
const derived_type_parameters = @import("derived_type_parameters.zig");
const initializer_type_compatibility = @import("initializer_type_compatibility.zig");

pub const Resolver = struct {
    ctx: *context.Context,
    initial_implicit: []const symbols.ImplicitRule,

    pub fn init(ctx: *context.Context, initial_implicit: []const symbols.ImplicitRule) Resolver {
        return .{
            .ctx = ctx,
            .initial_implicit = initial_implicit,
        };
    }

    pub fn run(self: *Resolver) !void {
        const ctx = self.ctx;
        var first_stmt_error: ?anyerror = null;
        try ctx.initScopeTree();
        _ = try ctx.pushScopeWithOwner(unitScopeKind(ctx.unit.kind), ctx.unit.name, ctx.unit.kind);
        try symbols_mod.initImplicitDefaults(ctx);
        try symbols_mod.installBuiltinConstants(ctx);
        for (self.initial_implicit) |rule| {
            try ctx.implicit.append(rule);
        }
        try symbols_mod.installUnitSymbol(ctx);
        try symbols_mod.installDummyArgs(ctx);
        emitHostDummyNameConflictDiagnostic(ctx);
        try use_imports.preinstallUseImports(ctx);
        try preRegisterUnitParameters(ctx);
        for (ctx.unit.decls, 0..) |decl, decl_idx| {
            if (shouldSkipMirroredHostDecl(ctx, decl, decl_idx)) continue;
            if (decl == .derived_type_def) {
                const previous_decl_index = ctx.current_decl_index;
                ctx.setCurrentDeclIndex(decl_idx);
                defer ctx.setCurrentDeclIndex(previous_decl_index);
                const decl_source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
                ctx.setCurrentDeclSource(decl_source);
                try symbols_mod.registerDerivedType(ctx, .{
                    .name = decl.derived_type_def.name,
                    .source = decl_source,
                    .end_source = decl.derived_type_def.end_source,
                    .parent_name = decl.derived_type_def.parent_name,
                    .private = if (decl_source.owner_name != null and
                        std.ascii.eqlIgnoreCase(decl_source.owner_name.?, ctx.unit.name))
                        !ctx.unit.module_access.isPublic(
                            decl.derived_type_def.name,
                            decl.derived_type_def.private,
                            decl.derived_type_def.public,
                        )
                    else
                        decl.derived_type_def.private,
                    .abstract = decl.derived_type_def.abstract,
                    .sequence = decl.derived_type_def.sequence,
                    .bind_c = decl.derived_type_def.bind_c,
                    .parameters = try derived_type_parameters.definitionsForRegistration(ctx, decl.derived_type_def),
                    .component_decls = decl.derived_type_def.components,
                    .components = try buildDerivedComponentInfo(ctx, decl.derived_type_def),
                    .bindings = try buildDerivedBindingInfo(ctx, decl.derived_type_def, decl_source),
                    .final_subroutines = decl.derived_type_def.final_subroutines,
                });
                ctx.setCurrentDeclSource(null);
            }
        }
        maybeEmitImplicitFunctionResultDiagnostic(ctx);
        duplicate_result_typing.validate(ctx) catch |err| {
            if (!ctx.usesExplicitDiagnosticBag()) return err;
            if (first_stmt_error == null) first_stmt_error = err;
        };
        if (ctx.unit.decl_sources.len != 0) {
            std.debug.assert(ctx.unit.decl_sources.len == ctx.unit.decls.len);
        }
        for (ctx.unit.decls, 0..) |decl, decl_idx| {
            ctx.setCurrentDeclIndex(decl_idx);
            if (decl_idx < ctx.unit.decl_sources.len) {
                ctx.setCurrentDeclSource(ctx.unit.decl_sources[decl_idx]);
            } else {
                ctx.setCurrentDeclSource(null);
            }
            defer {
                ctx.setCurrentDeclSource(null);
                ctx.setCurrentDeclIndex(null);
            }
            if (shouldSkipMirroredHostDecl(ctx, decl, decl_idx)) {
                continue;
            }
            switch (decl) {
                .type_decl => |type_decl| {
                    decls.applyTypeDecl(ctx, type_decl) catch |err| {
                        maybeSetFunctionTypeDeclDiagnostic(ctx, type_decl, err);
                        if (!ctx.usesExplicitDiagnosticBag()) return err;
                        if (first_stmt_error == null) first_stmt_error = err;
                        if (!hasCustomCurrentDiagnostic(ctx)) ctx.recordSemanticError(err);
                        continue;
                    };
                    bind_entities.validateTypeDeclBinding(ctx, type_decl) catch |err| {
                        if (!ctx.usesExplicitDiagnosticBag()) return err;
                        if (first_stmt_error == null) first_stmt_error = err;
                        if (!hasCustomCurrentDiagnostic(ctx)) ctx.recordSemanticError(err);
                    };
                    specs.applyTypeDeclParameter(ctx, type_decl) catch |err| {
                        if (!ctx.usesExplicitDiagnosticBag()) return err;
                        if (first_stmt_error == null) first_stmt_error = err;
                        if (!hasCustomCurrentDiagnostic(ctx)) ctx.recordSemanticError(err);
                    };
                },
                .procedure => |procedure_decl| decls.applyProcedureDecl(ctx, procedure_decl) catch |err| {
                    if (!ctx.usesExplicitDiagnosticBag()) return err;
                    if (first_stmt_error == null) first_stmt_error = err;
                    ctx.recordSemanticError(err);
                },
                .derived_type_def => specs.applySpec(ctx, decl) catch |err| {
                    if (!ctx.usesExplicitDiagnosticBag()) return err;
                    if (first_stmt_error == null) first_stmt_error = err;
                    if (!hasCustomCurrentDiagnostic(ctx)) ctx.recordSemanticError(err);
                },
                else => specs.applySpec(ctx, decl) catch |err| {
                    if (!ctx.usesExplicitDiagnosticBag()) return err;
                    if (first_stmt_error == null) first_stmt_error = err;
                    ctx.recordSemanticError(err);
                },
            }
        }
        // PARAMETER statements are not declarations of their own: their names
        // were declared earlier (possibly by a rewritten free-form line). Check
        // the assign value against the declared type, as a declaration-level
        // initializer would be checked.
        for (ctx.unit.decls, 0..) |decl, decl_idx| {
            if (decl != .parameter) continue;
            if (decl_idx < ctx.unit.decl_sources.len) ctx.setCurrentDeclSource(ctx.unit.decl_sources[decl_idx]);
            for (decl.parameter.assigns) |assign| {
                if (findBindCDeclarationSourceForName(ctx, assign.name)) |bind_source| {
                    ctx.setDiagnostic(
                        if (bind_source.line == 0) 1 else bind_source.line,
                        if (bind_source.column == 0) 1 else bind_source.column,
                        catalog.semantic.unexpected_type_decl.code,
                        "PARAMETER attribute conflicts with BIND(C) attribute",
                        bind_source.text,
                    );
                }
                const idx = symbols_mod.findSymbolIndex(ctx, assign.name) orelse continue;
                const sym = ctx.symbols.items[idx];
                // Keep going after a mismatch so later declarations are still
                // diagnosed; the emitted diagnostic already fails the compile.
                initializer_type_compatibility.validateKnownType(ctx, sym.type_spec, sym.dims.len, assign.value) catch {};
            }
        }
        if (ctx.unit.owner_name != null) {
            if (validateHostGenericSpecificAmbiguity(ctx)) |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                if (first_stmt_error == null) first_stmt_error = err;
            }
            if (findExplicitInterfaceDeclSource(ctx, ctx.unit.name)) |decl_source| {
                const allow_module_match = ctx.unit.owner_kind == .module and ctx.unit.is_module_procedure;
                if (!allow_module_match) {
                    ctx.setCurrentDeclSource(decl_source);
                    const has_custom_diag = ctx.unit.owner_kind == .module and !ctx.unit.is_module_procedure;
                    if (ctx.unit.owner_kind == .module and !ctx.unit.is_module_procedure) {
                        ctx.setDiagnosticStructured(
                            if (decl_source.line == 0) 1 else decl_source.line,
                            if (decl_source.column == 0) 1 else decl_source.column,
                            catalog.semantic.has_explicit_interface.code,
                            "procedure defined in interface body; PROCEDURE attribute conflicts with PROCEDURE attribute",
                            decl_source.text,
                            "explicit interface definition conflicts here",
                            &.{
                                .{ .text = "(1) explicit interface definition is here" },
                                .{ .text = "A procedure body nested in an INTERFACE block already provides the explicit interface for that name." },
                            },
                            &.{.{ .text = "Remove the separate PROCEDURE-style declaration or move the implementation out of the INTERFACE body." }},
                            &.{},
                        );
                    }
                    if (!ctx.usesExplicitDiagnosticBag()) return error.HasExplicitInterface;
                    if (first_stmt_error == null) first_stmt_error = error.HasExplicitInterface;
                    if (!has_custom_diag) {
                        ctx.recordSemanticError(error.HasExplicitInterface);
                    }
                    ctx.setCurrentDeclSource(null);
                }
            }
        }
        try bind_c_validation.validateBindCProcedureAttributes(ctx);
        try bind_c_validation.validateBindCInterfaceBlocks(ctx);
        try bind_c_validation.validateBindCFunctionResult(ctx);
        try bind_c_validation.validateBindCCharacters(ctx);
        try bind_c_validation.validateBindCDummyInteroperability(ctx);
        try result_validation.validateFunctionResultDeclConstraints(ctx);
        try result_validation.validateAssumedCharacterLengths(ctx);
        try validateDtioSpecificDummies(ctx);
        try resolve_data.lowerDataStatements(ctx);
        // Resolve statement-level symbol and shape ambiguity before later checks.
        for (ctx.unit.stmts) |stmt| {
            statements.resolveStmt(ctx, stmt) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                if (first_stmt_error == null) first_stmt_error = err;
                ctx.recordSemanticError(err);
                continue;
            };
        }
        if (first_stmt_error == null) {
            var rewritten = false;
            if (try rewrite_calls.lowerLegacyDialectLoops(ctx)) rewritten = true;
            if (try rewrite_calls.lowerAssociateBlocks(ctx)) rewritten = true;
            if (rewritten) {
                // Re-resolve rewritten statements and refresh caches.
                clearStmtResolutionCaches(ctx);
                for (ctx.unit.stmts) |stmt| {
                    statements.resolveStmt(ctx, stmt) catch |err| {
                        if (!ctx.usesExplicitDiagnosticBag()) return err;
                        if (first_stmt_error == null) first_stmt_error = err;
                        ctx.recordSemanticError(err);
                        continue;
                    };
                }
            }
        }
        if (first_stmt_error == null) {
            validateIntrinsicDeclarations(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                if (first_stmt_error == null) first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            rejectUntypedFunctionResultImplicitNone(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            rejectPureDummyWithoutIntent(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            rejectUndeclaredDummyWithImplicitNone(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            generic_statements.validateGenericStatements(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            rejectDummyDerivedTypeConflict(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error) |err| return err;
        ctx.popScope();
    }
};

fn shouldSkipMirroredHostDecl(ctx: *context.Context, decl: ast.Decl, decl_idx: usize) bool {
    if (ctx.unit.owner_name == null) return false;
    if (decl_idx >= ctx.unit.prelude_decl_count) return false;
    return switch (decl) {
        .type_decl, .parameter, .bind_entity => true,
        .derived_type_def => |derived| blk: {
            if (hasLaterLocalDerivedTypeDecl(ctx, derived.name, decl_idx)) break :blk true;
            const host = symbols_mod.lookupKnownHostDerivedType(ctx, derived.name) orelse break :blk false;
            break :blk derived.private or !host.private;
        },
        else => false,
    };
}

fn hasLaterLocalDerivedTypeDecl(ctx: *context.Context, name: []const u8, mirrored_idx: usize) bool {
    for (ctx.unit.decls[mirrored_idx + 1 ..]) |decl| {
        if (decl == .derived_type_def and std.ascii.eqlIgnoreCase(decl.derived_type_def.name, name)) return true;
    }
    return false;
}

fn validateHostGenericSpecificAmbiguity(ctx: *context.Context) ?anyerror {
    if (ctx.unit.owner_name == null) return null;
    const current_sig = symbols_mod.lookupKnownProcedureSig(ctx, ctx.unit.name) orelse return null;
    const current_key = std.fmt.allocPrint(ctx.arena, "generic_specific::{s}", .{ctx.unit.name}) catch return error.OutOfMemory;
    const current_interface_source = ctx.known_host_interface_sources.get(current_key) orelse return null;

    var related = std.array_list.Managed(common_diag.DiagnosticSpan).init(ctx.arena);
    var it = ctx.known_host_interface_sources.iterator();
    while (it.next()) |entry| {
        const peer_name = entry.key_ptr.*;
        const peer_source = entry.value_ptr.*;
        if (!std.mem.startsWith(u8, peer_name, "generic_specific::")) continue;
        const bare_name = peer_name["generic_specific::".len..];
        if (std.ascii.eqlIgnoreCase(bare_name, ctx.unit.name)) continue;
        if (!declSourceSame(peer_source, current_interface_source)) continue;
        const peer_sig = symbols_mod.lookupKnownProcedureSig(ctx, bare_name) orelse continue;
        if (!generic_interface_ambiguity.genericSpecificAmbiguous(current_sig, peer_sig)) continue;
        related.append(.{
            .file_path = "",
            .line = if (peer_source.line == 0) 1 else peer_source.line,
            .column = if (peer_source.column == 0) 1 else peer_source.column,
            .line_text = peer_source.text,
            .label = "conflicting specific here",
        }) catch return error.OutOfMemory;
    }
    if (related.items.len == 0) return null;

    const source = ctx.unit.source;
    ctx.setDiagnosticStructured(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        "Ambiguous interfaces in generic interface at (1)",
        source.text,
        "ambiguous specific here",
        &.{.{ .text = "generic interface specifics must be distinguishable by their required dummy arguments" }},
        &.{.{ .text = "change one specific's required dummy argument characteristics or split the generic interface" }},
        related.items,
    );
    return error.DuplicateDeclaration;
}

fn declSourceSame(a: ast.DeclSource, b: ast.DeclSource) bool {
    return a.line == b.line and
        a.column == b.column and
        std.mem.eql(u8, a.text, b.text) and
        ((a.owner_name == null and b.owner_name == null) or
            (a.owner_name != null and b.owner_name != null and std.ascii.eqlIgnoreCase(a.owner_name.?, b.owner_name.?)));
}

fn unitScopeKind(kind: ast.ProgramUnitKind) scope.ScopeKind {
    return switch (kind) {
        .module => .module,
        .program, .function, .subroutine, .block_data => .procedure,
    };
}

fn findExplicitInterfaceDeclSource(ctx: *context.Context, target_name: []const u8) ?ast.DeclSource {
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .interface_block) continue;
        for (decl.interface_block.procedures) |procedure_name| {
            if (!std.ascii.eqlIgnoreCase(procedure_name, target_name)) continue;
            if (currentFunctionResultInterfaceName(ctx, decl.interface_block, procedure_name)) continue;
            if (decl_idx < ctx.unit.decl_sources.len) return ctx.unit.decl_sources[decl_idx];
            return null;
        }
        for (decl.interface_block.procedure_headers) |proc_header| {
            if (!std.ascii.eqlIgnoreCase(proc_header.name, target_name)) continue;
            if (currentFunctionResultInterfaceHeader(ctx, decl.interface_block, proc_header)) continue;
            if (decl_idx < ctx.unit.decl_sources.len) return ctx.unit.decl_sources[decl_idx];
            return null;
        }
    }
    var it = ctx.known_host_interface_sources.iterator();
    while (it.next()) |entry| {
        if (std.ascii.eqlIgnoreCase(entry.key_ptr.*, target_name)) return entry.value_ptr.*;
    }
    return null;
}

fn currentFunctionResultInterfaceName(
    ctx: *context.Context,
    interface_block: ast.InterfaceBlock,
    procedure_name: []const u8,
) bool {
    if (ctx.unit.kind != .function) return false;
    if (interface_block.name != null) return false;
    return std.ascii.eqlIgnoreCase(procedure_name, ctx.unit.name);
}

fn currentFunctionResultInterfaceHeader(
    ctx: *context.Context,
    interface_block: ast.InterfaceBlock,
    proc_header: ast.InterfaceProcedure,
) bool {
    if (ctx.unit.kind != .function) return false;
    if (interface_block.name != null) return false;
    if (proc_header.kind != .function) return false;
    if (!std.ascii.eqlIgnoreCase(proc_header.name, ctx.unit.name)) return false;
    return proc_header.result_name == null or std.ascii.eqlIgnoreCase(proc_header.result_name.?, ctx.unit.name);
}

fn clearStmtResolutionCaches(ctx: *context.Context) void {
    ctx.refs.clearRetainingCapacity();
    ctx.ref_kind_index.clearRetainingCapacity();
    ctx.ref_symbol_index.clearRetainingCapacity();
    ctx.expr_type_cache.clearRetainingCapacity();
    ctx.expr_type_spec_cache.clearRetainingCapacity();
}

fn maybeSetFunctionTypeDeclDiagnostic(ctx: *context.Context, type_decl: ast.TypeDecl, err: anyerror) void {
    if (err != error.UnexpectedTypeDecl) return;
    if (ctx.unit.kind != .function) return;
    const result_name = ctx.unit.result_name orelse ctx.unit.name;
    for (type_decl.items) |item| {
        if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
        maybeRecoverUnexpectedFunctionResultTypeDecl(ctx, type_decl, item.name);
        const decl_source = ctx.current_decl_source orelse return;
        const line = if (decl_source.line == 0) 1 else decl_source.line;
        const column = if (decl_source.column == 0) 1 else decl_source.column;
        if (type_decl.type_kind == .derived and type_decl.derived_type_name != null) {
            ctx.setDiagnostic(
                line,
                column,
                catalog.semantic.unexpected_type_decl.code,
                "is not accessible",
                decl_source.text,
            );
            return;
        }
        if (hasCustomCurrentDiagnostic(ctx)) return;
        const related_source = findExplicitInterfaceDeclSource(ctx, ctx.unit.name);
        if (related_source) |source| {
            const related = [_]common_diag.DiagnosticSpan{.{
                .file_path = "",
                .line = if (source.line == 0) 1 else source.line,
                .column = if (source.column == 0) 1 else source.column,
                .end_column = @max((if (source.column == 0) 1 else source.column) + 1, source.text.len + 1),
                .line_text = source.text,
                .label = "visible explicit interface here",
            }};
            ctx.setDiagnosticStructured(
                line,
                column,
                catalog.semantic.unexpected_type_decl.code,
                "invalid type for function result",
                decl_source.text,
                "function result declaration conflicts here",
                &.{
                    .{ .text = "The local function result declaration does not match the visible explicit interface." },
                    .{ .text = "Type mismatch" },
                },
                &.{.{ .text = "Make the function result declaration agree with the explicit interface, or remove the conflicting declaration." }},
                related[0..],
            );
        } else {
            ctx.setDiagnosticDetailed(
                line,
                column,
                catalog.semantic.unexpected_type_decl.code,
                "invalid type for function result",
                decl_source.text,
                &.{
                    .{ .text = "The local function result declaration does not match the visible explicit interface." },
                    .{ .text = "Type mismatch" },
                },
                &.{.{ .text = "Make the function result declaration agree with the explicit interface, or remove the conflicting declaration." }},
            );
        }
        return;
    }
}

fn maybeRecoverUnexpectedFunctionResultTypeDecl(
    ctx: *context.Context,
    type_decl: ast.TypeDecl,
    item_name: []const u8,
) void {
    if (ctx.unit.kind != .function) return;
    const result_name = ctx.unit.result_name orelse ctx.unit.name;
    if (!std.ascii.eqlIgnoreCase(item_name, result_name)) return;
    const idx = symbols_mod.findSymbolIndex(ctx, item_name) orelse return;
    var sym = &ctx.symbols.items[idx];
    if (type_decl.type_kind == .derived and type_decl.polymorphic) {
        sym.applyTypeSpec(symbols.TypeSpec.fromKind(.derived).withPolymorphic(true));
        sym.type_explicit = true;
    }
}

fn hasCustomCurrentDiagnostic(ctx: *context.Context) bool {
    if (!ctx.usesExplicitDiagnosticBag()) return ctx.hasDiagnostic();
    if (ctx.current_decl_source) |decl_source| {
        if (ctx.diag_bag) |bag| {
            const diag_entry = bag.latest() orelse return false;
            return diag_entry.line == (if (decl_source.line == 0) 1 else decl_source.line) and
                diag_entry.column == (if (decl_source.column == 0) 1 else decl_source.column);
        }
    }
    return false;
}

fn maybeEmitImplicitFunctionResultDiagnostic(ctx: *context.Context) void {
    if (ctx.unit.kind != .function) return;
    if (!unitHasImplicitNone(ctx)) return;
    if (functionHeaderProvidesExplicitResultType(ctx)) return;
    if (!unitDeclaresUnknownDerivedType(ctx)) return;
    decl_diag.emitCurrentFunctionNoImplicitDiagnostic(ctx);
}

fn unitHasImplicitNone(ctx: *const context.Context) bool {
    for (ctx.unit.decls) |decl| {
        if (decl != .implicit) continue;
        if (decl.implicit.rules.len == 0) return true;
    }
    return false;
}

fn functionHeaderProvidesExplicitResultType(ctx: *const context.Context) bool {
    const result_name = ctx.unit.result_name orelse ctx.unit.name;
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl_idx >= ctx.unit.decl_sources.len) continue;
        const decl_source = ctx.unit.decl_sources[decl_idx];
        if (std.ascii.indexOfIgnoreCase(decl_source.text, "function") == null) continue;
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, result_name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn unitDeclaresUnknownDerivedType(ctx: *const context.Context) bool {
    for (ctx.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        const type_decl = decl.type_decl;
        if (type_decl.type_kind != .derived or type_decl.assumed_type) continue;
        const derived_name = type_decl.derived_type_name orelse continue;
        if (!symbols_mod.hasDerivedType(ctx, derived_name)) return true;
    }
    return false;
}

fn emitHostDummyNameConflictDiagnostic(ctx: *context.Context) void {
    if (ctx.unit.owner_name == null) return;
    if (symbols_mod.lookupHostAssociatedParameter(ctx, ctx.unit.name)) |host_sym| {
        if (host_sym.storage != .dummy) return;
        const source_line = if (ctx.unit.stmts.len > 0 and ctx.unit.stmts[0].source_line != 0) ctx.unit.stmts[0].source_line else 1;
        const source_col = if (ctx.unit.stmts.len > 0 and ctx.unit.stmts[0].source_column != 0) ctx.unit.stmts[0].source_column else 1;
        const source_text = if (ctx.unit.stmts.len > 0) ctx.unit.stmts[0].source_text else "";
        ctx.setDiagnostic(
            source_line,
            source_col,
            catalog.semantic.duplicate_declaration.code,
            "conflicts with DUMMY argument",
            source_text,
        );
    }
}

fn preRegisterUnitParameters(ctx: *context.Context) !void {
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (shouldSkipMirroredHostDecl(ctx, decl, decl_idx)) continue;
        const type_decl = switch (decl) {
            .type_decl => |type_decl| type_decl,
            else => continue,
        };
        if (!type_decl.parameter or type_decl.kind_selector != null) continue;
        for (type_decl.items) |item| {
            if (item.dims.len != 0) continue;
            const idx = try symbols_mod.ensureDeclaredSymbol(ctx, item.name);
            var sym = &ctx.symbols.items[idx];
            if (sym.kind == .parameter) continue;
            sym.kind = .parameter;
        }
    }
}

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

fn buildDerivedComponentInfo(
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

fn buildDerivedBindingInfo(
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
        try validateDtioBindingArity(ctx, binding);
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

fn validateIntrinsicDeclarations(ctx: *context.Context) !void {
    var emitted = false;
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl_idx < ctx.unit.prelude_decl_count) continue;
        const source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
        if (source.owner_name != null) continue;
        switch (decl) {
            .intrinsic => |intr| {
                for (intr.names) |name| {
                    if (symbols_mod.isIntrinsicName(name) or isIntrinsicSubroutineName(name)) continue;
                    emitIntrinsicDeclarationDiagnostic(ctx, source, name, "does not exist");
                    emitted = true;
                }
            },
            .type_decl => |type_decl| {
                if (!type_decl.intrinsic_named_constant) continue;
                for (type_decl.items) |item| {
                    if (isIntrinsicSubroutineName(item.name)) {
                        emitIntrinsicDeclarationDiagnostic(ctx, source, item.name, "shall not have a type");
                        emitted = true;
                        continue;
                    }
                    if (!symbols_mod.isIntrinsicName(item.name)) {
                        emitIntrinsicDeclarationDiagnostic(ctx, source, item.name, "does not exist");
                        emitted = true;
                    }
                }
            },
            else => {},
        }
    }
    if (emitted) return error.UnexpectedTypeDecl;
}

fn emitIntrinsicDeclarationDiagnostic(
    ctx: *context.Context,
    source: ast.DeclSource,
    name: []const u8,
    detail: []const u8,
) void {
    const message = std.fmt.allocPrint(
        ctx.arena,
        "Intrinsic '{s}' at (1) {s}",
        .{ name, detail },
    ) catch "invalid INTRINSIC declaration";
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        source.text,
    );
}

fn isIntrinsicSubroutineName(name: []const u8) bool {
    const subroutines = [_][]const u8{
        "CPU_TIME",               "DATE_AND_TIME",        "SYSTEM_CLOCK",  "RANDOM_NUMBER",        "RANDOM_SEED",
        "RANDOM_INIT",            "MVBITS",               "EXIT",          "ABORT",                "FLUSH",
        "SLEEP",                  "SIGNAL",               "GET_COMMAND",   "GET_COMMAND_ARGUMENT", "GET_ENVIRONMENT_VARIABLE",
        "COMMAND_ARGUMENT_COUNT", "EXECUTE_COMMAND_LINE", "EVENT_QUERY",   "IMAGE_INDEX",          "NUM_IMAGES",
        "THIS_IMAGE",             "CO_BROADCAST",         "CO_MAX",        "CO_MIN",               "CO_REDUCE",
        "CO_SUM",                 "ATOMIC_DEFINE",        "ATOMIC_REF",    "ATOMIC_CAS",           "ATOMIC_ADD",
        "ATOMIC_AND",             "ATOMIC_OR",            "ATOMIC_XOR",    "ATOMIC_FETCH_ADD",     "ATOMIC_FETCH_AND",
        "ATOMIC_FETCH_OR",        "ATOMIC_FETCH_XOR",     "FAILED_IMAGES", "STOPPED_IMAGES",       "SYNC_ALL",
        "SYNC_IMAGES",            "SYNC_MEMORY",          "SYNC_TEAM",     "FORM_TEAM",            "CHANGE_TEAM",
        "END_TEAM",
    };
    for (subroutines) |entry| {
        if (std.ascii.eqlIgnoreCase(entry, name)) return true;
    }
    return false;
}

fn rejectUntypedFunctionResultImplicitNone(ctx: *context.Context) !void {
    if (ctx.unit.kind != .function) return;
    if (!decl_scan.implicitNoneActive(ctx)) return;
    const result_name = ctx.unit.result_name orelse ctx.unit.name;
    const idx = symbols_mod.findSymbolIndex(ctx, result_name) orelse return;
    const sym = ctx.symbols.items[idx];
    if (sym.type_explicit or sym.is_intrinsic) return;
    const source = ctx.unit.source;
    const message = std.fmt.allocPrint(
        ctx.arena,
        "Symbol '{s}' at (1) has no IMPLICIT type",
        .{result_name},
    ) catch "has no IMPLICIT type";
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.unexpected_type_decl.code,
        message,
        source.text,
    );
    return error.UnexpectedTypeDecl;
}

fn rejectDummyDerivedTypeConflict(ctx: *context.Context) !void {
    if (ctx.unit.kind != .subroutine and ctx.unit.kind != .function) return;
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl != .derived_type_def) continue;
        if (decl_idx < ctx.unit.prelude_decl_count) continue;
        if (decl_idx < ctx.unit.decl_sources.len and ctx.unit.decl_sources[decl_idx].owner_name != null) continue;
        const type_name = decl.derived_type_def.name;
        var is_dummy = false;
        for (ctx.unit.args) |arg_name| {
            if (std.ascii.eqlIgnoreCase(arg_name, type_name)) is_dummy = true;
        }
        if (!is_dummy) continue;
        const source = ctx.unit.source;
        const message = std.fmt.allocPrint(
            ctx.arena,
            "Dummy argument '{s}' at (1) cannot be a derived type",
            .{type_name},
        ) catch "Dummy argument cannot be a derived type";
        ctx.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        const decl_source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
        ctx.setDiagnostic(
            if (decl_source.line == 0) 1 else decl_source.line,
            if (decl_source.column == 0) 1 else decl_source.column,
            catalog.semantic.unexpected_type_decl.code,
            "Symbol cannot be a derived type and a dummy argument",
            decl_source.text,
        );
        const end_message = switch (ctx.unit.kind) {
            .subroutine => "Expecting END SUBROUTINE statement",
            .function => "Expecting END FUNCTION statement",
            else => "Expecting END statement",
        };
        const end_source = ctx.unit.end_source;
        ctx.setDiagnostic(
            if (end_source.line == 0) 1 else end_source.line,
            if (end_source.column == 0) 1 else end_source.column,
            catalog.parser.unexpected_token.code,
            end_message,
            end_source.text,
        );
        return error.UnexpectedTypeDecl;
    }
}

fn rejectUndeclaredDummyWithImplicitNone(ctx: *context.Context) !void {
    if (ctx.unit.kind != .subroutine and ctx.unit.kind != .function) return;
    if (!decl_scan.implicitNoneActive(ctx)) return;
    for (ctx.unit.args) |arg_name| {
        const idx = symbols_mod.findSymbolIndex(ctx, arg_name) orelse continue;
        const sym = ctx.symbols.items[idx];
        if (sym.type_explicit or sym.storage != .dummy) continue;
        if (sym.is_external or sym.is_pointer) continue;
        if (sym.kind == .function or sym.kind == .subroutine) continue;
        if (dummyIsProcedureArgument(ctx, arg_name)) continue;
        if (decl_scan.declaresNameLaterInCurrentUnit(ctx, arg_name)) continue;
        const source = ctx.unit.source;
        const message = std.fmt.allocPrint(
            ctx.arena,
            "Dummy argument '{s}' at (1) has no IMPLICIT type",
            .{arg_name},
        ) catch "has no IMPLICIT type";
        ctx.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        return error.UnexpectedTypeDecl;
    }
}

fn rejectPureDummyWithoutIntent(ctx: *context.Context) !void {
    if (!ctx.unit.pure) return;
    if (ctx.unit.kind != .function and ctx.unit.kind != .subroutine) return;
    if (ctx.unit.is_module_procedure) return;
    for (ctx.unit.args) |arg_name| {
        if (dummyHasIntentOrValueDeclaration(ctx, arg_name)) continue;
        if (dummyIsProcedureArgument(ctx, arg_name)) continue;
        if (dummyDeclaredPointer(ctx, arg_name)) continue;
        const source = ctx.unit.source;
        const message = std.fmt.allocPrint(
            ctx.arena,
            "Dummy argument '{s}' at (1) of a PURE procedure must be INTENT(IN), INTENT(OUT) or INTENT(INOUT)",
            .{arg_name},
        ) catch "must be INTENT";
        ctx.setDiagnostic(
            if (source.line == 0) 1 else source.line,
            if (source.column == 0) 1 else source.column,
            catalog.semantic.unexpected_type_decl.code,
            message,
            source.text,
        );
        return error.UnexpectedTypeDecl;
    }
}

fn dummyHasIntentOrValueDeclaration(ctx: *context.Context, name: []const u8) bool {
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                for (type_decl.items) |item| {
                    if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
                    if (type_decl.intent != null or type_decl.value_attr) return true;
                }
            },
            .intent => |intent_decl| {
                for (intent_decl.names) |intent_name| {
                    if (std.ascii.eqlIgnoreCase(intent_name, name)) return true;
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
fn dummyIsProcedureArgument(ctx: *context.Context, name: []const u8) bool {
    for (ctx.unit.decls) |decl| {
        switch (decl) {
            .procedure => |procedure_decl| {
                for (procedure_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .interface_block => |interface_block| {
                for (interface_block.procedure_headers) |header| {
                    if (std.ascii.eqlIgnoreCase(header.name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}
fn dummyDeclaredPointer(ctx: *context.Context, name: []const u8) bool {
    for (ctx.unit.decls) |decl| {
        if (decl != .type_decl) continue;
        if (!decl.type_decl.pointer) continue;
        for (decl.type_decl.items) |item| {
            if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
        }
    }
    return false;
}

fn findBindCDeclarationSourceForName(ctx: *context.Context, name: []const u8) ?ast.DeclSource {
    for (ctx.unit.decls, 0..) |decl, idx| {
        if (decl != .type_decl) continue;
        if (!decl.type_decl.bind_c) continue;
        for (decl.type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, name)) continue;
            if (idx < ctx.unit.decl_sources.len) return ctx.unit.decl_sources[idx];
            return ast.DeclSource{};
        }
    }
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

fn validateDtioBindingArity(ctx: *context.Context, binding: ast.TypeBoundProcedureBinding) !void {
    if (!binding.is_generic) return;
    const interface_name = binding.interface_name orelse binding.name;
    const formatted = std.ascii.eqlIgnoreCase(interface_name, "write(formatted)") or
        std.ascii.eqlIgnoreCase(interface_name, "read(formatted)");
    const unformatted = std.ascii.eqlIgnoreCase(interface_name, "write(unformatted)") or
        std.ascii.eqlIgnoreCase(interface_name, "read(unformatted)");
    if (!formatted and !unformatted) return;
    const implementation = binding.implementation_name orelse return;
    const counts = ctx.program_unit_arg_counts orelse return;
    const owner = binding.owner_name orelse if (ctx.unit.kind == .module) ctx.unit.name else ctx.unit.owner_name;
    var arg_count: ?usize = null;
    if (owner) |owner_name| {
        const qualified = std.fmt.allocPrint(ctx.arena, "{s}/{s}", .{ owner_name, implementation }) catch null;
        if (qualified) |key| arg_count = counts.get(key);
    }
    if (arg_count == null) arg_count = counts.get(implementation);
    if (arg_count == null) return;
    const minimum: usize = if (formatted) 3 else 2;
    if (arg_count.? >= minimum) return;
    var source = binding.source;
    if (ctx.program_unit_sources) |sources| {
        var definition: ?ast.DeclSource = null;
        if (owner) |owner_name| {
            const qualified = std.fmt.allocPrint(ctx.arena, "{s}/{s}", .{ owner_name, implementation }) catch null;
            if (qualified) |key| definition = sources.get(key);
        }
        if (definition == null) definition = sources.get(implementation);
        if (definition) |resolved| source = resolved;
    }
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        "Too few dummy arguments in the type-bound procedure specific",
        source.text,
    );
}

const DtioMode = struct {
    formatted: bool,
    write: bool,
};

fn dtioBindingMode(ctx: *context.Context, name: []const u8) ?DtioMode {
    if (ctx.dtio_specific_modes) |modes| {
        if (modes.get(name)) |info| return .{ .formatted = info.formatted, .write = info.write };
    }
    var it = ctx.known_host_derived_types.iterator();
    while (it.next()) |entry| {
        const info = entry.value_ptr.*;
        for (info.bindings) |binding| {
            if (!binding.is_generic) continue;
            const implementation = binding.implementation_name orelse continue;
            if (!std.ascii.eqlIgnoreCase(implementation, name)) continue;
            const interface_name = binding.interface_name orelse binding.name;
            var compact_buf: [64]u8 = undefined;
            var len: usize = 0;
            for (interface_name) |ch| {
                if (ch == 32 or ch == 9) continue;
                if (len >= compact_buf.len) break;
                compact_buf[len] = std.ascii.toLower(ch);
                len += 1;
            }
            const compact = compact_buf[0..len];
            const formatted = std.mem.eql(u8, compact, "write(formatted)") or std.mem.eql(u8, compact, "read(formatted)");
            const unformatted = std.mem.eql(u8, compact, "write(unformatted)") or std.mem.eql(u8, compact, "read(unformatted)");
            if (!formatted and !unformatted) continue;
            const write_mode = std.mem.startsWith(u8, compact, "write");
            return .{ .formatted = formatted, .write = write_mode };
        }
    }
    return null;
}

fn validateDtioSpecificDummies(ctx: *context.Context) !void {
    const mode = dtioBindingMode(ctx, ctx.unit.name) orelse return;
    if (ctx.unit.args.len < 2) return;
    const dtv_idx = symbols_mod.findSymbolIndex(ctx, ctx.unit.args[0]) orelse return;
    const dtv = ctx.symbols.items[dtv_idx];
    const passed_type_info = if (dtv.type_spec.derived_type_name) |type_name|
        ctx.known_host_derived_types.get(type_name)
    else
        null;
    if (!dtv.type_spec.polymorphic) {
        const non_extensible = if (passed_type_info) |info| info.sequence or info.bind_c else false;
        if (mode.formatted or !non_extensible) {
            return emitDtioArgumentDiagnostic(ctx, "The passed-object dummy argument must be of type CLASS");
        }
    }
    if (mode.write) {
        const intent = dummyIntentKind(ctx, ctx.unit.args[0]);
        if (intent != null and intent.? != .in) {
            return emitDtioArgumentDiagnostic(ctx, "The passed-object dummy argument must have INTENT IN");
        }
    }
    var name_idx: usize = 1;
    while (name_idx < ctx.unit.args.len and name_idx < 6) : (name_idx += 1) {
        const dummy_name = ctx.unit.args[name_idx];
        if (name_idx == 1) {
            const sym_idx = symbols_mod.findSymbolIndex(ctx, dummy_name) orelse continue;
            const sym = ctx.symbols.items[sym_idx];
            const kind = sym.type_spec.kind_value orelse 4;
            if (kind != 4) {
                return emitDtioArgumentDiagnostic(ctx, "The UNIT dummy argument must be of KIND = 4");
            }
        }
        if (mode.formatted and name_idx == 3) {
            const sym_idx = symbols_mod.findSymbolIndex(ctx, dummy_name) orelse continue;
            const sym = ctx.symbols.items[sym_idx];
            if (!isAssumedShapeArrayDummy(ctx, dummy_name, sym)) {
                return emitDtioArgumentDiagnostic(ctx, "The V_LIST dummy argument must be an ASSUMED SHAPE ARRAY");
            }
        }
    }
    if (mode.formatted) {
        if (passed_type_info) |info| {
            if (info.sequence or info.bind_c) {
                return emitDtioArgumentDiagnostic(ctx, "The passed-object type must be an extensible DERIVED type that is not extensible here");
            }
        }
    }
    if (ctx.unit.args.len >= 1) {
        const iomsg_name = ctx.unit.args[ctx.unit.args.len - 1];
        if (symbols_mod.findSymbolIndex(ctx, iomsg_name)) |sym_idx| {
            const sym = ctx.symbols.items[sym_idx];
            if (sym.loweredKind() == .character and sym.type_spec.char_len != null) {
                return emitDtioArgumentDiagnostic(ctx, "The IOMSG dummy argument must have assumed length");
            }
        }
    }
    const last_idx = ctx.unit.args.len - 2;
    const iostat_name = ctx.unit.args[last_idx];
    if (symbols_mod.findSymbolIndex(ctx, iostat_name)) |sym_idx| {
        const sym = ctx.symbols.items[sym_idx];
        const kind = sym.type_spec.kind_value orelse 4;
        if (kind != 4) {
            return emitDtioArgumentDiagnostic(ctx, "The IOSTAT dummy argument must be of KIND = 4");
        }
    }
}

fn isAssumedShapeArrayDummy(ctx: *context.Context, name: []const u8, sym: symbols.Symbol) bool {
    _ = name;
    if (sym.dims.len != 1) return false;
    const dim_expr = sym.dims[0];
    if (dim_expr.* == .dim_range) {
        return dim_expr.dim_range.assumed_shape or
            (dim_expr.dim_range.upper.* == .literal and dim_expr.dim_range.upper.literal.kind == .assumed_size);
    }
    _ = ctx;
    return false;
}

fn dummyIntentKind(ctx: *context.Context, name: []const u8) ?ast.IntentKind {
    for (ctx.unit.decls) |decl| {
        if (decl == .type_decl) {
            const intent = decl.type_decl.intent orelse continue;
            for (decl.type_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return intent;
            }
        }
    }
    return null;
}

fn emitDtioArgumentDiagnostic(ctx: *context.Context, message: []const u8) !void {
    ctx.setDiagnostic(
        if (ctx.unit.source.line == 0) 1 else ctx.unit.source.line,
        if (ctx.unit.source.column == 0) 1 else ctx.unit.source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        ctx.unit.source.text,
    );
    return error.DuplicateDeclaration;
}
