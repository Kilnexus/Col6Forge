const std = @import("std");
const decl_nodes = @import("decl.zig");

pub const ImpliedDo = struct {
    items: []*Expr,
    var_name: []const u8,
    start: *Expr,
    end: *Expr,
    step: ?*Expr,
};

pub const ArrayConstructorTypeSpec = struct {
    type_kind: decl_nodes.TypeKind,
    kind_selector: ?*Expr = null,
    derived_type_name: ?[]const u8 = null,
    polymorphic: bool = false,
    assumed_type: bool = false,
};

pub const ArrayConstructor = struct {
    type_spec: ?ArrayConstructorTypeSpec = null,
    items: []*Expr,
};

pub const SourceRef = struct {
    line: usize = 0,
    column: usize = 0,
    text: []const u8 = "",
    text_offset: ?usize = null,
};

pub const Expr = union(enum) {
    identifier: []const u8,
    literal: Literal,
    array_constructor: ArrayConstructor,
    call_or_subscript: CallOrSubscript,
    substring: SubstringExpr,
    component: ComponentExpr,
    dim_range: DimRange,
    unary: UnaryExpr,
    binary: BinaryExpr,
    complex_literal: ComplexLiteral,
    implied_do: ImpliedDo,
};

pub const ExprSource = struct {
    expr: *Expr,
    source: SourceRef = .{},
};

pub fn assignmentKeywordBefore(source: SourceRef) ?[]const u8 {
    var idx = source.text_offset orelse source.column -| 1;
    if (idx > source.text.len) return null;
    while (idx > 0 and std.ascii.isWhitespace(source.text[idx - 1])) idx -= 1;
    if (idx == 0 or source.text[idx - 1] != '=') return null;
    return keywordBeforeEquals(source.text, idx - 1);
}

fn keywordBeforeEquals(text: []const u8, equals_idx: usize) ?[]const u8 {
    var end = equals_idx;
    while (end > 0 and std.ascii.isWhitespace(text[end - 1])) end -= 1;
    var start = end;
    while (start > 0 and (std.ascii.isAlphanumeric(text[start - 1]) or text[start - 1] == '_')) start -= 1;
    return if (start == end) null else text[start..end];
}

pub fn sameScalarExpression(left: *const Expr, right: *const Expr) bool {
    return switch (left.*) {
        .identifier => |name| right.* == .identifier and std.ascii.eqlIgnoreCase(name, right.identifier),
        .literal => |literal| right.* == .literal and
            literal.kind == right.literal.kind and
            std.mem.eql(u8, literal.text, right.literal.text),
        else => false,
    };
}

pub const DimRange = struct {
    lower: ?*Expr,
    upper: *Expr,
    stride: ?*Expr = null,
    assumed_shape: bool = false,
    from_dotdot: bool = false,
};

pub const Literal = struct {
    kind: LiteralKind,
    text: []const u8,
    unsigned_kind: ?u8 = null,
};

pub const LiteralKind = enum {
    integer,
    real,
    string,
    hollerith,
    logical,
    assumed_size,
};

pub const CallOrSubscript = struct {
    name: []const u8,
    args: []*Expr,
    /// Set when the designator carried a coarray image selector suffix.
    coindexed: bool = false,
};

pub const SubstringExpr = struct {
    name: []const u8,
    args: []*Expr,
    start: ?*Expr,
    end: ?*Expr,
};

pub const ComponentExpr = struct {
    base: *Expr,
    name: []const u8,
    args: []*Expr = &.{},
    has_parens: bool = false,
    /// Set when the part-ref carried a coarray image selector suffix.
    coindexed: bool = false,
};

pub const ComplexLiteral = struct {
    real: *Expr,
    imag: *Expr,
};

pub const UnaryExpr = struct {
    op: UnaryOp,
    expr: *Expr,
};

pub const UnaryOp = enum {
    plus,
    minus,
    not,
};

pub const BinaryExpr = struct {
    op: BinaryOp,
    left: *Expr,
    right: *Expr,
};

pub const BinaryOp = enum {
    add,
    sub,
    mul,
    div,
    concat,
    power,
    eq,
    ne,
    lt,
    le,
    gt,
    ge,
    and_,
    or_,
    eqv,
    neqv,
};
