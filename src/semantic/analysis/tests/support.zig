pub const std = @import("std");
pub const ast = @import("../../../ast/nodes.zig");
pub const catalog = @import("../../../common/error_catalog.zig");
pub const symbols = @import("../../symbol/mod.zig");
pub const context = @import("../context.zig");
pub const procedure_calls = @import("../check_statements/procedure_calls.zig");
pub const diag = @import("../../diagnostic.zig");
pub const fixed_form = @import("../../../frontend/fixed_form.zig");
pub const free_form = @import("../../../frontend/free_form.zig");
pub const parser = @import("../../../frontend/parser/mod.zig");
pub const split_api = @import("../../split/api/mod.zig");
pub const UnitAnalyzer = @import("../core/unit_analyzer.zig").UnitAnalyzer;
pub const recordSemanticError = @import("../core/unit_analyzer.zig").recordSemanticError;

pub const DiagCapture = @import("../../tests/helpers.zig").DiagCapture;

pub fn analyzeProgramWithDiagnostics(
    arena: std.mem.Allocator,
    program: ast.Program,
    diag_bag: *diag.Bag,
) !split_api.SemanticProgram {
    return split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(arena, program, &.{}, &.{}, .{}, diag_bag);
}
