const std = @import("std");
const facts = @import("facts.zig");

test "facts extraction produces one coherent AST fact set" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\const dep = @import("dep.zig");
        \\pub const Thing = struct {};
        \\const run_alias = dep.run;
        \\pub fn run() void {
        \\    dep.execute();
        \\    _ = sym.compat.type_kind;
        \\}
        \\test "fixture" { dep.testingCall(); }
        \\
    , 0);
    defer std.testing.allocator.free(source);

    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);

    try std.testing.expectEqual(@as(usize, 1), extracted.imports.len);
    try std.testing.expectEqual(@as(usize, 0), extracted.unsupported_imports.len);
    try std.testing.expectEqualStrings("dep.zig", extracted.imports[0].decoded);
    try std.testing.expectEqualStrings("dep", extracted.imports[0].binding.?.slice(source));
    try std.testing.expect(extracted.calls.len >= 2);
    try std.testing.expect(extracted.aliases.len >= 1);
    try std.testing.expect(extracted.member_accesses.len >= 1);
    try std.testing.expectEqual(@as(usize, 1), extracted.test_blocks.len);
    try std.testing.expectEqual(@as(usize, 1), extracted.lexical_fingerprints.len);
    try std.testing.expectEqual(@as(usize, 1), extracted.ast_fingerprints.len);
    try std.testing.expect(extracted.containsTestOffset(extracted.test_blocks[0].start));

    var saw_run = false;
    var saw_thing = false;
    for (extracted.definitions) |definition| {
        const name = definition.name.slice(source);
        if (std.mem.eql(u8, name, "run")) {
            saw_run = definition.kind == .function and definition.flags.is_pub;
        }
        if (std.mem.eql(u8, name, "Thing")) {
            saw_thing = definition.kind == .type_struct and definition.flags.is_pub;
        }
    }
    try std.testing.expect(saw_run);
    try std.testing.expect(saw_thing);
}

test "access path facts preserve wrappers and mark indirect calls incomplete" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\const dep = @import("dep.zig");
        \\const run_alias = (dep.run);
        \\fn invoke() void {
        \\    (dep.execute)();
        \\    @call(.auto, dep.execute, .{});
        \\    @field(dep, "execute")();
        \\    (@as(@TypeOf(dep.execute), dep.execute))();
        \\}
        \\
    , 0);
    defer std.testing.allocator.free(source);

    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);

    var saw_alias = false;
    for (extracted.aliases) |alias| {
        if (!std.mem.eql(u8, alias.name.slice(source), "run_alias")) continue;
        try std.testing.expectEqualStrings("dep.run", alias.target.canonical);
        try std.testing.expect(alias.target.complete);
        saw_alias = true;
    }
    try std.testing.expect(saw_alias);

    var complete_calls: usize = 0;
    var indirect_calls: usize = 0;
    for (extracted.calls) |call| {
        if (!std.mem.eql(u8, call.callee.canonical, "dep.execute")) continue;
        if (call.callee.complete) complete_calls += 1 else indirect_calls += 1;
    }
    try std.testing.expectEqual(@as(usize, 1), complete_calls);
    try std.testing.expectEqual(@as(usize, 3), indirect_calls);

    var saw_dynamic_field = false;
    for (extracted.member_accesses) |access| {
        if (std.mem.eql(u8, access.canonical, "dep.execute") and !access.complete) {
            saw_dynamic_field = true;
        }
    }
    try std.testing.expect(saw_dynamic_field);
}

test "non-literal imports remain explicit architecture evidence" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\const dep = @import("dep" ++ ".zig");
        \\
    , 0);
    defer std.testing.allocator.free(source);

    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 0), extracted.imports.len);
    try std.testing.expectEqual(@as(usize, 1), extracted.unsupported_imports.len);
}

test "lexical and AST fingerprints preserve renamed structural duplicates" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\fn alpha(input: i32) i32 {
        \\    const result = input + 1;
        \\    return result;
        \\}
        \\fn beta(value: i32) i32 {
        \\    const output = value + 2;
        \\    return output;
        \\}
        \\
    , 0);
    defer std.testing.allocator.free(source);
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 2), extracted.lexical_fingerprints.len);
    try std.testing.expectEqual(@as(usize, 2), extracted.ast_fingerprints.len);
    try std.testing.expectEqualStrings(
        extracted.lexical_fingerprints[0].normalized_body,
        extracted.lexical_fingerprints[1].normalized_body,
    );
    try std.testing.expectEqualStrings(
        extracted.ast_fingerprints[0].normalized_body,
        extracted.ast_fingerprints[1].normalized_body,
    );
    try std.testing.expectEqual(extracted.lexical_fingerprints[0].body_hash, extracted.lexical_fingerprints[1].body_hash);
    try std.testing.expectEqual(extracted.ast_fingerprints[0].body_hash, extracted.ast_fingerprints[1].body_hash);
}

test "lexical fingerprints tokenize compact numeric expressions consistently" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\fn compact(value: i32) i32 {
        \\    return 1+value;
        \\}
        \\fn spaced(input: i32) i32 {
        \\    return 1 + input;
        \\}
        \\
    , 0);
    defer std.testing.allocator.free(source);
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 2), extracted.lexical_fingerprints.len);
    try std.testing.expectEqualStrings(
        extracted.lexical_fingerprints[0].normalized_body,
        extracted.lexical_fingerprints[1].normalized_body,
    );
}

test "multiline string contents cannot create lexical function facts" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\const fixture =
        \\    \\fn fake() void {}
        \\;
        \\fn real() void {}
        \\
    , 0);
    defer std.testing.allocator.free(source);
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 1), extracted.lexical_fingerprints.len);
    try std.testing.expectEqualStrings("real", extracted.lexical_fingerprints[0].name.slice(source));
}

test "nested functions stay in AST advisory fingerprints only" {
    const source = try std.testing.allocator.dupeSentinel(u8,
        \\fn Factory() type {
        \\    return struct {
        \\        fn alpha() void {}
        \\        fn beta() void {}
        \\    };
        \\}
        \\
    , 0);
    defer std.testing.allocator.free(source);
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);

    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const extracted = try facts.extract(std.testing.allocator, arena.allocator(), &tree);
    try std.testing.expectEqual(@as(usize, 1), extracted.lexical_fingerprints.len);
    try std.testing.expectEqual(@as(usize, 3), extracted.ast_fingerprints.len);
}

test "invalid Zig source has parse errors before facts extraction" {
    const source = try std.testing.allocator.dupeSentinel(u8, "const broken = ;\n", 0);
    defer std.testing.allocator.free(source);
    var tree = try std.zig.Ast.parse(std.testing.allocator, source, .{});
    defer tree.deinit(std.testing.allocator);
    try std.testing.expect(tree.errors.len != 0);
}
