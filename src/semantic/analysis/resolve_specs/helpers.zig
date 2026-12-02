const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const case_insensitive = @import("../../../common/case_insensitive.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const constants = @import("../resolve_const.zig");
const decls = @import("../resolve_decls.zig");
const procedure_interfaces = @import("../check_statements/procedure_interfaces.zig");
const type_kind_selector = @import("../../type_kind_selector.zig");
const kind_selector_validation = @import("../kind_selector_validation.zig");

pub fn setNonConstantEquivalenceObjectDiagnostic(self: *context.Context, name: []const u8) void {
    var message_buf: [256]u8 = undefined;
    const message = std.fmt.bufPrint(
        &message_buf,
        "Array '{s}' at (1) with non-constant bounds cannot be an EQUIVALENCE object",
        .{name},
    ) catch "Array at (1) with non-constant bounds cannot be an EQUIVALENCE object";
    const loc = currentDeclLocation(self);
    self.setDiagnostic(loc.line, loc.column, catalog.semantic.invalid_equivalence.code, message, loc.text);
}

pub fn setParameterNotConstantDiagnostic(self: *context.Context, name: []const u8) void {
    var message_buf: [256]u8 = undefined;
    const message = std.fmt.bufPrint(
        &message_buf,
        "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)",
        .{name},
    ) catch "non-constant initialization expression at (1)";
    const loc = currentDeclLocation(self);
    self.setDiagnostic(loc.line, loc.column, catalog.semantic.parameter_not_constant.code, message, loc.text);
}

pub fn setParameterOverflowDiagnostic(
    self: *context.Context,
    name: []const u8,
    kind: ast.TypeKind,
    value: symbols.ConstValue,
) void {
    const is_nan = switch (value) {
        .real => |real| std.math.isNan(real.value),
        .complex => |complex| std.math.isNan(complex.real) or std.math.isNan(complex.imag),
        else => false,
    };
    var message_buf: [256]u8 = undefined;
    const message = if (is_nan)
        std.fmt.bufPrint(
            &message_buf,
            "Arithmetic NaN converting '{s}' at (1) to {s}",
            .{ name, typeKindName(kind) },
        ) catch "Arithmetic NaN converting constant at (1)"
    else
        std.fmt.bufPrint(
            &message_buf,
            "Arithmetic overflow converting '{s}' at (1) to {s}",
            .{ name, typeKindName(kind) },
        ) catch "Arithmetic overflow converting constant at (1)";
    const info = if (is_nan) catalog.semantic.arithmetic_nan else catalog.semantic.arithmetic_overflow;
    const loc = currentDeclLocation(self);
    self.setDiagnostic(loc.line, loc.column, info.code, message, loc.text);
}

pub fn setParameterTypeMismatchDiagnostic(
    self: *context.Context,
    name: []const u8,
    expected: ast.TypeKind,
    actual: symbols.ConstValue,
) void {
    var message_buf: [256]u8 = undefined;
    const message = std.fmt.bufPrint(
        &message_buf,
        "PARAMETER '{s}' expects {s} but got {s}",
        .{ name, typeKindName(expected), constValueKindName(actual) },
    ) catch "PARAMETER value type is incompatible with declaration";
    const loc = currentDeclLocation(self);
    self.setDiagnostic(loc.line, loc.column, catalog.semantic.parameter_type_mismatch.code, message, loc.text);
}

fn currentDeclLocation(self: *context.Context) struct { line: usize, column: usize, text: []const u8 } {
    if (self.current_decl_source) |src| {
        return .{
            .line = if (src.line == 0) 1 else src.line,
            .column = if (src.column == 0) 1 else src.column,
            .text = src.text,
        };
    }
    return .{ .line = 1, .column = 1, .text = "" };
}

pub fn hasCurrentUnitExplicitInterfaceProcedure(self: *context.Context, target_name: []const u8) bool {
    var decl_idx = self.unit.prelude_decl_count;
    while (decl_idx < self.unit.decls.len) : (decl_idx += 1) {
        const decl = self.unit.decls[decl_idx];
        if (decl != .interface_block) continue;
        for (decl.interface_block.procedure_headers) |proc_header| {
            if (std.ascii.eqlIgnoreCase(proc_header.name, target_name)) return true;
        }
    }
    return false;
}

pub fn setAttributeConflictDiagnostic(self: *context.Context, message: []const u8) void {
    const loc = currentDeclLocation(self);
    self.setDiagnosticStructured(
        loc.line,
        loc.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        loc.text,
        "conflicting declaration here",
        &.{},
        &.{},
        &.{},
    );
}

pub fn entityHasSaveAttribute(unit: ast.ProgramUnit, name: []const u8) bool {
    for (unit.decls) |decl| switch (decl) {
        .type_decl => |type_decl| {
            if (!type_decl.save) continue;
            for (type_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return true;
            }
        },
        .save => |save_decl| {
            if (save_decl.save_all) continue;
            for (save_decl.items) |item| switch (item) {
                .name => |saved_name| if (std.ascii.eqlIgnoreCase(saved_name, name)) return true,
                .common => {},
            };
        },
        else => {},
    };
    return false;
}

pub fn unitNameAttributeConflict(
    self: *context.Context,
    name: []const u8,
    asynchronous: bool,
    volatile_attr: bool,
) ?[]const u8 {
    if (!asynchronous and !volatile_attr) return null;
    if (!std.ascii.eqlIgnoreCase(name, self.unit.name)) return null;
    if (self.unit.kind == .function and self.unit.result_name == null) return null;
    const unit_kind = switch (self.unit.kind) {
        .module => "MODULE",
        .program => "PROGRAM",
        .subroutine => "SUBROUTINE",
        .block_data => "BLOCK DATA",
        .function => "FUNCTION",
    };
    const attribute = if (asynchronous) "ASYNCHRONOUS" else "VOLATILE";
    return std.fmt.allocPrint(self.arena, "{s} attribute conflicts with {s}", .{ unit_kind, attribute }) catch "program unit attribute conflict";
}

pub fn setInvalidEquivalenceDiagnostic(self: *context.Context, message: []const u8) void {
    const loc = currentDeclLocation(self);
    self.setDiagnosticStructured(
        loc.line,
        loc.column,
        catalog.semantic.invalid_equivalence.code,
        message,
        loc.text,
        "invalid EQUIVALENCE here",
        &.{},
        &.{},
        &.{},
    );
}

pub fn setSourceDiagnostic(self: *context.Context, source: ast.DeclSource, message: []const u8) void {
    self.setCurrentDeclSource(source);
    self.setDiagnosticStructured(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
        "conflicting declaration here",
        &.{},
        &.{},
        &.{},
    );
}

pub fn typeKindName(kind: ast.TypeKind) []const u8 {
    return switch (kind) {
        .integer => "INTEGER",
        .real => "REAL",
        .double_precision => "DOUBLE PRECISION",
        .complex => "COMPLEX",
        .complex_double => "DOUBLE COMPLEX",
        .logical => "LOGICAL",
        .character => "CHARACTER",
        .derived => "TYPE",
    };
}

pub fn constValueKindName(value: symbols.ConstValue) []const u8 {
    return switch (value) {
        .integer => "INTEGER",
        .real => |v| if (v.is_double) "DOUBLE PRECISION" else "REAL",
        .complex => |v| if (v.is_double) "DOUBLE COMPLEX" else "COMPLEX",
        .logical => "LOGICAL",
        .string => "CHARACTER",
    };
}

pub fn resolvedDeclTypeSpec(
    self: *context.Context,
    base_type_kind: ast.TypeKind,
    derived_type_name: ?[]const u8,
    kind_selector: ?*ast.Expr,
    polymorphic: bool,
    assumed_type: bool,
) !symbols.TypeSpec {
    if (base_type_kind == .derived) {
        const name = derived_type_name orelse {
            if (polymorphic) return symbols.TypeSpec.fromKind(.derived).withPolymorphic(true);
            if (assumed_type) return symbols.TypeSpec.fromKind(.derived).withAssumedType(true);
            return error.UnexpectedTypeDecl;
        };
        if (!symbols_mod.hasDerivedType(self, name)) {
            const loc = currentDeclLocation(self);
            self.setDiagnostic(
                loc.line,
                loc.column,
                catalog.semantic.unexpected_type_decl.code,
                "is being used before it is defined",
                loc.text,
            );
            return error.UnexpectedTypeDecl;
        }
        return symbols.TypeSpec.fromDerived(name);
    }
    if (kind_selector == null) return symbols.TypeSpec.fromResolvedKind(base_type_kind, base_type_kind, null);
    try kind_selector_validation.requireNamedConstant(self, kind_selector.?);
    try kind_selector_validation.requireIntegerIntrinsicResult(self, kind_selector.?);
    try kindSelectorMustBeIntrinsic(self, kind_selector);
    const selector_is_type_parameter = switch (kind_selector.?.*) {
        .identifier => |name| kind_selector_validation.isTypeParameterName(self, name),
        else => false,
    };
    const selector_is_unresolved_parameter = switch (kind_selector.?.*) {
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk false;
            const symbol = self.symbols.items[idx];
            break :blk symbol.kind == .parameter and symbol.const_value == null;
        },
        else => false,
    };
    const selector_value = if (selector_is_type_parameter or selector_is_unresolved_parameter) null else try constants.evalConst(self, kind_selector.?);
    try kind_selector_validation.requireIntegerValue(self, selector_value);
    if (selector_value) |value| {
        if (value == .integer and !legacyKindSupported(base_type_kind, value.integer)) {
            const loc = currentDeclLocation(self);
            const message = if (value.integer <= 0)
                std.fmt.allocPrint(
                    self.arena,
                    "Kind {d} not supported for type {s} at (1)",
                    .{ value.integer, typeKindName(base_type_kind) },
                ) catch "not supported for type"
            else
                std.fmt.allocPrint(
                    self.arena,
                    "Kind {d} not supported at (1) for {s}",
                    .{ value.integer, typeKindName(base_type_kind) },
                ) catch "not supported at (1)";
            self.setDiagnostic(
                loc.line,
                loc.column,
                catalog.semantic.unexpected_type_decl.code,
                message,
                loc.text,
            );
            return error.UnexpectedTypeDecl;
        }
    }
    return type_kind_selector.resolveSpecWithConst(base_type_kind, kind_selector, selector_value);
}

