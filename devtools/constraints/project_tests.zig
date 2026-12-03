const std = @import("std");
const graph_mod = @import("graph.zig");
const project = @import("project.zig");

test "project snapshot reads and parses each selected file exactly once" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/semantic");
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const semantic = @import(\"semantic/a.zig\");\ntest { _ = semantic; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/semantic/a.zig",
        .data = "const common = @import(\"../common/b.zig\");\npub fn a() void { common.b(); }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/b.zig",
        .data = "const semantic = @import(\"../semantic/a.zig\");\npub fn b() void { _ = semantic; }\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    try std.testing.expectEqual(@as(usize, 3), snapshot.files.items.len);
    try std.testing.expectEqual(@as(usize, 1), snapshot.stats.tree_walks);
    try std.testing.expectEqual(snapshot.files.items.len, snapshot.stats.files_read);
    try std.testing.expectEqual(snapshot.files.items.len, snapshot.stats.ast_parses);

    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const main_id = snapshot.findFile("src/main.zig").?;
    const semantic_id = snapshot.findFile("src/semantic/a.zig").?;
    const common_id = snapshot.findFile("src/common/b.zig").?;
    try std.testing.expectEqual(@as(usize, 1), graph.importsFrom(main_id).len);
    try std.testing.expectEqual(@as(usize, 1), graph.importsFrom(semantic_id).len);
    try std.testing.expectEqual(@as(usize, 1), graph.importsFrom(common_id).len);
    try std.testing.expectEqual(semantic_id, graph.importsFrom(common_id)[0].target.file);
    try std.testing.expectEqual(common_id, graph.importsFrom(semantic_id)[0].target.file);
    try std.testing.expectEqual(semantic_id, graph.importedBy(common_id)[0]);
    try std.testing.expectEqual(common_id, graph.importedBy(semantic_id)[0]);
}

test "project snapshot rejects AST parse errors instead of returning partial facts" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const broken = ;\n",
    });
    try std.testing.expectError(
        error.InvalidZigSource,
        project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{ .report_errors = false }),
    );
}

test "domain classifier preserves HIR and split test roots" {
    try std.testing.expectEqual(project.Domain.hir, project.classifyDomain("src/hir/mod.zig").?);
    try std.testing.expectEqual(project.Domain.root_entry, project.classifyDomain("src/core_tests.zig").?);
    try std.testing.expectEqual(project.Domain.root_entry, project.classifyDomain("src/lexer_fuzz_tests.zig").?);
}

test "graph keeps unresolved local imports as explicit evidence" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const missing = @import(\"missing.zig\");\ntest { _ = missing; }\n",
    });
    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    try std.testing.expectEqual(@as(usize, 1), graph.edges.items.len);
    switch (graph.edges.items[0].target) {
        .missing_local => |path| try std.testing.expectEqualStrings("src/missing.zig", path),
        else => return error.ExpectedMissingLocalImport,
    }
}

test "named imports resolve through every agreeing root context" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig"), .imports = &.{.{ .name = "Col6Forge", .module = mod }} }) });
        \\    const core_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/core_tests.zig"), .imports = &.{.{ .name = "Col6Forge", .module = mod }} }) });
        \\    _ = main_artifact; _ = core_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const helper = @import(\"common/helper.zig\");\ntest { _ = helper; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/core_tests.zig",
        .data = "const helper = @import(\"common/helper.zig\");\ntest { _ = helper; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/helper.zig",
        .data = "const Col6Forge = @import(\"Col6Forge\");\npub const value = Col6Forge.value;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const helper = snapshot.findFile("src/common/helper.zig").?;
    const library_root = snapshot.findFile("src/root.zig").?;
    try std.testing.expectEqual(library_root, graph.importsFrom(helper)[0].target.file);
    try std.testing.expectEqual(helper, graph.importedBy(library_root)[0]);
}

test "global module exports do not legalize unwired named imports" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    _ = mod;
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig") }) });
        \\    _ = main_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const Col6Forge = @import(\"Col6Forge\");\ntest { _ = Col6Forge; }\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const main = snapshot.findFile("src/main.zig").?;
    try std.testing.expectEqual(
        graph_mod.NamedFailure.unwired,
        graph.importsFrom(main)[0].target.invalid_named,
    );
}

test "unowned files cannot borrow a global named module mapping" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    _ = mod;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/orphan.zig",
        .data = "const Col6Forge = @import(\"Col6Forge\");\npub const value = Col6Forge.value;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const orphan = snapshot.findFile("src/common/orphan.zig").?;
    try std.testing.expectEqual(
        graph_mod.NamedFailure.no_module_context,
        graph.importsFrom(orphan)[0].target.invalid_named,
    );
}

