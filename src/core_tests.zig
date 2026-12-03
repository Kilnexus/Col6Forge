const std = @import("std");
const frontend = @import("frontend/mod.zig");
const semantic = @import("semantic/mod.zig");
const codegen = @import("codegen/mod.zig");
const pipeline = @import("driver/pipeline/mod.zig");

test {
    std.testing.refAllDecls(frontend);
    std.testing.refAllDecls(semantic);
    std.testing.refAllDecls(codegen);
    std.testing.refAllDecls(pipeline);
}
