const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const catalog = @import("../../common/error_catalog.zig");
const symbols = @import("../symbol/mod.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");

pub fn validateDtioBindingArity(ctx: *context.Context, binding: ast.TypeBoundProcedureBinding) !void {
    if (!binding.is_generic) return;
    const interface_name = binding.interface_name orelse binding.name;
    const formatted = std.ascii.eqlIgnoreCase(interface_name, "write(formatted)") or
        std.ascii.eqlIgnoreCase(interface_name, "read(formatted)");
    const unformatted = std.ascii.eqlIgnoreCase(interface_name, "write(unformatted)") or
        std.ascii.eqlIgnoreCase(interface_name, "read(unformatted)");
    if (!formatted and !unformatted) return;
    const implementation = binding.implementation_name orelse return;
    const counts = ctx.program_unit_arg_counts orelse return;
    const owner = binding.owner_name orelse if (ctx.unit.kind == .module) ctx.unit.name else ctx.unit.owner_name;
    var arg_count: ?usize = null;
    if (owner) |owner_name| {
        const qualified = std.fmt.allocPrint(ctx.arena, "{s}/{s}", .{ owner_name, implementation }) catch null;
        if (qualified) |key| arg_count = counts.get(key);
    }
    if (arg_count == null) arg_count = counts.get(implementation);
    if (arg_count == null) return;
    const minimum: usize = if (formatted) 3 else 2;
    if (arg_count.? >= minimum) return;
    var source = binding.source;
    if (ctx.program_unit_sources) |sources| {
        var definition: ?ast.DeclSource = null;
        if (owner) |owner_name| {
            const qualified = std.fmt.allocPrint(ctx.arena, "{s}/{s}", .{ owner_name, implementation }) catch null;
            if (qualified) |key| definition = sources.get(key);
        }
        if (definition == null) definition = sources.get(implementation);
        if (definition) |resolved| source = resolved;
    }
    ctx.setDiagnostic(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        "Too few dummy arguments in the type-bound procedure specific",
        source.text,
    );
}

const DtioMode = struct {
    formatted: bool,
    write: bool,
};

fn dtioBindingMode(ctx: *context.Context, name: []const u8) ?DtioMode {
    if (ctx.dtio_specific_modes) |modes| {
        if (modes.get(name)) |info| return .{ .formatted = info.formatted, .write = info.write };
    }
    var it = ctx.known_host_derived_types.iterator();
    while (it.next()) |entry| {
        const info = entry.value_ptr.*;
        for (info.bindings) |binding| {
            if (!binding.is_generic) continue;
            const implementation = binding.implementation_name orelse continue;
            if (!std.ascii.eqlIgnoreCase(implementation, name)) continue;
            const interface_name = binding.interface_name orelse binding.name;
            var compact_buf: [64]u8 = undefined;
            var len: usize = 0;
            for (interface_name) |ch| {
                if (ch == 32 or ch == 9) continue;
                if (len >= compact_buf.len) break;
                compact_buf[len] = std.ascii.toLower(ch);
                len += 1;
            }
            const compact = compact_buf[0..len];
            const formatted = std.mem.eql(u8, compact, "write(formatted)") or std.mem.eql(u8, compact, "read(formatted)");
            const unformatted = std.mem.eql(u8, compact, "write(unformatted)") or std.mem.eql(u8, compact, "read(unformatted)");
            if (!formatted and !unformatted) continue;
            const write_mode = std.mem.startsWith(u8, compact, "write");
            return .{ .formatted = formatted, .write = write_mode };
        }
    }
    return null;
}

