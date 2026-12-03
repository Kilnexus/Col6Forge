//! Declaration resolution facade.
//!
//! Implementations live in sibling modules:
//!   * `resolve_decls_apply.zig`    - declaration application,
//!   * `resolve_decls_type_spec.zig`- declaration type-spec resolution,
//!   * `resolve_decls_validation.zig`- declaration validators and dummy scans.
const ast = @import("../../ast/nodes.zig");
const context = @import("context.zig");
const declaration_history = @import("resolve_decls_declaration_history.zig");
const decl_initializers = @import("resolve_decls_initializers.zig");
const apply_decls = @import("resolve_decls_apply.zig");
const type_spec = @import("resolve_decls_type_spec.zig");
const validation = @import("resolve_decls_validation.zig");

pub const DeclarationAspect = declaration_history.DeclarationAspect;
pub const findPriorDeclaratorSource = declaration_history.findPriorDeclaratorSource;

pub const applyTypeDecl = apply_decls.applyTypeDecl;
pub const applyDeclarator = apply_decls.applyDeclarator;
pub const applyProcedureDecl = apply_decls.applyProcedureDecl;
pub const resolvedDeclTypeSpec = type_spec.resolvedDeclTypeSpec;

pub const declarationNameIsDummy = validation.declarationNameIsDummy;
pub const exprReferencesDummy = validation.exprReferencesDummy;
pub const dimsReferenceDummy = validation.dimsReferenceDummy;
pub const validateCrayPointerPointeeConflicts = validation.validateCrayPointerPointeeConflicts;

pub fn validateDeclaratorInitializer(self: *context.Context, target_name: []const u8, init_expr: ?*ast.Expr) !void {
    return decl_initializers.validateDeclaratorInitializer(self, target_name, init_expr);
}
