const std = @import("std");

const FallbackGate = struct {
    fail_on_fallback: bool = false,
    max_fallbacks: ?usize = null,
};

fn addFallbackGateArgs(run: *std.Build.Step.Run, gate: FallbackGate) void {
    if (gate.fail_on_fallback) {
        run.addArgs(&.{ "--fallback-policy", "strict" });
        return;
    }
    if (gate.max_fallbacks) |max_fallbacks| {
        run.addArgs(&.{ "--fallback-policy", "budget" });
        run.addArg("--max-fallbacks");
        run.addArg(run.step.owner.fmt("{d}", .{max_fallbacks}));
    }
}

fn propagateZigExe(run: *std.Build.Step.Run) void {
    run.setEnvironmentVariable("COL6FORGE_ZIG_EXE", run.step.owner.graph.zig_exe);
}

// Although this function looks imperative, it does not perform the build
// directly and instead it mutates the build graph (`b`) that will be then
// executed by an external runner. The functions in `std.Build` implement a DSL
// for defining build steps and express dependencies between them, allowing the
// build runner to parallelize the build automatically (and the cache system to
// know when a step doesn't need to be re-run).
const CompileSuiteName = enum { dftatom, odepack, arpack };

fn compileSuiteName(name: []const u8) CompileSuiteName {
    if (std.mem.eql(u8, name, "odepack")) return .odepack;
    if (std.mem.eql(u8, name, "arpack")) return .arpack;
    return .dftatom;
}

