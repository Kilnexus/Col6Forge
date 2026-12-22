//! PARAMETER application, including PARAMETER attribute declarations.
//!
//! Split out of `resolve_specs/mod.zig`; behavior is unchanged.
const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const catalog = @import("../../../common/error_catalog.zig");
const context = @import("../context.zig");
const symbols = @import("../../symbol/mod.zig");
const literal_utils = @import("../../evaluator/literals.zig");
const symbols_mod = @import("../resolve_symbols.zig");
const constants = @import("../resolve_const.zig");
const check_const = @import("../check_const.zig");
const helpers = @import("helpers.zig");
const assumed_size = @import("../assumed_size.zig");
const init_state = @import("../declaration_initialization_state.zig");
const initializer_array_limits = @import("../initializer_array_limits.zig");
const intrinsics_expr_constraints = @import("../check_statements/procedure_calls/support/intrinsics_expr_constraints.zig");

const setAttributeConflictDiagnostic = helpers.setAttributeConflictDiagnostic;
const setSourceDiagnostic = helpers.setSourceDiagnostic;
const setParameterTypeMismatchDiagnostic = helpers.setParameterTypeMismatchDiagnostic;
const setParameterOverflowDiagnostic = helpers.setParameterOverflowDiagnostic;

pub fn applyParameterSpec(self: *context.Context, param: ast.ParameterDecl) !void {
    for (param.assigns) |assign| {
        if (helpers.entityHasSaveAttribute(self.unit, assign.name)) {
            setAttributeConflictDiagnostic(self, "PARAMETER attribute conflicts with SAVE");
            return error.DuplicateDeclaration;
        }
        if (init_state.initializedSource(self, assign.name) != null) {
            setAttributeConflictDiagnostic(self, "Initializing already initialized variable");
            return error.DuplicateDeclaration;
        }
        const idx = try symbols_mod.ensureDeclaredSymbol(self, assign.name);
        {
            const sym = &self.symbols.items[idx];
            sym.kind = .parameter;
            sym.storage = .local;
        }
        // `&self.symbols.items[idx]` must never be held across calls that can
        // intern another symbol: the backing array may be reallocated and the
        // pointer would dangle (observed as a corrupt lowered_kind tag).
        if (self.symbols.items[idx].isCharacter() and characterParameterInitializerKindMismatch(self, self.symbols.items[idx], assign.value)) {
            setAttributeConflictDiagnostic(self, "Character parameter initializer cannot be converted to the declared CHARACTER kind");
            return error.InvalidArgumentCount;
        }
        try initializer_array_limits.validate(self, assign.name, assign.value);
        if (self.symbols.items[idx].dims.len != 0) {
            try intrinsics_expr_constraints.checkParameterBitConstraints(self, assign.value);
            const sym = &self.symbols.items[idx];
            if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
                if (inferCharacterParameterLength(self, assign.value)) |char_len| {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, char_len));
                }
            }
            continue;
        }
        if (parameterValueIllegalBozIntrinsicMessage(assign.value)) |message| {
            setSourceDiagnostic(self, self.current_decl_source orelse ast.DeclSource{}, message);
            return error.InvalidArgumentCount;
        }
        const assigned_value = check_const.checkParameterAssign(self, assign) catch |err| {
            if (err == error.ParameterNotConstant) {
                helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{assign.name});
            }
            return err;
        };
        const const_val = check_const.coerceParameterValue(
            self,
            self.symbols.items[idx].type_spec,
            assigned_value,
        ) catch |err| {
            reportParameterCoercionError(self, assign.name, self.symbols.items[idx].loweredKind(), assigned_value, err);
            return err;
        };
        self.symbols.items[idx].const_value = const_val;

        const sym = &self.symbols.items[idx];
        if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
            switch (const_val) {
                .string => |bytes| {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, constStringLogicalLen(bytes)));
                },
                else => {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(sym.effectiveCharLenKind(), null));
                },
            }
        }
    }
}

