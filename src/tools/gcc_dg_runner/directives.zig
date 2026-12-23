const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const directive_text = @import("directive_text.zig");
const containsNoCase = directive_text.containsNoCase;
const eqlNoCase = directive_text.eqlNoCase;
const extractDirectivePattern = directive_text.extractDirectivePattern;
const indexOfNoCase = directive_text.indexOfNoCase;
const trimCr = directive_text.trimCr;
const dg_options = @import("dg_options.zig");
const hasUnsupportedDgOptions = dg_options.hasUnsupportedDgOptions;
const parseSupportedDgOptions = dg_options.parseSupportedDgOptions;
pub const SupportedDgOptions = dg_options.SupportedDgOptions;
const DgDoKind = enum {
    none,
    compile,
    run,
    link,
    assemble,
    preprocess,
    other,
};

/// Language/runtime capability a test needs. Cases that need an unimplemented
/// capability are still collected, compiled or recorded, and reported in the
/// `not_supported` category instead of being skipped.
pub const Requirement = enum {
    none,
    openmp,
    openacc,
    coarray,
    cpp,
    dec,
    preprocess,
    assemble,
    target_specific,
    multi_source,
    auxiliary,

    pub fn label(self: Requirement) []const u8 {
        return @tagName(self);
    }
};

pub const SkipReason = enum {
    no_dg_do,
    do_not_compile,
    dg_do_target_guarded,
    expected_diagnostics,
    target_predicate,
    additional_sources,
    unsupported_dg_options,
    unsupported_dejagnu,
    preprocessed_source,
};

pub const SkipCounts = struct {
    total_sources: usize = 0,
    no_dg_do: usize = 0,
    do_not_compile: usize = 0,
    dg_do_target_guarded: usize = 0,
    expected_diagnostics: usize = 0,
    target_predicate: usize = 0,
    additional_sources: usize = 0,
    unsupported_dg_options: usize = 0,
    unsupported_dejagnu: usize = 0,
    preprocessed_source: usize = 0,

    pub fn add(self: *SkipCounts, reason: SkipReason) void {
        switch (reason) {
            .no_dg_do => self.no_dg_do += 1,
            .do_not_compile => self.do_not_compile += 1,
            .dg_do_target_guarded => self.dg_do_target_guarded += 1,
            .expected_diagnostics => self.expected_diagnostics += 1,
            .target_predicate => self.target_predicate += 1,
            .additional_sources => self.additional_sources += 1,
            .unsupported_dg_options => self.unsupported_dg_options += 1,
            .unsupported_dejagnu => self.unsupported_dejagnu += 1,
            .preprocessed_source => self.preprocessed_source += 1,
        }
    }

    pub fn totalSkipped(self: SkipCounts) usize {
        return self.no_dg_do +
            self.do_not_compile +
            self.dg_do_target_guarded +
            self.expected_diagnostics +
            self.target_predicate +
            self.additional_sources +
            self.unsupported_dg_options +
            self.unsupported_dejagnu +
            self.preprocessed_source;
    }
};

pub const TestCase = struct {
    input_path: []const u8,
    rel_path: []const u8,
    work_name: []const u8,
    bounds_check: bool,
    sign_zero: bool = true,
    f2003_std: bool = false,
    f2008_std: bool = false,
    range_check: bool,
    fbackslash: bool,
    implicit_none: bool,
    default_module_private: bool = false,
    allow_argument_mismatch: bool,
    allow_invalid_boz: bool,
    pedantic: bool = false,
    unsigned_enabled: bool = false,
    cray_pointer: bool = false,
    realloc_lhs: bool = true,
    max_array_constructor_elements: usize,
    fixed_form: Col6Forge.frontend.fixed_form.Options = .{},
    expect_compile_error: bool,
    expect_should_fail: bool,
    /// `dg-do run`: the program must be linked and executed.
    is_run: bool = false,
    /// `dg-do run`/`dg-do link`: the program must be linked.
    wants_link: bool = false,
    /// Capability the case requires; `.none` means it must run end to end.
    requirement: Requirement = .none,
    expected_error_patterns: []ExpectedErrorPattern,
    expected_warning_patterns: []ExpectedWarningPattern,
    expected_aux_patterns: []ExpectedAuxPattern,
    expected_output_patterns: []ExpectedOutputPattern,
    prune_output_patterns: []PruneOutputPattern,

    fn deinit(self: TestCase, allocator: std.mem.Allocator) void {
        allocator.free(self.input_path);
        allocator.free(self.rel_path);
        allocator.free(self.work_name);
        freePatterns(allocator, self.expected_error_patterns);
        freePatterns(allocator, self.expected_warning_patterns);
        freePatterns(allocator, self.expected_aux_patterns);
        freePatterns(allocator, self.expected_output_patterns);
        freePatterns(allocator, self.prune_output_patterns);
    }
};

