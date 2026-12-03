const ast = @import("../../../ast/nodes.zig");
const context = @import("../context.zig");
const kind_selector_validation = @import("../kind_selector_validation.zig");

pub fn validate(self: *context.Context, derived: ast.DerivedTypeDef) ?anyerror {
    const previous_source = self.current_decl_source;
    defer self.setCurrentDeclSource(previous_source);
    for (derived.components, 0..) |decl, idx| {
        if (decl.type_kind != .character) continue;
        self.setCurrentDeclSource(if (idx < derived.component_sources.len) derived.component_sources[idx] else previous_source);
        for (decl.items) |item| {
            const length = item.char_len orelse continue;
            kind_selector_validation.requireIntegerIntrinsicResult(self, length) catch |err| return err;
        }
    }
    return null;
}