pub fn applyTypeDeclParameter(self: *context.Context, decl: ast.TypeDecl) !void {
    if (!decl.parameter) return;

    for (decl.items) |item| {
        const init_expr = item.init orelse {
            helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{item.name});
            return error.ParameterNotConstant;
        };
        const idx = try symbols_mod.ensureDeclaredSymbol(self, item.name);
        {
            const sym = &self.symbols.items[idx];
            sym.kind = .parameter;
            sym.storage = .local;
        }
        // Never hold `&self.symbols.items[idx]` across a call that can intern
        // another symbol: the backing array may be reallocated and the stale
        // pointer reads a corrupt type tag.
        try initializer_array_limits.validate(self, item.name, init_expr);
        if (self.symbols.items[idx].dims.len != 0) {
            try intrinsics_expr_constraints.checkParameterBitConstraints(self, init_expr);
        }
        if (self.symbols.items[idx].dims.len != 0 and
            dimsAreImpliedShape(self.symbols.items[idx].dims) and
            !initializerShapeIsKnown(self, init_expr))
        {
            const source = self.current_decl_source orelse ast.DeclSource{};
            const message = if (init_expr.* == .array_constructor)
                "Cannot determine shape of array constructor initializer"
            else
                "Bad shape of initializer for implied-shape parameter array";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.parameter_not_constant.code,
                message,
                source.text,
            );
            return error.ParameterNotConstant;
        }
        if (self.symbols.items[idx].dims.len != 0 and
            dimsAreImpliedShape(self.symbols.items[idx].dims) and
            exprMentionsAssumedSizeSymbol(self, init_expr))
        {
            const source = self.current_decl_source orelse ast.DeclSource{};
            const message = std.fmt.allocPrint(
                self.arena,
                "Bad shape for implied-shape parameter '{s}' at (1)",
                .{item.name},
            ) catch "Bad shape";
            self.setDiagnostic(
                if (source.line == 0) 1 else source.line,
                if (source.column == 0) 1 else source.column,
                catalog.semantic.parameter_not_constant.code,
                message,
                source.text,
            );
            return error.ParameterNotConstant;
        }

        if (self.symbols.items[idx].dims.len != 0) {
            const sym = &self.symbols.items[idx];
            if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
                if (inferCharacterParameterLength(self, init_expr)) |char_len| {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, char_len));
                }
            }
            if (sym.loweredKind() == .derived and init_expr.* != .array_constructor) {
                const assign = ast.ParamAssign{ .name = item.name, .value = init_expr };
                const assigned_value = check_const.checkParameterAssign(self, assign) catch |err| {
                    if (err == error.ParameterNotConstant) helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{item.name});
                    return err;
                };
                self.symbols.items[idx].const_value = check_const.coerceParameterValue(
                    self,
                    self.symbols.items[idx].type_spec,
                    assigned_value,
                ) catch |err| {
                    reportParameterCoercionError(self, item.name, self.symbols.items[idx].loweredKind(), assigned_value, err);
                    return err;
                };
            }
            continue;
        }

        const assign = ast.ParamAssign{
            .name = item.name,
            .value = init_expr,
        };
        const assigned_value = check_const.checkParameterAssign(self, assign) catch |err| {
            if (err == error.ParameterNotConstant) {
                helpers.setCurrentDeclFormatDiagnostic(self, catalog.semantic.parameter_not_constant.code, "PARAMETER '{s}' value is not a constant expression; non-constant initialization expression at (1)", .{item.name});
            }
            return err;
        };
        const const_val = check_const.coerceParameterValue(
            self,
            self.symbols.items[idx].type_spec,
            assigned_value,
        ) catch |err| {
            reportParameterCoercionError(self, item.name, self.symbols.items[idx].loweredKind(), assigned_value, err);
            return err;
        };
        self.symbols.items[idx].const_value = const_val;

        const sym = &self.symbols.items[idx];
        if (sym.isCharacter() and sym.effectiveCharLenKind() != .constant) {
            switch (const_val) {
                .string => |bytes| {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(.constant, constStringLogicalLen(bytes)));
                },
                else => {
                    sym.applyTypeSpec(sym.type_spec.withCharacterLength(sym.effectiveCharLenKind(), null));
                },
            }
        }
    }
}

fn reportParameterCoercionError(
    self: *context.Context,
    name: []const u8,
    kind: ast.TypeKind,
    value: symbols.ConstValue,
    err: anyerror,
) void {
    if (err == error.ParameterTypeMismatch) {
        setParameterTypeMismatchDiagnostic(self, name, kind, value);
        return;
    }
    if (err == error.ArithmeticOverflow) setParameterOverflowDiagnostic(self, name, kind, value);
}