pub const ExpectedErrorPattern = struct {
    pattern: []const u8,
    line_no: usize,
};

pub const ExpectedWarningPattern = struct {
    pattern: []const u8,
    line_no: usize,
};

pub const AuxDiagKind = enum {
    message,
    note,
    bogus,
};

pub const ExpectedAuxPattern = struct {
    pattern: []const u8,
    line_no: usize,
    kind: AuxDiagKind,
};

pub const ExpectedOutputPattern = struct {
    pattern: []const u8,
    line_no: usize,
};

pub const PruneOutputPattern = struct {
    pattern: []const u8,
    line_no: usize,
};

fn freePatterns(allocator: std.mem.Allocator, patterns: anytype) void {
    for (patterns) |item| allocator.free(item.pattern);
    allocator.free(patterns);
}

pub const CaseExpectations = struct {
    bounds_check: bool,
    sign_zero: bool = true,
    f2003_std: bool = false,
    f2008_std: bool = false,
    range_check: bool,
    fbackslash: bool,
    implicit_none: bool,
    default_module_private: bool = false,
    allow_argument_mismatch: bool,
    allow_invalid_boz: bool,
    pedantic: bool = false,
    unsigned_enabled: bool = false,
    cray_pointer: bool = false,
    realloc_lhs: bool = true,
    max_array_constructor_elements: usize,
    fixed_form: Col6Forge.frontend.fixed_form.Options = .{},
    expect_compile_error: bool,
    expect_should_fail: bool,
    /// `dg-do run`: the program must be linked and executed.
    is_run: bool = false,
    /// `dg-do run`/`dg-do link`: the program must be linked.
    wants_link: bool = false,
    /// Capability the case requires; `.none` means it must run end to end.
    requirement: Requirement = .none,
    expected_error_patterns: []ExpectedErrorPattern,
    expected_warning_patterns: []ExpectedWarningPattern,
    expected_aux_patterns: []ExpectedAuxPattern,
    expected_output_patterns: []ExpectedOutputPattern,
    prune_output_patterns: []PruneOutputPattern,

    pub fn deinit(self: CaseExpectations, allocator: std.mem.Allocator) void {
        freePatterns(allocator, self.expected_error_patterns);
        freePatterns(allocator, self.expected_warning_patterns);
        freePatterns(allocator, self.expected_aux_patterns);
        freePatterns(allocator, self.expected_output_patterns);
        freePatterns(allocator, self.prune_output_patterns);
    }
};

pub const CaseClassification = union(enum) {
    runnable: CaseExpectations,
    skip: SkipReason,

    pub fn deinit(self: CaseClassification, allocator: std.mem.Allocator) void {
        switch (self) {
            .runnable => |expectations| expectations.deinit(allocator),
            .skip => {},
        }
    }
};

pub const ParsedDiagDirectives = struct {
    has_error: bool = false,
    has_should_fail: bool = false,
    error_patterns: []ExpectedErrorPattern,
    warning_patterns: []ExpectedWarningPattern,
    aux_patterns: []ExpectedAuxPattern,
    output_patterns: []ExpectedOutputPattern,
    prune_output_patterns: []PruneOutputPattern,

    fn deinit(self: ParsedDiagDirectives, allocator: std.mem.Allocator) void {
        freePatterns(allocator, self.error_patterns);
        freePatterns(allocator, self.warning_patterns);
        freePatterns(allocator, self.aux_patterns);
        freePatterns(allocator, self.output_patterns);
        freePatterns(allocator, self.prune_output_patterns);
    }
};

