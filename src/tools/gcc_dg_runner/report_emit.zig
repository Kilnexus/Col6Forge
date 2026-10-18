//! Emit gcc-dg ledger artifacts and enforce the failure budget.
//!
//! Kept out of the thin runner entry so the entry stays within the
//! module-structure contract; the runner only decides that a report is wanted.
const std = @import("std");
const report = @import("report.zig");
const report_budget = @import("report_budget.zig");
const report_json = @import("report_json.zig");
const report_markdown = @import("report_markdown.zig");

/// Writes the requested artifacts and checks the optional budget file.
/// Returns true when a budget was supplied and every category stayed within it.
/// Returns error.FailureBudgetExceeded after logging the first growing category.
pub fn emitArtifacts(
    allocator: std.mem.Allocator,
    report_value: report.Report,
    options: anytype,
    log_state: anytype,
) !bool {
    if (options.report_path) |path| {
        try report_json.writeJsonFile(path, report_value);
        log_state.stdout("report json written: {s}\n", .{path});
    }
    if (options.report_summary_path) |path| {
        try report_markdown.writeMarkdownFile(path, report_value);
        log_state.stdout("report summary written: {s}\n", .{path});
    }
    const budget_path = options.report_budget_path orelse return false;
    const budget = try report_budget.loadFile(allocator, budget_path);
    if (report_budget.check(report_value, budget)) |violation| {
        log_state.stderr(
            "failure budget exceeded: {s}={d} (budget {d})\n",
            .{ @tagName(violation.category), violation.actual, violation.budget },
        );
        return error.FailureBudgetExceeded;
    }
    log_state.stdout("failure budget satisfied: {s} (failures within accepted budget)\n", .{budget_path});
    return true;
}
