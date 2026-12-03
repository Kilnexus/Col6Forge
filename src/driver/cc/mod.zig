const std = @import("std");
const Col6Forge = @import("Col6Forge");

const types = @import("types.zig");
const args_mod = @import("args.zig");
const paths = @import("paths.zig");
const pipeline = @import("pipeline.zig");
const process = @import("process.zig");
const runtime_cache = @import("runtime_cache.zig");
const module_interface = @import("module_interface.zig");
const safe_output = @import("../shared/output_file.zig");
const zig_api = Col6Forge.zig_api;

pub fn runOrExit(allocator: std.mem.Allocator, args: []const []const u8) noreturn {
    run(allocator, args) catch |err| {
        switch (err) {
            error.InvalidArguments => std.process.exit(2),
            error.DuplicateModuleDefinition => {
                std.debug.print("error: duplicate Fortran MODULE definition across inputs\n", .{});
                std.process.exit(2);
            },
            error.ModuleDependencyCycle => {
                std.debug.print("error: cyclic Fortran MODULE dependency across inputs\n", .{});
                std.process.exit(2);
            },
            error.InvalidModuleInterface,
            error.InvalidModuleInterfaceFormat,
            error.ModuleInterfaceSchemaMismatch,
            error.ModuleInterfaceCompilerMismatch,
            error.IncompatibleModuleInterface,
            => {
                std.debug.print("error: invalid or incompatible Col6Forge module interface\n", .{});
                std.process.exit(2);
            },
            else => {
                std.debug.print("internal error: {s}\n", .{@errorName(err)});
                std.process.exit(1);
            },
        }
    };
    std.process.exit(0);
}