pub fn validateDtioSpecificDummies(ctx: *context.Context) !void {
    const mode = dtioBindingMode(ctx, ctx.unit.name) orelse return;
    if (ctx.unit.args.len < 2) return;
    const dtv_idx = symbols_mod.findSymbolIndex(ctx, ctx.unit.args[0]) orelse return;
    const dtv = ctx.symbols.items[dtv_idx];
    const passed_type_info = if (dtv.type_spec.derived_type_name) |type_name|
        ctx.known_host_derived_types.get(type_name)
    else
        null;
    if (!dtv.type_spec.polymorphic) {
        const non_extensible = if (passed_type_info) |info| info.sequence or info.bind_c else false;
        if (mode.formatted or !non_extensible) {
            return emitDtioArgumentDiagnostic(ctx, "The passed-object dummy argument must be of type CLASS");
        }
    }
    if (mode.write) {
        const intent = dummyIntentKind(ctx, ctx.unit.args[0]);
        if (intent != null and intent.? != .in) {
            return emitDtioArgumentDiagnostic(ctx, "The passed-object dummy argument must have INTENT IN");
        }
    }
    var name_idx: usize = 1;
    while (name_idx < ctx.unit.args.len and name_idx < 6) : (name_idx += 1) {
        const dummy_name = ctx.unit.args[name_idx];
        if (name_idx == 1) {
            const sym_idx = symbols_mod.findSymbolIndex(ctx, dummy_name) orelse continue;
            const sym = ctx.symbols.items[sym_idx];
            const kind = sym.type_spec.kind_value orelse 4;
            if (kind != 4) {
                return emitDtioArgumentDiagnostic(ctx, "The UNIT dummy argument must be of KIND = 4");
            }
        }
        if (mode.formatted and name_idx == 3) {
            const sym_idx = symbols_mod.findSymbolIndex(ctx, dummy_name) orelse continue;
            const sym = ctx.symbols.items[sym_idx];
            if (!isAssumedShapeArrayDummy(ctx, dummy_name, sym)) {
                return emitDtioArgumentDiagnostic(ctx, "The V_LIST dummy argument must be an ASSUMED SHAPE ARRAY");
            }
        }
    }
    if (mode.formatted) {
        if (passed_type_info) |info| {
            if (info.sequence or info.bind_c) {
                return emitDtioArgumentDiagnostic(ctx, "The passed-object type must be an extensible DERIVED type that is not extensible here");
            }
        }
    }
    if (ctx.unit.args.len >= 1) {
        const iomsg_name = ctx.unit.args[ctx.unit.args.len - 1];
        if (symbols_mod.findSymbolIndex(ctx, iomsg_name)) |sym_idx| {
            const sym = ctx.symbols.items[sym_idx];
            if (sym.loweredKind() == .character and sym.type_spec.char_len != null) {
                return emitDtioArgumentDiagnostic(ctx, "The IOMSG dummy argument must have assumed length");
            }
        }
    }
    const last_idx = ctx.unit.args.len - 2;
    const iostat_name = ctx.unit.args[last_idx];
    if (symbols_mod.findSymbolIndex(ctx, iostat_name)) |sym_idx| {
        const sym = ctx.symbols.items[sym_idx];
        const kind = sym.type_spec.kind_value orelse 4;
        if (kind != 4) {
            return emitDtioArgumentDiagnostic(ctx, "The IOSTAT dummy argument must be of KIND = 4");
        }
    }
}

fn isAssumedShapeArrayDummy(ctx: *context.Context, name: []const u8, sym: symbols.Symbol) bool {
    _ = name;
    if (sym.dims.len != 1) return false;
    const dim_expr = sym.dims[0];
    if (dim_expr.* == .dim_range) {
        return dim_expr.dim_range.assumed_shape or
            (dim_expr.dim_range.upper.* == .literal and dim_expr.dim_range.upper.literal.kind == .assumed_size);
    }
    _ = ctx;
    return false;
}

fn dummyIntentKind(ctx: *context.Context, name: []const u8) ?ast.IntentKind {
    for (ctx.unit.decls) |decl| {
        if (decl == .type_decl) {
            const intent = decl.type_decl.intent orelse continue;
            for (decl.type_decl.items) |item| {
                if (std.ascii.eqlIgnoreCase(item.name, name)) return intent;
            }
        }
    }
    return null;
}

fn emitDtioArgumentDiagnostic(ctx: *context.Context, message: []const u8) !void {
    ctx.setDiagnostic(
        if (ctx.unit.source.line == 0) 1 else ctx.unit.source.line,
        if (ctx.unit.source.column == 0) 1 else ctx.unit.source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        ctx.unit.source.text,
    );
    return error.DuplicateDeclaration;
}