pub const RequirementCounts = struct {
    total_sources: usize = 0,
    none: usize = 0,
    openmp: usize = 0,
    openacc: usize = 0,
    coarray: usize = 0,
    cpp: usize = 0,
    dec: usize = 0,
    preprocess: usize = 0,
    assemble: usize = 0,
    target_specific: usize = 0,
    multi_source: usize = 0,
    auxiliary: usize = 0,

    pub fn add(self: *RequirementCounts, requirement: Requirement) void {
        self.total_sources += 1;
        switch (requirement) {
            .none => self.none += 1,
            .openmp => self.openmp += 1,
            .openacc => self.openacc += 1,
            .coarray => self.coarray += 1,
            .cpp => self.cpp += 1,
            .dec => self.dec += 1,
            .preprocess => self.preprocess += 1,
            .assemble => self.assemble += 1,
            .target_specific => self.target_specific += 1,
            .multi_source => self.multi_source += 1,
            .auxiliary => self.auxiliary += 1,
        }
    }

    pub fn notSupported(self: RequirementCounts) usize {
        return self.total_sources - self.none;
    }
};

pub fn collectRunnableCases(
    persist_allocator: std.mem.Allocator,
    temp_allocator: std.mem.Allocator,
    tests_dir: []const u8,
    filter: ?[]const u8,
    counts: *RequirementCounts,
    run_mode: bool,
) ![]TestCase {
    var list: std.ArrayList(TestCase) = .empty;
    errdefer {
        for (list.items) |case| case.deinit(persist_allocator);
        list.deinit(persist_allocator);
    }
    var dir = try zig_api.cwd().openDir(tests_dir, .{ .iterate = true });
    defer dir.close();

    var walker = try dir.walk(temp_allocator);
    defer walker.deinit();

    while (try walker.next(zig_api.defaultIo())) |entry| {
        if (entry.kind != .file) continue;
        if (!isFortranSource(entry.path)) continue;
        if (filter) |needle| {
            if (!std.mem.containsAtLeast(u8, entry.path, 1, needle)) continue;
        }

        const expectations = try classifyCase(persist_allocator, temp_allocator, tests_dir, entry.path, run_mode);
        var deinit_expectations = true;
        defer if (deinit_expectations) expectations.deinit(persist_allocator);
        counts.add(expectations.requirement);

        const input_path = try std.fs.path.join(persist_allocator, &.{ tests_dir, entry.path });
        errdefer persist_allocator.free(input_path);
        const rel_path = try persist_allocator.dupe(u8, entry.path);
        errdefer persist_allocator.free(rel_path);
        const work_name = try makeWorkName(persist_allocator, entry.path);
        errdefer persist_allocator.free(work_name);
        try list.append(persist_allocator, .{
            .input_path = input_path,
            .rel_path = rel_path,
            .work_name = work_name,
            .bounds_check = expectations.bounds_check,
            .sign_zero = expectations.sign_zero,
            .f2003_std = expectations.f2003_std,
            .f2008_std = expectations.f2008_std,
            .range_check = expectations.range_check,
            .fbackslash = expectations.fbackslash,
            .implicit_none = expectations.implicit_none,
            .default_module_private = expectations.default_module_private,
            .allow_argument_mismatch = expectations.allow_argument_mismatch,
            .allow_invalid_boz = expectations.allow_invalid_boz,
            .pedantic = expectations.pedantic,
            .unsigned_enabled = expectations.unsigned_enabled,
            .cray_pointer = expectations.cray_pointer,
            .realloc_lhs = expectations.realloc_lhs,
            .max_array_constructor_elements = expectations.max_array_constructor_elements,
            .fixed_form = expectations.fixed_form,
            .expect_compile_error = expectations.expect_compile_error,
            .expect_should_fail = expectations.expect_should_fail,
            .expected_error_patterns = expectations.expected_error_patterns,
            .expected_warning_patterns = expectations.expected_warning_patterns,
            .expected_aux_patterns = expectations.expected_aux_patterns,
            .expected_output_patterns = expectations.expected_output_patterns,
            .prune_output_patterns = expectations.prune_output_patterns,
            .is_run = run_mode and (expectations.is_run),
            .wants_link = run_mode and (expectations.wants_link),
            .requirement = expectations.requirement,
        });
        // Ownership of the pattern slices moved into the case.
        deinit_expectations = false;
    }

    if (list.items.len == 0) return error.NoTestCases;
    std.sort.heap(TestCase, list.items, {}, testCaseLessThan);
    return list.toOwnedSlice(persist_allocator);
}

pub fn freeRunnableCases(allocator: std.mem.Allocator, cases: []TestCase) void {
    for (cases) |case| case.deinit(allocator);
    allocator.free(cases);
}

