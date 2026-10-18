const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const resolve_expr = @import("../resolve_expr.zig");
const resolve_symbols = @import("../resolve_symbols.zig");

pub fn emitTypeBoundResultConversion(self: *context.Context, value: *ast.Expr) bool {
    const component = switch (value.*) {
        .component => |component| component,
        else => return false,
    };
    if (!component.has_parens) return false;
    const base_spec = resolve_expr.exprTypeSpec(self, component.base) catch return false;
    const derived_name = base_spec.derived_type_name orelse return false;
    if (resolve_symbols.lookupDerivedBinding(self, derived_name, component.name) == null) return false;
    const source = self.sourceForExpr(value) orelse ast.SourceRef{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.assignment_type_mismatch.code,
        "Cannot convert type-bound function result to assignment target type",
        source.text,
    );
    return true;
}
