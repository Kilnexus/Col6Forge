const std = @import("std");
const Col6Forge = @import("Col6Forge");

const types = @import("types.zig");
const zig_api = Col6Forge.zig_api;

const ast = Col6Forge.ast;
const sema = Col6Forge.sema;

pub const format_name = "col6forge-module-interface";
pub const schema_version: u32 = 1;
pub const file_extension = ".c6mod";
const max_file_size = 64 * 1024 * 1024;

pub const CharacterLengthExport = enum {
    none,
    constant,
    assumed,
    deferred,
};

pub const TypeSpecExport = struct {
    declared_kind: ast.TypeKind,
    lowered_kind: ast.TypeKind,
    kind_value: ?i64 = null,
    char_len_kind: CharacterLengthExport = .none,
    char_len: ?usize = null,
    derived_type_name: ?[]const u8 = null,
    polymorphic: bool = false,
    assumed_type: bool = false,
};

pub const ConstValueKind = enum {
    integer,
    real,
    complex,
    logical,
    string,
};

pub const ConstValueExport = struct {
    kind: ConstValueKind,
    integer: ?i64 = null,
    real: ?f64 = null,
    imag: ?f64 = null,
    logical: ?bool = null,
    string: ?[]const u8 = null,
    is_double: bool = false,
};

pub const SymbolExportKind = enum {
    variable,
    parameter,
};

pub const SymbolExport = struct {
    name: []const u8,
    kind: SymbolExportKind,
    type_spec: TypeSpecExport,
    rank: usize = 0,
    storage: sema.StorageClass = .local,
    is_external: bool = false,
    is_intrinsic: bool = false,
    allocatable: bool = false,
    pointer: bool = false,
    target: bool = false,
    contiguous: bool = false,
    no_arg_check: bool = false,
    type_explicit: bool = false,
    const_value: ?ConstValueExport = null,
};

pub const DerivedComponentExport = struct {
    name: []const u8,
    type_spec: TypeSpecExport,
    rank: usize = 0,
    allocatable: bool = false,
    pointer: bool = false,
    target: bool = false,
    contiguous: bool = false,
};

pub const DerivedTypeExport = struct {
    name: []const u8,
    parent_name: ?[]const u8 = null,
    abstract: bool = false,
    sequence: bool = false,
    bind_c: bool = false,
    components: []const DerivedComponentExport = &.{},
};

pub const ModuleExport = struct {
    name: []const u8,
    symbols: []const SymbolExport = &.{},
    derived_types: []const DerivedTypeExport = &.{},
    procedures: []const sema.KnownProcedureSig = &.{},
};

pub const FileSchema = struct {
    format: []const u8,
    schema: u32,
    compiler_api: u32,
    producer: []const u8,
    module: ModuleExport,
    dependencies: []const []const u8 = &.{},
};

pub const LoadedModuleInterfaces = struct {
    module_preludes: []const Col6Forge.frontend.parser.KnownModulePrelude,
    function_types: []const sema.KnownFunctionType,
    procedure_sigs: []const sema.KnownProcedureSig,
    arenas: []const *std.heap.ArenaAllocator,

    pub fn takeArenas(self: *LoadedModuleInterfaces) []const *std.heap.ArenaAllocator {
        const owned = self.arenas;
        self.arenas = &.{};
        return owned;
    }

    pub fn deinit(self: *LoadedModuleInterfaces, allocator: std.mem.Allocator) void {
        if (self.module_preludes.len != 0) allocator.free(self.module_preludes);
        if (self.function_types.len != 0) allocator.free(self.function_types);
        if (self.procedure_sigs.len != 0) allocator.free(self.procedure_sigs);
        for (self.arenas) |arena| {
            arena.deinit();
            allocator.destroy(arena);
        }
        if (self.arenas.len != 0) allocator.free(self.arenas);
        self.* = undefined;
    }
};

pub fn buildPending(
    allocator: std.mem.Allocator,
    program: ast.Program,
    sem_program: sema.SemanticProgram,
) ![]types.PendingModuleInterface {
    var pending: std.ArrayList(types.PendingModuleInterface) = .empty;
    errdefer {
        for (pending.items) |item| {
            allocator.free(item.name);
            allocator.free(item.bytes);
        }
        pending.deinit(allocator);
    }

    for (program.units) |unit| {
        if (unit.kind != .module) continue;

        var scratch_arena = std.heap.ArenaAllocator.init(allocator);
        defer scratch_arena.deinit();
        const scratch = scratch_arena.allocator();
        const sem_unit = findSemanticUnit(sem_program, unit.name, .module) orelse return error.SemanticProgramMismatch;
        const schema = try buildSchema(scratch, program, unit, sem_unit);
        const bytes = try stringifySchema(allocator, schema);
        errdefer allocator.free(bytes);
        const name = try allocator.dupe(u8, unit.name);
        errdefer allocator.free(name);
        try pending.append(allocator, .{ .name = name, .bytes = bytes });
    }

    return pending.toOwnedSlice(allocator);
}