fn directiveIsNegated(line: []const u8, tag: []const u8) bool {
    const idx = indexOfNoCase(line, tag) orelse return false;
    var position = idx;
    while (position > 0 and (line[position - 1] == ' ' or line[position - 1] == '\t')) position -= 1;
    return position > 0 and line[position - 1] == '-';
}

fn testCaseLessThan(_: void, a: TestCase, b: TestCase) bool {
    return std.mem.order(u8, a.input_path, b.input_path) == .lt;
}

pub fn classifyCase(
    persist_allocator: std.mem.Allocator,
    temp_allocator: std.mem.Allocator,
    tests_dir: []const u8,
    rel_path: []const u8,
    run_mode: bool,
) !CaseExpectations {
    const input_path = try std.fs.path.join(temp_allocator, &.{ tests_dir, rel_path });
    defer temp_allocator.free(input_path);

    const bytes = zig_api.cwd().readFileAlloc(temp_allocator, input_path, 8 * 1024 * 1024) catch |err| switch (err) {
        error.FileTooBig => return emptyExpectations(.auxiliary),
        else => return err,
    };
    defer temp_allocator.free(bytes);

    const requirement = requirementFor(rel_path, bytes, run_mode);
    if (requirement != .none) return emptyExpectations(requirement);

    const dg_do = parseDgDoKind(bytes);
    // `dg-do link` only requires the program to link; running it is a separate
    // requirement that gcc's harness does not imply.
    const wants_run = dg_do == .run;
    const wants_link = dg_do == .run or dg_do == .link;
    const parsed_diag = try parseDiagDirectives(persist_allocator, bytes);
    const supported_options = parseSupportedDgOptions(bytes);
    return .{
        .bounds_check = supported_options.bounds_check,
        .sign_zero = supported_options.sign_zero,
        .f2003_std = supported_options.f2003_std,
        .f2008_std = supported_options.f2008_std,
        .range_check = supported_options.range_check,
        .fbackslash = supported_options.fbackslash,
        .implicit_none = supported_options.implicit_none,
        .default_module_private = supported_options.default_module_private,
        .allow_argument_mismatch = supported_options.argument_mismatch_allowed,
        .allow_invalid_boz = supported_options.allow_invalid_boz,
        .pedantic = supported_options.pedantic,
        .unsigned_enabled = supported_options.unsigned_enabled,
        .cray_pointer = supported_options.cray_pointer,
        .realloc_lhs = supported_options.realloc_lhs,
        .max_array_constructor_elements = supported_options.max_array_constructor_elements,
        .fixed_form = supported_options.fixed_form,
        .expect_compile_error = parsed_diag.has_error,
        .expect_should_fail = parsed_diag.has_should_fail,
        .expected_error_patterns = parsed_diag.error_patterns,
        .expected_warning_patterns = parsed_diag.warning_patterns,
        .expected_aux_patterns = parsed_diag.aux_patterns,
        .expected_output_patterns = parsed_diag.output_patterns,
        .prune_output_patterns = parsed_diag.prune_output_patterns,
        .is_run = run_mode and wants_run,
        .wants_link = run_mode and wants_link,
        .requirement = .none,
    };
}

fn emptyExpectations(requirement: Requirement) CaseExpectations {
    return .{
        .bounds_check = false,
        .range_check = false,
        .fbackslash = false,
        .implicit_none = false,
        .allow_argument_mismatch = false,
        .allow_invalid_boz = false,
        .max_array_constructor_elements = 65535,
        .expect_compile_error = false,
        .expect_should_fail = false,
        .expected_error_patterns = &.{},
        .expected_warning_patterns = &.{},
        .expected_aux_patterns = &.{},
        .expected_output_patterns = &.{},
        .prune_output_patterns = &.{},
        .requirement = requirement,
    };
}

/// Decide which capability a source needs. Everything is still collected and
/// reported; the requirement only routes the case to the `not_supported`
/// ledger instead of failing silently.
fn requirementFor(rel_path: []const u8, bytes: []const u8, run_mode: bool) Requirement {
    _ = run_mode;
    if (isPreprocessedFortran(rel_path)) return .cpp;
    if (parseDgDoKind(bytes) == .none) return .auxiliary;
    if (containsNoCaseFn(bytes, "dg-do preprocess")) return .preprocess;
    if (containsNoCaseFn(bytes, "dg-do assemble")) return .assemble;
    if (dgDoHasTargetGuard(bytes) or hasTargetPredicates(bytes)) return .target_specific;
    if (hasAdditionalSources(bytes)) return .multi_source;
    if (containsNoCaseFn(bytes, "-fopenmp")) return .openmp;
    if (containsNoCaseFn(bytes, "-fopenacc")) return .openacc;
    if (containsNoCaseFn(bytes, "-fcoarray")) return .coarray;
    if (containsNoCaseFn(bytes, "-fdec")) return .dec;
    if (containsNoCaseFn(bytes, "-cpp")) return .cpp;
    return .none;
}

