const std = @import("std");
const logical_line = @import("../../frontend/logical_line.zig");
const diag = @import("../../common/diagnostic.zig");
const catalog = @import("../../common/error_catalog.zig");
const source_form = @import("../../frontend/source_form.zig");
const profile_mod = @import("profile.zig");
const diagnostics = @import("diagnostics.zig");
const emit_mod = @import("emit.zig");
const types = @import("types.zig");
const zig_api = @import("../../compat/zig_api.zig");
const gcc_diagnostics = @import("runner_gcc_diagnostics.zig");

const PipelineProfile = profile_mod.PipelineProfile;
const nowNs = profile_mod.nowNs;
const elapsedNs = profile_mod.elapsedNs;

const diagnoseGccWeakAttributes = gcc_diagnostics.diagnoseGccWeakAttributes;
const diagnoseGccCallingConventions = gcc_diagnostics.diagnoseGccCallingConventions;
const hasUnterminatedCharacterConstant = gcc_diagnostics.hasUnterminatedCharacterConstant;

const max_include_depth = 32;
const max_expanded_size = 64 * 1024 * 1024;

const IncludeLimits = struct {
    depth: usize = max_include_depth,
    expanded_size: usize = max_expanded_size,
};

pub fn runPipeline(allocator: std.mem.Allocator, input_path: []const u8, emit: types.EmitKind) !types.PipelineResult {
    return runPipelineWithOptions(allocator, input_path, emit, .{});
}

pub fn runPipelineWithOptions(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    emit: types.EmitKind,
    options: types.PipelineOptions,
) !types.PipelineResult {
    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    return runPipelineWithOptionsAndDiagnostics(allocator, input_path, emit, options, &diag_bag);
}

pub fn runPipelineWithOptionsAndDiagnostics(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    emit: types.EmitKind,
    options: types.PipelineOptions,
    diag_bag: *diag.Bag,
) !types.PipelineResult {
    _ = emit;
    diag_bag.clear();
    profile_mod.clearLastProfile();
    var profile = PipelineProfile{
        .time_report = options.time_report,
        .capture_profile = options.capture_profile,
        .input_path = input_path,
        .mode = .buffer,
    };
    const total_start = nowNs();
    defer {
        profile.total_ns = elapsedNs(total_start);
        if (profile.capture_profile) profile_mod.storeLastProfileSample(profile);
        profile.emit();
    }

    const contents = try readInputFile(allocator, input_path, diag_bag, &profile);
    defer allocator.free(contents);
    const expanded_contents = expandIncludes(allocator, input_path, contents, diag_bag) catch |err| {
        profile.markFailure(.pipeline);
        return err;
    };
    defer allocator.free(expanded_contents);
    const logical_lines = try normalizeInput(allocator, input_path, expanded_contents, options, diag_bag, &profile);
    defer source_form.freeLogicalLines(allocator, logical_lines);

    const output = emit_mod.emitLlvmModule(allocator, input_path, expanded_contents, logical_lines, options, diag_bag, &profile) catch |err| {
        profile.markFailure(.pipeline);
        return err;
    };
    return .{ .output = output };
}

pub fn runPipelineToWriter(allocator: std.mem.Allocator, input_path: []const u8, emit: types.EmitKind, writer: anytype) !void {
    return runPipelineToWriterWithOptions(allocator, input_path, emit, writer, .{});
}

pub fn runPipelineToWriterWithOptions(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    emit: types.EmitKind,
    writer: anytype,
    options: types.PipelineOptions,
) !void {
    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();
    return runPipelineToWriterWithOptionsAndDiagnostics(allocator, input_path, emit, writer, options, &diag_bag);
}