/// In-memory preludes built from the exported module schema. Compared with the
/// raw AST declarations of a module unit, the schema also carries entities the
/// module only re-exports (for example `use iso_fortran_env, only: wp => real64`
/// which becomes a public parameter of the module), so later source files can
/// import them by name.
pub fn buildPreludes(
    allocator: std.mem.Allocator,
    program: ast.Program,
    sem_program: sema.SemanticProgram,
) ![]Col6Forge.frontend.parser.KnownModulePrelude {
    var out: std.ArrayList(Col6Forge.frontend.parser.KnownModulePrelude) = .empty;
    errdefer out.deinit(allocator);
    for (program.units) |unit| {
        if (unit.kind != .module) continue;
        const sem_unit = findSemanticUnit(sem_program, unit.name, .module) orelse continue;
        const schema = try buildSchema(allocator, program, unit, sem_unit);
        const prelude = try rebuildPrelude(allocator, schema.module);
        try out.append(allocator, .{
            .name = try allocator.dupe(u8, unit.name),
            .prelude = prelude,
        });
    }
    return out.toOwnedSlice(allocator);
}

pub fn loadAll(
    allocator: std.mem.Allocator,
    search_dirs: []const []const u8,
) !LoadedModuleInterfaces {
    var preludes: std.ArrayList(Col6Forge.frontend.parser.KnownModulePrelude) = .empty;
    errdefer preludes.deinit(allocator);
    var function_types: std.ArrayList(sema.KnownFunctionType) = .empty;
    errdefer function_types.deinit(allocator);
    var procedure_sigs: std.ArrayList(sema.KnownProcedureSig) = .empty;
    errdefer procedure_sigs.deinit(allocator);
    var arenas: std.ArrayList(*std.heap.ArenaAllocator) = .empty;
    errdefer {
        for (arenas.items) |arena| {
            arena.deinit();
            allocator.destroy(arena);
        }
        arenas.deinit(allocator);
    }

    for (search_dirs) |search_dir| {
        var dir = openSearchDir(search_dir) catch |err| switch (err) {
            error.FileNotFound => continue,
            else => return err,
        };
        defer dir.close();
        var it = dir.raw.iterate();
        while (it.next(zig_api.defaultIo()) catch |err| return err) |entry| {
            if (entry.kind != .file or !std.ascii.endsWithIgnoreCase(entry.name, file_extension)) continue;
            const path = try std.fs.path.join(allocator, &.{ search_dir, entry.name });
            defer allocator.free(path);
            const loaded_file = try loadOne(allocator, path);
            var arena_transferred = false;
            defer if (!arena_transferred) {
                loaded_file.arena.deinit();
                allocator.destroy(loaded_file.arena);
            };
            const schema = loaded_file.schema;
            if (containsModule(preludes.items, schema.module.name)) {
                continue;
            }
            const prelude = try rebuildPrelude(loaded_file.arena.allocator(), schema.module);
            try preludes.append(allocator, .{ .name = schema.module.name, .prelude = prelude });
            for (schema.module.procedures) |stored_sig| {
                var sig = stored_sig;
                sig.definition_known_from_current_program = false;
                const qualified_name = try std.fmt.allocPrint(
                    loaded_file.arena.allocator(),
                    "{s}::{s}",
                    .{ schema.module.name, sig.name },
                );
                var qualified_sig = sig;
                qualified_sig.name = qualified_name;
                try procedure_sigs.append(allocator, qualified_sig);
                if (sig.kind == .function and sig.result_type_spec != null) {
                    try function_types.append(allocator, .{ .name = qualified_name, .type_spec = sig.result_type_spec.? });
                }
            }
            try arenas.append(allocator, loaded_file.arena);
            arena_transferred = true;
        }
    }

    return .{
        .module_preludes = try preludes.toOwnedSlice(allocator),
        .function_types = try function_types.toOwnedSlice(allocator),
        .procedure_sigs = try procedure_sigs.toOwnedSlice(allocator),
        .arenas = try arenas.toOwnedSlice(allocator),
    };
}

