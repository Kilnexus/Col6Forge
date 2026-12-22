const std = @import("std");
const ast = @import("../../../../ast/nodes.zig");
const symbols = @import("../../../symbol/mod.zig");
const intrinsic_signature = @import("../../../intrinsic_signature.zig");
const context = @import("../../context.zig");
const constants = @import("../../resolve_const.zig");

pub fn intrinsicReturnType(
    self: *context.Context,
    name: []const u8,
    current: symbols.TypeSpec,
    args: []*ast.Expr,
    comptime deps: anytype,
) anyerror!symbols.TypeSpec {
    if (std.ascii.eqlIgnoreCase(name, "uint")) {
        var kind_value: i64 = 4;
        if (args.len >= 2) {
            if (constants.evalConst(self, args[1]) catch null) |value| switch (value) {
                .integer => |v| kind_value = v,
                else => {},
            };
        }
        var result = symbols.TypeSpec.fromResolvedKind(.integer, .integer, kind_value);
        result.unsigned = true;
        return result;
    }
    if (std.ascii.eqlIgnoreCase(name, "umaskl") or std.ascii.eqlIgnoreCase(name, "umaskr")) {
        var result = symbols.TypeSpec.fromResolvedKind(.integer, .integer, null);
        result.unsigned = true;
        return result;
    }
    if (characterIntrinsicKind(self, name, args)) |kind_value| {
        return symbols.TypeSpec.fromResolvedKind(.character, .character, kind_value).withCharacterLength(.constant, 1);
    }

    var arg_types_buf: [8]symbols.TypeSpec = undefined;
    if (args.len <= arg_types_buf.len) {
        var arg_types = arg_types_buf[0..args.len];
        for (args, 0..) |arg, idx| {
            arg_types[idx] = try deps.exprTypeSpecCached(self, arg);
        }
        return applyUnsignedResult(name, try intrinsic_signature.inferResultType(name, current, arg_types), arg_types[0..@min(1, arg_types.len)]);
    }
    var dynamic_args = try self.arena.alloc(symbols.TypeSpec, args.len);
    for (args, 0..) |arg, idx| {
        dynamic_args[idx] = try deps.exprTypeSpecCached(self, arg);
    }
    return applyUnsignedResult(name, try intrinsic_signature.inferResultType(name, current, dynamic_args), dynamic_args[0..@min(1, dynamic_args.len)]);
}

fn applyUnsignedResult(name: []const u8, result_in: symbols.TypeSpec, first_args: []const symbols.TypeSpec) symbols.TypeSpec {
    if (result_in.lowered_kind != .integer or first_args.len == 0 or !first_args[0].unsigned) return result_in;
    const preserves = std.ascii.eqlIgnoreCase(name, "abs") or
        std.ascii.eqlIgnoreCase(name, "max") or
        std.ascii.eqlIgnoreCase(name, "min") or
        std.ascii.eqlIgnoreCase(name, "mod") or
        std.ascii.eqlIgnoreCase(name, "modulo") or
        std.ascii.eqlIgnoreCase(name, "ishft") or
        std.ascii.eqlIgnoreCase(name, "ishftc") or
        std.ascii.eqlIgnoreCase(name, "ibits") or
        std.ascii.eqlIgnoreCase(name, "ibset") or
        std.ascii.eqlIgnoreCase(name, "ibclr") or
        std.ascii.eqlIgnoreCase(name, "iand") or
        std.ascii.eqlIgnoreCase(name, "ior") or
        std.ascii.eqlIgnoreCase(name, "ieor") or
        std.ascii.eqlIgnoreCase(name, "merge_bits") or
        std.ascii.eqlIgnoreCase(name, "shifta") or
        std.ascii.eqlIgnoreCase(name, "shiftl") or
        std.ascii.eqlIgnoreCase(name, "shiftr") or
        std.ascii.eqlIgnoreCase(name, "not") or
        std.ascii.eqlIgnoreCase(name, "iall") or
        std.ascii.eqlIgnoreCase(name, "iany") or
        std.ascii.eqlIgnoreCase(name, "iparity") or
        std.ascii.eqlIgnoreCase(name, "huge") or
        std.ascii.eqlIgnoreCase(name, "merge");
    if (!preserves) return result_in;
    var result = result_in;
    result.unsigned = true;
    if (result.kind_value == null) result.kind_value = first_args[0].kind_value;
    return result;
}

fn characterIntrinsicKind(self: *context.Context, name: []const u8, args: []*ast.Expr) ?i64 {
    if (!std.ascii.eqlIgnoreCase(name, "CHAR") and !std.ascii.eqlIgnoreCase(name, "ACHAR")) return null;
    if (args.len < 2) return 1;
    const value = (constants.evalConst(self, args[1]) catch null) orelse return 1;
    return switch (value) {
        .integer => |kind_value| kind_value,
        else => 1,
    };
}