fn containsNoCaseFn(text: []const u8, needle: []const u8) bool {
    return indexOfNoCase(text, needle) != null;
}
fn parseDgDoKind(text: []const u8) DgDoKind {
    const idx = indexOfNoCase(text, "dg-do") orelse return .none;
    var i = idx + "dg-do".len;
    while (i < text.len and (text[i] == ' ' or text[i] == '\t' or text[i] == '{' or text[i] == '}')) : (i += 1) {}
    const start = i;
    while (i < text.len and (std.ascii.isAlphabetic(text[i]) or text[i] == '-' or text[i] == '_')) : (i += 1) {}
    if (i <= start) return .other;
    const token = text[start..i];
    if (eqlNoCase(token, "compile")) return .compile;
    if (eqlNoCase(token, "run")) return .run;
    if (eqlNoCase(token, "link")) return .link;
    if (eqlNoCase(token, "assemble")) return .assemble;
    if (eqlNoCase(token, "preprocess")) return .preprocess;
    return .other;
}

fn dgDoHasTargetGuard(text: []const u8) bool {
    var it = std.mem.splitScalar(u8, text, '\n');
    while (it.next()) |raw_line| {
        const line = trimCr(raw_line);
        if (!containsNoCase(line, "dg-do")) continue;
        if (!containsNoCase(line, "target")) continue;
        const target_expr = extractTargetExpr(line) orelse return true;
        if (!isUniversalTargetExpr(target_expr)) return true;
    }
    return false;
}

fn extractTargetExpr(line: []const u8) ?[]const u8 {
    const idx = indexOfNoCase(line, "target") orelse return null;
    var rest = line[idx + "target".len ..];
    rest = std.mem.trimStart(u8, rest, " \t");
    if (rest.len == 0) return null;

    if (rest[0] == '{') {
        var depth: usize = 0;
        var i: usize = 0;
        while (i < rest.len) : (i += 1) {
            const ch = rest[i];
            if (ch == '{') depth += 1 else if (ch == '}') {
                if (depth == 0) break;
                depth -= 1;
                if (depth == 0) {
                    const inner = rest[1..i];
                    return std.mem.trim(u8, inner, " \t");
                }
            }
        }
        if (rest.len <= 1) return null;
        return std.mem.trim(u8, rest[1..], " \t}");
    }

    const end = std.mem.indexOfScalar(u8, rest, '}') orelse rest.len;
    return std.mem.trim(u8, rest[0..end], " \t");
}

fn isUniversalTargetExpr(expr: []const u8) bool {
    var buf: [64]u8 = undefined;
    var n: usize = 0;
    var i: usize = 0;
    while (i < expr.len) : (i += 1) {
        const ch = expr[i];
        if (ch == ' ' or ch == '\t' or ch == '"' or ch == '\'') continue;
        if (ch == '\\' and i + 1 < expr.len) {
            const next = expr[i + 1];
            if (next == '*' or next == '-') continue;
        }
        if (ch == '{' or ch == '}') continue;
        if (n >= buf.len) return false;
        buf[n] = ch;
        n += 1;
    }
    return std.mem.eql(u8, buf[0..n], "*-*-*");
}

fn hasTargetPredicates(text: []const u8) bool {
    return containsNoCase(text, "dg-skip-if") or
        containsNoCase(text, "dg-require-effective-target") or
        containsNoCase(text, "dg-require-visibility");
}

fn hasAdditionalSources(text: []const u8) bool {
    return containsNoCase(text, "dg-additional-sources") or
        containsNoCase(text, "dg-compile-aux-modules");
}

fn hasUnsupportedDejagnu(text: []const u8) bool {
    // Keep only directives that materially change orchestration beyond this runner's model.
    // Many dg-* checks (dg-final/dg-optimized/dg-lto-*/dg-add-options/...) are post-pass
    // or driver-detail assertions and are treated as no-op instead of hard skip.
    return containsNoCase(text, "dg-runtest") or
        containsNoCase(text, "dg-extra-ld-options");
}