fn run(allocator: std.mem.Allocator, args: []const []const u8) !void {
    var parsed = switch (try args_mod.parseArgs(allocator, args)) {
        .success => |value| value,
        .failure => |parse_err| {
            try printUsage(zig_api.File.stderr());
            try printParseArgError(zig_api.File.stderr(), parse_err);
            return error.InvalidArguments;
        },
    };
    defer parsed.deinit(allocator);

    if (parsed.show_help) {
        try printUsage(zig_api.File.stdout());
        return;
    }
    if (parsed.output_path) |output_path| {
        try rejectOutputCollision(allocator, &parsed, output_path);
    }

    if (parsed.fortran_inputs.len == 0 and parsed.other_inputs.len == 0 and parsed.forward_args.len != 0) {
        var passthrough_argv: std.ArrayList([]const u8) = .empty;
        defer passthrough_argv.deinit(allocator);
        try passthrough_argv.appendSlice(allocator, &.{ "zig", "cc" });
        try passthrough_argv.appendSlice(allocator, parsed.forward_args);
        try process.runPassthroughCommand(allocator, passthrough_argv.items);
        return;
    }

    const runtime_cfg = args_mod.extractRuntimeBuildConfig(parsed.forward_args);

    var known_symbols = try pipeline.collectFortranKnownSymbolsWithModules(
        allocator,
        parsed.fortran_inputs,
        parsed.module_search_dirs,
    );
    defer known_symbols.deinit(allocator);

    const work_rel = try paths.makeWorkDir(allocator);
    defer allocator.free(work_rel);
    defer paths.removeWorkDir(work_rel);

    var translated = try pipeline.translateFortranInputs(
        allocator,
        work_rel,
        parsed.fortran_inputs,
        parsed.bounds_check,
        parsed.cray_pointer,
        parsed.dialect,
        parsed.pause_mode,
        runtime_cfg.target,
        parsed.time_report,
        known_symbols.function_types,
        known_symbols.procedure_sigs,
        known_symbols.module_preludes,
    );
    defer translated.deinit(allocator);

    if (parsed.compile_only) {
        var compile_units: std.ArrayList([]const u8) = .empty;
        defer compile_units.deinit(allocator);
        try compile_units.appendSlice(allocator, translated.ll_paths);

        var has_link_only_inputs = false;
        for (parsed.other_inputs) |input| {
            if (paths.isCcCompilableSource(input)) {
                try compile_units.append(allocator, input);
            } else {
                has_link_only_inputs = true;
            }
        }

        if (compile_units.items.len == 0) {
            try writeLine(zig_api.File.stderr(), "error: no compile inputs provided\n");
            return error.InvalidArguments;
        }
        if (has_link_only_inputs) {
            try writeLine(
                zig_api.File.stderr(),
                "error: -c mode does not accept link-only inputs (.o/.obj/.a/.lib/.so/.dll)\n",
            );
            return error.InvalidArguments;
        }
        if (parsed.output_path != null and compile_units.items.len != 1) {
            try writeLine(
                zig_api.File.stderr(),
                "error: -o is only valid with exactly one compile input in -c mode\n",
            );
            return error.InvalidArguments;
        }

        for (compile_units.items) |unit| {
            const output_path = if (parsed.output_path) |path|
                path
            else
                try paths.defaultObjectOutputPath(allocator, unit);
            defer if (parsed.output_path == null) allocator.free(output_path);
            if (parsed.output_path == null) {
                try rejectOutputCollision(allocator, &parsed, output_path);
            }
            try paths.ensureParentDir(output_path);

            var argv: std.ArrayList([]const u8) = .empty;
            defer argv.deinit(allocator);
            try argv.appendSlice(allocator, &.{ "zig", "cc", "-c", unit });
            try argv.appendSlice(allocator, parsed.forward_args);
            try runCheckedCommandToOutput(allocator, &argv, output_path, "zig cc compile");
        }
        try publishModuleInterfaces(allocator, parsed.module_output_dir, known_symbols.module_interfaces);
        return;
    }

    const output_path = if (parsed.output_path) |path|
        path
    else if (parsed.fortran_inputs.len != 0)
        try paths.defaultExeOutputPath(allocator, parsed.fortran_inputs[0])
    else if (parsed.other_inputs.len != 0)
        try paths.defaultExeOutputPath(allocator, parsed.other_inputs[0])
    else {
        try writeLine(zig_api.File.stderr(), "error: missing input files\n");
        return error.InvalidArguments;
    };
    defer if (parsed.output_path == null) allocator.free(output_path);
    if (parsed.output_path == null) {
        try rejectOutputCollision(allocator, &parsed, output_path);
    }
    try paths.ensureParentDir(output_path);

    var link_argv: std.ArrayList([]const u8) = .empty;
    defer link_argv.deinit(allocator);
    try link_argv.appendSlice(allocator, &.{ "zig", "cc" });
    try link_argv.appendSlice(allocator, translated.ll_paths);
    try link_argv.appendSlice(allocator, parsed.other_inputs);

    var runtime_obj_path: ?[]const u8 = null;
    defer if (runtime_obj_path) |path| allocator.free(path);
    if (parsed.fortran_inputs.len != 0) {
        runtime_obj_path = try runtime_cache.prepareRuntimeObjectCached(allocator, runtime_cfg);
        try link_argv.append(allocator, runtime_obj_path.?);
    }

    try link_argv.appendSlice(allocator, parsed.forward_args);
    try runCheckedCommandToOutput(allocator, &link_argv, output_path, "zig cc link");
    try publishModuleInterfaces(allocator, parsed.module_output_dir, known_symbols.module_interfaces);
}

fn publishModuleInterfaces(
    allocator: std.mem.Allocator,
    output_dir: ?[]const u8,
    pending: []const types.PendingModuleInterface,
) !void {
    const dir = output_dir orelse return;
    if (pending.len == 0) return;
    try module_interface.writeAllAtomically(allocator, dir, pending);
}

