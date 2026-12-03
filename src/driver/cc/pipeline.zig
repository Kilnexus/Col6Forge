const std = @import("std");
const Col6Forge = @import("Col6Forge");
const types = @import("types.zig");
const paths = @import("paths.zig");
const module_interface = @import("module_interface.zig");
const pipeline_error = @import("../shared/pipeline_error.zig");
const zig_api = Col6Forge.zig_api;

pub fn collectFortranKnownSymbols(
    allocator: std.mem.Allocator,
    fortran_inputs: []const []const u8,
) !types.KnownFortranSymbols {
    return collectFortranKnownSymbolsWithModules(allocator, fortran_inputs, &.{});
}

pub fn collectFortranKnownSymbolsWithModules(
    allocator: std.mem.Allocator,
    fortran_inputs: []const []const u8,
    module_search_dirs: []const []const u8,
) !types.KnownFortranSymbols {
    var function_types: std.ArrayList(Col6Forge.sema.KnownFunctionType) = .empty;
    errdefer {
        for (function_types.items) |entry| allocator.free(entry.name);
        function_types.deinit(allocator);
    }

    var procedure_sigs: std.ArrayList(Col6Forge.sema.KnownProcedureSig) = .empty;
    errdefer {
        for (procedure_sigs.items) |entry| allocator.free(entry.name);
        procedure_sigs.deinit(allocator);
    }

    var module_preludes: std.ArrayList(Col6Forge.frontend.parser.KnownModulePrelude) = .empty;
    errdefer module_preludes.deinit(allocator);
    var module_arenas: std.ArrayList(*std.heap.ArenaAllocator) = .empty;
    errdefer {
        for (module_arenas.items) |arena| {
            arena.deinit();
            allocator.destroy(arena);
        }
        module_arenas.deinit(allocator);
    }
    var module_interfaces: std.ArrayList(types.PendingModuleInterface) = .empty;
    errdefer {
        for (module_interfaces.items) |interface| {
            allocator.free(interface.name);
            allocator.free(interface.bytes);
        }
        module_interfaces.deinit(allocator);
    }

    var loaded = try module_interface.loadAll(allocator, module_search_dirs);
    defer loaded.deinit(allocator);
    for (loaded.function_types) |entry| {
        try upsertKnownFunctionType(allocator, &function_types, entry.name, entry.type_spec);
    }
    for (loaded.procedure_sigs) |entry| {
        try upsertKnownProcedureSig(allocator, &procedure_sigs, entry);
    }
    try module_preludes.appendSlice(allocator, loaded.module_preludes);
    try module_arenas.appendSlice(allocator, loaded.arenas);
    const transferred_arenas = loaded.takeArenas();
    if (transferred_arenas.len != 0) allocator.free(transferred_arenas);

    const max_size = 64 * 1024 * 1024;
    const input_order = try moduleDependencyOrder(allocator, fortran_inputs);
    defer allocator.free(input_order);
    for (input_order) |input_idx| {
        const input_path = fortran_inputs[input_idx];
        const arena = try allocator.create(std.heap.ArenaAllocator);
        arena.* = std.heap.ArenaAllocator.init(allocator);
        module_arenas.append(allocator, arena) catch |err| {
            arena.deinit();
            allocator.destroy(arena);
            return err;
        };
        const scratch = arena.allocator();
        const contents = zig_api.cwd().readFileAlloc(scratch, input_path, max_size) catch continue;
        const logical_lines = Col6Forge.frontend.normalizeSourcePath(.auto, scratch, input_path, contents, false) catch continue;
        var parse_diag_bag = Col6Forge.frontend.parser.diagnostic.Bag.init(scratch);
        defer parse_diag_bag.deinit();
        const program = Col6Forge.frontend.parser.parseProgramWithKnownModulesAndDiagnostics(
            scratch,
            logical_lines,
            module_preludes.items,
            &parse_diag_bag,
        ) catch continue;
        for (program.units) |unit| {
            // Procedures nested in another program unit (module procedures and
            // contained procedures of programs/subroutines) are only visible
            // through their host. Register them under the qualified
            // "owner::name" key so their bare names cannot leak into other
            // program units that declare the same name locally.
            const qualified_proc_name: []const u8 = if (unit.owner_name) |owner_name|
                try std.fmt.allocPrint(scratch, "{s}::{s}", .{ owner_name, unit.name })
            else
                unit.name;
            if (unit.kind == .function) {
                const fn_spec = Col6Forge.sema.inferFunctionTypeSpec(unit);
                try upsertKnownFunctionType(allocator, &function_types, qualified_proc_name, fn_spec);
            }
            if (unit.kind == .function or unit.kind == .subroutine) {
                const arg_sigs = try Col6Forge.sema.inferProcedureArgSigs(scratch, unit);
                try upsertKnownProcedureSig(allocator, &procedure_sigs, .{
                    .name = qualified_proc_name,
                    .kind = unit.kind,
                    .arg_count = unit.args.len,
                    .alt_return_count = unit.alt_return_dummy_count,
                    .args = arg_sigs,
                    .pure = unit.pure,
                    .elemental = unit.elemental,
                    .is_pointer = Col6Forge.sema.function_type.inferProcedureIsPointer(unit),
                    .result_rank = if (unit.kind == .function) Col6Forge.sema.function_type.inferFunctionResultRank(unit) else 0,
                    .result_type_spec = if (unit.kind == .function) Col6Forge.sema.inferFunctionTypeSpec(unit) else null,
                    .result_shape_signature = if (unit.kind == .function) try Col6Forge.sema.function_type.inferFunctionResultShapeSignature(scratch, unit) else &.{},
                    .result_allocatable = if (unit.kind == .function) Col6Forge.sema.function_type.inferFunctionResultAllocatable(unit) else false,
                    .result_contiguous = if (unit.kind == .function) Col6Forge.sema.function_type.inferFunctionResultContiguous(unit) else false,
                    .result_procedure_pointer = if (unit.kind == .function) Col6Forge.sema.function_type.inferFunctionResultIsProcedurePointer(unit) else false,
                    .actual_requires_explicit_interface = unit.owner_name != null,
                    .definition_known_from_current_program = true,
                });
            }
        }
        if (Col6Forge.sema.analyzeProgramWithKnown(
            scratch,
            program,
            function_types.items,
            procedure_sigs.items,
        )) |sem_program| {
            const built = try module_interface.buildPending(allocator, program, sem_program);
            defer if (built.len != 0) allocator.free(built);
            module_interfaces.appendSlice(allocator, built) catch |err| {
                for (built) |interface| {
                    allocator.free(interface.name);
                    allocator.free(interface.bytes);
                }
                return err;
            };

            // Publish the analyzed module interface (including entities the
            // module only re-exports) to later source files in this invocation.
            const module_arena = try allocator.create(std.heap.ArenaAllocator);
            module_arena.* = std.heap.ArenaAllocator.init(allocator);
            module_arenas.append(allocator, module_arena) catch |err| {
                module_arena.deinit();
                allocator.destroy(module_arena);
                return err;
            };
            if (module_interface.buildPreludes(module_arena.allocator(), program, sem_program)) |enriched| {
                for (enriched) |prelude_entry| {
                    try upsertModulePrelude(allocator, &module_preludes, prelude_entry);
                }
            } else |_| {
                try appendRawModulePreludes(allocator, &module_preludes, program);
            }
        } else |_| {
            try appendRawModulePreludes(allocator, &module_preludes, program);
        }
    }

    return .{
        .function_types = try function_types.toOwnedSlice(allocator),
        .procedure_sigs = try procedure_sigs.toOwnedSlice(allocator),
        .module_preludes = try module_preludes.toOwnedSlice(allocator),
        .module_arenas = try module_arenas.toOwnedSlice(allocator),
        .module_interfaces = try module_interfaces.toOwnedSlice(allocator),
    };
}