fn parseDiagDirectives(allocator: std.mem.Allocator, text: []const u8) !ParsedDiagDirectives {
    var errors: std.ArrayList(ExpectedErrorPattern) = .empty;
    var warnings: std.ArrayList(ExpectedWarningPattern) = .empty;
    var aux: std.ArrayList(ExpectedAuxPattern) = .empty;
    var outputs: std.ArrayList(ExpectedOutputPattern) = .empty;
    var prune_outputs: std.ArrayList(PruneOutputPattern) = .empty;
    errdefer {
        for (errors.items) |item| allocator.free(item.pattern);
        errors.deinit(allocator);
        for (warnings.items) |item| allocator.free(item.pattern);
        warnings.deinit(allocator);
        for (aux.items) |item| allocator.free(item.pattern);
        aux.deinit(allocator);
        for (outputs.items) |item| allocator.free(item.pattern);
        outputs.deinit(allocator);
        for (prune_outputs.items) |item| allocator.free(item.pattern);
        prune_outputs.deinit(allocator);
    }

    var has_error = false;
    var has_should_fail = false;

    var line_no: usize = 1;
    var it = std.mem.splitScalar(u8, text, '\n');
    while (it.next()) |raw_line| : (line_no += 1) {
        const line = trimCr(raw_line);
        if (!containsNoCase(line, "dg-")) continue;
        if (directiveIsXfail(line)) continue;
        if (!directiveAppliesToHost(line)) continue;

        if (containsNoCase(line, "dg-error") and !directiveIsNegated(line, "dg-error")) {
            has_error = true;
            const pattern_text = extractDirectivePattern(line, "dg-error") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try errors.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
            });
            continue;
        }
        if (containsNoCase(line, "dg-shouldfail")) {
            has_should_fail = true;
            continue;
        }
        if (containsNoCase(line, "dg-warning") and !directiveIsNegated(line, "dg-warning")) {
            const pattern_text = extractDirectivePattern(line, "dg-warning") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try warnings.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
            });
            continue;
        }
        if (containsNoCase(line, "dg-message") and !directiveIsNegated(line, "dg-message")) {
            const pattern_text = extractDirectivePattern(line, "dg-message") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try aux.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
                .kind = .message,
            });
            continue;
        }
        if (containsNoCase(line, "dg-note") and !directiveIsNegated(line, "dg-note")) {
            const pattern_text = extractDirectivePattern(line, "dg-note") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try aux.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
                .kind = .note,
            });
            continue;
        }
        if (containsNoCase(line, "dg-bogus")) {
            const pattern_text = extractDirectivePattern(line, "dg-bogus") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try aux.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
                .kind = .bogus,
            });
            continue;
        }
        if (containsNoCase(line, "dg-output")) {
            const pattern_text = extractDirectivePattern(line, "dg-output") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try outputs.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
            });
            continue;
        }
        if (containsNoCase(line, "dg-prune-output")) {
            const pattern_text = extractDirectivePattern(line, "dg-prune-output") orelse "";
            const cleaned = try normalizeExpectedPattern(allocator, pattern_text);
            errdefer allocator.free(cleaned);
            try prune_outputs.append(allocator, .{
                .pattern = cleaned,
                .line_no = line_no,
            });
            continue;
        }
    }

    var result = ParsedDiagDirectives{
        .has_error = has_error,
        .has_should_fail = has_should_fail,
        .error_patterns = &.{},
        .warning_patterns = &.{},
        .aux_patterns = &.{},
        .output_patterns = &.{},
        .prune_output_patterns = &.{},
    };
    errdefer result.deinit(allocator);
    result.error_patterns = try errors.toOwnedSlice(allocator);
    result.warning_patterns = try warnings.toOwnedSlice(allocator);
    result.aux_patterns = try aux.toOwnedSlice(allocator);
    result.output_patterns = try outputs.toOwnedSlice(allocator);
    result.prune_output_patterns = try prune_outputs.toOwnedSlice(allocator);
    return result;
}

fn directiveAppliesToHost(line: []const u8) bool {
    const guard_idx = indexOfNoCase(line, "{ target") orelse return true;
    const target_expr = extractTargetExpr(line[guard_idx..]) orelse return false;
    return isUniversalTargetExpr(target_expr);
}

