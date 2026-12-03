//! Call-argument intrinsic constraint checks for MOVE_ALLOC, MVBITS,
//! RANDOM_INIT/RANDOM_SEED, the legacy character intrinsics, and the
//! DATE_AND_TIME/GET_* command intrinsics.

const std = @import("std");
const ast = @import("../../../../../ast/nodes.zig");
const context = @import("../../../context.zig");
const resolve_expr = @import("../../../resolve_expr.zig");
const resolve_symbols = @import("../../../resolve_symbols.zig");
const expr_attributes = @import("../../../expr_attributes.zig");
const procedure_call_diagnostics = @import("../../procedure_call_diagnostics.zig");
const static_shapes = @import("../../static_shapes.zig");
const mvbits_constraints = @import("mvbits_constraints.zig");
const command_intrinsics = @import("command_intrinsics.zig");
const intrinsics_expr_constraints = @import("intrinsics_expr_constraints.zig");

const CheckError = anyerror;

const exprIsVariableDefinitionActual = procedure_call_diagnostics.exprIsVariableDefinitionActual;
const emitIntrinsicArgDiagnostic = intrinsics_expr_constraints.emitIntrinsicArgDiagnostic;
const constIntegerScalarOrSingleElement = intrinsics_expr_constraints.constIntegerScalarOrSingleElement;
const integerStorageBits = intrinsics_expr_constraints.integerStorageBits;

const IntrinsicCallActual = struct {
    keyword: ?[]const u8 = null,
    value: *ast.Expr,
};

fn duplicateKeywordActual(args: []const ast.CallArg, keyword_name: []const u8) ?IntrinsicCallActual {
    var seen = false;
    for (args) |arg| {
        if (arg != .expr) continue;
        const actual = arg.expr;
        const keyword = actual.keyword orelse continue;
        if (!std.ascii.eqlIgnoreCase(keyword, keyword_name)) continue;
        if (seen) return .{ .keyword = keyword, .value = actual.value };
        seen = true;
    }
    return null;
}

fn nthOrKeywordActual(args: []const ast.CallArg, position: usize, keyword_name: ?[]const u8) ?IntrinsicCallActual {
    if (keyword_name) |keyword| {
        for (args) |arg| {
            if (arg != .expr) continue;
            const actual = arg.expr;
            if (actual.keyword) |kw| {
                if (std.ascii.eqlIgnoreCase(kw, keyword)) return .{ .keyword = kw, .value = actual.value };
            }
        }
    }
    var positional_idx: usize = 0;
    for (args) |arg| {
        if (arg != .expr) continue;
        const actual = arg.expr;
        if (actual.keyword != null) continue;
        if (positional_idx == position) return .{ .keyword = null, .value = actual.value };
        positional_idx += 1;
    }
    return null;
}

fn emitDuplicateIntrinsicKeywordDiagnostic(
    self: *context.Context,
    actual: IntrinsicCallActual,
    keyword_name: []const u8,
) CheckError {
    return emitIntrinsicArgDiagnostic(
        self,
        actual.value,
        std.fmt.allocPrint(self.arena, "Keyword '{s}' at (1) has already appeared in the current argument list", .{keyword_name}) catch "duplicate keyword in intrinsic call",
    );
}

fn exprIsScalarIntegerVariableAtLeastKind(self: *context.Context, expr_node: *ast.Expr, min_kind: i64) bool {
    if (!exprIsVariableDefinitionActual(self, expr_node)) return false;
    if (resolve_expr.exprRank(self, expr_node) != 0) return false;
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    if (spec.lowered_kind != .integer) return false;
    return spec.kind_value == null or spec.kind_value.? >= min_kind;
}

fn exprIsScalarCharacterVariableKindOne(self: *context.Context, expr_node: *ast.Expr) bool {
    if (!exprIsVariableDefinitionActual(self, expr_node)) return false;
    if (resolve_expr.exprRank(self, expr_node) != 0) return false;
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    if (spec.lowered_kind != .character) return false;
    return spec.kind_value == null or spec.kind_value.? == 1;
}

fn exprIsScalarCharacterKindOne(self: *context.Context, expr_node: *ast.Expr) bool {
    if (resolve_expr.exprRank(self, expr_node) != 0) return false;
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return false;
    if (spec.lowered_kind != .character) return false;
    return spec.kind_value == null or spec.kind_value.? == 1;
}