fn upsertModulePrelude(
    allocator: std.mem.Allocator,
    module_preludes: *std.ArrayList(Col6Forge.frontend.parser.KnownModulePrelude),
    entry: Col6Forge.frontend.parser.KnownModulePrelude,
) !void {
    for (module_preludes.items, 0..) |existing, idx| {
        if (std.ascii.eqlIgnoreCase(existing.name, entry.name)) {
            module_preludes.items[idx] = entry;
            return;
        }
    }
    try module_preludes.append(allocator, entry);
}

/// Parse-level fallback used when semantic analysis of a file failed: expose
/// the module's raw AST declarations so later files can still be parsed.
fn appendRawModulePreludes(
    allocator: std.mem.Allocator,
    module_preludes: *std.ArrayList(Col6Forge.frontend.parser.KnownModulePrelude),
    program: Col6Forge.ast.Program,
) !void {
    for (program.units) |unit| {
        if (unit.kind != .module) continue;
        try upsertModulePrelude(allocator, module_preludes, .{
            .name = unit.name,
            .prelude = .{
                .decls = unit.decls,
                .decl_sources = unit.decl_sources,
                .access = unit.module_access,
                .ancestor_module_names = unit.ancestor_module_names,
            },
        });
    }
}

fn moduleDependencyOrder(allocator: std.mem.Allocator, fortran_inputs: []const []const u8) ![]usize {
    var module_owners = std.StringHashMap(usize).init(allocator);
    defer {
        var keys = module_owners.keyIterator();
        while (keys.next()) |key| allocator.free(key.*);
        module_owners.deinit();
    }
    const uses_by_file = try allocator.alloc(std.ArrayList([]const u8), fortran_inputs.len);
    defer {
        for (uses_by_file) |*uses| {
            for (uses.items) |name| allocator.free(name);
            uses.deinit(allocator);
        }
        allocator.free(uses_by_file);
    }
    for (uses_by_file) |*uses| uses.* = .empty;

    const max_size = 64 * 1024 * 1024;
    for (fortran_inputs, 0..) |input_path, input_idx| {
        var arena = std.heap.ArenaAllocator.init(allocator);
        defer arena.deinit();
        const scratch = arena.allocator();
        const contents = zig_api.cwd().readFileAlloc(scratch, input_path, max_size) catch continue;
        const logical_lines = Col6Forge.frontend.normalizeSourcePath(.auto, scratch, input_path, contents, false) catch continue;
        const program = Col6Forge.parseProgram(scratch, logical_lines) catch continue;
        for (program.units) |unit| {
            if (unit.kind != .module) continue;
            const module_name = try lowerDup(allocator, unit.name);
            if (module_owners.contains(module_name)) {
                allocator.free(module_name);
                return error.DuplicateModuleDefinition;
            }
            try module_owners.put(module_name, input_idx);
            for (unit.use_imports) |use_import| {
                try uses_by_file[input_idx].append(allocator, try lowerDup(allocator, use_import.module_name));
            }
        }
    }

    const deps = try allocator.alloc(std.ArrayList(usize), fortran_inputs.len);
    defer {
        for (deps) |*file_deps| file_deps.deinit(allocator);
        allocator.free(deps);
    }
    for (deps) |*file_deps| file_deps.* = .empty;
    for (uses_by_file, 0..) |uses, input_idx| {
        for (uses.items) |module_name| {
            const owner_idx = module_owners.get(module_name) orelse continue;
            if (owner_idx == input_idx or containsIndex(deps[input_idx].items, owner_idx)) continue;
            try deps[input_idx].append(allocator, owner_idx);
        }
    }

    const completed = try allocator.alloc(bool, fortran_inputs.len);
    defer allocator.free(completed);
    @memset(completed, false);
    var order: std.ArrayList(usize) = .empty;
    errdefer order.deinit(allocator);
    // ponytail: O(n²) file ordering; use reverse adjacency if project-scale input makes this measurable.
    while (order.items.len < fortran_inputs.len) {
        var progressed = false;
        for (fortran_inputs, 0..) |_, input_idx| {
            if (completed[input_idx] or !dependenciesComplete(deps[input_idx].items, completed)) continue;
            completed[input_idx] = true;
            try order.append(allocator, input_idx);
            progressed = true;
        }
        if (!progressed) return error.ModuleDependencyCycle;
    }
    return order.toOwnedSlice(allocator);
}