fn directiveIsXfail(line: []const u8) bool {
    return containsNoCase(line, "{ xfail") or
        containsNoCase(line, " xfail ");
}

fn normalizeExpectedPattern(allocator: std.mem.Allocator, pattern: []const u8) ![]const u8 {
    var out = try std.ArrayList(u8).initCapacity(allocator, pattern.len);
    errdefer out.deinit(allocator);

    var i: usize = 0;
    while (i < pattern.len) : (i += 1) {
        const ch = pattern[i];
        if (ch == '\\' and i + 1 < pattern.len) {
            const next = pattern[i + 1];
            switch (next) {
                '\\', '"' => {
                    try out.append(allocator, next);
                    i += 1;
                    continue;
                },
                else => {},
            }
        }
        try out.append(allocator, ch);
    }

    const owned = try out.toOwnedSlice(allocator);
    errdefer allocator.free(owned);
    const trimmed = std.mem.trim(u8, owned, " \t");
    if (trimmed.ptr == owned.ptr and trimmed.len == owned.len) return owned;
    const result = try allocator.dupe(u8, trimmed);
    allocator.free(owned);
    return result;
}

fn normalizeForMatch(allocator: std.mem.Allocator, text: []const u8) ![]const u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var prev_space = true;
    for (text) |ch_raw| {
        const ch = std.ascii.toLower(ch_raw);
        const is_space = ch == ' ' or ch == '\t' or ch == '\r' or ch == '\n';
        if (is_space) {
            if (!prev_space) {
                try out.append(allocator, ' ');
                prev_space = true;
            }
            continue;
        }
        try out.append(allocator, ch);
        prev_space = false;
    }
    const owned = try out.toOwnedSlice(allocator);
    errdefer allocator.free(owned);
    const trimmed = std.mem.trim(u8, owned, " ");
    if (trimmed.ptr == owned.ptr and trimmed.len == owned.len) return owned;
    const result = try allocator.dupe(u8, trimmed);
    allocator.free(owned);
    return result;
}

pub fn patternHasRegexMeta(pattern: []const u8) bool {
    for (pattern) |ch| {
        switch (ch) {
            '.', '^', '$', '*', '+', '?', '(', ')', '[', ']', '{', '}', '|', '\\' => return true,
            else => {},
        }
    }
    return false;
}

fn orderedTokensMatch(allocator: std.mem.Allocator, actual: []const u8, pattern: []const u8) !bool {
    var tokens: std.ArrayList([]const u8) = .empty;
    defer tokens.deinit(allocator);
    var i: usize = 0;
    while (i < pattern.len) : (i += 1) {
        if (!(std.ascii.isAlphabetic(pattern[i]) or std.ascii.isDigit(pattern[i]) or pattern[i] == '_')) continue;
        const start = i;
        i += 1;
        while (i < pattern.len and (std.ascii.isAlphabetic(pattern[i]) or std.ascii.isDigit(pattern[i]) or pattern[i] == '_')) : (i += 1) {}
        const token = pattern[start..i];
        if (token.len >= 3) try tokens.append(allocator, token);
        if (i == 0) break;
        i -= 1;
    }

    if (tokens.items.len == 0) {
        const bare = try stripRegexMeta(allocator, pattern);
        defer allocator.free(bare);
        if (bare.len == 0) return true;
        return std.mem.indexOf(u8, actual, bare) != null;
    }

    var cursor: usize = 0;
    for (tokens.items) |token| {
        const found = std.mem.indexOfPos(u8, actual, cursor, token) orelse return false;
        cursor = found + token.len;
    }
    return true;
}

pub fn stripRegexMeta(allocator: std.mem.Allocator, pattern: []const u8) ![]const u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    for (pattern) |ch| {
        switch (ch) {
            '.', '^', '$', '*', '+', '?', '(', ')', '[', ']', '{', '}', '|', '\\' => {},
            else => try out.append(allocator, ch),
        }
    }
    const owned = try out.toOwnedSlice(allocator);
    errdefer allocator.free(owned);
    const trimmed = std.mem.trim(u8, owned, " ");
    if (trimmed.ptr == owned.ptr and trimmed.len == owned.len) return owned;
    const result = try allocator.dupe(u8, trimmed);
    allocator.free(owned);
    return result;
}

