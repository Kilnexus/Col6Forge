const std = @import("std");
const build_model = @import("build_model.zig");

test "extracts static roots and named import wiring" {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{
        \\        .root_source_file = b.path("src/root.zig"),
        \\    });
        \\    const exe = b.addExecutable(.{
        \\        .name = "app",
        \\        .root_module = b.createModule(.{
        \\            .root_source_file = b.path("./src/main.zig"),
        \\            .imports = &.{.{ .name = "Col6Forge", .module = mod }},
        \\        }),
        \\    });
        \\    const exe_tests = b.addTest(.{ .root_module = exe.root_module });
        \\    _ = exe; _ = exe_tests;
        \\}
    ;
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .zig);
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    const model = try build_model.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 2), model.roots.len);
    try std.testing.expectEqual(@as(usize, 1), model.named_modules.len);
    try std.testing.expectEqual(@as(usize, 0), model.unsupported.len);
    try std.testing.expectEqualStrings("src/root.zig", model.roots[0].root_path.?);
    try std.testing.expectEqualStrings("src/main.zig", model.roots[1].root_path.?);
    try std.testing.expectEqualStrings("Col6Forge", model.roots[1].imports[0].name);
    try std.testing.expectEqual(@as(usize, 0), @intFromEnum(model.findModuleByBinding("mod").?));
}

test "dynamic Build wiring is retained as unsupported evidence" {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const path = "src/root.zig";
        \\    const name = "Col6Forge";
        \\    const mod = b.addModule(name, .{ .root_source_file = b.path(path) });
        \\    _ = mod;
        \\    _ = (@as(*std.Build, b)).createModule(.{ .root_source_file = b.path("src/main.zig") });
        \\}
    ;
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .zig);
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    const model = try build_model.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expect(model.unsupported.len >= 2);
    try std.testing.expectEqual(@as(usize, 1), model.roots.len);
}

test "unmodeled Build roots and mutation wiring fail closed" {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\fn makeModule(b: *std.Build) *std.Build.Module {
        \\    return b.createModule(.{ .root_source_file = b.path("src/dynamic.zig") });
        \\}
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    mod.addImport("Self", mod);
        \\    mod.addAnonymousImport("Dynamic", .{ .root_source_file = b.path("src/anonymous.zig") });
        \\    mod.root_source_file = b.path("src/replaced.zig");
        \\    _ = mod.import_table;
        \\    @field(mod, "root_source_file") = b.path("src/field_replaced.zig");
        \\    const member = "import_table";
        \\    _ = @field(mod, member);
        \\    const dynamic = b.addTest(.{ .root_module = makeModule(b) });
        \\    const object = b.addObject(.{ .root_module = makeModule(b) });
        \\    _ = b.addExecutable(.{ .name = "app", .root_source_file = b.path("src/main.zig") });
        \\    _ = dynamic; _ = object;
        \\}
    ;
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .zig);
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    const model = try build_model.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 1), model.roots.len);
    try std.testing.expect(model.unsupported.len >= 8);
}

test "helper and conditional module decoys cannot become root contexts" {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\fn decoy(b: *std.Build) void {
        \\    const fake = b.addModule("Fake", .{ .root_source_file = b.path("src/fake.zig") });
        \\    _ = fake;
        \\}
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    const exe = b.addTest(.{ .root_module = b.createModule(.{
        \\        .root_source_file = b.path("src/main.zig"),
        \\        .imports = &.{.{ .name = "Col6Forge", .module = mod }},
        \\    }) });
        \\    if (false) {
        \\        const fake = b.addTest(.{ .root_module = b.createModule(.{
        \\            .root_source_file = b.path("src/fake_main.zig"),
        \\        }) });
        \\        _ = fake;
        \\    }
        \\    _ = exe;
        \\}
    ;
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .zig);
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    const model = try build_model.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 2), model.roots.len);
    try std.testing.expectEqual(@as(usize, 1), model.named_modules.len);
    try std.testing.expect(model.unsupported.len >= 4);
}

test "mutable module bindings cannot redirect static named imports" {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    var mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    mod = b.createModule(.{ .root_source_file = b.path("src/other.zig") });
        \\    const exe = b.addTest(.{ .root_module = b.createModule(.{
        \\        .root_source_file = b.path("src/main.zig"),
        \\        .imports = &.{.{ .name = "Col6Forge", .module = mod }},
        \\    }) });
        \\    _ = exe;
        \\}
    ;
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .zig);
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    const model = try build_model.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expect(model.unsupported.len >= 3);
    try std.testing.expect(model.findModuleByBinding("mod") == null);
}

test "module bindings cannot escape the modeled import table" {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\fn observe(_: *std.Build.Module) void {}
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    observe(mod);
        \\}
    ;
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .zig);
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    const model = try build_model.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 1), model.roots.len);
    try std.testing.expect(model.unsupported.len >= 1);
}

fn checkAllocationFailures(allocator: std.mem.Allocator) !void {
    const source: [:0]const u8 =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    const exe = b.addTest(.{ .root_module = b.createModule(.{
        \\        .root_source_file = b.path("src/main.zig"),
        \\        .imports = &.{.{ .name = "Col6Forge", .module = mod }},
        \\    }) });
        \\    _ = exe;
        \\}
    ;
    var tree = try std.zig.Ast.parse(allocator, source, .zig);
    defer tree.deinit(allocator);
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    _ = try build_model.extract(allocator, arena.allocator(), &tree);
}

test "Build model propagates allocation failure without leaks" {
    try std.testing.checkAllAllocationFailures(
        std.testing.allocator,
        checkAllocationFailures,
        .{},
    );
}
