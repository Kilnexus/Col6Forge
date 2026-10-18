const blas_runner = @import("blas_runner.zig");
const diagnostic_golden_runner = @import("diagnostic_golden_runner.zig");
const fallback_policy = @import("fallback_policy.zig");
const gcc_dg_cli = @import("gcc_dg_runner/cli.zig");
const gcc_dg_process = @import("gcc_dg_runner/process.zig");
const gcc_dg_report = @import("gcc_dg_runner/report.zig");
const gcc_dg_report_budget = @import("gcc_dg_runner/report_budget.zig");
const gcc_dg_report_io = @import("gcc_dg_runner/report_io.zig");
const gcc_dg_report_json = @import("gcc_dg_runner/report_json.zig");
const gcc_dg_report_markdown = @import("gcc_dg_runner/report_markdown.zig");
const golden_runner = @import("golden_runner.zig");
const lapack_runner = @import("lapack_runner.zig");
const verify_cases = @import("verify_runner/cases.zig");
const verify_cli = @import("verify_runner/cli.zig");
const verify_compare = @import("verify_runner/compare.zig");

test {
    _ = blas_runner;
    _ = diagnostic_golden_runner;
    _ = fallback_policy;
    _ = gcc_dg_cli;
    _ = gcc_dg_process;
    _ = gcc_dg_report;
    _ = gcc_dg_report_budget;
    _ = gcc_dg_report_io;
    _ = gcc_dg_report_json;
    _ = gcc_dg_report_markdown;
    _ = golden_runner;
    _ = lapack_runner;
    _ = verify_cases;
    _ = verify_cli;
    _ = verify_compare;
}