pub fn matchExpectedPattern(allocator: std.mem.Allocator, pattern: []const u8, actual: []const u8) !bool {
    if (pattern.len == 0) return true;
    const pattern_norm = try normalizeForMatch(allocator, pattern);
    defer allocator.free(pattern_norm);
    if (pattern_norm.len == 0) return true;

    const actual_norm = try normalizeForMatch(allocator, actual);
    defer allocator.free(actual_norm);

    if (!patternHasRegexMeta(pattern_norm)) {
        return std.mem.indexOf(u8, actual_norm, pattern_norm) != null;
    }
    return orderedTokensMatch(allocator, actual_norm, pattern_norm);
}

fn isFortranSource(path: []const u8) bool {
    const exts = [_][]const u8{
        ".f",
        ".for",
        ".f77",
        ".f90",
        ".f95",
        ".f03",
        ".f08",
        ".F",
        ".FOR",
        ".F77",
        ".F90",
        ".F95",
        ".F03",
        ".F08",
    };
    for (exts) |ext| {
        if (std.mem.endsWith(u8, path, ext)) return true;
    }
    return false;
}

fn isPreprocessedFortran(path: []const u8) bool {
    const preprocessed_exts = [_][]const u8{
        ".F",
        ".FOR",
        ".F77",
        ".F90",
        ".F95",
        ".F03",
        ".F08",
    };
    for (preprocessed_exts) |ext| {
        if (std.mem.endsWith(u8, path, ext)) return true;
    }
    return false;
}

pub fn makeWorkName(allocator: std.mem.Allocator, rel_path: []const u8) ![]const u8 {
    var hasher = std.hash.XxHash64.init(0);
    hasher.update(rel_path);
    const digest = hasher.final();
    return std.fmt.allocPrint(allocator, "{x:0>16}", .{digest});
}

pub fn countExpectedErrorCases(cases: []const TestCase) usize {
    var count: usize = 0;
    for (cases) |case| {
        if (case.expect_compile_error) count += 1;
    }
    return count;
}

pub fn countExpectedShouldFailCases(cases: []const TestCase) usize {
    var count: usize = 0;
    for (cases) |case| {
        if (case.expect_should_fail) count += 1;
    }
    return count;
}

pub fn countExpectedWarningCases(cases: []const TestCase) usize {
    var count: usize = 0;
    for (cases) |case| {
        if (case.expected_warning_patterns.len > 0) count += 1;
    }
    return count;
}

pub fn countExpectedAuxCases(cases: []const TestCase) usize {
    var count: usize = 0;
    for (cases) |case| {
        if (case.expected_aux_patterns.len > 0) count += 1;
    }
    return count;
}

pub fn countExpectedOutputCases(cases: []const TestCase) usize {
    var count: usize = 0;
    for (cases) |case| {
        if (case.expected_output_patterns.len > 0 or case.prune_output_patterns.len > 0) count += 1;
    }
    return count;
}

test "classifyCase diagnostic patterns have explicit ownership" {
    const allocator = std.testing.allocator;
    const classification = try classifyCase(
        allocator,
        allocator,
        "tests/gcc-tests/gfortran.dg",
        "achar_3.f90",
        false,
    );
    defer classification.deinit(allocator);

    const expectations = classification;
    try std.testing.expect(expectations.expected_error_patterns.len > 0);
    try std.testing.expect(expectations.expected_warning_patterns.len > 0);
}

fn parseDiagDirectivesAllocationCheck(allocator: std.mem.Allocator) !void {
    const parsed = try parseDiagDirectives(allocator,
        \\! { dg-error "first" }
        \\! { dg-warning "second" }
        \\! { dg-note "third" }
        \\! { dg-output "fourth" }
        \\! { dg-prune-output "fifth" }
    );
    defer parsed.deinit(allocator);
}

test "diagnostic directive parsing propagates allocation failures without leaks" {
    try std.testing.checkAllAllocationFailures(std.testing.allocator, parseDiagDirectivesAllocationCheck, .{});
}

test "gcc-dg case collection fails when the filter selects no cases" {
    var skips = RequirementCounts{};
    try std.testing.expectError(
        error.NoTestCases,
        collectRunnableCases(
            std.testing.allocator,
            std.testing.allocator,
            "tests/gcc-tests/gfortran.dg",
            "no-such-gcc-dg-case-zzz",
            &skips,
            false,
        ),
    );
}
