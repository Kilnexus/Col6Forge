//! Shared artifact-writing plumbing for the gcc-dg failure ledger.
//!
//! Both renderers (`report_json.zig`, `report_markdown.zig`) write the same
//! `report.Report` value to a path. Keeping the create/flush boilerplate here
//! means the write path exists once, instead of as two near-identical bodies
//! that diverge the moment one of them gains a newline or error path.
const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const report_schema = @import("report.zig");
const Report = report_schema.Report;

fn ensureParentDir(path: []const u8) !void {
    const dir = std.fs.path.dirname(path) orelse return;
    if (dir.len == 0) return;
    try zig_api.cwd().makePath(dir);
}

/// Creates (or truncates) `path` and renders `value` into it with `renderer`.
/// `renderer` receives the writer and must leave it ready to flush.
pub fn writeReportFile(path: []const u8, value: Report, renderer: anytype) !void {
    try ensureParentDir(path);
    var file = try zig_api.cwd().createFile(path, .{ .truncate = true });
    defer file.close();
    var buffer: [64 * 1024]u8 = undefined;
    var writer = file.writer(&buffer);
    try renderer(&writer.interface, value);
    try writer.interface.flush();
}
