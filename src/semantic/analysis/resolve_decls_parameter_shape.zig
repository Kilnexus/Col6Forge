const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const constants = @import("resolve_const.zig");

pub fn validateTypeDecl(self: *context.Context, decl: ast.TypeDecl, item: ast.Declarator) !void {
    if (!decl.parameter) return;
    if (!try hasInvalidParameterShape(self, item.dims, item.init != null)) return;
    const source = self.current_decl_source orelse ast.DeclSource{};
    self.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        "Invalid PARAMETER array: cannot be automatic or of deferred shape",
        source.text,
    );
    return error.DuplicateDeclaration;
}

fn hasInvalidParameterShape(self: *context.Context, dims: []const *ast.Expr, has_init: bool) !bool {
    for (dims) |dim| {
        if (!try dimIsConstantExplicitShape(self, dim, has_init)) return true;
    }
    return false;
}

fn dimIsConstantExplicitShape(self: *context.Context, dim: *ast.Expr, has_init: bool) !bool {
    return switch (dim.*) {
        .dim_range => |range| blk: {
            if (range.assumed_shape) {
                break :blk false;
            }
            if (range.from_dotdot) break :blk false;
            if (range.lower) |lower| {
                if ((try constants.evalConst(self, lower)) == null) break :blk false;
            }
            if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) break :blk has_init;
            if ((try constants.evalConst(self, range.upper)) == null) break :blk false;
            if (range.stride) |stride| {
                if ((try constants.evalConst(self, stride)) == null) break :blk false;
            }
            break :blk true;
        },
        .literal => |lit| lit.kind != .assumed_size or has_init,
        else => (try constants.evalConst(self, dim)) != null,
    };
}
