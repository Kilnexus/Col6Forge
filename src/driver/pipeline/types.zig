const semantic = @import("../../semantic/mod.zig");
const codegen = @import("../../codegen/mod.zig");
const parser = @import("../../frontend/parser/mod.zig");
const fixed_form = @import("../../frontend/fixed_form.zig");

pub const EmitKind = enum {
    llvm,
};

pub const PauseMode = codegen.CodegenOptions.PauseMode;
pub const Dialect = semantic.Dialect;

pub const PipelineOptions = struct {
    bounds_check: bool = false,
    sign_zero: bool = true,
    f2003_std: bool = false,
    f2008_std: bool = false,
    range_check: bool = false,
    fbackslash: bool = false,
    implicit_none: bool = false,
    default_module_private: bool = false,
    allow_argument_mismatch: bool = false,
    allow_common_mismatch: bool = false,
    allow_invalid_boz: bool = false,
    pedantic: bool = false,
    unsigned_enabled: bool = false,
    realloc_lhs: bool = true,
    cray_pointer: bool = false,
    max_array_constructor_elements: usize = 65535,
    dialect: Dialect = .default,
    pause_mode: PauseMode = .auto,
    target: ?[]const u8 = null,
    semantic_target_layout: semantic.TargetLayout = .{},
    time_report: bool = false,
    coarse_source_map: bool = false,
    fixed_form: fixed_form.Options = .{},
    capture_profile: bool = false,
    known_function_types: []const semantic.KnownFunctionType = &.{},
    known_procedure_sigs: []const semantic.KnownProcedureSig = &.{},
    known_module_preludes: []const parser.KnownModulePrelude = &.{},
    declare_variant_adjust_args: []const semantic.Context.DeclareVariantAdjustArg = &.{},
};

pub const PipelineResult = struct {
    output: []const u8,
};