fn lowerDup(allocator: std.mem.Allocator, text: []const u8) ![]u8 {
    const owned = try allocator.dupe(u8, text);
    for (owned) |*ch| ch.* = std.ascii.toLower(ch.*);
    return owned;
}

fn containsIndex(items: []const usize, needle: usize) bool {
    for (items) |item| if (item == needle) return true;
    return false;
}

fn dependenciesComplete(deps: []const usize, completed: []const bool) bool {
    for (deps) |dep| if (!completed[dep]) return false;
    return true;
}

pub fn translateFortranInputs(
    allocator: std.mem.Allocator,
    work_rel: []const u8,
    fortran_inputs: []const []const u8,
    bounds_check: bool,
    cray_pointer: bool,
    dialect: Col6Forge.Dialect,
    pause_mode: Col6Forge.PauseMode,
    target: ?[]const u8,
    time_report: bool,
    known_function_types: []const Col6Forge.sema.KnownFunctionType,
    known_procedure_sigs: []const Col6Forge.sema.KnownProcedureSig,
    known_module_preludes: []const Col6Forge.frontend.parser.KnownModulePrelude,
) !types.TranslatedFortran {
    var ll_paths: std.ArrayList([]const u8) = .empty;
    errdefer {
        for (ll_paths.items) |path| allocator.free(path);
        ll_paths.deinit(allocator);
    }

    for (fortran_inputs, 0..) |input_path, idx| {
        const stem = paths.fileStem(input_path);
        const ll_name = try std.fmt.allocPrint(allocator, "translated_{d}_{s}.ll", .{ idx, stem });
        defer allocator.free(ll_name);
        const ll_path = try std.fs.path.join(allocator, &.{ work_rel, ll_name });

        var diag_bag = Col6Forge.diag.Bag.init(allocator);
        defer diag_bag.deinit();
        emitPipelineToFile(
            allocator,
            input_path,
            ll_path,
            bounds_check,
            cray_pointer,
            dialect,
            pause_mode,
            target,
            time_report,
            known_function_types,
            known_procedure_sigs,
            known_module_preludes,
            &diag_bag,
        ) catch |err| {
            allocator.free(ll_path);
            try reportPipelineError(input_path, &diag_bag, err);
            return error.PipelineFailed;
        };

        try ll_paths.append(allocator, ll_path);
    }

    return .{ .ll_paths = try ll_paths.toOwnedSlice(allocator) };
}

