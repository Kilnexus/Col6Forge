const std = @import("std");
const Col6Forge = @import("Col6Forge");

test {
    _ = @import("cc/args.zig");
    _ = @import("cc/module_interface.zig");
    _ = @import("cc/mod.zig");
    _ = @import("cc/pipeline.zig");
    _ = @import("cc/runtime_cache.zig");
}

test "semantic lowering materializes typed HIR expression metadata" {
    const allocator = std.testing.allocator;
    const source =
        "      PROGRAM P\n" ++
        "      INTEGER A(3), I\n" ++
        "      I = A(1) + 1\n" ++
        "      END\n";
    const lines = try Col6Forge.normalizeFixedForm(allocator, source);
    defer Col6Forge.freeLogicalLines(allocator, lines);
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const program = try Col6Forge.parseProgram(arena.allocator(), lines);
    var diag_bag = Col6Forge.sema.diagnostic.Bag.init(arena.allocator());
    defer diag_bag.deinit();
    const analysis = try Col6Forge.analyzeProgramWithKnownAndOptionsAndDiagnosticsToHir(
        arena.allocator(),
        program,
        &.{},
        &.{},
        .{},
        &diag_bag,
    );

    for (analysis.hir.units[0].expressions) |info| {
        if (info.syntax.* != .call_or_subscript) continue;
        if (!std.ascii.eqlIgnoreCase(info.syntax.call_or_subscript.name, "A")) continue;
        try std.testing.expectEqual(Col6Forge.sema.ResolvedRefKind.subscript, info.resolution);
        try std.testing.expectEqual(Col6Forge.ast.TypeKind.integer, info.type_spec.lowered_kind);
        try std.testing.expectEqual(@as(usize, 0), info.rank);
        return;
    }
    return error.TestExpectedEqual;
}
