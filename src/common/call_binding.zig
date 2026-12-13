//! Dummy/actual association for procedure calls.
//!
//! The AST keeps actual arguments in source order and stores the keyword name
//! on each `ast.CallArg`. The semantic analyzer and the code generator must
//! agree on which dummy every actual binds to: positional actuals fill the free
//! dummies in order, a keyword actual fills the named dummy, and an omitted
//! OPTIONAL dummy stays observable as `null` in the slot array instead of
//! letting a later actual shift into its place.

const std = @import("std");
const ast = @import("../ast/nodes.zig");

pub const Binding = struct {
    /// One entry per dummy, in declaration order. `null` means the OPTIONAL
    /// dummy is absent.
    slots: []?ast.ActualArgExpr,
    /// Index into `args` of the first keyword actual, if the list has one.
    first_keyword: ?usize = null,
    /// A keyword actual naming a dummy that an earlier actual already bound.
    duplicate: ?ast.ActualArgExpr = null,
    /// A positional actual that follows a keyword actual.
    positional_after_keyword: ?ast.ActualArgExpr = null,
    /// An actual with no dummy left to bind to.
    overflow: ?ast.ActualArgExpr = null,
};

/// Bind `args` onto `formal_names` (dummy order). The slots and the diagnostic
/// fields are always returned together: a malformed list is still bound
/// best-effort so the semantic layer can report the first violation and the
/// code generator can keep the callee's argument list well formed.
pub fn bindActuals(
    allocator: std.mem.Allocator,
    formal_names: []const []const u8,
    args: []const ast.CallArg,
) !Binding {
    const slots = try allocator.alloc(?ast.ActualArgExpr, formal_names.len);
    errdefer allocator.free(slots);
    @memset(slots, null);

    var binding: Binding = .{ .slots = slots };
    var next_positional: usize = 0;
    var seen_keyword = false;

    for (args, 0..) |arg, arg_index| {
        const actual = switch (arg) {
            .expr => |expr| expr,
            .alt_return => continue,
        };
        const keyword = actual.keyword orelse {
            if (seen_keyword and binding.positional_after_keyword == null) {
                binding.positional_after_keyword = actual;
            }
            while (next_positional < slots.len and slots[next_positional] != null) next_positional += 1;
            if (next_positional >= slots.len) {
                if (binding.overflow == null) binding.overflow = actual;
                continue;
            }
            slots[next_positional] = actual;
            next_positional += 1;
            continue;
        };

        seen_keyword = true;
        if (binding.first_keyword == null) binding.first_keyword = arg_index;
        for (formal_names, 0..) |name, dummy_index| {
            if (!std.ascii.eqlIgnoreCase(name, keyword)) continue;
            if (slots[dummy_index] != null) {
                if (binding.duplicate == null) binding.duplicate = actual;
            } else {
                slots[dummy_index] = actual;
            }
            break;
        }
    }
    return binding;
}

/// Bind against a procedure signature's dummy list. Any slice whose elements
/// expose a `name` field works (`KnownProcedureSig.ArgSig` and the analyzer's
/// `ProcedureSig.ArgSig` both do).
pub fn bindSignature(
    allocator: std.mem.Allocator,
    formals: anytype,
    args: []const ast.CallArg,
) !Binding {
    const names = try allocator.alloc([]const u8, formals.len);
    defer allocator.free(names);
    for (formals, 0..) |formal, idx| names[idx] = formal.name;
    return bindActuals(allocator, names, args);
}

fn testExpr(allocator: std.mem.Allocator, text: []const u8) !*ast.Expr {
    const expr = try allocator.create(ast.Expr);
    expr.* = .{ .literal = .{ .kind = .integer, .text = text } };
    return expr;
}

fn testArg(arena: std.mem.Allocator, keyword: ?[]const u8, text: []const u8) !ast.CallArg {
    return .{ .expr = .{ .keyword = keyword, .value = try testExpr(arena, text) } };
}

test "positional actuals fill the dummies in declaration order" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const args = [_]ast.CallArg{
        try testArg(arena_allocator, null, "1"),
        try testArg(arena_allocator, null, "2"),
    };
    const binding = try bindActuals(allocator, &.{ "a", "b" }, &args);
    defer allocator.free(binding.slots);

    try testing.expectEqualStrings("1", binding.slots[0].?.value.literal.text);
    try testing.expectEqualStrings("2", binding.slots[1].?.value.literal.text);
    try testing.expect(binding.duplicate == null);
    try testing.expect(binding.positional_after_keyword == null);
}

test "a keyword fills its own dummy and leaves the skipped OPTIONAL absent" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const args = [_]ast.CallArg{
        try testArg(arena_allocator, null, "1"),
        try testArg(arena_allocator, "c", "3"),
    };
    const binding = try bindActuals(allocator, &.{ "a", "b", "c" }, &args);
    defer allocator.free(binding.slots);

    try testing.expectEqualStrings("1", binding.slots[0].?.value.literal.text);
    try testing.expect(binding.slots[1] == null);
    try testing.expectEqualStrings("3", binding.slots[2].?.value.literal.text);
    try testing.expectEqual(@as(usize, 1), binding.first_keyword.?);
}

test "keywords bind out of order" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const args = [_]ast.CallArg{
        try testArg(arena_allocator, "c", "3"),
        try testArg(arena_allocator, "a", "1"),
    };
    const binding = try bindActuals(allocator, &.{ "a", "b", "c" }, &args);
    defer allocator.free(binding.slots);

    try testing.expectEqualStrings("1", binding.slots[0].?.value.literal.text);
    try testing.expect(binding.slots[1] == null);
    try testing.expectEqualStrings("3", binding.slots[2].?.value.literal.text);
}

test "a positional actual cannot fill a dummy a later keyword names twice" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const args = [_]ast.CallArg{
        try testArg(arena_allocator, null, "1"),
        try testArg(arena_allocator, "a", "2"),
    };
    const binding = try bindActuals(allocator, &.{ "a", "b" }, &args);
    defer allocator.free(binding.slots);

    try testing.expectEqualStrings("1", binding.slots[0].?.value.literal.text);
    try testing.expect(binding.duplicate != null);
    try testing.expectEqualStrings("a", binding.duplicate.?.keyword.?);
}

test "a positional actual after a keyword is reported" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const args = [_]ast.CallArg{
        try testArg(arena_allocator, "a", "1"),
        try testArg(arena_allocator, null, "2"),
    };
    const binding = try bindActuals(allocator, &.{ "a", "b" }, &args);
    defer allocator.free(binding.slots);

    try testing.expect(binding.positional_after_keyword != null);
    try testing.expectEqualStrings("2", binding.positional_after_keyword.?.value.literal.text);
}

test "an actual beyond the dummy list is reported" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const arena_allocator = arena.allocator();
    const args = [_]ast.CallArg{
        try testArg(arena_allocator, null, "1"),
        try testArg(arena_allocator, null, "2"),
        try testArg(arena_allocator, null, "3"),
    };
    const binding = try bindActuals(allocator, &.{ "a", "b" }, &args);
    defer allocator.free(binding.slots);

    try testing.expect(binding.overflow != null);
    try testing.expectEqualStrings("3", binding.overflow.?.value.literal.text);
}