pub fn writeAllAtomically(
    allocator: std.mem.Allocator,
    output_dir: []const u8,
    pending: []const types.PendingModuleInterface,
) !void {
    try zig_api.cwd().makePath(output_dir);
    for (pending) |item| {
        const lower_name = try lowerDup(allocator, item.name);
        defer allocator.free(lower_name);
        const file_name = try std.fmt.allocPrint(allocator, "{s}{s}", .{ lower_name, file_extension });
        defer allocator.free(file_name);
        const path = try std.fs.path.join(allocator, &.{ output_dir, file_name });
        defer allocator.free(path);

        var output = try std.Io.Dir.cwd().createFileAtomic(zig_api.defaultIo(), path, .{ .replace = true });
        defer output.deinit(zig_api.defaultIo());
        var file = zig_api.File{ .raw = output.file };
        try file.writeAll(item.bytes);
        try output.replace(zig_api.defaultIo());
    }
}

fn buildSchema(
    allocator: std.mem.Allocator,
    program: ast.Program,
    module_unit: ast.ProgramUnit,
    sem_unit: sema.SemanticUnit,
) !FileSchema {
    var dependencies: std.ArrayList([]const u8) = .empty;
    for (module_unit.use_imports) |use_import| {
        if (!containsName(dependencies.items, use_import.module_name)) {
            try dependencies.append(allocator, use_import.module_name);
        }
    }

    var symbols: std.ArrayList(SymbolExport) = .empty;
    for (sem_unit.symbols) |symbol| {
        const kind: SymbolExportKind = switch (symbol.kind) {
            .variable => .variable,
            .parameter => .parameter,
            else => continue,
        };
        if (symbol.is_generated_temp or symbol.is_alias) continue;
        try symbols.append(allocator, .{
            .name = symbol.name,
            .kind = kind,
            .type_spec = exportTypeSpec(symbol.type_spec),
            .rank = symbol.dims.len,
            .storage = symbol.storage,
            .is_external = symbol.is_external,
            .is_intrinsic = symbol.is_intrinsic,
            .allocatable = symbol.is_allocatable,
            .pointer = symbol.is_pointer,
            .target = symbol.is_target,
            .contiguous = symbol.contiguous,
            .no_arg_check = symbol.no_arg_check,
            .type_explicit = symbol.type_explicit,
            .const_value = if (symbol.const_value) |value| exportConstValue(value) else null,
        });
    }

    var derived_types: std.ArrayList(DerivedTypeExport) = .empty;
    for (module_unit.decls) |decl_node| {
        if (decl_node != .derived_type_def) continue;
        try derived_types.append(allocator, try exportDerivedType(allocator, decl_node.derived_type_def));
    }

    var procedures: std.ArrayList(sema.KnownProcedureSig) = .empty;
    for (program.units) |unit| {
        if (unit.kind != .function and unit.kind != .subroutine) continue;
        if (unit.owner_name == null or !std.ascii.eqlIgnoreCase(unit.owner_name.?, module_unit.name)) continue;
        try appendProcedureIfMissing(&procedures, allocator, try knownProcedureFromUnit(allocator, unit));
    }
    for (module_unit.decls) |decl_node| {
        if (decl_node != .interface_block) continue;
        for (decl_node.interface_block.procedure_headers) |proc_header| {
            try appendProcedureIfMissing(
                &procedures,
                allocator,
                try knownProcedureFromInterface(allocator, module_unit, proc_header),
            );
        }
    }

    return .{
        .format = format_name,
        .schema = schema_version,
        .compiler_api = Col6Forge.api_version,
        .producer = Col6Forge.package_version,
        .module = .{
            .name = module_unit.name,
            .symbols = try symbols.toOwnedSlice(allocator),
            .derived_types = try derived_types.toOwnedSlice(allocator),
            .procedures = try procedures.toOwnedSlice(allocator),
        },
        .dependencies = try dependencies.toOwnedSlice(allocator),
    };
}

fn knownProcedureFromUnit(allocator: std.mem.Allocator, unit: ast.ProgramUnit) !sema.KnownProcedureSig {
    return .{
        .name = unit.name,
        .kind = unit.kind,
        .arg_count = unit.args.len,
        .alt_return_count = unit.alt_return_dummy_count,
        .args = try sema.inferProcedureArgSigs(allocator, unit),
        .pure = unit.pure,
        .elemental = unit.elemental,
        .is_pointer = sema.function_type.inferProcedureIsPointer(unit),
        .result_rank = if (unit.kind == .function) sema.function_type.inferFunctionResultRank(unit) else 0,
        .result_type_spec = if (unit.kind == .function) sema.inferFunctionTypeSpec(unit) else null,
        .result_shape_signature = if (unit.kind == .function) try sema.function_type.inferFunctionResultShapeSignature(allocator, unit) else &.{},
        .result_allocatable = if (unit.kind == .function) sema.function_type.inferFunctionResultAllocatable(unit) else false,
        .result_contiguous = if (unit.kind == .function) sema.function_type.inferFunctionResultContiguous(unit) else false,
        .result_procedure_pointer = if (unit.kind == .function) sema.function_type.inferFunctionResultIsProcedurePointer(unit) else false,
        .actual_requires_explicit_interface = true,
        .definition_known_from_current_program = false,
    };
}