pub fn runPipelineToWriterWithOptionsAndDiagnostics(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    emit: types.EmitKind,
    writer: anytype,
    options: types.PipelineOptions,
    diag_bag: *diag.Bag,
) !void {
    _ = emit;
    diag_bag.clear();
    profile_mod.clearLastProfile();
    var profile = PipelineProfile{
        .time_report = options.time_report,
        .capture_profile = options.capture_profile,
        .input_path = input_path,
        .mode = .writer,
    };
    const total_start = nowNs();
    defer {
        profile.total_ns = elapsedNs(total_start);
        if (profile.capture_profile) profile_mod.storeLastProfileSample(profile);
        profile.emit();
    }

    const contents = try readInputFile(allocator, input_path, diag_bag, &profile);
    defer allocator.free(contents);
    const expanded_contents = expandIncludes(allocator, input_path, contents, diag_bag) catch |err| {
        profile.markFailure(.pipeline);
        return err;
    };
    defer allocator.free(expanded_contents);
    const logical_lines = try normalizeInput(allocator, input_path, expanded_contents, options, diag_bag, &profile);
    defer source_form.freeLogicalLines(allocator, logical_lines);

    emit_mod.emitLlvmModuleToWriter(allocator, input_path, expanded_contents, logical_lines, writer, options, diag_bag, &profile) catch |err| {
        profile.markFailure(.pipeline);
        return err;
    };
}

fn readInputFile(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    diag_bag: *diag.Bag,
    profile: *PipelineProfile,
) ![]u8 {
    const max_size = 64 * 1024 * 1024;
    const read_start = nowNs();
    const contents = zig_api.cwd().readFileAlloc(allocator, input_path, max_size) catch |err| {
        profile.read_ns = elapsedNs(read_start);
        profile.markFailure(.read);
        if (err == error.FileNotFound) {
            diag_bag.add(input_path, 1, 1, catalog.pipeline.input_not_found.code, catalog.pipeline.input_not_found.message, "");
        }
        return err;
    };
    profile.read_ns = elapsedNs(read_start);
    return contents;
}

const IncludeContext = struct {
    allocator: std.mem.Allocator,
    diag_bag: *diag.Bag,
    limits: IncludeLimits,
    resident_source_bytes: usize,
    stack: std.ArrayList([]const u8) = .empty,

    fn deinit(self: *IncludeContext) void {
        for (self.stack.items) |path| self.allocator.free(path);
        self.stack.deinit(self.allocator);
    }

    fn push(self: *IncludeContext, path: []const u8) !void {
        try self.stack.append(self.allocator, try std.fs.path.resolve(self.allocator, &.{path}));
    }

    fn pop(self: *IncludeContext) void {
        self.allocator.free(self.stack.pop().?);
    }

    fn contains(self: *const IncludeContext, path: []const u8) bool {
        for (self.stack.items) |active| {
            if (pathEqual(active, path)) return true;
        }
        return false;
    }

    fn fail(self: *IncludeContext, input_path: []const u8, line_no: usize, line: []const u8, info: catalog.ErrorInfo, detail: []const u8) void {
        self.diag_bag.add(input_path, line_no, 1, info.code, detail, line);
    }
};

fn expandIncludes(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) ![]u8 {
    return expandIncludesWithLimits(allocator, input_path, contents, diag_bag, .{});
}

fn expandIncludesWithLimits(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
    limits: IncludeLimits,
) ![]u8 {
    if (contents.len > limits.expanded_size) {
        diag_bag.add(input_path, 1, 1, catalog.pipeline.include_expansion_too_large.code, catalog.pipeline.include_expansion_too_large.message, "");
        return error.IncludeExpansionTooLarge;
    }
    var ctx = IncludeContext{
        .allocator = allocator,
        .diag_bag = diag_bag,
        .limits = limits,
        .resident_source_bytes = contents.len,
    };
    defer ctx.deinit();
    try ctx.push(input_path);
    var out = std.array_list.Managed(u8).init(allocator);
    errdefer out.deinit();
    try appendIncludeStatements(allocator, input_path, contents, 0, &ctx, &out);
    return out.toOwnedSlice();
}

