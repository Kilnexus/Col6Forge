const std = @import("std");
const Col6Forge = @import("Col6Forge");

pub const RuntimeBuildConfig = struct {
    target: ?[]const u8 = null,
    cpu: ?[]const u8 = null,
    ofmt: ?[]const u8 = null,
};

pub const ParsedArgs = struct {
    fortran_inputs: []const []const u8,
    other_inputs: []const []const u8,
    module_search_dirs: []const []const u8,
    module_output_dir: ?[]const u8,
    output_path: ?[]const u8,
    compile_only: bool,
    bounds_check: bool,
    cray_pointer: bool = false,
    dialect: Col6Forge.Dialect,
    pause_mode: Col6Forge.PauseMode,
    time_report: bool,
    show_help: bool,
    forward_args: []const []const u8,

    pub fn deinit(self: *ParsedArgs, allocator: std.mem.Allocator) void {
        allocator.free(self.fortran_inputs);
        allocator.free(self.other_inputs);
        allocator.free(self.module_search_dirs);
        allocator.free(self.forward_args);
    }
};

pub const ParseArgError = union(enum) {
    missing_input_file,
    missing_output_path,
    missing_module_dir,
    missing_std,
    missing_pause_mode,
    invalid_std: []const u8,
    invalid_pause_mode: []const u8,
};

pub const PendingModuleInterface = struct {
    name: []const u8,
    bytes: []const u8,
};

pub const ParseArgsOutcome = union(enum) {
    success: ParsedArgs,
    failure: ParseArgError,
};

pub const TranslatedFortran = struct {
    ll_paths: []const []const u8,

    pub fn deinit(self: *TranslatedFortran, allocator: std.mem.Allocator) void {
        for (self.ll_paths) |path| allocator.free(path);
        allocator.free(self.ll_paths);
    }
};

pub const KnownFortranSymbols = struct {
    function_types: []const Col6Forge.sema.KnownFunctionType,
    procedure_sigs: []const Col6Forge.sema.KnownProcedureSig,
    module_preludes: []const Col6Forge.frontend.parser.KnownModulePrelude,
    module_arenas: []const *std.heap.ArenaAllocator,
    module_interfaces: []const PendingModuleInterface,

    pub fn deinit(self: *KnownFortranSymbols, allocator: std.mem.Allocator) void {
        for (self.function_types) |entry| {
            allocator.free(entry.name);
        }
        allocator.free(self.function_types);

        for (self.procedure_sigs) |entry| {
            allocator.free(entry.name);
            if (entry.args.len != 0) allocator.free(entry.args);
        }
        allocator.free(self.procedure_sigs);

        if (self.module_preludes.len != 0) allocator.free(self.module_preludes);
        for (self.module_arenas) |arena| {
            arena.deinit();
            allocator.destroy(arena);
        }
        if (self.module_arenas.len != 0) allocator.free(self.module_arenas);

        for (self.module_interfaces) |interface| {
            allocator.free(interface.name);
            allocator.free(interface.bytes);
        }
        if (self.module_interfaces.len != 0) allocator.free(self.module_interfaces);
    }
};

pub const ProcessResult = struct {
    stdout: []const u8,
    stderr: []const u8,
    term: std.process.Child.Term,

    pub fn deinit(self: ProcessResult, allocator: std.mem.Allocator) void {
        allocator.free(self.stdout);
        allocator.free(self.stderr);
    }
};
