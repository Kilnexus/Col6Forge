const std = @import("std");
const decl_nodes = @import("decl.zig");
const expr_nodes = @import("expr.zig");
const stmt_nodes = @import("stmt.zig");

pub const Program = struct {
    units: []ProgramUnit,
};

pub const ProgramUnitKind = enum {
    module,
    program,
    subroutine,
    function,
    block_data,
};

pub const LexicalOwnerKind = enum {
    procedure,
    module,
};

pub const ModuleAccess = struct {
    default_private: bool = false,
    private_names: []const []const u8 = &.{},
    public_names: []const []const u8 = &.{},

    pub fn isPublic(self: ModuleAccess, name: []const u8, declared_private: bool, declared_public: bool) bool {
        if (contains(self.public_names, name) or declared_public) return true;
        if (contains(self.private_names, name) or declared_private) return false;
        return !self.default_private;
    }

    fn contains(names: []const []const u8, needle: []const u8) bool {
        for (names) |name| {
            if (std.ascii.eqlIgnoreCase(name, needle)) return true;
        }
        return false;
    }
};

pub const ProgramUnit = struct {
    kind: ProgramUnitKind,
    name: []const u8,
    source: DeclSource = .{},
    end_source: DeclSource = .{},
    owner_name: ?[]const u8 = null,
    owner_kind: ?LexicalOwnerKind = null,
    is_module_procedure: bool = false,
    pure: bool = false,
    elemental: bool = false,
    recursive: bool = false,
    prelude_decl_count: usize = 0,
    bind_c: bool = false,
    bind_name: ?[]const u8 = null,
    result_name: ?[]const u8 = null,
    args: []const []const u8,
    /// Names that are dummy arguments of any ENTRY of the same procedure.
    /// Declarations are shared across entries, so a name may be declared with
    /// dummy-only attributes even when the current entry does not take it.
    procedure_dummy_names: []const []const u8 = &.{},
    /// Primary function result name for an ENTRY sibling unit. The primary
    /// result variable stays visible in every entry body; entry units carry it
    /// here instead of overriding their own `result_name`.
    procedure_result_name: ?[]const u8 = null,
    alt_return_dummy_count: usize = 0,
    decls: []decl_nodes.Decl,
    decl_sources: []DeclSource = &.{},
    module_access: ModuleAccess = .{},
    ancestor_module_names: []const []const u8 = &.{},
    use_imports: []stmt_nodes.UseStmt = &.{},
    stmts: []stmt_nodes.Stmt,
    expr_sources: []expr_nodes.ExprSource = &.{},
};

pub const DeclSource = struct {
    line: usize = 0,
    column: usize = 0,
    text: []const u8 = "",
    owner_name: ?[]const u8 = null,
};