fn kindSelectorMustBeIntrinsic(self: *context.Context, kind_selector: ?*ast.Expr) !void {
    const selector = kind_selector orelse return;
    switch (selector.*) {
        .call_or_subscript => |call| {
            if (symbols_mod.isIntrinsicName(call.name)) return;
            if (procedure_interfaces.hasVisibleProcedureReference(self, call.name)) {
                setAttributeConflictDiagnostic(self, "must be an intrinsic");
                return error.UnexpectedTypeDecl;
            }
        },
        else => {},
    }
}

pub fn legacyKindSupported(kind: ast.TypeKind, value: i64) bool {
    return switch (kind) {
        .integer => value == 1 or value == 2 or value == 4 or value == 8 or value == 16,
        .real, .complex => value == 4 or value == 8 or value == 10 or value == 16,
        .logical => value == 1 or value == 2 or value == 4 or value == 8,
        else => true,
    };
}

pub fn applyImplicitRuleToExistingSymbols(self: *context.Context, rule: symbols.ImplicitRule) void {
    for (self.symbols.items) |*sym| {
        if (sym.type_explicit) continue;
        if (sym.name.len == 0) continue;
        const first = std.ascii.toUpper(sym.name[0]);
        if (first < rule.start or first > rule.end) continue;
        sym.applyTypeSpec(rule.type_spec);
    }
}