fn runCheckedCommandToOutput(
    allocator: std.mem.Allocator,
    argv: *std.ArrayList([]const u8),
    output_path: []const u8,
    step_name: []const u8,
) !void {
    var staged = try safe_output.StagedPath.init(allocator, output_path);
    defer staged.deinit();
    const staged_pdb_path = try replaceExtension(allocator, staged.path(), ".pdb");
    defer allocator.free(staged_pdb_path);
    defer zig_api.cwd().deleteFile(staged_pdb_path) catch {};
    const output_pdb_path = try replaceExtension(allocator, output_path, ".pdb");
    defer allocator.free(output_pdb_path);
    try argv.appendSlice(allocator, &.{ "-o", staged.path() });
    try process.runCheckedCommand(allocator, argv.items, step_name);
    try staged.commit();
    // The primary output has committed successfully; a locked or unsupported
    // debug sidecar must not turn that success into a reported compile failure.
    zig_api.cwd().rename(staged_pdb_path, output_pdb_path) catch {};
}

fn replaceExtension(allocator: std.mem.Allocator, path: []const u8, extension: []const u8) ![]const u8 {
    const current_extension = std.fs.path.extension(path);
    return std.fmt.allocPrint(allocator, "{s}{s}", .{ path[0 .. path.len - current_extension.len], extension });
}

fn rejectOutputCollision(
    allocator: std.mem.Allocator,
    parsed: *const types.ParsedArgs,
    output_path: []const u8,
) !void {
    const collision = (try safe_output.findInputOutputCollision(
        allocator,
        parsed.fortran_inputs,
        output_path,
    )) orelse (try safe_output.findInputOutputCollision(
        allocator,
        parsed.other_inputs,
        output_path,
    ));
    const input_path = collision orelse return;
    try safe_output.writeCollisionError(zig_api.File.stderr(), input_path, output_path);
    return error.InvalidArguments;
}

fn printParseArgError(file: zig_api.File, parse_err: types.ParseArgError) !void {
    var buffer: [512]u8 = undefined;
    var writer = file.writer(&buffer);
    switch (parse_err) {
        .missing_input_file => try writer.interface.writeAll("error: missing input files\n"),
        .missing_output_path => try writer.interface.writeAll("error: missing output path after -o\n"),
        .missing_module_dir => try writer.interface.writeAll("error: missing module directory after -I/-J\n"),
        .missing_std => try writer.interface.writeAll("error: missing standard after -std\n"),
        .missing_pause_mode => try writer.interface.writeAll("error: missing pause mode after -fpause-mode\n"),
        .invalid_std => |value| try writer.interface.print("error: invalid Fortran standard: {s}\n", .{value}),
        .invalid_pause_mode => |value| try writer.interface.print("error: invalid pause mode: {s}\n", .{value}),
    }
    try writer.interface.flush();
}

fn printUsage(file: zig_api.File) !void {
    try file.writeAll(
        \\Usage:
        \\  col6forge cc <inputs...> [options] [-- <zig-cc-flags...>]
        \\  col6forge-cc <inputs...> [options] [-- <zig-cc-flags...>]
        \\Inputs:
        \\  - One or more Fortran sources (.f/.for/.f77/.f90/.f95/.f03/.f08)
        \\  - Additional non-Fortran inputs are forwarded to `zig cc`
        \\Options:
        \\  -c                          Compile only (emit object files)
        \\  -o <path>                   Output object/executable path
        \\  -J <dir>                    Write and search Col6Forge module interfaces
        \\  -I <dir>                    Search module interfaces and forward include path
        \\  -emit-llvm                  Emit LLVM IR internally (default)
        \\  -fbounds-check              Enable runtime array bounds checks in pipeline
        \\  -std <default|f77>          Fortran dialect gate for Col6Forge lowering (default: default)
        \\  -fpause-mode <auto|continue|stop>  PAUSE runtime policy (default: auto)
        \\  -ftime-report, --time-report  Print parse/sema/codegen timing report to stderr
        \\  -h, --help                  Show this help
        \\
        \\Notes:
        \\  - Unrecognized flags are forwarded to `zig cc`.
        \\  - Non-`-c` mode links Col6Forge runtime automatically when Fortran inputs exist.
        \\  - In `-c` mode, `-o` requires exactly one compile input.
        \\
    );
}