fn knownProcedureFromInterface(
    allocator: std.mem.Allocator,
    module_unit: ast.ProgramUnit,
    proc_header: ast.InterfaceProcedure,
) !sema.KnownProcedureSig {
    const attrs = interfaceProcedureResultAttrs(proc_header);
    return .{
        .name = proc_header.name,
        .kind = proc_header.kind,
        .arg_count = proc_header.args.len,
        .alt_return_count = proc_header.alt_return_dummy_count,
        .args = try sema.api.inferInterfaceProcedureArgSigs(allocator, module_unit, proc_header),
        .pure = proc_header.pure,
        .elemental = proc_header.elemental,
        .is_pointer = attrs.pointer,
        .result_rank = if (proc_header.kind == .function) sema.api.interfaceProcedureResultRank(proc_header) else 0,
        .result_type_spec = if (proc_header.kind == .function) interfaceProcedureResultTypeSpec(module_unit, proc_header) else null,
        .result_shape_signature = &.{},
        .result_allocatable = if (proc_header.kind == .function) attrs.allocatable else false,
        .result_contiguous = if (proc_header.kind == .function) attrs.contiguous else false,
        .result_procedure_pointer = if (proc_header.kind == .function) attrs.procedure_pointer else false,
        .actual_requires_explicit_interface = true,
        .definition_known_from_current_program = false,
    };
}

const InterfaceResultAttrs = struct {
    pointer: bool = false,
    allocatable: bool = false,
    contiguous: bool = false,
    procedure_pointer: bool = false,
};

fn interfaceProcedureResultAttrs(proc_header: ast.InterfaceProcedure) InterfaceResultAttrs {
    var attrs: InterfaceResultAttrs = .{};
    const result_name = proc_header.result_name orelse proc_header.name;
    for (proc_header.decls) |decl_node| {
        switch (decl_node) {
            .type_decl => |type_decl| for (type_decl.items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                attrs.pointer = type_decl.pointer;
                attrs.allocatable = type_decl.allocatable;
                attrs.contiguous = type_decl.contiguous;
            },
            .procedure => |procedure_decl| for (procedure_decl.items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                attrs.pointer = procedure_decl.pointer;
                attrs.procedure_pointer = procedure_decl.pointer;
            },
            .dimension => |dimension_decl| for (dimension_decl.items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
                attrs.pointer = attrs.pointer or dimension_decl.pointer;
                attrs.allocatable = attrs.allocatable or dimension_decl.allocatable;
            },
            else => {},
        }
    }
    return attrs;
}

fn interfaceProcedureResultTypeSpec(
    module_unit: ast.ProgramUnit,
    proc_header: ast.InterfaceProcedure,
) ?sema.TypeSpec {
    const result_name = proc_header.result_name orelse proc_header.name;
    for (proc_header.decls) |decl_node| {
        if (decl_node != .type_decl) continue;
        for (decl_node.type_decl.items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.name, result_name)) continue;
            return applyDeclaratorCharLen(typeSpecFromTypeDecl(decl_node.type_decl), item);
        }
    }
    if (proc_header.type_spec) |proc_type| return typeSpecFromProcedureType(proc_type);
    for (module_unit.decls) |decl_node| {
        if (decl_node != .implicit) continue;
        if (result_name.len == 0) break;
        const first = std.ascii.toUpper(result_name[0]);
        for (decl_node.implicit.rules) |rule| {
            if (first < std.ascii.toUpper(rule.start) or first > std.ascii.toUpper(rule.end)) continue;
            return typeSpecFromImplicitRule(rule);
        }
    }
    if (result_name.len != 0) {
        const first = std.ascii.toUpper(result_name[0]);
        if (first >= 'I' and first <= 'N') return sema.TypeSpec.fromResolvedKind(.integer, .integer, null);
    }
    return sema.TypeSpec.fromResolvedKind(.real, .real, null);
}

fn typeSpecFromTypeDecl(type_decl: ast.TypeDecl) sema.TypeSpec {
    return typeSpecFromDecl(type_decl);
}

fn typeSpecFromProcedureType(proc_type: ast.ProcedureTypeSpec) sema.TypeSpec {
    return typeSpecFromDecl(proc_type);
}

fn typeSpecFromDecl(decl: anytype) sema.TypeSpec {
    var spec = typeSpecFromKindAndSelector(decl.type_kind, decl.kind_selector);
    if (decl.type_kind == .derived) {
        spec = if (decl.derived_type_name) |name|
            sema.TypeSpec.fromDerived(name)
        else
            sema.TypeSpec.fromKind(.derived);
    }
    return spec.withPolymorphic(decl.polymorphic).withAssumedType(decl.assumed_type);
}

