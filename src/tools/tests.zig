const blas_runner = @import("blas_runner.zig");
const diagnostic_golden_runner = @import("diagnostic_golden_runner.zig");
const fallback_policy = @import("fallback_policy.zig");
const gcc_dg_cli = @import("gcc_dg_runner/cli.zig");
const gcc_dg_process = @import("gcc_dg_runner/process.zig");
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
    _ = golden_runner;
    _ = lapack_runner;
    _ = verify_cases;
    _ = verify_cli;
    _ = verify_compare;
}