test "root imports resolve per compilation context and reject shared ambiguity" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig") }) });
        \\    const core_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/core_tests.zig") }) });
        \\    _ = main_artifact; _ = core_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const own = @import(\"common/main_only.zig\");\nconst shared = @import(\"common/shared.zig\");\ntest { _ = own; _ = shared; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/core_tests.zig",
        .data = "const shared = @import(\"common/shared.zig\");\ntest { _ = shared; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/main_only.zig",
        .data = "const compilation_root = @import(\"root\");\npub const value = compilation_root;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/shared.zig",
        .data = "const compilation_root = @import(\"root\");\npub const value = compilation_root;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const main = snapshot.findFile("src/main.zig").?;
    const main_only = snapshot.findFile("src/common/main_only.zig").?;
    const shared = snapshot.findFile("src/common/shared.zig").?;
    try std.testing.expectEqual(main, graph.importsFrom(main_only)[0].target.file);
    try std.testing.expectEqual(
        graph_mod.NamedFailure.ambiguous_wiring,
        graph.importsFrom(shared)[0].target.invalid_named,
    );
}

test "one unwired owner invalidates a shared named import" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig"), .imports = &.{.{ .name = "Col6Forge", .module = mod }} }) });
        \\    const core_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/core_tests.zig") }) });
        \\    _ = main_artifact; _ = core_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const helper = @import(\"common/helper.zig\");\ntest { _ = helper; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/core_tests.zig",
        .data = "const helper = @import(\"common/helper.zig\");\ntest { _ = helper; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/helper.zig",
        .data = "const Col6Forge = @import(\"Col6Forge\");\npub const value = Col6Forge.value;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const helper = snapshot.findFile("src/common/helper.zig").?;
    try std.testing.expectEqual(
        graph_mod.NamedFailure.unwired,
        graph.importsFrom(helper)[0].target.invalid_named,
    );
}

test "conflicting root maps invalidate a shared named import" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src/common");
    try tmp.dir.createDirPath(std.testing.io, "src/frontend");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const first = b.addModule("First", .{ .root_source_file = b.path("src/root.zig") });
        \\    const second = b.addModule("Second", .{ .root_source_file = b.path("src/frontend/mod.zig") });
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig"), .imports = &.{.{ .name = "Shared", .module = first }} }) });
        \\    const core_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/core_tests.zig"), .imports = &.{.{ .name = "Shared", .module = second }} }) });
        \\    _ = main_artifact; _ = core_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{ .sub_path = "src/root.zig", .data = "pub const value = 1;\n" });
    try tmp.dir.writeFile(std.testing.io, .{ .sub_path = "src/frontend/mod.zig", .data = "pub const value = 2;\n" });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const helper = @import(\"common/helper.zig\");\ntest { _ = helper; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/core_tests.zig",
        .data = "const helper = @import(\"common/helper.zig\");\ntest { _ = helper; }\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/common/helper.zig",
        .data = "const shared = @import(\"Shared\");\npub const value = shared.value;\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    var graph = try graph_mod.Graph.build(std.testing.allocator, &snapshot);
    defer graph.deinit();
    const helper = snapshot.findFile("src/common/helper.zig").?;
    try std.testing.expectEqual(
        graph_mod.NamedFailure.ambiguous_wiring,
        graph.importsFrom(helper)[0].target.invalid_named,
    );
}

fn buildGraphWithAllocator(
    allocator: std.mem.Allocator,
    snapshot: *const project.ProjectSnapshot,
) !void {
    var graph = try graph_mod.Graph.build(allocator, snapshot);
    defer graph.deinit();
}

test "context-aware graph construction propagates allocation failure without leaks" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "build.zig",
        .data =
        \\const std = @import("std");
        \\pub fn build(b: *std.Build) void {
        \\    const mod = b.addModule("Col6Forge", .{ .root_source_file = b.path("src/root.zig") });
        \\    const main_artifact = b.addTest(.{ .root_module = b.createModule(.{ .root_source_file = b.path("src/main.zig"), .imports = &.{.{ .name = "Col6Forge", .module = mod }} }) });
        \\    _ = main_artifact;
        \\}
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/main.zig",
        .data = "const Col6Forge = @import(\"Col6Forge\");\ntest { _ = Col6Forge; }\n",
    });

    var snapshot = try project.ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    try std.testing.checkAllAllocationFailures(
        std.testing.allocator,
        buildGraphWithAllocator,
        .{&snapshot},
    );
}
