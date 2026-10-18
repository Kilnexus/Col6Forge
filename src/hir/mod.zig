const std = @import("std");
const ast = @import("../ast/nodes.zig");
const semantic_context = @import("../semantic/analysis/context.zig");
const symbols = @import("../semantic/symbol/mod.zig");

pub const TypeSpec = symbols.TypeSpec;
pub const ConstValue = symbols.ConstValue;
pub const Resolution = symbols.ResolvedRefKind;
pub const TargetLayout = semantic_context.Context.TargetLayout;
pub const ProcedureSig = semantic_context.Context.ProcedureSig;

pub const ExprInfo = struct {
    syntax: *ast.Expr,
    type_spec: TypeSpec,
    rank: usize,
    const_value: ?ConstValue,
    source: ast.SourceRef,
    resolution: Resolution,
    symbol_index: ?usize,
};

pub const Unit = struct {
    syntax: ast.ProgramUnit,
    semantic: symbols.SemanticUnit,
    expressions: []ExprInfo,

    pub fn exprInfo(self: *const Unit, expr: *const ast.Expr) ?*const ExprInfo {
        for (self.expressions) |*info| {
            if (info.syntax == expr) return info;
        }
        return null;
    }
};

pub const NamedProcedure = struct {
    name: []const u8,
    signature: ProcedureSig,
};

pub const Program = struct {
    target_layout: TargetLayout,
    units: []Unit,
    procedures: []NamedProcedure,

    pub fn findProcedure(self: *const Program, name: []const u8) ?*const NamedProcedure {
        for (self.procedures) |*procedure| {
            if (std.ascii.eqlIgnoreCase(procedure.name, name)) return procedure;
        }
        return null;
    }
};
