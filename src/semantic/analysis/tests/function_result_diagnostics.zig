const support = @import("support.zig");
const std = support.std;
const catalog = support.catalog;
const diag = support.diag;
const free_form = support.free_form;
const parser = support.parser;
const split_api = support.split_api;

fn bagContainsDiagnostic(diag_bag: *const diag.Bag, line: usize, code: []const u8, needle: []const u8) bool {
    for (diag_bag.items.items) |item| {
        if (item.line != line) continue;
        if (!std.mem.eql(u8, item.code, code)) continue;
        if (std.mem.indexOf(u8, item.message, needle) != null) return true;
    }
    return false;
}

test "invalid polymorphic function result still reports intrinsic assignment diagnostic" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const source =
        "class(t) function f()\n" ++
        "  f = 1\n" ++
        "end\n";
    const lines = try free_form.normalizeFreeForm(allocator, source);
    defer free_form.freeLogicalLines(allocator, lines);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try parser.parseProgram(arena.allocator(), lines);

    var diag_bag = diag.Bag.init(arena.allocator());
    defer diag_bag.deinit();
    _ = split_api.analyzeProgramWithKnownAndOptionsAndDiagnostics(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &diag_bag,
    ) catch {};

    try testing.expect(diag_bag.count() >= 3);
    const first = diag_bag.items.items[0];
    try testing.expectEqual(@as(usize, 1), first.line);
    try testing.expectEqualStrings(catalog.semantic.unexpected_type_decl.code, first.code);
    try testing.expectEqualStrings("is being used before it is defined", first.message);
    try testing.expect(bagContainsDiagnostic(
        &diag_bag,
        1,
        catalog.semantic.unexpected_type_decl.code,
        "is not accessible",
    ));
    try testing.expect(bagContainsDiagnostic(
        &diag_bag,
        1,
        catalog.semantic.assignment_type_mismatch.code,
        "must not be polymorphic",
    ));
}