fn typeStringForCharacterActual(self: *context.Context, expr_node: *ast.Expr) []const u8 {
    const spec = resolve_expr.exprTypeSpec(self, expr_node) catch return "CHARACTER(*)";
    if (spec.lowered_kind != .character) return "CHARACTER(*)";
    const len_text = if (spec.char_len) |len|
        std.fmt.allocPrint(self.arena, "{d}", .{len}) catch "*"
    else
        "*";
    const kind_value = spec.kind_value orelse 1;
    return std.fmt.allocPrint(self.arena, "CHARACTER({s},{d})", .{ len_text, kind_value }) catch "CHARACTER(*)";
}

fn emitCharacterKindOneIntrinsicDiagnostic(
    self: *context.Context,
    expr_node: *ast.Expr,
    use_conversion_text: bool,
) CheckError {
    const message = if (use_conversion_text)
        std.fmt.allocPrint(self.arena, "'{s}' to 'CHARACTER(*)'", .{typeStringForCharacterActual(self, expr_node)}) catch "character kind mismatch"
    else
        "must be of kind 1";
    return emitIntrinsicArgDiagnostic(self, expr_node, message);
}

pub fn checkMoveAllocCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    if (duplicateKeywordActual(args, "stat")) |dup| return emitDuplicateIntrinsicKeywordDiagnostic(self, dup, "stat");
    if (duplicateKeywordActual(args, "errmsg")) |dup| return emitDuplicateIntrinsicKeywordDiagnostic(self, dup, "errmsg");

    const from_actual = nthOrKeywordActual(args, 0, "from");
    const to_actual = nthOrKeywordActual(args, 1, "to");

    if (from_actual) |actual| {
        if (moveAllocViolatesIntentIn(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "cannot be INTENT(IN)");
        }
    }
    if (to_actual) |actual| {
        if (moveAllocViolatesIntentIn(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "cannot be INTENT(IN)");
        }
    }
    if (from_actual != null and to_actual != null) {
        if (moveAllocDesignatorsConflict(from_actual.?.value, to_actual.?.value)) {
            return emitIntrinsicArgDiagnostic(self, to_actual.?.value, "violates aliasing restrictions");
        }
        const from_spec = resolve_expr.exprTypeSpec(self, from_actual.?.value) catch null;
        const to_spec = resolve_expr.exprTypeSpec(self, to_actual.?.value) catch null;
        if (from_spec != null and to_spec != null and from_spec.?.polymorphic and !to_spec.?.polymorphic) {
            return emitIntrinsicArgDiagnostic(self, to_actual.?.value, "must be polymorphic if FROM is polymorphic");
        }
    }

    if (nthOrKeywordActual(args, 2, "stat")) |actual| {
        if (!exprIsScalarIntegerVariableAtLeastKind(self, actual.value, 2)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "STAT= argument at (1) must be a scalar INTEGER variable of at least kind 2");
        }
    }
    if (nthOrKeywordActual(args, 3, "errmsg")) |actual| {
        if (!exprIsScalarCharacterVariableKindOne(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "ERRMSG= argument at (1) must be a scalar CHARACTER variable of at least kind 1");
        }
    }
}

pub fn checkMvbitsCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    try mvbits_constraints.checkShapeConformance(self, args);

    const from = nthOrKeywordActual(args, 0, "from") orelse return;
    const frompos = nthOrKeywordActual(args, 1, "frompos") orelse return;
    const len = nthOrKeywordActual(args, 2, "len") orelse return;
    const to = nthOrKeywordActual(args, 3, "to") orelse return;
    const topos = nthOrKeywordActual(args, 4, "topos") orelse return;

    const from_pos_value = try constIntegerScalarOrSingleElement(self, frompos.value) orelse return;
    const len_value = try constIntegerScalarOrSingleElement(self, len.value) orelse return;
    const to_pos_value = try constIntegerScalarOrSingleElement(self, topos.value) orelse return;
    if (from_pos_value < 0) return emitIntrinsicArgDiagnostic(self, frompos.value, "must be nonnegative");
    if (len_value < 0) return emitIntrinsicArgDiagnostic(self, len.value, "must be nonnegative");
    if (to_pos_value < 0) return emitIntrinsicArgDiagnostic(self, topos.value, "must be nonnegative");
    const from_bits = try integerStorageBits(self, from.value) orelse return;
    const to_bits = try integerStorageBits(self, to.value) orelse return;
    if (from_pos_value + len_value > from_bits) return emitIntrinsicArgDiagnostic(self, frompos.value, "must be less than");
    if (to_pos_value + len_value > to_bits) return emitIntrinsicArgDiagnostic(self, topos.value, "must be less than");
}