fn typeSpecFromImplicitRule(rule: ast.ImplicitRule) sema.TypeSpec {
    var spec = typeSpecFromKindAndSelector(rule.type_kind, rule.kind_selector);
    if (rule.type_kind == .derived) {
        spec = if (rule.derived_type_name) |name|
            sema.TypeSpec.fromDerived(name)
        else
            sema.TypeSpec.fromKind(.derived);
    }
    return spec.withPolymorphic(rule.polymorphic);
}

fn typeSpecFromKindAndSelector(kind: ast.TypeKind, selector: ?*ast.Expr) sema.TypeSpec {
    const kind_value = if (selector) |expr| integerLiteralValue(expr) else null;
    const lowered = switch (kind) {
        .real => if (kind_value != null and kind_value.? >= 8) ast.TypeKind.double_precision else .real,
        .complex => if (kind_value != null and kind_value.? >= 16) ast.TypeKind.complex_double else .complex,
        else => kind,
    };
    return sema.TypeSpec.fromResolvedKind(kind, lowered, kind_value);
}

fn integerLiteralValue(expr: *ast.Expr) ?i64 {
    if (expr.* != .literal or expr.literal.kind != .integer) return null;
    return std.fmt.parseInt(i64, expr.literal.text, 10) catch null;
}

fn appendProcedureIfMissing(
    procedures: *std.ArrayList(sema.KnownProcedureSig),
    allocator: std.mem.Allocator,
    sig: sema.KnownProcedureSig,
) !void {
    for (procedures.items) |existing| {
        if (std.ascii.eqlIgnoreCase(existing.name, sig.name)) return;
    }
    try procedures.append(allocator, sig);
}

fn exportDerivedType(allocator: std.mem.Allocator, derived: ast.DerivedTypeDef) !DerivedTypeExport {
    var components: std.ArrayList(DerivedComponentExport) = .empty;
    for (derived.components) |component_decl| {
        for (component_decl.items) |item| {
            try components.append(allocator, .{
                .name = item.name,
                .type_spec = exportTypeSpec(applyDeclaratorCharLen(typeSpecFromTypeDecl(component_decl), item)),
                .rank = item.dims.len,
                .allocatable = component_decl.allocatable,
                .pointer = component_decl.pointer,
                .target = component_decl.target,
                .contiguous = component_decl.contiguous,
            });
        }
    }
    return .{
        .name = derived.name,
        .parent_name = derived.parent_name,
        .abstract = derived.abstract,
        .sequence = derived.sequence,
        .bind_c = derived.bind_c,
        .components = try components.toOwnedSlice(allocator),
    };
}

fn exportTypeSpec(spec: sema.TypeSpec) TypeSpecExport {
    return copyTypeSpec(TypeSpecExport, spec);
}

fn copyTypeSpec(comptime Result: type, spec: anytype) Result {
    return .{
        .declared_kind = spec.declared_kind,
        .lowered_kind = spec.lowered_kind,
        .kind_value = spec.kind_value,
        .char_len_kind = switch (spec.char_len_kind) {
            .none => .none,
            .constant => .constant,
            .assumed => .assumed,
            .deferred => .deferred,
        },
        .char_len = spec.char_len,
        .derived_type_name = spec.derived_type_name,
        .polymorphic = spec.polymorphic,
        .assumed_type = spec.assumed_type,
    };
}

fn exportConstValue(value: sema.ConstValue) ConstValueExport {
    return switch (value) {
        .integer => |integer| .{ .kind = .integer, .integer = integer },
        .real => |real| .{ .kind = .real, .real = real.value, .is_double = real.is_double },
        .complex => |complex| .{
            .kind = .complex,
            .real = complex.real,
            .imag = complex.imag,
            .is_double = complex.is_double,
        },
        .logical => |logical| .{ .kind = .logical, .logical = logical },
        .string => |string| .{ .kind = .string, .string = string },
    };
}

fn rebuildPrelude(allocator: std.mem.Allocator, module: ModuleExport) !Col6Forge.frontend.parser.ModulePrelude {
    var decls: std.ArrayList(ast.Decl) = .empty;
    var sources: std.ArrayList(ast.DeclSource) = .empty;
    const ancestry = try allocator.alloc([]const u8, 1);
    ancestry[0] = module.name;

    for (module.derived_types) |derived| {
        try decls.append(allocator, .{ .derived_type_def = try rebuildDerivedType(allocator, derived) });
        try sources.append(allocator, .{ .owner_name = module.name });
    }
    for (module.symbols) |symbol| {
        try decls.append(allocator, .{ .type_decl = try rebuildSymbolDecl(allocator, symbol) });
        try sources.append(allocator, .{ .owner_name = module.name });
    }
    for (module.procedures) |sig| {
        const items = try allocator.alloc(ast.Declarator, 1);
        items[0] = .{ .name = sig.name, .dims = &.{}, .char_len = null };
        const interface: ast.ProcedureInterface = if (sig.kind == .function and sig.result_type_spec != null)
            .{ .type_spec = procedureTypeSpec(sig.result_type_spec.?) }
        else
            .none;
        try decls.append(allocator, .{ .procedure = .{ .interface = interface, .items = items } });
        try sources.append(allocator, .{ .owner_name = module.name });
    }

    return .{
        .decls = try decls.toOwnedSlice(allocator),
        .decl_sources = try sources.toOwnedSlice(allocator),
        .ancestor_module_names = ancestry,
    };
}

