//! Declaration-specification application.
//!
//! `applySpec` dispatches on the declaration kind; each kind group lives in a
//! sibling module:
//!   * `specs_implicit.zig`   - IMPLICIT statement application,
//!   * `specs_attribute.zig`  - DIMENSION/INTENT/VALUE/EXTERNAL/INTRINSIC/SAVE,
//!   * `specs_common.zig`     - COMMON and EQUIVALENCE,
//!   * `specs_param.zig`      - PARAMETER and PARAMETER attribute declarations,
//!   * `specs_unit_state.zig` - unit-state predicates shared by the above.
const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const bind_entities = @import("bind_entities.zig");
const interfaces = @import("interfaces.zig");
const namelist = @import("namelist.zig");
const validation_helpers = @import("validation_helpers.zig");
const specs_attribute = @import("specs_attribute.zig");
const specs_common = @import("specs_common.zig");
const specs_implicit = @import("specs_implicit.zig");
const specs_param = @import("specs_param.zig");
const specs_unit_state = @import("specs_unit_state.zig");

pub const applyTypeDeclParameter = specs_param.applyTypeDeclParameter;

pub fn applySpec(self: *context.Context, decl: ast.Decl) !void {
    switch (decl) {
        .implicit => |imp| try specs_implicit.applyImplicitSpec(self, imp),
        .procedure => return error.UnexpectedTypeDecl,
        .bind_entity => |bind_entity_decl| try bind_entities.applyBindEntity(self, bind_entity_decl),
        .derived_type_def => |derived| try applyDerivedTypeDefSpec(self, derived),
        .import => |import_decl| try namelist.apply(self, import_decl),
        .intent => |intent_decl| try specs_attribute.applyIntentSpec(self, intent_decl),
        .optional => {},
        .value => |value_decl| try specs_attribute.applyValueSpec(self, value_decl),
        .interface_block => |interface_block| try interfaces.validateExplicitInterfaceBlock(self, interface_block),
        .dimension => |dim| try specs_attribute.applyDimensionSpec(self, dim),
        .parameter => |param| try specs_param.applyParameterSpec(self, param),
        .common => |common| try specs_common.applyCommonSpec(self, common),
        .equivalence => |eqv| try specs_common.applyEquivalenceSpec(self, eqv),
        .external => |ext| try specs_attribute.applyExternalSpec(self, ext),
        .intrinsic => |intr| try specs_attribute.applyIntrinsicSpec(self, intr),
        .save => |save_decl| try specs_attribute.applySaveSpec(self, save_decl),
        .type_decl => return error.UnexpectedTypeDecl,
    }
}

fn applyDerivedTypeDefSpec(self: *context.Context, derived: ast.DerivedTypeDef) !void {
    if (specs_unit_state.isImportedPreludeDecl(self)) return;
    try validation_helpers.validateDerivedTypeDef(self, derived);
}