fn writeLine(file: zig_api.File, text: []const u8) !void {
    try file.writeAll(text);
}

test "cc persists module interface across independent invocations" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const provider_path = try pipeline.writeTempSourceFile(&tmp, allocator, "defs.f90",
        \\module defs
        \\  integer, parameter :: n = 3
        \\  type :: pair
        \\    integer :: value
        \\  end type pair
        \\contains
        \\  subroutine bump(element)
        \\    integer, intent(inout) :: element
        \\    element = element + 1
        \\  end subroutine bump
        \\end module defs
        \\
    );
    defer allocator.free(provider_path);
    const consumer_path = try pipeline.writeTempSourceFile(&tmp, allocator, "consumer.f90",
        \\program consumer
        \\  use defs, only: n, pair, local_bump => bump
        \\  type(pair) :: item
        \\  integer :: values(n)
        \\  item%value = n
        \\  values = 0
        \\  call local_bump(values(1))
        \\end program consumer
        \\
    );
    defer allocator.free(consumer_path);
    const tmp_path = try tmp.dir.realPathFileAlloc(testing.io, ".", allocator);
    defer allocator.free(tmp_path);
    const module_dir = try std.fs.path.join(allocator, &.{ tmp_path, "modules" });
    defer allocator.free(module_dir);
    const provider_obj = try std.fs.path.join(allocator, &.{ tmp_path, "defs.o" });
    defer allocator.free(provider_obj);
    const consumer_obj = try std.fs.path.join(allocator, &.{ tmp_path, "consumer.o" });
    defer allocator.free(consumer_obj);
    const executable = try std.fs.path.join(allocator, &.{ tmp_path, "consumer.exe" });
    defer allocator.free(executable);
    const interface_path = try std.fs.path.join(allocator, &.{ module_dir, "defs.c6mod" });
    defer allocator.free(interface_path);

    try run(allocator, &.{ "col6forge-cc", provider_path, "-c", "-J", module_dir, "-o", provider_obj });
    try zig_api.cwd().access(provider_obj, .{});
    try zig_api.cwd().access(interface_path, .{});
    try zig_api.cwd().deleteFile(provider_path);

    try run(allocator, &.{ "col6forge-cc", consumer_path, "-c", "-I", module_dir, "-o", consumer_obj });
    try zig_api.cwd().access(consumer_obj, .{});
    const runtime_obj = try runtime_cache.prepareRuntimeObjectCached(allocator, .{});
    defer allocator.free(runtime_obj);
    try run(allocator, &.{ "col6forge-cc", provider_obj, consumer_obj, runtime_obj, "-o", executable });
    try process.runCheckedCommand(allocator, &.{executable}, "independently compiled module executable");
}

test "cc links a one-invocation module procedure call" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const module_path = try pipeline.writeTempSourceFile(&tmp, allocator, "one_shot_module.f90",
        \\module assumed_module
        \\contains
        \\  subroutine scale(values)
        \\    real, intent(inout) :: values(3)
        \\    values = values * 2.0
        \\  end subroutine scale
        \\end module assumed_module
        \\
    );
    defer allocator.free(module_path);
    const main_path = try pipeline.writeTempSourceFile(&tmp, allocator, "one_shot_main.f90",
        \\program assumed_main
        \\  use assumed_module
        \\  real :: values(3)
        \\  values = 1.0
        \\  call scale(values)
        \\  print *, values
        \\end program assumed_main
        \\
    );
    defer allocator.free(main_path);
    const tmp_path = try tmp.dir.realPathFileAlloc(testing.io, ".", allocator);
    defer allocator.free(tmp_path);
    const executable = try std.fs.path.join(allocator, &.{ tmp_path, "one_shot.exe" });
    defer allocator.free(executable);

    try run(allocator, &.{ "col6forge-cc", module_path, main_path, "-o", executable });
    try process.runCheckedCommand(allocator, &.{executable}, "one-invocation module executable");
}