fn appendIncludeStatements(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    contents: []const u8,
    depth: usize,
    ctx: *IncludeContext,
    out: *std.array_list.Managed(u8),
) !void {
    if (depth >= ctx.limits.depth) {
        ctx.fail(input_path, 1, "", catalog.pipeline.include_depth_exceeded, catalog.pipeline.include_depth_exceeded.message);
        return error.IncludeDepthExceeded;
    }

    var it = std.mem.splitScalar(u8, contents, '\n');
    var line_no: usize = 0;
    while (it.next()) |raw_line| {
        line_no += 1;
        const line = trimCr(raw_line);
        if (parseIncludeFilename(line)) |include_name| {
            const resident_remaining = ctx.limits.expanded_size -| ctx.resident_source_bytes;
            const included = readIncludeFile(allocator, input_path, include_name, resident_remaining) catch |err| switch (err) {
                error.StreamTooLong => {
                    ctx.fail(input_path, line_no, line, catalog.pipeline.include_expansion_too_large, catalog.pipeline.include_expansion_too_large.message);
                    return error.IncludeExpansionTooLarge;
                },
                error.IsDir => {
                    const message = try std.fmt.allocPrint(allocator, "'{s}' {s}", .{ include_name, catalog.pipeline.include_not_regular_file.message });
                    defer allocator.free(message);
                    ctx.fail(input_path, line_no, line, catalog.pipeline.include_not_regular_file, message);
                    return error.IncludeFileNotFound;
                },
                else => return err,
            } orelse {
                const message = try std.fmt.allocPrint(allocator, "{s}: {s}", .{ catalog.pipeline.include_not_found.message, include_name });
                defer allocator.free(message);
                ctx.fail(input_path, line_no, line, catalog.pipeline.include_not_found, message);
                return error.IncludeFileNotFound;
            };
            defer allocator.free(included.path);
            defer allocator.free(included.contents);
            ctx.resident_source_bytes += included.contents.len;
            defer ctx.resident_source_bytes -= included.contents.len;
            const resolved_path = try std.fs.path.resolve(allocator, &.{included.path});
            defer allocator.free(resolved_path);
            if (ctx.contains(resolved_path)) {
                const message = try std.fmt.allocPrint(allocator, "{s}: {s}", .{ catalog.pipeline.include_cycle.message, include_name });
                defer allocator.free(message);
                ctx.fail(input_path, line_no, line, catalog.pipeline.include_cycle, message);
                return error.IncludeCycle;
            }
            try ctx.stack.append(allocator, try allocator.dupe(u8, resolved_path));
            defer ctx.pop();
            const include_start = out.items.len;
            try appendIncludeStatements(allocator, included.path, included.contents, depth + 1, ctx, out);
            if (out.items.len == include_start or out.items[out.items.len - 1] != '\n') try appendExpanded(out, "\n", ctx, input_path, line_no, line);
            continue;
        }
        try appendExpanded(out, line, ctx, input_path, line_no, line);
        try appendExpanded(out, "\n", ctx, input_path, line_no, line);
    }
}

fn appendExpanded(
    out: *std.array_list.Managed(u8),
    bytes: []const u8,
    ctx: *IncludeContext,
    input_path: []const u8,
    line_no: usize,
    line: []const u8,
) !void {
    if (bytes.len > ctx.limits.expanded_size -| out.items.len) {
        ctx.fail(input_path, line_no, line, catalog.pipeline.include_expansion_too_large, catalog.pipeline.include_expansion_too_large.message);
        return error.IncludeExpansionTooLarge;
    }
    try out.appendSlice(bytes);
}

fn pathEqual(a: []const u8, b: []const u8) bool {
    const builtin = @import("builtin");
    return if (builtin.os.tag == .windows)
        std.ascii.eqlIgnoreCase(a, b)
    else
        std.mem.eql(u8, a, b);
}

const IncludeFile = struct {
    path: []u8,
    contents: []u8,
};

fn readIncludeFile(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    include_name: []const u8,
    max_size: usize,
) !?IncludeFile {
    const include_path = if (std.fs.path.isAbsolute(include_name))
        try allocator.dupe(u8, include_name)
    else blk: {
        const dir = std.fs.path.dirname(input_path) orelse ".";
        break :blk try std.fs.path.join(allocator, &.{ dir, include_name });
    };
    errdefer allocator.free(include_path);

    const read_limit = max_size +| 1;
    const included = zig_api.cwd().readFileAlloc(allocator, include_path, read_limit) catch |err| switch (err) {
        error.FileNotFound => {
            allocator.free(include_path);
            return null;
        },
        else => return err,
    };
    if (included.len > max_size) {
        allocator.free(included);
        return error.StreamTooLong;
    }
    return .{ .path = include_path, .contents = included };
}

