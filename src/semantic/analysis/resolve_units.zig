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
const bind_c_validation = @import("resolve_units_bind_c.zig");
const result_validation = @import("resolve_units_results.zig");
const derived_meta = @import("resolve_units_derived.zig");
const dtio = @import("resolve_units_dtio.zig");
const dummy_checks = @import("resolve_units_dummy_checks.zig");
const bind_entities = @import("resolve_specs/bind_entities.zig");
const decl_scan = @import("decl_scan.zig");
const generic_interface_ambiguity = @import("generic_interface_ambiguity.zig");
const duplicate_result_typing = @import("duplicate_result_typing.zig");
const generic_statements = @import("generic_statements.zig");
const scope = @import("../scope.zig");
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
                    .components = try derived_meta.buildDerivedComponentInfo(ctx, decl.derived_type_def),
                    .bindings = try derived_meta.buildDerivedBindingInfo(ctx, decl.derived_type_def, decl_source),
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
            markUseImportedDeclSymbols(ctx, decl, decl_idx);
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
        try dtio.validateDtioSpecificDummies(ctx);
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
            dummy_checks.rejectUntypedFunctionResultImplicitNone(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            dummy_checks.rejectPureDummyWithoutIntent(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error == null) {
            dummy_checks.rejectUndeclaredDummyWithImplicitNone(ctx) catch |err| {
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
            dummy_checks.rejectDummyDerivedTypeConflict(ctx) catch |err| {
                if (!ctx.usesExplicitDiagnosticBag()) return err;
                first_stmt_error = err;
            };
        }
        if (first_stmt_error) |err| return err;
        ctx.popScope();
    }
};

/// Declarations pulled in by a USE statement inside a contained procedure are
/// installed by the regular declaration pass. They stay associated with the
/// defining module rather than becoming local entities of the procedure.
fn markUseImportedDeclSymbols(ctx: *context.Context, decl: ast.Decl, decl_idx: usize) void {
    const host_owner = ctx.unit.owner_name orelse return;
    if (decl_idx >= ctx.unit.prelude_decl_count) return;
    if (decl_idx >= ctx.unit.decl_sources.len) return;
    const owner = ctx.unit.decl_sources[decl_idx].owner_name orelse return;
    if (std.ascii.eqlIgnoreCase(owner, host_owner)) return;
    switch (decl) {
        .type_decl => |type_decl| {
            for (type_decl.items) |item| markSymbolUseImported(ctx, item.name, owner);
        },
        .parameter => |parameter_decl| {
            for (parameter_decl.assigns) |assign| markSymbolUseImported(ctx, assign.name, owner);
        },
        .bind_entity => |bind_entity| {
            for (bind_entity.names) |name| markSymbolUseImported(ctx, name, owner);
        },
        else => {},
    }
}

fn markSymbolUseImported(ctx: *context.Context, name: []const u8, owner: []const u8) void {
    const idx = symbols_mod.findSymbolIndex(ctx, name) orelse return;
    const sym = &ctx.symbols.items[idx];
    sym.is_host_associated = true;
    sym.host_owner_name = owner;
}

fn shouldSkipMirroredHostDecl(ctx: *context.Context, decl: ast.Decl, decl_idx: usize) bool {
    if (ctx.unit.owner_name == null) return false;
    if (decl_idx >= ctx.unit.prelude_decl_count) return false;
    // Prelude declarations imported by a USE statement belong to another
    // module and must still be installed in this unit: only declarations
    // mirrored from the syntactic host are skipped here. Derived types keep
    // their own host-knowledge rule below.
    var use_imported = false;
    if (decl_idx < ctx.unit.decl_sources.len) {
        if (ctx.unit.decl_sources[decl_idx].owner_name) |prelude_owner| {
            use_imported = !std.ascii.eqlIgnoreCase(prelude_owner, ctx.unit.owner_name.?);
        }
    }
    return switch (decl) {
        .type_decl, .parameter, .bind_entity, .equivalence => !use_imported,
        .derived_type_def => |derived| blk: {
            if (hasLaterLocalDerivedTypeDecl(ctx, derived.name, decl_idx)) break :blk true;
            // A USE statement inside this very unit can shadow a host type of
            // the same name, so its imported definition must be registered.
            if (use_imported and imported_by_local_use(ctx, decl_idx, derived.name)) break :blk false;
            const host = symbols_mod.lookupKnownHostDerivedType(ctx, derived.name) orelse break :blk false;
            break :blk derived.private or !host.private;
        },
        else => false,
    };
}

/// True when the declaration at `decl_idx` comes from a USE statement written
/// inside this program unit (as opposed to one inherited from its host). Only
/// statement-level USE statements count here: contained units carry their
/// host's USE list in `use_imports`, but those association are host-associated.
fn imported_by_local_use(ctx: *context.Context, decl_idx: usize, name: []const u8) bool {
    if (decl_idx >= ctx.unit.decl_sources.len) return false;
    const owner = ctx.unit.decl_sources[decl_idx].owner_name orelse return false;
    for (ctx.unit.stmts) |stmt| {
        if (stmt.node != .use_stmt) continue;
        const use_stmt = stmt.node.use_stmt;
        if (use_stmt.module_nature == .intrinsic) continue;
        if (!std.ascii.eqlIgnoreCase(use_stmt.module_name, owner)) continue;
        if (!use_stmt.has_only) return true;
        for (use_stmt.only_items) |item| {
            if (std.ascii.eqlIgnoreCase(item.local_name, name) or
                std.ascii.eqlIgnoreCase(item.remote_name, name)) return true;
        }
    }
    return false;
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
        if (std.ascii.findIgnoreCase(decl_source.text, "function") == null) continue;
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

fn validateIntrinsicDeclarations(ctx: *context.Context) !void {
    var emitted = false;
    for (ctx.unit.decls, 0..) |decl, decl_idx| {
        if (decl_idx < ctx.unit.prelude_decl_count) continue;
        const source = if (decl_idx < ctx.unit.decl_sources.len) ctx.unit.decl_sources[decl_idx] else ast.DeclSource{};
        if (source.owner_name != null) continue;
        switch (decl) {
            .intrinsic => |intr| {
                for (intr.names) |name| {
                    if (ctx.f2008_std and std.ascii.eqlIgnoreCase(name, "rank")) {
                        emitIntrinsicDeclarationDiagnostic(ctx, source, name, "is new in Fortran 2018");
                        emitted = true;
                        continue;
                    }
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