pub fn checkRandomInitCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    const repeatable = nthOrKeywordActual(args, 0, "repeatable");
    const image_distinct = nthOrKeywordActual(args, 1, "image_distinct");
    if (repeatable) |actual| try checkRandomInitLogicalScalar(self, actual.value);
    if (image_distinct) |actual| try checkRandomInitLogicalScalar(self, actual.value);
}

fn checkRandomInitLogicalScalar(self: *context.Context, expr_node: *ast.Expr) CheckError!void {
    if (resolve_expr.exprRank(self, expr_node) != 0) {
        return emitIntrinsicArgDiagnostic(self, expr_node, "must be a scalar");
    }
    const spec = try resolve_expr.exprTypeSpec(self, expr_node);
    if (spec.lowered_kind != .logical) {
        return emitIntrinsicArgDiagnostic(self, expr_node, "must be LOGICAL");
    }
}

pub fn checkRandomSeedCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    const size_actual = nthOrKeywordActual(args, 0, "size");
    const put_actual = nthOrKeywordActual(args, 1, "put");
    const get_actual = nthOrKeywordActual(args, 2, "get");

    if (get_actual) |actual| try checkRandomSeedActualSize(self, actual, "get");
    if (put_actual) |actual| try checkRandomSeedActualSize(self, actual, "put");

    if (size_actual) |actual| {
        if (moveAllocViolatesIntentIn(self, actual.value)) {
            return emitIntrinsicArgDiagnostic(self, actual.value, "cannot be INTENT(IN)");
        }
    }

    var guaranteed_present: usize = 0;
    if (size_actual) |actual| {
        if (!exprIsOptionalDummy(self, actual.value)) guaranteed_present += 1;
    }
    if (put_actual) |actual| {
        if (!exprIsOptionalDummy(self, actual.value)) guaranteed_present += 1;
    }
    if (get_actual) |actual| {
        if (!exprIsOptionalDummy(self, actual.value)) guaranteed_present += 1;
    }
    if (guaranteed_present > 1) {
        const diagnostic_actual = get_actual orelse put_actual orelse size_actual orelse return;
        return emitIntrinsicArgDiagnostic(self, diagnostic_actual.value, "Too many arguments");
    }
}

fn checkRandomSeedActualSize(self: *context.Context, actual: IntrinsicCallActual, word: []const u8) CheckError!void {
    const count = staticActualElementCount(self, actual.value) orelse return;
    // libgfortran's RNG master state is 32 bytes; with default 4-byte integers
    // GET/PUT need at least 8 elements.
    const needed: i64 = 8;
    if (count >= needed) return;
    const message = try std.fmt.allocPrint(
        self.arena,
        "Size of '{s}' argument of 'random_seed' intrinsic at (1) too small ({d}/{d})",
        .{ word, count, needed },
    );
    return emitIntrinsicArgDiagnostic(self, actual.value, message);
}

fn staticActualElementCount(self: *context.Context, expr_node: *ast.Expr) ?i64 {
    if (resolve_expr.exprRank(self, expr_node) == 0) return 1;
    const shape = static_shapes.staticShapeForExpr(self, expr_node) orelse return null;
    var total: i64 = 1;
    for (shape) |extent| total = std.math.mul(i64, total, extent) catch return null;
    return total;
}

fn exprIsOptionalDummy(self: *context.Context, expr_node: *ast.Expr) bool {
    const name = switch (expr_node.*) {
        .identifier => |ident| ident,
        else => return false,
    };
    for (self.unit.decls) |decl| {
        switch (decl) {
            .type_decl => |type_decl| {
                if (!type_decl.optional) continue;
                for (type_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .procedure => |procedure_decl| {
                if (!procedure_decl.optional) continue;
                for (procedure_decl.items) |item| {
                    if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
                }
            },
            .optional => |optional_decl| {
                for (optional_decl.names) |opt_name| {
                    if (std.ascii.eqlIgnoreCase(opt_name, name)) return true;
                }
            },
            else => {},
        }
    }
    return false;
}

fn moveAllocViolatesIntentIn(self: *context.Context, expr_node: *ast.Expr) bool {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const sig = resolve_symbols.lookupKnownProcedureSig(self, self.unit.name) orelse break :blk false;
            for (sig.args) |arg| {
                if (!std.ascii.eqlIgnoreCase(arg.name, name)) continue;
                break :blk arg.intent == .in and !arg.pointer;
            }
            break :blk false;
        },
        .component => |comp| blk: {
            if (exprHasPointerAttribute(self, comp.base)) break :blk false;
            break :blk moveAllocViolatesIntentIn(self, comp.base);
        },
        else => false,
    };
}

