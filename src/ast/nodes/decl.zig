const expr_nodes = @import("expr.zig");

const Expr = expr_nodes.Expr;

pub const TypeKind = enum {
    integer,
    real,
    double_precision,
    complex,
    complex_double,
    logical,
    character,
    derived,
};

pub const DerivedTypeParameterAttr = enum {
    kind,
    len,
};

pub const DerivedTypeParameterActualKind = enum {
    explicit,
    assumed,
    deferred,
};

pub const DerivedTypeParameterActual = struct {
    keyword: ?[]const u8 = null,
    kind: DerivedTypeParameterActualKind = .explicit,
    value: ?*Expr = null,
};

pub const DerivedTypeParameter = struct {
    name: []const u8,
    attribute: ?DerivedTypeParameterAttr = null,
    type_kind: TypeKind = .integer,
    dims: []*Expr = &.{},
    default_value: ?*Expr = null,
    source: @import("program.zig").DeclSource = .{},
};

pub const Decl = union(enum) {
    implicit: ImplicitDecl,
    type_decl: TypeDecl,
    bind_entity: BindEntityDecl,
    procedure: ProcedureDecl,
    derived_type_def: DerivedTypeDef,
    interface_block: InterfaceBlock,
    import: NameListDecl,
    intent: IntentDecl,
    optional: NameListDecl,
    value: NameListDecl,
    dimension: DimensionDecl,
    parameter: ParameterDecl,
    common: CommonDecl,
    equivalence: EquivalenceDecl,
    external: NameListDecl,
    intrinsic: NameListDecl,
    save: SaveDecl,
};

pub const TypeDecl = struct {
    type_kind: TypeKind,
    unsigned: bool = false,
    kind_selector: ?*Expr = null,
    derived_type_name: ?[]const u8 = null,
    derived_type_actuals: []const DerivedTypeParameterActual = &.{},
    derived_type_actuals_present: bool = false,
    polymorphic: bool = false,
    assumed_type: bool = false,
    items: []Declarator,
    parameter: bool = false,
    intrinsic_named_constant: bool = false,
    kind_parameter: bool = false,
    len_parameter: bool = false,
    private: bool = false,
    public: bool = false,
    protected: bool = false,
    save: bool = false,
    allocatable: bool = false,
    pointer: bool = false,
    target: bool = false,
    optional: bool = false,
    intent: ?IntentKind = null,
    external: bool = false,
    asynchronous: bool = false,
    contiguous: bool = false,
    value_attr: bool = false,
    volatile_attr: bool = false,
    bind_c: bool = false,
    bind_name_expr: ?*Expr = null,
    /// Pointee names declared through legacy Cray POINTER(pointer, pointee) syntax.
    cray_pointee_names: []const []const u8 = &.{},
    /// True when the declaration was imported from a used module's prelude and
    /// therefore is not a declaration statement of the unit being analyzed.
    imported: bool = false,
};

pub const BindEntityDecl = struct {
    names: []const []const u8,
    common_blocks: []const []const u8 = &.{},
    bind_name_expr: ?*Expr = null,
};

pub const ProcedureTypeSpec = struct {
    type_kind: TypeKind,
    kind_selector: ?*Expr = null,
    derived_type_name: ?[]const u8 = null,
    derived_type_actuals: []const DerivedTypeParameterActual = &.{},
    derived_type_actuals_present: bool = false,
    polymorphic: bool = false,
    assumed_type: bool = false,
};

pub const ProcedureInterface = union(enum) {
    none,
    name: []const u8,
    type_spec: ProcedureTypeSpec,
};

pub const ProcedureDecl = struct {
    interface: ProcedureInterface = .none,
    items: []Declarator,
    pointer: bool = false,
    optional: bool = false,
    save: bool = false,
    nopass: bool = false,
    pass_name: ?[]const u8 = null,
    private: bool = false,
    public: bool = false,
};

pub const InterfaceProcedure = struct {
    kind: @import("program.zig").ProgramUnitKind,
    name: []const u8,
    module_prefix: bool = false,
    source: @import("program.zig").DeclSource = .{},
    end_source: @import("program.zig").DeclSource = .{},
    pure: bool = false,
    elemental: bool = false,
    recursive: bool = false,
    bind_c: bool = false,
    bind_name: ?[]const u8 = null,
    result_name: ?[]const u8 = null,
    args: []const []const u8,
    alt_return_dummy_count: usize = 0,
    type_spec: ?ProcedureTypeSpec = null,
    decls: []const Decl = &.{},
    decl_sources: []const @import("program.zig").DeclSource = &.{},
};