fn parseIncludeFilename(line: []const u8) ?[]const u8 {
    const trimmed = std.mem.trim(u8, line, " \t");
    var rest = if (startsWithWordIgnoreCase(trimmed, "include"))
        std.mem.trimStart(u8, trimmed["include".len..], " \t")
    else
        splitKeywordIncludeRest(trimmed) orelse return null;
    if (rest.len < 2) return null;
    const quote = rest[0];
    if (quote != '"' and quote != '\'') return null;
    rest = rest[1..];
    const end = std.mem.indexOfScalar(u8, rest, quote) orelse return null;
    return rest[0..end];
}

fn splitKeywordIncludeRest(trimmed: []const u8) ?[]const u8 {
    var compact: [7]u8 = undefined;
    var compact_len: usize = 0;
    var idx: usize = 0;
    while (idx < trimmed.len) : (idx += 1) {
        const ch = trimmed[idx];
        if (ch == ' ' or ch == '\t') continue;
        if (ch == '"' or ch == '\'') break;
        if (!std.ascii.isAlphabetic(ch) or compact_len == compact.len) return null;
        compact[compact_len] = std.ascii.toLower(ch);
        compact_len += 1;
    }
    if (compact_len != "include".len or !std.mem.eql(u8, compact[0..compact_len], "include")) return null;
    return std.mem.trimStart(u8, trimmed[idx..], " \t");
}

pub fn startsWithWordIgnoreCase(text: []const u8, word: []const u8) bool {
    if (text.len < word.len) return false;
    if (!std.ascii.eqlIgnoreCase(text[0..word.len], word)) return false;
    if (text.len == word.len) return true;
    const next = text[word.len];
    return !(std.ascii.isAlphabetic(next) or std.ascii.isDigit(next) or next == '_');
}

fn trimCr(line: []const u8) []const u8 {
    if (line.len > 0 and line[line.len - 1] == '\r') return line[0 .. line.len - 1];
    return line;
}

fn normalizeInput(
    allocator: std.mem.Allocator,
    input_path: []const u8,
    contents: []const u8,
    options: types.PipelineOptions,
    diag_bag: *diag.Bag,
    profile: *PipelineProfile,
) ![]logical_line.LogicalLine {
    const normalize_start = nowNs();
    const logical_lines = source_form.normalizePathWithOptions(.auto, allocator, input_path, contents, options.coarse_source_map, options.fixed_form) catch |err| {
        profile.normalize_ns = elapsedNs(normalize_start);
        profile.markFailure(.normalize);
        diagnostics.setDefaultDiagnostic(diag_bag, input_path, contents, catalog.pipeline.normalize_failed.code, catalog.pipeline.normalize_failed.message, err);
        return err;
    };
    profile.normalize_ns = elapsedNs(normalize_start);
    if (diagnoseTokenSplitContinuations(input_path, contents, diag_bag)) {
        return error.InvalidCharacter;
    }
    if (diagnoseMissingContinuationAtEof(input_path, contents, diag_bag)) {
        return error.UnexpectedToken;
    }
    if (diagnoseGccUnrollDirectives(input_path, contents, diag_bag)) {
        return error.UnexpectedToken;
    }
    if (diagnoseGccWeakAttributes(input_path, contents, diag_bag)) {
        return error.UnexpectedToken;
    }
    if (diagnoseGccCallingConventions(input_path, contents, diag_bag)) {
        return error.UnexpectedToken;
    }
    return logical_lines;
}