fn rebuildDerivedType(allocator: std.mem.Allocator, stored: DerivedTypeExport) !ast.DerivedTypeDef {
    const components = try allocator.alloc(ast.TypeDecl, stored.components.len);
    for (stored.components, 0..) |component, idx| {
        const items = try allocator.alloc(ast.Declarator, 1);
        items[0] = .{
            .name = component.name,
            .dims = try makeRankDims(allocator, component.rank),
            .char_len = try makeCharLenExpr(allocator, component.type_spec),
            .char_len_deferred = component.type_spec.char_len_kind == .deferred,
        };
        components[idx] = .{
            .type_kind = astKindForTypeSpec(component.type_spec),
            .kind_selector = try makeKindSelector(allocator, component.type_spec),
            .derived_type_name = component.type_spec.derived_type_name,
            .polymorphic = component.type_spec.polymorphic,
            .assumed_type = component.type_spec.assumed_type,
            .items = items,
            .allocatable = component.allocatable,
            .pointer = component.pointer,
            .target = component.target,
            .contiguous = component.contiguous,
        };
    }
    return .{
        .name = stored.name,
        .parent_name = stored.parent_name,
        .abstract = stored.abstract,
        .sequence = stored.sequence,
        .bind_c = stored.bind_c,
        .components = components,
    };
}

fn rebuildSymbolDecl(allocator: std.mem.Allocator, symbol: SymbolExport) !ast.TypeDecl {
    const items = try allocator.alloc(ast.Declarator, 1);
    items[0] = .{
        .name = symbol.name,
        .dims = try makeRankDims(allocator, symbol.rank),
        .char_len = try makeCharLenExpr(allocator, symbol.type_spec),
        .char_len_deferred = symbol.type_spec.char_len_kind == .deferred,
        .no_arg_check = symbol.no_arg_check,
        .init = if (symbol.const_value) |value| try constExpr(allocator, value) else null,
    };
    return .{
        .type_kind = astKindForTypeSpec(symbol.type_spec),
        .kind_selector = try makeKindSelector(allocator, symbol.type_spec),
        .derived_type_name = symbol.type_spec.derived_type_name,
        .polymorphic = symbol.type_spec.polymorphic,
        .assumed_type = symbol.type_spec.assumed_type,
        .items = items,
        .parameter = symbol.kind == .parameter,
        .allocatable = symbol.allocatable,
        .pointer = symbol.pointer,
        .target = symbol.target,
        .external = symbol.is_external,
        .contiguous = symbol.contiguous,
    };
}

fn procedureTypeSpec(spec: sema.TypeSpec) ast.ProcedureTypeSpec {
    return .{
        .type_kind = if (spec.kind_value == null and spec.declared_kind != spec.lowered_kind) spec.lowered_kind else spec.declared_kind,
        .kind_selector = null,
        .derived_type_name = spec.derived_type_name,
        .polymorphic = spec.polymorphic,
        .assumed_type = spec.assumed_type,
    };
}

fn astKindForTypeSpec(spec: TypeSpecExport) ast.TypeKind {
    return if (spec.kind_value == null and spec.declared_kind != spec.lowered_kind)
        spec.lowered_kind
    else
        spec.declared_kind;
}

fn makeKindSelector(allocator: std.mem.Allocator, spec: TypeSpecExport) !?*ast.Expr {
    const value = spec.kind_value orelse return null;
    return try integerExpr(allocator, value);
}

fn makeCharLenExpr(allocator: std.mem.Allocator, spec: TypeSpecExport) !?*ast.Expr {
    if (spec.lowered_kind != .character) return null;
    return switch (spec.char_len_kind) {
        .none, .deferred => null,
        .constant => if (spec.char_len) |len| try integerExpr(allocator, @intCast(len)) else null,
        .assumed => try literalExpr(allocator, .assumed_size, "*"),
    };
}

fn makeRankDims(allocator: std.mem.Allocator, rank: usize) ![]*ast.Expr {
    const dims = try allocator.alloc(*ast.Expr, rank);
    for (dims) |*dim| dim.* = try integerExpr(allocator, 1);
    return dims;
}

