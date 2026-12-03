//! Unit-state predicates shared by the `resolve_specs` spec applicators.
//!
//! Split out of `resolve_specs/mod.zig`; behavior is unchanged.
const context = @import("../context.zig");

pub fn implicitNoneActive(self: *const context.Context) bool {
    const limit = self.current_decl_index orelse self.unit.decls.len;
    var active = false;
    var decl_idx: usize = 0;
    while (decl_idx < limit and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .implicit) continue;
        active = decl.implicit.rules.len == 0;
    }
    return active;
}

pub fn isImportedPreludeDecl(self: *context.Context) bool {
    const decl_idx = self.current_decl_index orelse return false;
    if (decl_idx >= self.unit.prelude_decl_count) return false;
    const decl_source = self.current_decl_source orelse return false;
    return decl_source.owner_name != null;
}
