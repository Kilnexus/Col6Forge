const ast = @import("../ast/nodes.zig");

pub const CharacterLengthKind = enum {
    none,
    constant,
    assumed,
    deferred,
};

pub const DerivedTypeParameterState = enum {
    explicit,
    defaulted,
    assumed,
    deferred,
    omitted,
};

pub const DerivedTypeParameterValue = struct {
    name: []const u8,
    attribute: ast.DerivedTypeParameterAttr,
    state: DerivedTypeParameterState,
    value: ?i64 = null,
    expr: ?*ast.Expr = null,
};

pub const TypeSpec = struct {
    declared_kind: ast.TypeKind,
    lowered_kind: ast.TypeKind,
    unsigned: bool = false,
    kind_value: ?i64 = null,
    char_len_kind: CharacterLengthKind = .none,
    char_len: ?usize = null,
    derived_type_name: ?[]const u8 = null,
    derived_type_parameters: []const DerivedTypeParameterValue = &.{},
    polymorphic: bool = false,
    assumed_type: bool = false,

    pub fn fromKind(kind: ast.TypeKind) TypeSpec {
        return .{
            .declared_kind = baseKind(kind),
            .lowered_kind = kind,
            .kind_value = null,
            .char_len_kind = if (kind == .character) .constant else .none,
            .char_len = if (kind == .character) 1 else null,
            .derived_type_name = null,
            .derived_type_parameters = &.{},
            .polymorphic = false,
        };
    }

    pub fn fromResolvedKind(
        declared_kind: ast.TypeKind,
        lowered_kind: ast.TypeKind,
        kind_value: ?i64,
    ) TypeSpec {
        var spec = fromKind(lowered_kind);
        spec.declared_kind = declared_kind;
        spec.lowered_kind = lowered_kind;
        spec.kind_value = kind_value;
        if (lowered_kind != .character) {
            spec.char_len_kind = .none;
            spec.char_len = null;
        }
        if (lowered_kind != .derived) {
            spec.derived_type_name = null;
            spec.derived_type_parameters = &.{};
            spec.polymorphic = false;
            spec.assumed_type = false;
        }
        return spec;
    }

    pub fn fromDerived(name: []const u8) TypeSpec {
        var spec = fromKind(.derived);
        spec.declared_kind = .derived;
        spec.lowered_kind = .derived;
        spec.derived_type_name = name;
        return spec;
    }

    pub fn withPolymorphic(self: TypeSpec, polymorphic: bool) TypeSpec {
        var out = self;
        if (out.lowered_kind != .derived) {
            out.polymorphic = false;
            return out;
        }
        out.polymorphic = polymorphic;
        return out;
    }

    pub fn withDerivedTypeParameters(
        self: TypeSpec,
        parameters: []const DerivedTypeParameterValue,
    ) TypeSpec {
        var out = self;
        if (out.lowered_kind != .derived) {
            out.derived_type_parameters = &.{};
            return out;
        }
        out.derived_type_parameters = parameters;
        return out;
    }

    pub fn withAssumedType(self: TypeSpec, assumed_type: bool) TypeSpec {
        var out = self;
        if (out.lowered_kind != .derived) {
            out.assumed_type = false;
            return out;
        }
        out.assumed_type = assumed_type;
        return out;
    }

    pub fn withCharacterLength(
        self: TypeSpec,
        len_kind: CharacterLengthKind,
        len: ?usize,
    ) TypeSpec {
        var out = self;
        if (out.lowered_kind != .character) {
            out.char_len_kind = .none;
            out.char_len = null;
            return out;
        }
        out.char_len_kind = len_kind;
        out.char_len = len;
        return out;
    }

    pub fn baseKind(kind: ast.TypeKind) ast.TypeKind {
        return switch (kind) {
            .double_precision => .real,
            .complex_double => .complex,
            else => kind,
        };
    }
};