fn diagnoseTokenSplitContinuations(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    const form = source_form.detect(input_path, contents);
    if (form != .free) return false;
    var lines = std.mem.splitScalar(u8, contents, '\n');
    var previous_code: ?[]const u8 = null;
    var previous_open_quote = false;
    var previous_line_no: usize = 0;
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const parsed = freeFormCodePart(raw_line);
        const code = parsed.code;
        if (previous_code) |previous| {
            if (!previous_open_quote and previous.len > 0 and previous[previous.len - 1] == '&') {
                const before = std.mem.trimEnd(u8, previous[0 .. previous.len - 1], " \t");
                const next_trimmed = std.mem.trimStart(u8, code, " \t");
                const splits_token = before.len > 0 and next_trimmed.len > 0 and
                    next_trimmed[0] != '&' and isNameCharacter(before[before.len - 1]) and isNameCharacter(next_trimmed[0]);
                if (splits_token) {
                    diag_bag.add(input_path, previous_line_no, 1, catalog.parser.unexpected_token.code, "Unclassifiable statement", previous);
                    return true;
                }
            }
        }
        previous_code = code;
        previous_open_quote = parsed.open_quote;
        previous_line_no = line_no;
    }
    return false;
}

pub fn freeFormCodePart(raw_line: []const u8) struct { code: []const u8, open_quote: bool } {
    var quote: u8 = 0;
    var i: usize = 0;
    while (i < raw_line.len) : (i += 1) {
        const ch = raw_line[i];
        if (quote != 0) {
            if (ch == quote) quote = 0;
            continue;
        }
        if (ch == '"' or ch == '\'') {
            quote = ch;
            continue;
        }
        if (ch == '!') return .{ .code = std.mem.trimEnd(u8, raw_line[0..i], " \t"), .open_quote = quote != 0 };
    }
    return .{ .code = std.mem.trimEnd(u8, raw_line, " \t"), .open_quote = quote != 0 };
}

fn isNameCharacter(ch: u8) bool {
    return std.ascii.isAlphanumeric(ch) or ch == '_';
}

fn writeIncludeTestFile(
    tmp: *std.testing.TmpDir,
    allocator: std.mem.Allocator,
    name: []const u8,
    contents: []const u8,
) ![:0]u8 {
    const io = std.testing.io;
    const file = try tmp.dir.createFile(io, name, .{ .truncate = true });
    defer file.close(io);
    try file.writeStreamingAll(io, contents);
    return tmp.dir.realPathFileAlloc(io, name, allocator);
}

test "INCLUDE expansion enforces a global size budget" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const include_path = try writeIncludeTestFile(&tmp, allocator, "x", "12345678901234567");
    defer allocator.free(include_path);
    const source = "include\"x\"\n" ++ "include\"x\"\n" ++ "include\"x\"\n" ++ "include\"x\"\n" ++ "include\"x\"\n" ++ "include\"x\"\n" ++ "include\"x\"\n" ++ "include\"x\"\n";
    const input_path = try writeIncludeTestFile(&tmp, allocator, "root.f90", source);
    defer allocator.free(input_path);
    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try testing.expectError(
        error.IncludeExpansionTooLarge,
        expandIncludesWithLimits(allocator, input_path, source, &diag_bag, .{ .expanded_size = 105 }),
    );
    const diag_info = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag_info);
    try testing.expectEqualStrings(catalog.pipeline.include_expansion_too_large.code, diag_info.code);
}

test "oversized INCLUDE file reports the expansion diagnostic" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const include_path = try writeIncludeTestFile(&tmp, allocator, "large.inc", "123456789");
    defer allocator.free(include_path);
    const input_path = try writeIncludeTestFile(&tmp, allocator, "root.f90", "include \"large.inc\"\n");
    defer allocator.free(input_path);
    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try testing.expectError(
        error.IncludeExpansionTooLarge,
        expandIncludesWithLimits(allocator, input_path, "include \"large.inc\"\n", &diag_bag, .{ .expanded_size = 24 }),
    );
    const diag_info = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag_info);
    try testing.expectEqualStrings(catalog.pipeline.include_expansion_too_large.code, diag_info.code);
}

