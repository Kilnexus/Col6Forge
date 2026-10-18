const _args = @import("args.zig");
const _access = @import("access.zig");
const _baseline = @import("commands/baseline.zig");
const _build_model = @import("build_model.zig");
const _build_model_tests = @import("build_model_tests.zig");
const _catalog = @import("contracts/catalog.zig");
const _contract = @import("contract.zig");
const _duplicate_pass = @import("passes/duplicates.zig");
const _facts = @import("facts.zig");
const _facts_tests = @import("facts_tests.zig");
const _finding = @import("finding.zig");
const _graph = @import("graph.zig");
const _engine = @import("passes/engine.zig");
const _indexed_symbols = @import("passes/indexed_symbols.zig");
const _main = @import("main.zig");
const _project = @import("project.zig");
const _project_tests = @import("project_tests.zig");

test "loads the complete project contract engine" {
    _ = _args;
    _ = _access;
    _ = _baseline;
    _ = _build_model;
    _ = _build_model_tests;
    _ = _catalog;
    _ = _contract;
    _ = _duplicate_pass;
    _ = _facts;
    _ = _facts_tests;
    _ = _finding;
    _ = _graph;
    _ = _engine;
    _ = _indexed_symbols;
    _ = _main;
    _ = _project;
    _ = _project_tests;
}