fn constExpr(allocator: std.mem.Allocator, value: ConstValueExport) !*ast.Expr {
    return switch (value.kind) {
        .integer => try integerExpr(allocator, value.integer orelse return error.InvalidModuleInterface),
        .real => try realExpr(allocator, value.real orelse return error.InvalidModuleInterface, value.is_double),
        .complex => blk: {
            const expr = try allocator.create(ast.Expr);
            expr.* = .{ .complex_literal = .{
                .real = try realExpr(allocator, value.real orelse return error.InvalidModuleInterface, value.is_double),
                .imag = try realExpr(allocator, value.imag orelse return error.InvalidModuleInterface, value.is_double),
            } };
            break :blk expr;
        },
        .logical => try literalExpr(allocator, .logical, if (value.logical orelse return error.InvalidModuleInterface) ".TRUE." else ".FALSE."),
        .string => try stringExpr(allocator, value.string orelse return error.InvalidModuleInterface),
    };
}

fn integerExpr(allocator: std.mem.Allocator, value: i64) !*ast.Expr {
    return literalExpr(allocator, .integer, try std.fmt.allocPrint(allocator, "{d}", .{value}));
}

fn realExpr(allocator: std.mem.Allocator, value: f64, is_double: bool) !*ast.Expr {
    const text = try std.fmt.allocPrint(allocator, "{e}", .{value});
    if (is_double) {
        for (text) |*ch| {
            if (ch.* == 'e') ch.* = 'd';
        }
    }
    return literalExpr(allocator, .real, text);
}

fn stringExpr(allocator: std.mem.Allocator, value: []const u8) !*ast.Expr {
    var text: std.ArrayList(u8) = .empty;
    try text.append(allocator, '\'');
    for (value) |ch| {
        try text.append(allocator, ch);
        if (ch == '\'') try text.append(allocator, '\'');
    }
    try text.append(allocator, '\'');
    return literalExpr(allocator, .string, try text.toOwnedSlice(allocator));
}

fn literalExpr(allocator: std.mem.Allocator, kind: ast.LiteralKind, text: []const u8) !*ast.Expr {
    const expr = try allocator.create(ast.Expr);
    expr.* = .{ .literal = .{ .kind = kind, .text = text } };
    return expr;
}

fn applyDeclaratorCharLen(spec: sema.TypeSpec, item: ast.Declarator) sema.TypeSpec {
    if (spec.lowered_kind != .character) return spec;
    if (item.char_len_deferred) return spec.withCharacterLength(.deferred, null);
    const len_expr = item.char_len orelse return spec;
    if (len_expr.* != .literal) return spec;
    return switch (len_expr.literal.kind) {
        .integer => spec.withCharacterLength(.constant, std.fmt.parseInt(usize, len_expr.literal.text, 10) catch return spec),
        .assumed_size => spec.withCharacterLength(.assumed, null),
        else => spec,
    };
}

fn stringifySchema(allocator: std.mem.Allocator, schema: FileSchema) ![]const u8 {
    var out: std.Io.Writer.Allocating = .init(allocator);
    defer out.deinit();
    try std.json.Stringify.value(schema, .{ .whitespace = .indent_2 }, &out.writer);
    try out.writer.writeByte('\n');
    try out.writer.flush();
    return allocator.dupe(u8, out.writer.buffered());
}

const LoadedFile = struct {
    arena: *std.heap.ArenaAllocator,
    schema: *const FileSchema,
};

fn loadOne(allocator: std.mem.Allocator, path: []const u8) !LoadedFile {
    const data = try zig_api.cwd().readFileAlloc(allocator, path, max_file_size);
    defer allocator.free(data);
    const arena = try allocator.create(std.heap.ArenaAllocator);
    errdefer allocator.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const parsed = try std.json.parseFromSliceLeaky(FileSchema, arena.allocator(), data, .{
        .allocate = .alloc_always,
        .ignore_unknown_fields = false,
    });
    try validateSchema(parsed);
    const schema = try arena.allocator().create(FileSchema);
    schema.* = parsed;
    return .{ .arena = arena, .schema = schema };
}

fn validateSchema(schema: FileSchema) !void {
    if (!std.mem.eql(u8, schema.format, format_name)) return error.InvalidModuleInterfaceFormat;
    if (schema.schema != schema_version) return error.ModuleInterfaceSchemaMismatch;
    if (schema.compiler_api != Col6Forge.api_version) return error.ModuleInterfaceCompilerMismatch;
    if (schema.module.name.len == 0) return error.InvalidModuleInterface;
}

fn openSearchDir(path: []const u8) !zig_api.Dir {
    return if (std.fs.path.isAbsolute(path))
        zig_api.openDirAbsolute(path, .{ .iterate = true })
    else
        zig_api.cwd().openDir(path, .{ .iterate = true });
}