test "INCLUDE expansion enforces the nesting depth limit" {
    const testing = std.testing;
    const allocator = testing.allocator;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();

    const child_path = try writeIncludeTestFile(&tmp, allocator, "child.inc", "include \"leaf.inc\"\n");
    defer allocator.free(child_path);
    const leaf_path = try writeIncludeTestFile(&tmp, allocator, "leaf.inc", "integer :: value\n");
    defer allocator.free(leaf_path);
    const input_path = try writeIncludeTestFile(&tmp, allocator, "root.f90", "include \"child.inc\"\n");
    defer allocator.free(input_path);
    var diag_bag = diag.Bag.init(allocator);
    defer diag_bag.deinit();

    try testing.expectError(
        error.IncludeDepthExceeded,
        expandIncludesWithLimits(allocator, input_path, "include \"child.inc\"\n", &diag_bag, .{ .depth = 1 }),
    );
    const diag_info = diag_bag.take() orelse return error.TestExpectedEqual;
    defer diag_bag.release(diag_info);
    try testing.expectEqualStrings(catalog.pipeline.include_depth_exceeded.code, diag_info.code);
}

fn diagnoseMissingContinuationAtEof(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    const form = source_form.detect(input_path, contents);
    if (form != .free) return false;
    var lines = std.mem.splitScalar(u8, contents, '\n');
    var last_code: ?[]const u8 = null;
    var last_code_line: usize = 0;
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const parsed = freeFormCodePart(raw_line);
        const trimmed = std.mem.trim(u8, parsed.code, " \t");
        if (trimmed.len == 0) continue;
        last_code = trimmed;
        last_code_line = line_no;
    }
    const code = last_code orelse return false;
    if (code[code.len - 1] != '&') return false;
    if (hasUnterminatedCharacterConstant(code)) {
        diag_bag.add(input_path, last_code_line, 1, catalog.parser.unexpected_eof.code, "Unterminated character constant at end of file; Unexpected end of file", code);
        return true;
    }
    diag_bag.add(input_path, last_code_line, 1, catalog.parser.unexpected_eof.code, "Missing continuation line at end of file", code);
    return true;
}

fn diagnoseGccUnrollDirectives(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    const max_unroll_count: i64 = 65536;
    var lines = std.mem.splitScalar(u8, contents, '\n');
    var pending_line_no: usize = 0;
    var pending_value: ?[]const u8 = null;
    var reported = false;
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const trimmed_all = std.mem.trim(u8, raw_line, " \t\r");
        const code = freeFormCodePart(raw_line).code;
        const trimmed_code = std.mem.trim(u8, code, " \t");
        if (pending_value) |value_text| {
            if (trimmed_code.len == 0) continue;
            const value = std.fmt.parseInt(i64, std.mem.trim(u8, value_text, " \t"), 10) catch -1;
            if (value < 0 or value > max_unroll_count) {
                diag_bag.add(input_path, pending_line_no, 1, catalog.parser.unexpected_token.code, "Argument of unroll directive must be a non-negative integral constant less than 65536", "");
                reported = true;
            } else if (!startsWithWordIgnoreCase(trimmed_code, "do")) {
                diag_bag.add(input_path, line_no, 1, catalog.parser.unexpected_token.code, "Directive not at the start of a loop", trimmed_code);
                reported = true;
            }
            pending_value = null;
            continue;
        }
        if (!std.mem.startsWith(u8, trimmed_all, "!GCC$")) continue;
        const after_prefix = std.mem.trim(u8, trimmed_all["!GCC$".len..], " \t");
        if (!startsWithWordIgnoreCase(after_prefix, "unroll")) continue;
        const value_text = std.mem.trim(u8, after_prefix["unroll".len..], " \t");
        pending_line_no = line_no;
        pending_value = value_text;
    }
    if (pending_value) |value_text| {
        const value = std.fmt.parseInt(i64, std.mem.trim(u8, value_text, " \t"), 10) catch -1;
        if (value < 0 or value > max_unroll_count) {
            diag_bag.add(input_path, pending_line_no, 1, catalog.parser.unexpected_token.code, "Argument of unroll directive must be a non-negative integral constant less than 65536", "");
            reported = true;
        }
    }
    return reported;
}