/// Absolute path of the directory containing `build.zig`, baked into the driver
/// so it can find `src/runtime` after the build runner moves artifacts into the
/// cache or install tree. Zig 0.17 removed `Build.pathFromRoot`; resolve the
/// build root through the configure-phase Io instead.
fn projectRoot(b: *std.Build) []const u8 {
    const io = b.graph.io;
    var buffer: [std.Io.Dir.max_path_bytes]u8 = undefined;
    if (b.root.root_dir.path) |sub_path| {
        const n = std.Io.Dir.cwd().realPathFile(io, sub_path, &buffer) catch return b.dupe(sub_path);
        return b.dupe(buffer[0..n]);
    }
    const n = std.Io.Dir.cwd().realPath(io, &buffer) catch return b.dupe(".");
    return b.dupe(buffer[0..n]);
}
pub fn build(b: *std.Build) void {
    // Standard target options allow the person running `zig build` to choose
    // what target to build for. Here we do not override the defaults, which
    // means any target is allowed, and the default is native. Other options
    // for restricting supported target set are available.
    const target = b.standardTargetOptions(.{});
    // The compiler binaries run the whole gfortran ledger, so they default to
    // ReleaseSafe: Debug was measured 2.8-4x slower with byte-identical IR.
    // Tests stay in Debug so their safety checks are not weakened; pass
    // -Doptimize=... to override the compiler binaries.
    const optimize = b.option(
        std.lang.Optimize,
        "optimize",
        "Optimization mode for the compiler binaries and runtime library (default: ReleaseSafe)",
    ) orelse .safe;
    const test_optimize = std.lang.Optimize.debug;
    const tools_optimize = b.option(
        std.lang.Optimize,
        "tools_optimize",
        "Optimization mode for build tools (golden/verify/gcc-dg/blas/lapack/test-harness/perf tools)",
    ) orelse .safe;
    const run_from_install = b.option(
        bool,
        "run_from_install",
        "Run `zig build run` from zig-out/bin via install step (default: false, runs from cache artifact)",
    ) orelse false;
    const driver_build_options = b.addOptions();
    driver_build_options.addOption([]const u8, "project_root", projectRoot(b));
    // It's also possible to define more custom flags to toggle optional features
    // of this build script using `b.option()`. All defined flags (including
    // target and optimize options) will be listed when running `zig build --help`
    // in this directory.

    // This creates a module, which represents a collection of source files alongside
    // some compilation options, such as optimization mode and linked system libraries.
    // Zig modules are the preferred way of making Zig code available to consumers.
    // addModule defines a module that we intend to make available for importing
    // to our consumers. We must give it a name because a Zig package can expose
    // multiple modules and consumers will need to be able to specify which
    // module they want to access.
    const mod = b.addModule("Col6Forge", .{
        // The root source file is the "entry point" of this module. Users of
        // this module will only be able to access public declarations contained
        // in this file, which means that if you have declarations that you
        // intend to expose to consumers that were defined in other files part
        // of this module, you will have to make sure to re-export them from
        // the root file.
        .root_source_file = b.path("src/root.zig"),
        // Later on we'll use this module as the root module of a test executable
        // which requires us to specify a target.
        .target = target,
    });

    // Here we define an executable. An executable needs to have a root module
    // which needs to expose a `main` function. While we could add a main function
    // to the module defined above, it's sometimes preferable to split business
    // logic and the CLI into two separate modules.
    //
    // If your goal is to create a Zig library for others to use, consider if
    // it might benefit from also exposing a CLI tool. A parser library for a
    // data serialization format could also bundle a CLI syntax checker, for example.
    //
    // If instead your goal is to create an executable, consider if users might
    // be interested in also being able to embed the core functionality of your
    // program in their own executable in order to avoid the overhead involved in
    // subprocessing your CLI tool.
    //
    // If neither case applies to you, feel free to delete the declaration you
    // don't need and to put everything under a single module.
    const exe = b.addExecutable(.{
        .name = "col6forge",
        .root_module = b.createModule(.{
            // b.createModule defines a new module just like b.addModule but,
            // unlike b.addModule, it does not expose the module to consumers of
            // this package, which is why in this case we don't have to give it a name.
            .root_source_file = b.path("src/main.zig"),
            // Target and optimization levels must be explicitly wired in when
            // defining an executable or library (in the root module), and you
            // can also hardcode a specific target for an executable or library
            // definition if desireable (e.g. firmware for embedded devices).
            .target = target,
            .optimize = optimize,
            // List of modules available for import in source files part of the
            // root module.
            .imports = &.{
                // Here "Col6Forge" is the name you will use in your source code to
                // import this module (e.g. `@import("Col6Forge")`). The name is
                // repeated because you are allowed to rename your imports, which
                // can be extremely useful in case of collisions (which can happen
                // importing modules from different packages).
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });
    exe.root_module.addOptions("build_options", driver_build_options);

    // Standalone cc-like driver tool:
    // dependency("Col6Forge").artifact("col6forge-cc")
    const cc_exe = b.addExecutable(.{
        .name = "col6forge-cc",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });
    cc_exe.root_module.addOptions("build_options", driver_build_options);

    // Runtime artifact for ecosystem consumers:
    // dependency("Col6Forge").artifact("col6forge_rt")
    const runtime_lib = b.addLibrary(.{
        .name = "col6forge_rt",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/runtime/col6forge_rt.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    const golden_runner = b.addExecutable(.{
        .name = "golden_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/golden_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const compile_suite_runner = b.addExecutable(.{
        .name = "compile_suite_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/compile_suite_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const diagnostic_golden_runner = b.addExecutable(.{
        .name = "diagnostic_golden_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/diagnostic_golden_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const verify_runner = b.addExecutable(.{
        .name = "verify_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/verify_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const gcc_dg_runner = b.addExecutable(.{
        .name = "gcc_dg_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/gcc_dg_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const blas_runner = b.addExecutable(.{
        .name = "blas_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/blas_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const lapack_runner = b.addExecutable(.{
        .name = "lapack_runner",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/lapack_runner.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const test_harness = b.addExecutable(.{
        .name = "test_harness",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/test_harness.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const perf_bench = b.addExecutable(.{
        .name = "perf_bench",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/perf_bench.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const perf_compare = b.addExecutable(.{
        .name = "perf_compare",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/perf_compare.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const perf_dashboard = b.addExecutable(.{
        .name = "perf_dashboard",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/perf_dashboard.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const error_catalog_docgen = b.addExecutable(.{
        .name = "error_catalog_docgen",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/error_catalog_docgen.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    const constraints_cli = b.addExecutable(.{
        .name = "constraints",
        .root_module = b.createModule(.{
            .root_source_file = b.path("devtools/constraints/main.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });

    // This declares intent for the executable to be installed into the
    // install prefix when running `zig build` (i.e. when executing the default
    // step). By default the install prefix is `zig-out/` but can be overridden
    // by passing `--prefix` or `-p`.
    b.installArtifact(exe);
    b.installArtifact(cc_exe);
    b.installArtifact(runtime_lib);

    // Stable paths for dependent packages:
    // dependency("Col6Forge").namedLazyPath("col6forge_rt_src")
    b.addNamedLazyPath("col6forge_rt_src", b.path("src/runtime/col6forge_rt.zig"));
    b.addNamedLazyPath("col6forge_rt_dir", b.path("src/runtime"));
    b.addNamedLazyPath("col6forge_src_dir", b.path("src"));

    const install_golden_runner = b.addInstallArtifact(golden_runner, .{});
    const install_diagnostic_golden_runner = b.addInstallArtifact(diagnostic_golden_runner, .{});
    const install_compile_suite_runner = b.addInstallArtifact(compile_suite_runner, .{});
    const install_verify_runner = b.addInstallArtifact(verify_runner, .{});
    const install_gcc_dg_runner = b.addInstallArtifact(gcc_dg_runner, .{});
    const install_blas_runner = b.addInstallArtifact(blas_runner, .{});
    const install_lapack_runner = b.addInstallArtifact(lapack_runner, .{});
    const install_test_harness = b.addInstallArtifact(test_harness, .{});
    const install_perf_bench = b.addInstallArtifact(perf_bench, .{});
    const install_perf_compare = b.addInstallArtifact(perf_compare, .{});
    const install_perf_dashboard = b.addInstallArtifact(perf_dashboard, .{});
    const install_error_catalog_docgen = b.addInstallArtifact(error_catalog_docgen, .{});
    const install_constraints_cli = b.addInstallArtifact(constraints_cli, .{});

    const tools_step = b.step("tools", "Install all developer runner tools");
    tools_step.dependOn(&install_golden_runner.step);
    tools_step.dependOn(&install_diagnostic_golden_runner.step);
    tools_step.dependOn(&install_compile_suite_runner.step);
    tools_step.dependOn(&install_verify_runner.step);
    tools_step.dependOn(&install_gcc_dg_runner.step);
    tools_step.dependOn(&install_blas_runner.step);
    tools_step.dependOn(&install_lapack_runner.step);
    tools_step.dependOn(&install_test_harness.step);
    tools_step.dependOn(&install_perf_bench.step);
    tools_step.dependOn(&install_perf_compare.step);
    tools_step.dependOn(&install_perf_dashboard.step);
    tools_step.dependOn(&install_error_catalog_docgen.step);
    tools_step.dependOn(&install_constraints_cli.step);

    // This creates a top level step. Top level steps have a name and can be
    // invoked by name when running `zig build` (e.g. `zig build run`).
    // This will evaluate the `run` step rather than the default step.
    // For a top level step to actually do something, it must depend on other
    // steps (e.g. a Run step, as we will see in a moment).
    const run_step = b.step("run", "Run the app");

    // This creates a RunArtifact step in the build graph. A RunArtifact step
    // invokes an executable compiled by Zig. Steps will only be executed by the
    // runner if invoked directly by the user (in the case of top level steps)
    // or if another step depends on it, so it's up to you to define when and
    // how this Run step will be executed. In our case we want to run it when
    // the user runs `zig build run`, so we create a dependency link.
    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);

    // Running directly from the cache avoids extra install work in tight edit/run loops.
    // Opt into install-dir execution with `-Drun_from_install=true` when needed.
    if (run_from_install) {
        run_cmd.step.dependOn(b.getInstallStep());
    }

    // This allows the user to pass arguments to the application in the build
    // command itself, like this: `zig build run -- arg1 arg2 etc`
    run_cmd.addPassthruArgs();

    // Compiler-driver entrypoint:
    // zig build cc -- hello.f -o zig-out/hello.exe
    const cc_step = b.step("cc", "Compile/link Fortran through col6forge cc driver");
    const run_cc = b.addRunArtifact(cc_exe);
    cc_step.dependOn(&run_cc.step);
    run_cc.addPassthruArgs();

    const core_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/core_tests.zig"),
            .target = target,
            .optimize = test_optimize,
        }),
    });
    const run_core_tests = b.addRunArtifact(core_tests);

    // CLI entrypoint tests.
    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });
    const run_exe_tests = b.addRunArtifact(exe_tests);

    const cc_driver_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/driver/cc_tests.zig"),
            .target = target,
            .optimize = test_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });
    cc_driver_tests.root_module.addOptions("build_options", driver_build_options);
    const run_cc_driver_tests = b.addRunArtifact(cc_driver_tests);

    const runtime_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/runtime/col6forge_rt.zig"),
            .target = target,
            .optimize = test_optimize,
            .link_libc = true,
        }),
    });
    const run_runtime_tests = b.addRunArtifact(runtime_tests);

    const tools_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tools/tests.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });
    const run_tools_tests = b.addRunArtifact(tools_tests);

    const devtools_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("devtools/constraints/tests.zig"),
            .target = target,
            .optimize = tools_optimize,
            .imports = &.{
                .{ .name = "Col6Forge", .module = mod },
            },
        }),
    });
    const run_devtools_tests = b.addRunArtifact(devtools_tests);

    // Independent suites can run in parallel when the build has capacity.
    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_core_tests.step);
    test_step.dependOn(&run_exe_tests.step);
    test_step.dependOn(&run_cc_driver_tests.step);
    test_step.dependOn(&run_runtime_tests.step);
    test_step.dependOn(&run_tools_tests.step);
    test_step.dependOn(&run_devtools_tests.step);

    const lexer_fuzz_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/lexer_fuzz_tests.zig"),
            .target = target,
            .optimize = optimize,
        }),
        .filters = &.{"lexer fuzzes malformed fixed-form legacy code without crashing"},
    });
    const fuzz_step = b.step("fuzz", "Run lexer fuzz tests (COL6FORGE_LEX_FUZZ_ITERS controls intensity)");
    const run_lexer_fuzz = b.addRunArtifact(lexer_fuzz_tests);
    fuzz_step.dependOn(&run_lexer_fuzz.step);

    // Compile-focused fast path: build core artifacts and tests without executing them.
    const check_step = b.step("check", "Compile CLI and tests without running");
    check_step.dependOn(&exe.step);
    check_step.dependOn(&cc_exe.step);
    check_step.dependOn(&core_tests.step);
    check_step.dependOn(&exe_tests.step);
    check_step.dependOn(&cc_driver_tests.step);
    check_step.dependOn(&runtime_tests.step);
    check_step.dependOn(&tools_tests.step);
    check_step.dependOn(&devtools_tests.step);

    // Compile all developer runners without install/copy overhead.
    const tools_check_step = b.step("tools-check", "Compile developer runner tools without install");
    tools_check_step.dependOn(&golden_runner.step);
    tools_check_step.dependOn(&diagnostic_golden_runner.step);
    tools_check_step.dependOn(&verify_runner.step);
    tools_check_step.dependOn(&gcc_dg_runner.step);
    tools_check_step.dependOn(&blas_runner.step);
    tools_check_step.dependOn(&lapack_runner.step);
    tools_check_step.dependOn(&test_harness.step);
    tools_check_step.dependOn(&perf_bench.step);
    tools_check_step.dependOn(&perf_compare.step);
    tools_check_step.dependOn(&perf_dashboard.step);
    tools_check_step.dependOn(&error_catalog_docgen.step);
    tools_check_step.dependOn(&constraints_cli.step);

    const architecture_audit_step = b.step("architecture-audit", "Run architecture guardrail audit");
    const duplicate_candidates_step = b.step("constraints-duplicate-scan", "Report duplicate function-body clusters as advisory findings");
    const duplicate_baseline_step = b.step("constraints-duplicate-baseline", "Refresh the code-native duplicate cluster baseline");
    const duplicate_check_step = b.step("constraints-duplicate-check", "Fail when new duplicate function-body clusters enter the tree");
    const errors_docs_check_step = b.step("errors-docs-check", "Verify docs/errors.md matches the source error catalog");
    const constraints_check_step = b.step("constraints-check", "Run the project contract checks");
    const constraints_docs_check_step = b.step("constraints-docs-check", "Verify docs/constraints.md matches the project contracts");
    const run_errors_docs_check = b.addRunArtifact(error_catalog_docgen);
    run_errors_docs_check.addArg("--check");
    errors_docs_check_step.dependOn(&run_errors_docs_check.step);

    const errors_docs_step = b.step("errors-docs", "Regenerate docs/errors.md from the source error catalog");
    const run_errors_docs_write = b.addRunArtifact(error_catalog_docgen);
    run_errors_docs_write.addArg("--write");
    errors_docs_step.dependOn(&run_errors_docs_write.step);

    const run_constraints_check = b.addRunArtifact(constraints_cli);
    run_constraints_check.addArg("check");
    constraints_check_step.dependOn(&run_constraints_check.step);
    architecture_audit_step.dependOn(&run_errors_docs_check.step);
    architecture_audit_step.dependOn(&run_constraints_check.step);

    const constraints_docs_step = b.step("constraints-docs", "Regenerate docs/constraints.md from the project contracts");
    const run_constraints_docs_write = b.addRunArtifact(constraints_cli);
    run_constraints_docs_write.addArg("docs");
    run_constraints_docs_write.addArg("--write");
    constraints_docs_step.dependOn(&run_constraints_docs_write.step);

    const run_constraints_docs_check = b.addRunArtifact(constraints_cli);
    run_constraints_docs_check.addArg("docs");
    run_constraints_docs_check.addArg("--check");
    constraints_docs_check_step.dependOn(&run_constraints_docs_check.step);

    const run_duplicate_candidates = b.addRunArtifact(constraints_cli);
    run_duplicate_candidates.addArg("duplicates");
    duplicate_candidates_step.dependOn(&run_duplicate_candidates.step);
    run_duplicate_candidates.addPassthruArgs();

    const run_duplicate_baseline = b.addRunArtifact(constraints_cli);
    run_duplicate_baseline.addArg("baseline");
    run_duplicate_baseline.addArg("--write");
    duplicate_baseline_step.dependOn(&run_duplicate_baseline.step);
    run_duplicate_baseline.addPassthruArgs();

    const run_duplicate_check = b.addRunArtifact(constraints_cli);
    run_duplicate_check.addArg("duplicates");
    run_duplicate_check.addArg("--check");
    duplicate_check_step.dependOn(&run_duplicate_check.step);

    const constraints_step = b.step("constraints", "Run the project contract CLI");
    const run_constraints = b.addRunArtifact(constraints_cli);
    constraints_step.dependOn(&run_constraints.step);
    run_constraints.addPassthruArgs();

    const golden_step = b.step("golden", "Run golden file tests");
    const run_golden = b.addRunArtifact(golden_runner);
    golden_step.dependOn(&run_golden.step);
    run_golden.addPassthruArgs();

    const diagnostic_golden_step = b.step("diagnostic-golden", "Run diagnostic golden file tests");
    const run_diagnostic_golden = b.addRunArtifact(diagnostic_golden_runner);
    diagnostic_golden_step.dependOn(&run_diagnostic_golden.step);
    run_diagnostic_golden.addPassthruArgs();

    const cc_diagnostic_golden_step = b.step("cc-diagnostic-golden", "Run cc translation diagnostic golden file tests");
    const run_cc_diagnostic_golden = b.addRunArtifact(diagnostic_golden_runner);
    run_cc_diagnostic_golden.addArgs(&.{ "--mode", "cc-translate" });
    cc_diagnostic_golden_step.dependOn(&run_cc_diagnostic_golden.step);
    run_cc_diagnostic_golden.addPassthruArgs();

    const verify_step = b.step("verify", "Run NIST F78 verification tests");
    const verify_fcvs21_f95 = b.option(bool, "fcvs21_f95", "Verify with the Fortran 95 adapted NIST F78 suite (example: zig build verify -Dfcvs21_f95 -- --filter FM715)") orelse false;
    const verify_fcsv78 = b.option(bool, "fcsv78", "Verify with the original NIST F78 suite (example: zig build verify -Dfcsv78 -- --filter FM715)") orelse false;
    if (verify_fcvs21_f95 and verify_fcsv78) {
        @panic("choose at most one of -Dfcvs21_f95 or -Dfcsv78");
    }
    const run_verify = b.addRunArtifact(verify_runner);
    propagateZigExe(run_verify);
    verify_step.dependOn(&run_verify.step);
    if (verify_fcvs21_f95) {
        run_verify.addArgs(&.{ "--tests-dir", "tests/NIST_F78_test_suite/fcvs21_f95" });
    } else if (verify_fcsv78) {
        run_verify.addArgs(&.{ "--tests-dir", "tests/NIST_F78_test_suite/FCSV78" });
    }
    run_verify.addPassthruArgs();

    const compile_suite_step = b.step("compile-suite", "Compile-only gate for vendored external Fortran suites");
    const compile_suite_name = b.option([]const u8, "suite", "Suite to compile: dftatom, odepack, or arpack (example: zig build compile-suite -Dsuite=odepack)") orelse "dftatom";
    const compile_suite_tests_dir = switch (compileSuiteName(compile_suite_name)) {
        .dftatom => "tests/dftatom/cases",
        .odepack => "tests/odepack/src",
        .arpack => "tests/arpack/src",
    };
    const compile_suite_baseline = switch (compileSuiteName(compile_suite_name)) {
        .dftatom => "tests/dftatom/baseline.txt",
        .odepack => "tests/odepack/baseline.txt",
        .arpack => "tests/arpack/baseline.txt",
    };
    const run_compile_suite = b.addRunArtifact(compile_suite_runner);
    compile_suite_step.dependOn(&run_compile_suite.step);
    run_compile_suite.addArgs(&.{ "--tests-dir", compile_suite_tests_dir, "--baseline", compile_suite_baseline });
    run_compile_suite.addPassthruArgs();

    const gcc_dg_verify_step = b.step("gcc-dg-verify", "Run the whole GCC gfortran.dg suite (compile, link and execute; no skips)");
    const gcc_dg_strict = b.option(bool, "gcc_dg_strict", "Fail gcc-dg verification on dg-warning mismatches (same as passing --strict-diagnostics)") orelse false;
    const gcc_dg_budget = b.option([]const u8, "gcc_dg_budget", "Fail gcc-dg verification when a failure category grows beyond this budget JSON") orelse "devtools/gcc-dg-budget.json";
    const gcc_dg_jobs = b.option(usize, "gcc_dg_jobs", "Cases executed concurrently by the gcc-dg ledger (default: 1, serial)") orelse 1;
    const run_gcc_dg_verify = b.addRunArtifact(gcc_dg_runner);
    propagateZigExe(run_gcc_dg_verify);
    gcc_dg_verify_step.dependOn(&run_gcc_dg_verify.step);
    run_gcc_dg_verify.addArg("--dg-do-run");
    if (gcc_dg_jobs > 1) {
        run_gcc_dg_verify.addArgs(&.{ "--jobs", b.fmt("{d}", .{gcc_dg_jobs}) });
    }
    if (gcc_dg_strict) {
        run_gcc_dg_verify.addArg("--strict-diagnostics");
    }
    run_gcc_dg_verify.addArg("--report-budget");
    run_gcc_dg_verify.addArg(gcc_dg_budget);
    run_gcc_dg_verify.addPassthruArgs();

    // Focused CSHIFT/EOSHIFT matrix: the same runner, a small local suite.
    const shift_regression_step = b.step("shift-regression", "Run the CSHIFT/EOSHIFT regression matrix");
    const run_shift_regression = b.addRunArtifact(gcc_dg_runner);
    propagateZigExe(run_shift_regression);
    shift_regression_step.dependOn(&run_shift_regression.step);
    run_shift_regression.addArgs(&.{ "--tests-dir", "tests/shift_regression", "--dg-do-run" });
    run_shift_regression.addPassthruArgs();

    // Focused internal-file list-directed matrix.
    const internal_write_regression_step = b.step("internal-write-regression", "Run the internal list-directed write matrix");
    const run_internal_write_regression = b.addRunArtifact(gcc_dg_runner);
    propagateZigExe(run_internal_write_regression);
    internal_write_regression_step.dependOn(&run_internal_write_regression.step);
    run_internal_write_regression.addArgs(&.{ "--tests-dir", "tests/internal_write_regression", "--dg-do-run" });
    run_internal_write_regression.addPassthruArgs();

    // Focused TRIM value/length/argument-association matrix.
    const trim_regression_step = b.step("trim-regression", "Run the TRIM length and argument-association matrix");
    const run_trim_regression = b.addRunArtifact(gcc_dg_runner);
    propagateZigExe(run_trim_regression);
    trim_regression_step.dependOn(&run_trim_regression.step);
    run_trim_regression.addArgs(&.{ "--tests-dir", "tests/trim_regression", "--dg-do-run" });
    run_trim_regression.addPassthruArgs();

    // Focused nonfinite/list-read and missing intrinsic coverage.
    const intrinsic_regression_step = b.step("intrinsic-regression", "Run the logical/text/nonfinite intrinsic regression matrix");
    const run_intrinsic_regression = b.addRunArtifact(gcc_dg_runner);
    propagateZigExe(run_intrinsic_regression);
    intrinsic_regression_step.dependOn(&run_intrinsic_regression.step);
    run_intrinsic_regression.addArgs(&.{ "--tests-dir", "tests/intrinsic_regression", "--dg-do-run" });
    run_intrinsic_regression.addPassthruArgs();

    const blas_verify_step = b.step("blas-verify", "Run BLAS 3.12.0 verification tests");
    const run_blas_verify = b.addRunArtifact(blas_runner);
    propagateZigExe(run_blas_verify);
    blas_verify_step.dependOn(&run_blas_verify.step);
    run_blas_verify.addPassthruArgs();

    const lapack_verify_step = b.step("lapack-verify", "Run LAPACK-lite 3.1.1 verification tests");
    const lapack_fail_on_fallback = b.option(bool, "lapack_fail_on_fallback", "Fail LAPACK verification immediately when any fallback path is taken") orelse false;
    const lapack_max_fallbacks = b.option(usize, "lapack_max_fallbacks", "Fail LAPACK verification if total fallback count exceeds this budget");
    const run_lapack_verify = b.addRunArtifact(lapack_runner);
    propagateZigExe(run_lapack_verify);
    lapack_verify_step.dependOn(&run_lapack_verify.step);
    addFallbackGateArgs(run_lapack_verify, .{
        .fail_on_fallback = lapack_fail_on_fallback,
        .max_fallbacks = lapack_max_fallbacks,
    });
    run_lapack_verify.addPassthruArgs();

    const lapack_verify_strict_step = b.step("lapack-verify-strict", "Run LAPACK-lite verification and fail on any fallback path");
    const run_lapack_verify_strict = b.addRunArtifact(lapack_runner);
    propagateZigExe(run_lapack_verify_strict);
    lapack_verify_strict_step.dependOn(&run_lapack_verify_strict.step);
    addFallbackGateArgs(run_lapack_verify_strict, .{ .fail_on_fallback = true });
    run_lapack_verify_strict.addPassthruArgs();

    const test_all_step = b.step("test-all", "Run unified test harness");
    const run_test_all = b.addRunArtifact(test_harness);
    propagateZigExe(run_test_all);
    test_all_step.dependOn(&run_test_all.step);
    run_test_all.addPassthruArgs();

    const perf_bench_step = b.step("perf-bench", "Run BLAS/LAPACK benchmark sampling and emit JSON");
    const run_perf_bench = b.addRunArtifact(perf_bench);
    propagateZigExe(run_perf_bench);
    perf_bench_step.dependOn(&run_perf_bench.step);
    run_perf_bench.addPassthruArgs();

    const perf_compare_step = b.step("perf-compare", "Compare two benchmark JSON reports and fail on regressions");
    const run_perf_compare = b.addRunArtifact(perf_compare);
    perf_compare_step.dependOn(&run_perf_compare.step);
    run_perf_compare.addPassthruArgs();

    const perf_regress_step = b.step("perf-regress", "Alias of perf-compare for CI regression checks");
    perf_regress_step.dependOn(&run_perf_compare.step);

    const perf_dashboard_step = b.step("perf-dashboard", "Update performance history JSON and generate PERFORMANCE.md");
    const run_perf_dashboard = b.addRunArtifact(perf_dashboard);
    perf_dashboard_step.dependOn(&run_perf_dashboard.step);
    run_perf_dashboard.addPassthruArgs();

    // Just like flags, top level steps are also listed in the `--help` menu.
    //
    // The Zig build system is entirely implemented in userland, which means
    // that it cannot hook into private compiler APIs. All compilation work
    // orchestrated by the build system will result in other Zig compiler
    // subcommands being invoked with the right flags defined. You can observe
    // these invocations when one fails (or you pass a flag to increase
    // verbosity) to validate assumptions and diagnose problems.
    //
    // Lastly, the Zig build system is relatively simple and self-contained,
    // and reading its source code will allow you to master it.
}