pub fn reportPipelineError(input_path: []const u8, diag_bag: *const Col6Forge.diag.Bag, err: anyerror) !void {
    return pipeline_error.report(input_path, diag_bag, err);
}

fn upsertKnownFunctionType(
    allocator: std.mem.Allocator,
    list: *std.ArrayList(Col6Forge.sema.KnownFunctionType),
    name: []const u8,
    type_spec: Col6Forge.sema.TypeSpec,
) !void {
    if (indexOfKnownFunctionType(list.items, name)) |idx| {
        list.items[idx].type_spec = type_spec;
        return;
    }
    try list.append(allocator, .{
        .name = try allocator.dupe(u8, name),
        .type_spec = type_spec,
    });
}

fn upsertKnownProcedureSig(
    allocator: std.mem.Allocator,
    list: *std.ArrayList(Col6Forge.sema.KnownProcedureSig),
    sig: Col6Forge.sema.KnownProcedureSig,
) !void {
    if (indexOfKnownProcedureSig(list.items, sig.name)) |idx| {
        if (list.items[idx].args.len != 0) allocator.free(list.items[idx].args);
        const owned_name = list.items[idx].name;
        list.items[idx] = sig;
        list.items[idx].name = owned_name;
        list.items[idx].args = if (sig.args.len == 0) &.{} else try allocator.dupe(Col6Forge.sema.KnownProcedureSig.ArgSig, sig.args);
        return;
    }
    var owned = sig;
    owned.name = try allocator.dupe(u8, sig.name);
    errdefer allocator.free(owned.name);
    owned.args = if (sig.args.len == 0) &.{} else try allocator.dupe(Col6Forge.sema.KnownProcedureSig.ArgSig, sig.args);
    try list.append(allocator, owned);
}