fn moveAllocDesignatorsConflict(a: *ast.Expr, b: *ast.Expr) bool {
    return sameMoveAllocDesignator(a, b) or moveAllocAncestorOf(a, b) or moveAllocAncestorOf(b, a);
}

fn sameMoveAllocDesignator(a: *ast.Expr, b: *ast.Expr) bool {
    return switch (a.*) {
        .identifier => switch (b.*) {
            .identifier => std.ascii.eqlIgnoreCase(a.identifier, b.identifier),
            else => false,
        },
        .component => |a_comp| switch (b.*) {
            .component => |b_comp| !a_comp.has_parens and !b_comp.has_parens and std.ascii.eqlIgnoreCase(a_comp.name, b_comp.name) and sameMoveAllocDesignator(a_comp.base, b_comp.base),
            else => false,
        },
        else => false,
    };
}

fn moveAllocAncestorOf(ancestor: *ast.Expr, expr_node: *ast.Expr) bool {
    var current = moveAllocParentDesignator(expr_node);
    while (current) |parent| : (current = moveAllocParentDesignator(parent)) {
        if (sameMoveAllocDesignator(ancestor, parent)) return true;
    }
    return false;
}

fn moveAllocParentDesignator(expr_node: *ast.Expr) ?*ast.Expr {
    return switch (expr_node.*) {
        .component => |comp| comp.base,
        else => null,
    };
}

pub fn checkDateAndTimeCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkDateAndTime(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

pub fn checkGetCommandCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkGetCommand(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

pub fn checkGetCommandArgumentCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkGetCommandArgument(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

pub fn checkGetEnvironmentVariableCallConstraints(self: *context.Context, args: []const ast.CallArg) CheckError!void {
    return command_intrinsics.checkGetEnvironmentVariable(self, args, .{
        .exprIsScalarCharacterVariableKindOne = exprIsScalarCharacterVariableKindOne,
        .exprIsScalarCharacterKindOne = exprIsScalarCharacterKindOne,
        .emitCharacterKindOneIntrinsicDiagnostic = emitCharacterKindOneIntrinsicDiagnostic,
    });
}

pub fn checkLegacyWidecharCallConstraints(self: *context.Context, name: []const u8, args: []const ast.CallArg) CheckError!void {
    const conversion_style =
        std.ascii.eqlIgnoreCase(name, "getenv") or
        std.ascii.eqlIgnoreCase(name, "system");
    const char_positions: ?[]const usize = blk: {
        if (std.ascii.eqlIgnoreCase(name, "ctime")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "chdir")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "chmod")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "fdate")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "gerror")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "getcwd")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "getenv")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "getarg")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "getlog")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "fgetc")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "fget")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "fputc")) break :blk &.{1};
        if (std.ascii.eqlIgnoreCase(name, "fput")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "hostnm")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "link")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "perror")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "rename")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "lstat")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "stat")) break :blk &.{0};
        if (std.ascii.eqlIgnoreCase(name, "symlnk")) break :blk &.{ 0, 1 };
        if (std.ascii.eqlIgnoreCase(name, "system")) break :blk &.{0};
        break :blk null;
    };
    if (char_positions) |positions| {
        for (positions) |pos| {
            if (nthOrKeywordActual(args, pos, null)) |actual| {
                if (!exprIsScalarCharacterVariableKindOne(self, actual.value)) {
                    return emitCharacterKindOneIntrinsicDiagnostic(self, actual.value, conversion_style);
                }
            }
        }
    }
}

fn exprHasPointerAttribute(self: *context.Context, expr_node: *ast.Expr) bool {
    return expr_attributes.isPointerEntity(self, expr_node);
}