pub fn hasCommonBlock(self: *context.Context, target: ?[]const u8) !bool {
    try ensureCommonBlockIndex(self);
    if (target == null) return self.common_block_names.contains(blankCommonKey());
    var key_buf: [512]u8 = undefined;
    const name = target.?;
    if (name.len <= key_buf.len) {
        for (name, 0..) |ch, i| key_buf[i] = std.ascii.toLower(ch);
        return self.common_block_names.contains(key_buf[0..name.len]);
    }
    const key = lowerDup(self.arena, name) catch return false;
    return self.common_block_names.contains(key);
}

fn ensureCommonBlockIndex(self: *context.Context) !void {
    if (self.common_blocks_indexed) return;
    for (self.unit.decls) |decl| {
        if (decl != .common) continue;
        for (decl.common.blocks) |block| {
            const key = try commonBlockKeyDup(self.arena, block.name);
            try self.common_block_names.put(key, {});
        }
    }
    self.common_blocks_indexed = true;
}

fn commonBlockKeyDup(allocator: std.mem.Allocator, name: ?[]const u8) ![]const u8 {
    if (name == null) return blankCommonKey();
    return lowerDup(allocator, name.?);
}

fn blankCommonKey() []const u8 {
    return "\x00";
}

pub const lowerDup = case_insensitive.lowerDup;

pub fn ensureImplicitRuleNoOverlap(self: *context.Context, start: u8, end: u8) !void {
    for (self.implicit.items) |existing| {
        if (existing.imported) continue;
        if (isDefaultImplicitRule(existing)) continue;
        if (!rangesOverlap(start, end, existing.start, existing.end)) continue;
        return error.InvalidImplicitRule;
    }
}

fn isDefaultImplicitRule(rule: symbols.ImplicitRule) bool {
    if (rule.type_spec.char_len != null) return false;
    if (rule.start == 'I' and rule.end == 'N' and rule.type_spec.lowered_kind == .integer) return true;
    if (rule.start == 'A' and rule.end == 'H' and rule.type_spec.lowered_kind == .real) return true;
    if (rule.start == 'O' and rule.end == 'Z' and rule.type_spec.lowered_kind == .real) return true;
    return false;
}

fn rangesOverlap(a_start: u8, a_end: u8, b_start: u8, b_end: u8) bool {
    return !(a_end < b_start or b_end < a_start);
}