fn indexOfKnownFunctionType(list: []const Col6Forge.sema.KnownFunctionType, name: []const u8) ?usize {
    for (list, 0..) |entry, idx| {
        if (std.ascii.eqlIgnoreCase(entry.name, name)) return idx;
    }
    return null;
}

fn indexOfKnownProcedureSig(list: []const Col6Forge.sema.KnownProcedureSig, name: []const u8) ?usize {
    for (list, 0..) |entry, idx| {
        if (std.ascii.eqlIgnoreCase(entry.name, name)) return idx;
    }
    return null;
}

pub fn emitPipelineToWriter(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    writer: anytype,
    bounds_check: bool,
    cray_pointer: bool,
    dialect: Col6Forge.Dialect,
    pause_mode: Col6Forge.PauseMode,
    target: ?[]const u8,
    time_report: bool,
    known_function_types: []const Col6Forge.sema.KnownFunctionType,
    known_procedure_sigs: []const Col6Forge.sema.KnownProcedureSig,
    known_module_preludes: []const Col6Forge.frontend.parser.KnownModulePrelude,
    diag_bag: *Col6Forge.diag.Bag,
) !void {
    try Col6Forge.runPipelineToWriterWithOptionsAndDiagnostics(
        allocator,
        input_path,
        .llvm,
        writer,
        .{
            .bounds_check = bounds_check,
            .cray_pointer = cray_pointer,
            .dialect = dialect,
            .pause_mode = pause_mode,
            .target = target,
            .time_report = time_report,
            .coarse_source_map = false,
            .known_function_types = known_function_types,
            .known_procedure_sigs = known_procedure_sigs,
            .known_module_preludes = known_module_preludes,
        },
        diag_bag,
    );
}

fn emitPipelineToFile(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    output_path: []const u8,
    bounds_check: bool,
    cray_pointer: bool,
    dialect: Col6Forge.Dialect,
    pause_mode: Col6Forge.PauseMode,
    target: ?[]const u8,
    time_report: bool,
    known_function_types: []const Col6Forge.sema.KnownFunctionType,
    known_procedure_sigs: []const Col6Forge.sema.KnownProcedureSig,
    known_module_preludes: []const Col6Forge.frontend.parser.KnownModulePrelude,
    diag_bag: *Col6Forge.diag.Bag,
) !void {
    var out_file = try zig_api.cwd().createFile(output_path, .{ .truncate = true });
    defer out_file.close();
    var out_buf: [32 * 1024]u8 = undefined;
    var out_writer = out_file.writer(&out_buf);
    try emitPipelineToWriter(
        allocator,
        input_path,
        &out_writer.interface,
        bounds_check,
        cray_pointer,
        dialect,
        pause_mode,
        target,
        time_report,
        known_function_types,
        known_procedure_sigs,
        known_module_preludes,
        diag_bag,
    );
    try out_writer.interface.flush();
}

pub fn writeTempSourceFile(tmp: *std.testing.TmpDir, allocator: std.mem.Allocator, file_name: []const u8, source: []const u8) ![]u8 {
    const io = std.testing.io;
    const file = try tmp.dir.createFile(io, file_name, .{ .truncate = true });
    defer file.close(io);
    try file.writeStreamingAll(io, source);

    const dir_path = try tmp.dir.realPathFileAlloc(io, ".", allocator);
    defer allocator.free(dir_path);
    return std.fs.path.join(allocator, &.{ dir_path, file_name });
}

