const std = @import("std");
const ast = @import("../../ast/nodes.zig");
const context = @import("context.zig");
const symbols_mod = @import("resolve_symbols.zig");

/// Maximum edit distance accepted for a spelling suggestion.  gfortran only
/// proposes names that are genuinely close, and never suggests for very short
/// names where almost everything looks similar ("x" vs "i").
const suggestion_threshold: usize = 2;
const minimum_name_length: usize = 3;

pub fn distance(a: []const u8, b: []const u8) usize {
    if (a.len == 0) return b.len;
    if (b.len == 0) return a.len;
    var buffer: [256]u8 = undefined;
    var prev = std.heap.BufferFirstAllocator.init(&buffer, std.heap.page_allocator);
    const allocator = prev.allocator();
    const row = allocator.alloc(usize, b.len + 1) catch return std.math.maxInt(usize);
    defer allocator.free(row);
    for (row, 0..) |*slot, idx| slot.* = idx;
    for (a, 0..) |ca, i| {
        var diagonal = row[0];
        row[0] = i + 1;
        for (b, 0..) |cb, j| {
            const above = row[j + 1];
            const cost: usize = if (std.ascii.toLower(ca) == std.ascii.toLower(cb)) 0 else 1;
            const insert = above + 1;
            const delete = row[j] + 1;
            const substitute = diagonal + cost;
            diagonal = above;
            row[j + 1] = @min(@min(insert, delete), substitute);
        }
    }
    return row[b.len];
}

/// Returns the closest candidate within the accepted threshold.
pub fn closest(name: []const u8, candidates: []const []const u8) ?[]const u8 {
    if (name.len < minimum_name_length) return null;
    var best: ?[]const u8 = null;
    var best_distance: usize = suggestion_threshold + 1;
    for (candidates) |candidate| {
        if (candidate.len < minimum_name_length) continue;
        if (std.ascii.eqlIgnoreCase(candidate, name)) continue;
        const current = distance(name, candidate);
        if (current < best_distance) {
            best_distance = current;
            best = candidate;
        }
    }
    if (best == null or best_distance > suggestion_threshold) return null;
    return best;
}

/// Suggests a name from the symbols visible in the current unit.
pub fn suggestSymbol(self: *context.Context, name: []const u8) ?[]const u8 {
    var candidates = std.array_list.Managed([]const u8).init(self.arena);
    for (self.symbols.items) |sym| {
        if (sym.name.len == 0) continue;
        if (std.mem.indexOfScalar(u8, sym.name, '%') != null) continue;
        candidates.append(sym.name) catch continue;
    }
    if (self.program_unit_sources) |sources| {
        var unit_keys = sources.keyIterator();
        while (unit_keys.next()) |key| candidates.append(key.*) catch continue;
    }
    var sig_keys = self.known_procedure_sigs.keyIterator();
    while (sig_keys.next()) |key| candidates.append(stripOwnerPrefix(key.*)) catch continue;
    var type_keys = self.known_function_type_specs.keyIterator();
    while (type_keys.next()) |key| candidates.append(stripOwnerPrefix(key.*)) catch continue;
    return closest(name, candidates.items);
}

fn stripOwnerPrefix(name: []const u8) []const u8 {
    if (std.mem.lastIndexOf(u8, name, "::")) |idx| return name[idx + 2 ..];
    return name;
}

/// Suggests a component or type-bound binding of the given derived type.
pub fn suggestComponent(self: *context.Context, derived_name: []const u8, name: []const u8) ?[]const u8 {
    const info = symbols_mod.lookupDerivedType(self, derived_name) orelse return null;
    var candidates = std.array_list.Managed([]const u8).init(self.arena);
    for (info.components) |component| candidates.append(component.name) catch continue;
    for (info.bindings) |binding| candidates.append(binding.name) catch continue;
    return closest(name, candidates.items);
}

/// Suggests an operator name from the generic interfaces visible in the unit.
pub fn suggestOperator(self: *context.Context, name: []const u8) ?[]const u8 {
    var candidates = std.array_list.Managed([]const u8).init(self.arena);
    for (self.unit.decls) |decl| {
        if (decl != .interface_block) continue;
        const interface_name = decl.interface_block.name orelse continue;
        if (!std.ascii.startsWithIgnoreCase(interface_name, "operator(")) continue;
        candidates.append(interface_name) catch continue;
    }
    return closest(name, candidates.items);
}