fn parameterValueIllegalBozIntrinsicMessage(expr_node: *ast.Expr) ?[]const u8 {
    switch (expr_node.*) {
        .call_or_subscript => |call| {
            if (call.args.len > 0 and exprIsBozLiteral(call.args[0])) {
                if (std.ascii.eqlIgnoreCase(call.name, "c_sizeof")) return "cannot appear";
                if (std.ascii.eqlIgnoreCase(call.name, "sizeof")) return "cannot be an actual";
            }
            for (call.args) |arg| {
                if (parameterValueIllegalBozIntrinsicMessage(arg)) |message| return message;
            }
            return null;
        },
        .unary => |unary| return parameterValueIllegalBozIntrinsicMessage(unary.expr),
        .binary => |binary| return parameterValueIllegalBozIntrinsicMessage(binary.left) orelse parameterValueIllegalBozIntrinsicMessage(binary.right),
        .array_constructor => |ctor| {
            for (ctor.items) |item| {
                if (parameterValueIllegalBozIntrinsicMessage(item)) |message| return message;
            }
            return null;
        },
        .complex_literal => |lit| return parameterValueIllegalBozIntrinsicMessage(lit.real) orelse parameterValueIllegalBozIntrinsicMessage(lit.imag),
        .substring => |sub| {
            for (sub.args) |arg| {
                if (parameterValueIllegalBozIntrinsicMessage(arg)) |message| return message;
            }
            if (sub.start) |start| if (parameterValueIllegalBozIntrinsicMessage(start)) |message| return message;
            if (sub.end) |end| if (parameterValueIllegalBozIntrinsicMessage(end)) |message| return message;
            return null;
        },
        .component => |comp| {
            if (parameterValueIllegalBozIntrinsicMessage(comp.base)) |message| return message;
            for (comp.args) |arg| {
                if (parameterValueIllegalBozIntrinsicMessage(arg)) |message| return message;
            }
            return null;
        },
        .dim_range => |range| {
            if (range.lower) |lower| if (parameterValueIllegalBozIntrinsicMessage(lower)) |message| return message;
            if (parameterValueIllegalBozIntrinsicMessage(range.upper)) |message| return message;
            if (range.stride) |stride| if (parameterValueIllegalBozIntrinsicMessage(stride)) |message| return message;
            return null;
        },
        .implied_do => |implied_do| {
            for (implied_do.items) |item| {
                if (parameterValueIllegalBozIntrinsicMessage(item)) |message| return message;
            }
            if (parameterValueIllegalBozIntrinsicMessage(implied_do.start)) |message| return message;
            if (parameterValueIllegalBozIntrinsicMessage(implied_do.end)) |message| return message;
            if (implied_do.step) |step| if (parameterValueIllegalBozIntrinsicMessage(step)) |message| return message;
            return null;
        },
        .identifier, .literal => return null,
    }
}

fn exprIsBozLiteral(expr_node: *ast.Expr) bool {
    if (expr_node.* != .literal or expr_node.literal.kind != .string) return false;
    return literal_utils.parseBozInt(expr_node.literal.text) catch null != null;
}

fn characterParameterInitializerKindMismatch(self: *context.Context, sym: symbols.Symbol, value: *ast.Expr) bool {
    if (value.* != .call_or_subscript) return false;
    const call = value.call_or_subscript;
    if (!std.ascii.eqlIgnoreCase(call.name, "char") and !std.ascii.eqlIgnoreCase(call.name, "achar")) return false;
    if (call.args.len != 2) return false;
    const kind_result = constants.evalConst(self, call.args[1]) catch return false;
    const kind_value = switch (kind_result orelse return false) {
        .integer => |v| v,
        else => return false,
    };
    const declared_kind = sym.type_spec.kind_value orelse 1;
    return kind_value != declared_kind;
}

fn inferCharacterParameterLength(self: *context.Context, expr: *ast.Expr) ?usize {
    if (constants.evalConst(self, expr) catch null) |value| {
        return switch (value) {
            .string => |bytes| constStringLogicalLen(bytes),
            else => null,
        };
    }
    return switch (expr.*) {
        .array_constructor => |ctor| blk: {
            var max_len: usize = 0;
            for (ctor.items) |item| {
                const item_len = inferCharacterParameterLength(self, item) orelse continue;
                max_len = @max(max_len, item_len);
            }
            break :blk if (max_len == 0) null else max_len;
        },
        else => null,
    };
}