test "emitPipelineToFile preserves fine-grained fixed-form diagnostics for cc translation" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const source =
        "      PROGRAM P\n" ++
        "      INTEGER A,\n" ++
        "     1 )\n" ++
        "      END\n";
    const input_path = try writeTempSourceFile(&tmp, allocator, "cc_parse_error.f", source);
    defer allocator.free(input_path);
    const output_path = try writeTempSourceFile(&tmp, allocator, "translated.ll", "");
    defer allocator.free(output_path);
    var diag_bag = Col6Forge.diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try testing.expectError(
        error.MissingName,
        emitPipelineToFile(allocator, input_path, output_path, false, false, .default, .auto, null, false, &.{}, &.{}, &.{}, &diag_bag),
    );

    const diag_info = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag_info);
    try testing.expectEqual(@as(usize, 3), diag_info.line);
    try testing.expectEqual(@as(usize, 8), diag_info.column);
    try testing.expectEqualStrings(Col6Forge.error_catalog.parser.missing_name.code, diag_info.code);
    try testing.expectEqualStrings("     1 )", diag_info.line_text);
}

test "emitPipelineToFile accepts repository interface_assignment_4" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const output_path = try writeTempSourceFile(&tmp, allocator, "translated.ll", "");
    defer allocator.free(output_path);
    var diag_bag = Col6Forge.diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try emitPipelineToFile(
        allocator,
        "tests/gcc-tests/gfortran.dg/interface_assignment_4.f90",
        output_path,
        false,
        false,
        .default,
        .auto,
        null,
        false,
        &.{},
        &.{},
        &.{},
        &diag_bag,
    );
}

test "translateFortranInputs accepts repository interface_assignment_4 with collected known symbols" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const work_rel = try tmp.dir.realPathFileAlloc(testing.io, ".", allocator);
    defer allocator.free(work_rel);

    const inputs = [_][]const u8{"tests/gcc-tests/gfortran.dg/interface_assignment_4.f90"};
    var known = try collectFortranKnownSymbols(allocator, &inputs);
    defer known.deinit(allocator);

    const translated = try translateFortranInputs(
        allocator,
        work_rel,
        &inputs,
        false,
        false,
        .default,
        .auto,
        null,
        false,
        known.function_types,
        known.procedure_sigs,
        known.module_preludes,
    );
    var owned_translated = translated;
    defer owned_translated.deinit(allocator);
    try testing.expectEqual(@as(usize, 1), translated.ll_paths.len);
}

test "translateFortranInputs shares module preludes across files independent of input order" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();
    const module_path = try writeTempSourceFile(
        &tmp,
        allocator,
        "defs.f90",
        "module defs\n" ++
            "  integer, parameter :: n = 3\n" ++
            "end module defs\n",
    );
    defer allocator.free(module_path);
    const consumer_path = try writeTempSourceFile(
        &tmp,
        allocator,
        "consumer.f90",
        "program consumer\n" ++
            "  use defs, only: local_n => n\n" ++
            "  integer :: values(local_n)\n" ++
            "  values = 1\n" ++
            "end program consumer\n",
    );
    defer allocator.free(consumer_path);
    const work_rel = try tmp.dir.realPathFileAlloc(testing.io, ".", allocator);
    defer allocator.free(work_rel);

    const inputs = [_][]const u8{ consumer_path, module_path };
    var known = try collectFortranKnownSymbols(allocator, &inputs);
    defer known.deinit(allocator);
    try testing.expectEqual(@as(usize, 1), known.module_preludes.len);

    var translated = try translateFortranInputs(
        allocator,
        work_rel,
        &inputs,
        false,
        false,
        .default,
        .auto,
        null,
        false,
        known.function_types,
        known.procedure_sigs,
        known.module_preludes,
    );
    defer translated.deinit(allocator);
    try testing.expectEqual(@as(usize, 2), translated.ll_paths.len);
}

test "collectFortranKnownSymbols rejects cyclic local module dependencies" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();
    const a_path = try writeTempSourceFile(
        &tmp,
        allocator,
        "a.f90",
        "module a\n" ++
            "  use b\n" ++
            "end module a\n",
    );
    defer allocator.free(a_path);
    const b_path = try writeTempSourceFile(
        &tmp,
        allocator,
        "b.f90",
        "module b\n" ++
            "  use a\n" ++
            "end module b\n",
    );
    defer allocator.free(b_path);
    const inputs = [_][]const u8{ a_path, b_path };
    try testing.expectError(error.ModuleDependencyCycle, collectFortranKnownSymbols(allocator, &inputs));
}