pub const DerivedTypeDef = struct {
    name: []const u8,
    parameters: []const DerivedTypeParameter = &.{},
    parameter_list_present: bool = false,
    parent_name: ?[]const u8 = null,
    private: bool = false,
    public: bool = false,
    abstract: bool = false,
    sequence: bool = false,
    bind_c: bool = false,
    /// Source of the TYPE header line, used for diagnostics that belong to
    /// the parameterized type declaration itself rather than a component.
    source: @import("program.zig").DeclSource = .{},
    /// Source of the END TYPE line.
    end_source: @import("program.zig").DeclSource = .{},
    components: []const TypeDecl = &.{},
    component_sources: []const @import("program.zig").DeclSource = &.{},
    procedure_components: []const ProcedureDecl = &.{},
    procedure_component_sources: []const @import("program.zig").DeclSource = &.{},
    bindings: []const TypeBoundProcedureBinding = &.{},
    final_subroutines: []const []const u8 = &.{},
    /// True when the definition was imported from a used module's prelude and
    /// therefore is not a declaration of the unit being analyzed.
    imported: bool = false,
};

pub const TypeBoundProcedureBinding = struct {
    name: []const u8,
    owner_name: ?[]const u8 = null,
    owner_kind: ?@import("program.zig").LexicalOwnerKind = null,
    source: @import("program.zig").DeclSource = .{},
    is_generic: bool = false,
    interface_name: ?[]const u8 = null,
    implementation_name: ?[]const u8 = null,
    deferred: bool = false,
    nopass: bool = false,
    pass_name: ?[]const u8 = null,
    private: bool = false,
    non_overridable: bool = false,
    syntax_error_message: ?[]const u8 = null,
};

pub const InterfaceBlock = struct {
    abstract: bool = false,
    name: ?[]const u8 = null,
    module_procedures: []const []const u8 = &.{},
    module_procedure_sources: []const @import("program.zig").DeclSource = &.{},
    specific_procedures: []const []const u8 = &.{},
    specific_procedure_sources: []const @import("program.zig").DeclSource = &.{},
    procedures: []const []const u8 = &.{},
    procedure_sources: []const @import("program.zig").DeclSource = &.{},
    procedure_headers: []const InterfaceProcedure = &.{},
    /// Interface synthesized by ENTRY expansion to make the procedure's other
    /// entries visible inside a sibling entry body. Contained-procedure
    /// interfaces are not marked.
    synthetic_entry_siblings: bool = false,
};

pub const DimensionDecl = struct {
    items: []Declarator,
    allocatable: bool = false,
    pointer: bool = false,
    target: bool = false,
    asynchronous: bool = false,
    volatile_attr: bool = false,
};

pub const ParameterDecl = struct {
    assigns: []ParamAssign,
};

pub const ParamAssign = struct {
    name: []const u8,
    value: *Expr,
};

pub const CommonDecl = struct {
    blocks: []CommonBlock,
};

pub const CommonBlock = struct {
    name: ?[]const u8,
    items: []Declarator,
};

pub const EquivalenceDecl = struct {
    groups: []EquivalenceGroup,
};

pub const EquivalenceGroup = struct {
    items: []*Expr,
};

pub const ImplicitDecl = struct {
    rules: []ImplicitRule,
};

pub const ImplicitRule = struct {
    start: u8,
    end: u8,
    type_kind: TypeKind,
    kind_selector: ?*Expr = null,
    char_len: ?*Expr,
    derived_type_name: ?[]const u8 = null,
    polymorphic: bool = false,
};

pub const NameListDecl = struct {
    names: []const []const u8,
    namelist_groups: []const NamelistGroup = &.{},
};

pub const NamelistGroup = struct {
    name: []const u8,
    objects: []const []const u8,
};

pub const IntentKind = enum {
    in,
    out,
    inout,
};

pub const IntentDecl = struct {
    kind: IntentKind,
    names: []const []const u8,
};

pub const SaveItem = union(enum) {
    name: []const u8,
    common: ?[]const u8,
};

pub const SaveDecl = struct {
    items: []SaveItem,
    save_all: bool,
};

pub const Declarator = struct {
    name: []const u8,
    dims: []*Expr,
    char_len: ?*Expr,
    char_len_deferred: bool = false,
    no_arg_check: bool = false,
    init: ?*Expr = null,
};
