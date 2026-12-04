const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const context = @import("context.zig");

pub fn priorParameterInitializer(self: *const context.Context, name: []const u8) ?*ast.Expr {
    const limit = @min(self.current_decl_index orelse return null, self.unit.decls.len);
    for (self.unit.decls[0..limit]) |decl| switch (decl) {
        .parameter => |parameter_decl| for (parameter_decl.assigns) |assign| {
            if (std.ascii.eqlIgnoreCase(assign.name, name)) return assign.value;
        },
        .type_decl => |type_decl| {
            if (!type_decl.parameter) continue;
            for (type_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return item.init;
            }
        },
        else => {},
    };
    return null;
}

fn declDeclaresName(decl: ast.Decl, name: []const u8) bool {
    switch (decl) {
        .type_decl => |type_decl| {
            for (type_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
            }
        },
        .procedure => |procedure_decl| {
            for (procedure_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
            }
        },
        .dimension => |dimension_decl| {
            for (dimension_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
            }
        },
        .interface_block => |block| {
            for (block.procedure_headers) |header| {
                if (std.ascii.eqlIgnoreCase(header.name, name)) return true;
            }
            for (block.module_procedures) |proc_name| {
                if (std.ascii.eqlIgnoreCase(proc_name, name)) return true;
            }
            for (block.specific_procedures) |proc_name| {
                if (std.ascii.eqlIgnoreCase(proc_name, name)) return true;
            }
        },
        else => {},
    }
    return false;
}

pub fn declaresNameLaterInCurrentUnit(self: *const context.Context, name: []const u8) bool {
    const start_idx = if (self.current_decl_index) |idx| idx + 1 else 0;
    var decl_idx = start_idx;
    while (decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        if (declDeclaresName(self.unit.decls[decl_idx], name)) return true;
    }
    return false;
}

/// True when the unit declares the name in its own declaration section rather
/// than in the host declarations prepended for a contained procedure.
pub fn declaresNameInLocalDecls(self: *const context.Context, name: []const u8) bool {
    var decl_idx: usize = self.unit.prelude_decl_count;
    while (decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        if (declDeclaresName(self.unit.decls[decl_idx], name)) return true;
    }
    return false;
}

pub fn implicitNoneActive(self: *const context.Context) bool {
    return implicitNoneActiveBefore(self, self.unit.decls.len);
}

pub fn implicitNoneActiveBefore(self: *const context.Context, limit: usize) bool {
    if (self.implicit_none) return true;
    var active = false;
    var decl_idx: usize = 0;
    while (decl_idx < limit and decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .implicit) continue;
        active = decl.implicit.rules.len == 0;
    }
    return active;
}

pub fn implicitNoneExternalActive(self: *const context.Context) bool {
    for (self.unit.decls, 0..) |decl, idx| {
        if (decl != .implicit) continue;
        const source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else continue;
        if (implicitNoneSourceMentionsExternal(source.text)) return true;
    }
    return false;
}

pub fn currentImplicitNoneExternalIsDuplicate(self: *const context.Context) bool {
    const current_idx = self.current_decl_index orelse return false;
    const current_source = self.current_decl_source orelse return false;
    if (!implicitNoneSourceMentionsExternal(current_source.text)) return false;
    var idx: usize = self.unit.prelude_decl_count;
    if (idx > current_idx) idx = 0;
    while (idx < current_idx and idx < self.unit.decls.len) : (idx += 1) {
        if (self.unit.decls[idx] != .implicit) continue;
        const source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else continue;
        if (implicitNoneSourceMentionsExternal(source.text)) return true;
    }
    return false;
}

fn implicitNoneSourceMentionsExternal(text: []const u8) bool {
    return std.ascii.indexOfIgnoreCase(text, "implicit") != null and
        std.ascii.indexOfIgnoreCase(text, "none") != null and
        std.ascii.indexOfIgnoreCase(text, "external") != null;
}

pub fn currentImplicitNoneIsDuplicate(self: *const context.Context) bool {
    const current_idx = self.current_decl_index orelse return false;
    const current_source = self.current_decl_source orelse return false;
    if (!implicitSourceMentionsNone(current_source.text)) return false;
    var idx: usize = self.unit.prelude_decl_count;
    if (idx > current_idx) idx = 0;
    while (idx < current_idx and idx < self.unit.decls.len) : (idx += 1) {
        if (self.unit.decls[idx] != .implicit) continue;
        const source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else continue;
        if (!implicitSourcesShareOwner(source, current_source)) continue;
        if (implicitSourceMentionsNone(source.text)) return true;
    }
    return false;
}

pub fn currentImplicitNoneTypeFollowsMapping(self: *const context.Context) bool {
    const current_idx = self.current_decl_index orelse return false;
    const current_source = self.current_decl_source orelse return false;
    if (!implicitSourceMentionsNone(current_source.text)) return false;
    var idx: usize = self.unit.prelude_decl_count;
    if (idx > current_idx) idx = 0;
    while (idx < current_idx and idx < self.unit.decls.len) : (idx += 1) {
        if (self.unit.decls[idx] != .implicit) continue;
        const source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else continue;
        if (!implicitSourcesShareOwner(source, current_source)) continue;
        if (!implicitSourceMentionsNone(source.text)) return true;
    }
    return false;
}

pub fn currentImplicitMappingFollowsImplicitNoneType(self: *const context.Context) bool {
    const current_idx = self.current_decl_index orelse return false;
    const current_source = self.current_decl_source orelse return false;
    if (implicitSourceMentionsNone(current_source.text)) return false;
    var idx: usize = self.unit.prelude_decl_count;
    if (idx > current_idx) idx = 0;
    while (idx < current_idx and idx < self.unit.decls.len) : (idx += 1) {
        if (self.unit.decls[idx] != .implicit) continue;
        const source = if (idx < self.unit.decl_sources.len) self.unit.decl_sources[idx] else continue;
        if (!implicitSourcesShareOwner(source, current_source)) continue;
        if (!implicitSourceMentionsNone(source.text)) continue;
        if (implicitNoneMentionsTypeOrPlain(source.text)) return true;
    }
    return false;
}

fn implicitSourceMentionsNone(text: []const u8) bool {
    return std.ascii.indexOfIgnoreCase(text, "implicit") != null and
        std.ascii.indexOfIgnoreCase(text, "none") != null;
}

fn implicitNoneMentionsTypeOrPlain(text: []const u8) bool {
    if (std.ascii.indexOfIgnoreCase(text, "type") != null) return true;
    const open = std.ascii.indexOfIgnoreCase(text, "none");
    const rest = if (open) |idx| text[idx + 4 ..] else return true;
    return std.mem.indexOfAny(u8, rest, "(\t ") == null;
}
fn implicitSourcesShareOwner(previous: ast.DeclSource, current: ast.DeclSource) bool {
    const previous_owner = previous.owner_name orelse return current.owner_name == null;
    const current_owner = current.owner_name orelse return false;
    return std.ascii.eqlIgnoreCase(previous_owner, current_owner);
}