test "module procedure dummy callback is not shadowed by another unit's external procedure" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();
    const module_path = try writeTempSourceFile(
        &tmp,
        allocator,
        "callback_mod.f90",
        "module callback_mod\n" ++
            "  use iso_fortran_env, only: wp => real64\n" ++
            "  implicit none\n" ++
            "  abstract interface\n" ++
            "    subroutine func(n, x, fvec, iflag)\n" ++
            "      import :: wp\n" ++
            "      integer, intent(in) :: n\n" ++
            "      real(wp), intent(in) :: x(n)\n" ++
            "      real(wp), intent(out) :: fvec(n)\n" ++
            "      integer, intent(inout) :: iflag\n" ++
            "    end subroutine func\n" ++
            "    subroutine func2(m, n, x, fvec, iflag)\n" ++
            "      import :: wp\n" ++
            "      integer, intent(in) :: m, n\n" ++
            "      real(wp), intent(in) :: x(n)\n" ++
            "      real(wp), intent(out) :: fvec(m)\n" ++
            "      integer, intent(inout) :: iflag\n" ++
            "    end subroutine func2\n" ++
            "  end interface\n" ++
            "contains\n" ++
            "  subroutine fdjac1(fcn, n, x, wa)\n" ++
            "    procedure(func) :: fcn\n" ++
            "    integer, intent(in) :: n\n" ++
            "    real(wp), intent(in) :: x(n)\n" ++
            "    real(wp), intent(out) :: wa(n)\n" ++
            "    integer :: iflag\n" ++
            "    iflag = 1\n" ++
            "    call fcn(n, x, wa, iflag)\n" ++
            "  end subroutine fdjac1\n" ++
            "  subroutine fdjac2(fcn, m, n, x, wa)\n" ++
            "    procedure(func2) :: fcn\n" ++
            "    integer, intent(in) :: m, n\n" ++
            "    real(wp), intent(in) :: x(n)\n" ++
            "    real(wp), intent(out) :: wa(m)\n" ++
            "    integer :: iflag\n" ++
            "    iflag = 1\n" ++
            "    call fcn(m, n, x, wa, iflag)\n" ++
            "  end subroutine fdjac2\n" ++
            "end module callback_mod\n",
    );
    defer allocator.free(module_path);
    const program_path = try writeTempSourceFile(
        &tmp,
        allocator,
        "callback_program.f90",
        "program callback_program\n" ++
            "  use callback_mod, only: fdjac1\n" ++
            "  use iso_fortran_env, only: wp => real64\n" ++
            "  implicit none\n" ++
            "  integer, parameter :: n = 2\n" ++
            "  real(wp) :: x(n), fvec(n), wa(n)\n" ++
            "  x = 1.0_wp\n" ++
            "  fvec = 0.0_wp\n" ++
            "  call fdjac1(fcn, n, x, wa)\n" ++
            "contains\n" ++
            "  subroutine fcn(n, x, fvec, iflag)\n" ++
            "    integer, intent(in) :: n\n" ++
            "    real(wp), intent(in) :: x(n)\n" ++
            "    real(wp), intent(out) :: fvec(n)\n" ++
            "    integer, intent(inout) :: iflag\n" ++
            "    fvec = x\n" ++
            "    iflag = 1\n" ++
            "  end subroutine fcn\n" ++
            "end program callback_program\n",
    );
    defer allocator.free(program_path);

    const work_rel = try tmp.dir.realPathFileAlloc(testing.io, ".", allocator);
    defer allocator.free(work_rel);
    const inputs = [_][]const u8{ module_path, program_path };
    var known = try collectFortranKnownSymbols(allocator, &inputs);
    defer known.deinit(allocator);

    var translated = try translateFortranInputs(
        allocator,
        work_rel,
        &inputs,
        false,
        false,
        .default,
        .auto,
        null,
        false,
        known.function_types,
        known.procedure_sigs,
        known.module_preludes,
    );
    defer translated.deinit(allocator);
    try testing.expectEqual(@as(usize, 2), translated.ll_paths.len);
}
