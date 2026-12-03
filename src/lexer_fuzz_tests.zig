const std = @import("std");
const lexer = @import("frontend/lexer.zig");
const zig_api = @import("compat/zig_api.zig");

fn fuzzIterations(allocator: std.mem.Allocator) usize {
    const default_iterations: usize = 512;
    var env = zig_api.createProcessEnvMap(allocator) catch return default_iterations;
    defer env.deinit();
    const value = env.get("COL6FORGE_LEX_FUZZ_ITERS") orelse return default_iterations;
    const parsed = std.fmt.parseInt(usize, value, 10) catch return default_iterations;
    return if (parsed == 0) 1 else parsed;
}

test "lexer fuzzes malformed fixed-form legacy code without crashing" {
    const allocator = std.testing.allocator;
    try lexer.fuzzMalformedFixedForm(allocator, fuzzIterations(allocator));
}
