pub const package = "0.1.0-dev.1";
pub const api: u32 = 1;
pub const runtime_abi: u32 = 1;

test "version contract is initialized" {
    const std = @import("std");
    try std.testing.expect(package.len != 0);
    try std.testing.expect(api != 0);
    try std.testing.expect(runtime_abi != 0);
}