fn findSemanticUnit(
    program: sema.SemanticProgram,
    name: []const u8,
    kind: ast.ProgramUnitKind,
) ?sema.SemanticUnit {
    for (program.units) |unit| {
        if (unit.kind == kind and std.ascii.eqlIgnoreCase(unit.name, name)) return unit;
    }
    return null;
}

fn containsModule(
    preludes: []const Col6Forge.frontend.parser.KnownModulePrelude,
    name: []const u8,
) bool {
    for (preludes) |prelude| {
        if (std.ascii.eqlIgnoreCase(prelude.name, name)) return true;
    }
    return false;
}

fn containsName(names: []const []const u8, needle: []const u8) bool {
    for (names) |name| if (std.ascii.eqlIgnoreCase(name, needle)) return true;
    return false;
}

fn lowerDup(allocator: std.mem.Allocator, text: []const u8) ![]u8 {
    const owned = try allocator.dupe(u8, text);
    for (owned) |*ch| ch.* = std.ascii.toLower(ch.*);
    return owned;
}

test "module interface rejects schema mismatch" {
    const testing = std.testing;
    const json =
        \\{
        \\  "format": "col6forge-module-interface",
        \\  "schema": 999,
        \\  "compiler_api": 1,
        \\  "producer": "test",
        \\  "module": { "name": "m", "symbols": [], "derived_types": [], "procedures": [] },
        \\  "dependencies": []
        \\}
    ;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const parsed = try std.json.parseFromSliceLeaky(FileSchema, arena.allocator(), json, .{ .allocate = .alloc_always });
    try testing.expectError(error.ModuleInterfaceSchemaMismatch, validateSchema(parsed));
}

test "module interface semantic round trip" {
    const testing = std.testing;
    const allocator = testing.allocator;
    const source =
        "module defs\n" ++
        "  integer, parameter :: n = 3\n" ++
        "  real :: scale\n" ++
        "  type :: pair\n" ++
        "    integer :: left\n" ++
        "    real :: right\n" ++
        "  end type pair\n" ++
        "contains\n" ++
        "  integer function twice(x)\n" ++
        "    integer :: x\n" ++
        "    twice = x * 2\n" ++
        "  end function twice\n" ++
        "end module defs\n";

    const lines = try Col6Forge.frontend.normalizeFreeForm(allocator, source);
    defer Col6Forge.frontend.freeSourceFormLines(allocator, lines);
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try Col6Forge.parseProgram(arena.allocator(), lines);
    const sem_program = try Col6Forge.analyzeProgram(arena.allocator(), program);

    const pending = try buildPending(allocator, program, sem_program);
    defer {
        for (pending) |item| {
            allocator.free(item.name);
            allocator.free(item.bytes);
        }
        allocator.free(pending);
    }
    try testing.expectEqual(@as(usize, 1), pending.len);

    var tmp = testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    const output_dir = try tmp.dir.realPathFileAlloc(testing.io, ".", allocator);
    defer allocator.free(output_dir);
    try writeAllAtomically(allocator, output_dir, pending);

    const dirs = [_][]const u8{output_dir};
    var loaded = try loadAll(allocator, &dirs);
    const transferred_arenas = loaded.takeArenas();
    defer {
        loaded.deinit(allocator);
        for (transferred_arenas) |owned_arena| {
            owned_arena.deinit();
            allocator.destroy(owned_arena);
        }
        allocator.free(transferred_arenas);
    }
    try testing.expectEqual(@as(usize, 1), loaded.module_preludes.len);
    try testing.expectEqualStrings("defs", loaded.module_preludes[0].name);
    try testing.expect(loaded.module_preludes[0].prelude.decls.len >= 3);
    var saw_parameter = false;
    var saw_derived = false;
    for (loaded.module_preludes[0].prelude.decls) |decl_node| {
        if (decl_node == .type_decl and decl_node.type_decl.parameter) saw_parameter = true;
        if (decl_node == .derived_type_def and std.ascii.eqlIgnoreCase(decl_node.derived_type_def.name, "pair")) {
            saw_derived = decl_node.derived_type_def.components.len == 2;
        }
    }
    try testing.expect(saw_parameter);
    try testing.expect(saw_derived);
    try testing.expectEqual(@as(usize, 1), loaded.procedure_sigs.len);
    try testing.expectEqualStrings("defs::twice", loaded.procedure_sigs[0].name);
    try testing.expectEqual(@as(usize, 1), loaded.function_types.len);
    try testing.expectEqual(ast.TypeKind.integer, loaded.function_types[0].type_spec.lowered_kind);
    try testing.expectEqual(@as(usize, 1), transferred_arenas.len);
}