fn constStringLogicalLen(bytes: []const u8) usize {
    return std.unicode.utf8CountCodepoints(bytes) catch bytes.len;
}

fn dimsAreImpliedShape(dims: []const *ast.Expr) bool {
    if (dims.len == 0) return false;
    for (dims) |dim| {
        const is_implied = switch (dim.*) {
            .literal => |lit| lit.kind == .assumed_size,
            .dim_range => |range| range.lower == null and
                range.upper.* == .literal and
                range.upper.literal.kind == .assumed_size and
                !range.assumed_shape,
            else => false,
        };
        if (!is_implied) return false;
    }
    return true;
}

fn initializerShapeIsKnown(self: *context.Context, init_expr: *ast.Expr) bool {
    return switch (init_expr.*) {
        .array_constructor => |constructor| blk: {
            for (constructor.items) |item| {
                if (item.* == .identifier) {
                    const idx = symbols_mod.findSymbolIndex(self, item.identifier) orelse continue;
                    if (!symbolDimsAreConstant(self, self.symbols.items[idx].dims)) break :blk false;
                }
            }
            break :blk true;
        },
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk true;
            const sym = self.symbols.items[idx];
            if (sym.invalid_dimensions) break :blk false;
            break :blk symbolDimsAreConstant(self, sym.dims);
        },
        .call_or_subscript => |call| blk: {
            for (call.args) |arg| {
                if (!initializerShapeIsKnown(self, arg)) break :blk false;
            }
            break :blk true;
        },
        else => true,
    };
}

fn symbolDimsAreConstant(self: *context.Context, dims: []*ast.Expr) bool {
    for (dims) |dim| {
        switch (dim.*) {
            .dim_range => |range| {
                if (range.assumed_shape or range.from_dotdot) return false;
                if (range.lower) |lower| {
                    if ((constants.evalConst(self, lower) catch null) == null) return false;
                }
                if (range.upper.* == .literal and range.upper.literal.kind == .assumed_size) return false;
                if ((constants.evalConst(self, range.upper) catch null) == null) return false;
            },
            .literal => |lit| {
                if (lit.kind == .assumed_size) return false;
            },
            else => {},
        }
    }
    return true;
}

fn exprMentionsAssumedSizeSymbol(self: *context.Context, expr_node: *ast.Expr) bool {
    return switch (expr_node.*) {
        .identifier => |name| blk: {
            const idx = symbols_mod.findSymbolIndex(self, name) orelse break :blk false;
            break :blk assumed_size.hasAssumedSizeDims(self.symbols.items[idx].dims);
        },
        .literal, .complex_literal => false,
        .call_or_subscript => |call| anyExprMentionsAssumedSize(self, call.args),
        .substring => |sub| anyExprMentionsAssumedSize(self, sub.args) or
            (sub.start != null and exprMentionsAssumedSizeSymbol(self, sub.start.?)) or
            (sub.end != null and exprMentionsAssumedSizeSymbol(self, sub.end.?)),
        .component => |comp| exprMentionsAssumedSizeSymbol(self, comp.base) or anyExprMentionsAssumedSize(self, comp.args),
        .dim_range => |range| (range.lower != null and exprMentionsAssumedSizeSymbol(self, range.lower.?)) or
            exprMentionsAssumedSizeSymbol(self, range.upper) or
            (range.stride != null and exprMentionsAssumedSizeSymbol(self, range.stride.?)),
        .unary => |un| exprMentionsAssumedSizeSymbol(self, un.expr),
        .binary => |bin| exprMentionsAssumedSizeSymbol(self, bin.left) or exprMentionsAssumedSizeSymbol(self, bin.right),
        .array_constructor => |ctor| anyExprMentionsAssumedSize(self, ctor.items),
        .implied_do => |implied| anyExprMentionsAssumedSize(self, implied.items) or
            exprMentionsAssumedSizeSymbol(self, implied.start) or
            exprMentionsAssumedSizeSymbol(self, implied.end) or
            (implied.step != null and exprMentionsAssumedSizeSymbol(self, implied.step.?)),
    };
}

fn anyExprMentionsAssumedSize(self: *context.Context, items: []const *ast.Expr) bool {
    for (items) |item| {
        if (exprMentionsAssumedSizeSymbol(self, item)) return true;
    }
    return false;
}
