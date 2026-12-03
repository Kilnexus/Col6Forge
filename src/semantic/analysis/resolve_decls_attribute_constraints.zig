const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const context = @import("context.zig");
const diagnostics = @import("resolve_decls_diag_helpers.zig");

pub fn validateTypeDecl(self: *context.Context, decl: ast.TypeDecl) !void {
    if (decl.imported) return;
    if (self.unit.kind != .module and (decl.public or decl.private)) {
        diagnostics.emitCurrentDeclSimpleDiagnostic(
            self,
            catalog.semantic.duplicate_declaration.code,
            "PUBLIC or PRIVATE attribute is outside of the specification part of a module",
        );
        return error.DuplicateDeclaration;
    }
    if (self.unit.kind != .module and decl.protected) {
        diagnostics.emitCurrentDeclSimpleDiagnostic(
            self,
            catalog.semantic.duplicate_declaration.code,
            "PROTECTED attribute is only allowed in specification part of a module",
        );
        return error.DuplicateDeclaration;
    }
    if (!self.unit.pure) return;
    if (decl.save or decl.volatile_attr) {
        const attribute = if (decl.save) "SAVE" else "VOLATILE";
        const message = std.fmt.allocPrint(
            self.arena,
            "{s} attribute cannot be specified in a PURE procedure",
            .{attribute},
        ) catch "attribute cannot be specified in a PURE procedure";
        diagnostics.emitCurrentDeclSimpleDiagnostic(self, catalog.semantic.duplicate_declaration.code, message);
        return error.DuplicateDeclaration;
    }
    if (!decl.parameter) for (decl.items) |item| {
        if (item.init == null) continue;
        diagnostics.emitCurrentDeclSimpleDiagnostic(
            self,
            catalog.semantic.duplicate_declaration.code,
            "Initialization is not allowed in a PURE procedure",
        );
        return error.DuplicateDeclaration;
    };
}
