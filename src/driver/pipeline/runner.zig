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

const PipelineProfile = profile_mod.PipelineProfile;
const nowNs = profile_mod.nowNs;
const elapsedNs = profile_mod.elapsedNs;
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

fn startsWithWordIgnoreCase(text: []const u8, word: []const u8) bool {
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

fn freeFormCodePart(raw_line: []const u8) struct { code: []const u8, open_quote: bool } {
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
    const source = "include\"x\"\n" ** 8;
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

const WeakScopeKind = enum { program, module, procedure, other };

const WeakScope = struct {
    kind: WeakScopeKind,
    name: []const u8,
    header_line: usize,
    header_text: []const u8,
    args_text: []const u8,
    has_contains: bool = false,
    parent_index: ?usize = null,
};

fn diagnoseGccWeakAttributes(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    var scopes = std.array_list.Managed(WeakScope).init(std.heap.page_allocator);
    defer scopes.deinit();
    var pending_weak = std.array_list.Managed(WeakName).init(std.heap.page_allocator);
    defer pending_weak.deinit();
    var seen_decls = std.array_list.Managed(WeakName).init(std.heap.page_allocator);
    defer seen_decls.deinit();
    var reported = false;
    var lines = std.mem.splitScalar(u8, contents, '\n');
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const trimmed_all = std.mem.trim(u8, raw_line, " \t\r");
        if (trimmed_all.len == 0) continue;
        if (std.mem.startsWith(u8, trimmed_all, "!GCC$")) {
            const after = std.mem.trim(u8, trimmed_all["!GCC$".len..], " \t");
            if (!startsWithWordIgnoreCase(after, "attributes")) continue;
            const rest = std.mem.trim(u8, after["attributes".len..], " \t");
            if (!startsWithWordIgnoreCase(rest, "weak")) continue;
            const names_text = std.mem.trim(u8, rest["weak".len..], " \t");
            const names = if (std.mem.startsWith(u8, names_text, "::"))
                std.mem.trim(u8, names_text[2..], " \t")
            else
                names_text;
            var it = std.mem.splitScalar(u8, names, ',');
            while (it.next()) |raw_name| {
                const name = std.mem.trim(u8, raw_name, " \t");
                if (name.len == 0) continue;
                if (rejectWeakName(scopes.items, name)) |message_info| {
                    const message = weakNamedMessage("weak declaration of '{s}' must be public", name);
                    diag_bag.add(input_path, message_info.line, 1, catalog.parser.unexpected_token.code, message, message_info.text);
                    reported = true;
                    continue;
                }
                if (weakIsDummyArgument(scopes.items, name)) |scope_info| {
                    const message = weakNamedMessage("Symbol '{s}' has the WEAK attribute but is a dummy argument", name);
                    diag_bag.add(input_path, scope_info.line, 1, catalog.parser.unexpected_token.code, message, scope_info.text);
                    reported = true;
                    continue;
                }
                var matched_decl = false;
                var scan_index = seen_decls.items.len;
                while (scan_index > 0) {
                    scan_index -= 1;
                    const seen = seen_decls.items[scan_index];
                    if (!nameInListText(seen.name, name)) continue;
                    const message = weakNamedMessage("Symbol '{s}' has the WEAK attribute but is a local variable", name);
                    diag_bag.add(input_path, seen.line, 1, catalog.parser.unexpected_token.code, message, seen.name);
                    reported = true;
                    matched_decl = true;
                    break;
                }
                if (!matched_decl) pending_weak.append(.{ .name = name, .line = line_no }) catch {};
            }
            continue;
        }
        const code = std.mem.trim(u8, freeFormCodePart(raw_line).code, " \t");
        if (code.len == 0) continue;
        var lower_buf: [128]u8 = undefined;
        const code_lower = toLowerAscii(code, &lower_buf);
        if (std.mem.startsWith(u8, code_lower, "contains")) {
            if (scopes.items.len != 0) scopes.items[scopes.items.len - 1].has_contains = true;
            continue;
        }
        if (std.mem.startsWith(u8, code_lower, "end")) {
            const tail = std.mem.trim(u8, code_lower["end".len..], " \t");
            if (tail.len == 0 or std.mem.startsWith(u8, tail, "program") or std.mem.startsWith(u8, tail, "module") or
                std.mem.startsWith(u8, tail, "subroutine") or std.mem.startsWith(u8, tail, "function") or
                std.mem.startsWith(u8, tail, "interface") or std.mem.eql(u8, tail, "procedure"))
            {
                if (scopes.items.len != 0) _ = scopes.pop();
                continue;
            }
        }
        if (std.mem.startsWith(u8, code_lower, "interface")) {
            var scope = WeakScope{ .kind = .other, .name = "", .header_line = line_no, .header_text = code, .args_text = "" };
            scope.parent_index = if (scopes.items.len != 0) scopes.items.len - 1 else null;
            scopes.append(scope) catch {};
            continue;
        }
        const header_kind: ?WeakScopeKind = if (startsWithWordIgnoreCase(code, "program"))
            .program
        else if (startsWithWordIgnoreCase(code, "module") and !startsWithWordIgnoreCase(std.mem.trim(u8, code["module".len..], " \t"), "procedure") and !startsWithWordIgnoreCase(std.mem.trim(u8, code["module".len..], " \t"), "function") and !startsWithWordIgnoreCase(std.mem.trim(u8, code["module".len..], " \t"), "subroutine"))
            .module
        else if (findWordIgnoreCase(code, "subroutine") != null or findWordIgnoreCase(code, "function") != null)
            .procedure
        else
            null;
        if (scopes.items.len != 0 and scopes.items[scopes.items.len - 1].kind == .procedure) {
            if (std.mem.indexOf(u8, code, "::")) |colon| {
                const declared = std.mem.trim(u8, code[colon + 2 ..], " \t");
                seen_decls.append(.{ .name = declared, .line = line_no }) catch {};
                var pending_index: usize = 0;
                while (pending_index < pending_weak.items.len) {
                    const pending = pending_weak.items[pending_index];
                    if (nameInListText(declared, pending.name)) {
                        const message = weakNamedMessage("Symbol '{s}' has the WEAK attribute but is a local variable", pending.name);
                        diag_bag.add(input_path, line_no, 1, catalog.parser.unexpected_token.code, message, code);
                        reported = true;
                        _ = pending_weak.swapRemove(pending_index);
                        continue;
                    }
                    pending_index += 1;
                }
            }
        }
        const kind = header_kind orelse continue;
        const keyword = switch (kind) {
            .program => "program",
            .module => "module",
            else => if (findWordIgnoreCase(code, "subroutine") != null) "subroutine" else "function",
        };
        const keyword_index = (findWordIgnoreCase(code, keyword) orelse continue);
        const after_keyword = std.mem.trim(u8, code[keyword_index + keyword.len ..], " \t");
        const name_end = std.mem.indexOfAny(u8, after_keyword, " \t(") orelse after_keyword.len;
        const name = after_keyword[0..name_end];
        var scope = WeakScope{ .kind = kind, .name = name, .header_line = line_no, .header_text = code, .args_text = "" };
        if (std.mem.indexOfScalar(u8, after_keyword, '(')) |paren| {
            if (std.mem.indexOfScalarPos(u8, after_keyword, paren, ')')) |close| {
                scope.args_text = after_keyword[paren + 1 .. close];
            }
        }
        scope.parent_index = if (scopes.items.len != 0) scopes.items.len - 1 else null;
        scopes.append(scope) catch {};
    }
    return reported;
}

const WeakDiagnostic = struct { line: usize, message: []const u8, text: []const u8 };
const WeakName = struct { name: []const u8, line: usize };

fn weakNamedMessage(comptime format: []const u8, name: []const u8) []const u8 {
    return std.fmt.allocPrint(std.heap.page_allocator, format, .{name}) catch format;
}

fn rejectWeakName(scopes: []const WeakScope, name: []const u8) ?WeakDiagnostic {
    for (scopes) |scope| {
        if (scope.kind != .program and scope.kind != .procedure) continue;
        if (!std.ascii.eqlIgnoreCase(scope.name, name)) continue;
        if (scope.kind == .procedure) {
            const parent = scope.parent_index orelse return null;
            const parent_scope = scopes[parent];
            if (parent_scope.kind != .module) {
                if (parent_scope.kind == .program) {
                    return .{ .line = scope.header_line, .message = "weak declaration must be public", .text = scope.header_text };
                }
                if (parent_scope.kind == .other) return null;
                return .{ .line = scope.header_line, .message = "weak declaration must be public", .text = scope.header_text };
            }
            return null;
        }
        return .{ .line = scope.header_line, .message = "weak declaration must be public", .text = scope.header_text };
    }
    return null;
}

fn weakIsDummyArgument(scopes: []const WeakScope, name: []const u8) ?WeakDiagnostic {
    for (scopes) |scope| {
        if (scope.kind != .procedure) continue;
        if (nameInListText(scope.args_text, name)) {
            return .{ .line = scope.header_line, .message = "", .text = scope.header_text };
        }
    }
    return null;
}

fn nameInListText(list_text: []const u8, name: []const u8) bool {
    var it = std.mem.splitScalar(u8, list_text, ',');
    while (it.next()) |raw| {
        const item = std.mem.trim(u8, raw, " \t");
        const cleaned = if (std.mem.indexOfScalar(u8, item, '*')) |star| std.mem.trim(u8, item[star + 1 ..], " \t") else item;
        if (std.ascii.eqlIgnoreCase(cleaned, name)) return true;
    }
    return false;
}

fn findWordIgnoreCase(code: []const u8, word: []const u8) ?usize {
    var i: usize = 0;
    while (i + word.len <= code.len) : (i += 1) {
        if (!std.ascii.eqlIgnoreCase(code[i .. i + word.len], word)) continue;
        const before_ok = i == 0 or !(std.ascii.isAlphanumeric(code[i - 1]) or code[i - 1] == '_');
        const after = i + word.len;
        const after_ok = after >= code.len or !(std.ascii.isAlphanumeric(code[after]) or code[after] == '_');
        if (before_ok and after_ok) return i;
    }
    return null;
}

fn toLowerAscii(text: []const u8, buffer: *[128]u8) []const u8 {
    const len = @min(text.len, buffer.len);
    for (0..len) |i| buffer[i] = std.ascii.toLower(text[i]);
    return buffer[0..len];
}

const CallingConvention = enum { default, cdecl, stdcall, fastcall };

const ConventionEntry = struct {
    name: []const u8,
    convention: CallingConvention,
};

fn conventionFromWord(word: []const u8) ?CallingConvention {
    const trimmed = std.mem.trim(u8, word, " \t,");
    if (std.ascii.eqlIgnoreCase(trimmed, "cdecl")) return .cdecl;
    if (std.ascii.eqlIgnoreCase(trimmed, "stdcall")) return .stdcall;
    if (std.ascii.eqlIgnoreCase(trimmed, "fastcall")) return .fastcall;
    return null;
}

fn conventionName(convention: CallingConvention) []const u8 {
    return switch (convention) {
        .default => "default",
        .cdecl => "cdecl",
        .stdcall => "stdcall",
        .fastcall => "fastcall",
    };
}

fn diagnoseGccCallingConventions(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    const allocator = std.heap.page_allocator;
    var entries = std.array_list.Managed(ConventionEntry).init(allocator);
    defer entries.deinit();
    var proc_pointer_names = std.array_list.Managed([]const u8).init(allocator);
    defer proc_pointer_names.deinit();
    var reported = false;

    var collect_lines = std.mem.splitScalar(u8, contents, '\n');
    var collect_line_no: usize = 0;
    while (collect_lines.next()) |raw_line| {
        collect_line_no += 1;
        const trimmed_all = std.mem.trim(u8, raw_line, " \t\r");
        if (trimmed_all.len == 0) continue;
        const code = std.mem.trim(u8, freeFormCodePart(raw_line).code, " \t");
        if (std.mem.startsWith(u8, trimmed_all, "!") and !std.mem.startsWith(u8, trimmed_all, "!GCC$") and !std.mem.startsWith(u8, trimmed_all, "!gcc$")) {
            continue;
        }
        if (std.mem.startsWith(u8, trimmed_all, "!GCC$") or std.mem.startsWith(u8, trimmed_all, "!gcc$")) {
            const after = std.mem.trim(u8, trimmed_all[5..], " \t");
            if (!startsWithWordIgnoreCase(after, "attributes")) continue;
            const rest = std.mem.trim(u8, after["attributes".len..], " \t");
            const separator = std.mem.indexOf(u8, rest, "::") orelse continue;
            const conventions_text = rest[0..separator];
            const names_text = std.mem.trim(u8, rest[separator + 2 ..], " \t");
            var conventions = std.array_list.Managed(CallingConvention).init(allocator);
            defer conventions.deinit();
            var conv_it = std.mem.splitScalar(u8, conventions_text, ',');
            while (conv_it.next()) |word| {
                const convention = conventionFromWord(word) orelse continue;
                conventions.append(convention) catch {};
            }
            if (conventions.items.len == 0) continue;
            var names_it = std.mem.splitScalar(u8, names_text, ',');
            while (names_it.next()) |raw_name| {
                const name = std.mem.trim(u8, raw_name, " \t");
                if (name.len == 0) continue;
                var existing_index: ?usize = null;
                for (entries.items, 0..) |entry, index| {
                    if (std.ascii.eqlIgnoreCase(entry.name, name)) {
                        existing_index = index;
                        break;
                    }
                }
                if (existing_index) |index| {
                    const existing = entries.items[index];
                    if (conventions.items[0] != existing.convention) {
                        const message = std.fmt.allocPrint(
                            allocator,
                            "{s} and {s} attributes are not compatible",
                            .{ conventionName(existing.convention), conventionName(conventions.items[0]) },
                        ) catch "calling convention attributes are not compatible";
                        diag_bag.add(input_path, collect_line_no, 1, catalog.parser.unexpected_token.code, message, trimmed_all);
                        reported = true;
                    }
                    continue;
                }
                entries.append(.{ .name = name, .convention = conventions.items[0] }) catch {};
            }
            continue;
        }
        if (code.len == 0) continue;
        if (std.mem.indexOf(u8, code, "::")) |colon| {
            const prefix = code[0..colon];
            if (startsWithWordIgnoreCase(prefix, "procedure") or findWordIgnoreCase(prefix, "procedure") != null) {
                const declared = std.mem.trim(u8, code[colon + 2 ..], " \t");
                var names_it = std.mem.splitScalar(u8, declared, ',');
                while (names_it.next()) |raw_name| {
                    const name = std.mem.trim(u8, raw_name, " \t");
                    if (name.len == 0) continue;
                    proc_pointer_names.append(name) catch {};
                }
            }
        }
    }

    var lines = std.mem.splitScalar(u8, contents, '\n');
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const code = std.mem.trim(u8, freeFormCodePart(raw_line).code, " \t");
        if (code.len == 0) continue;
        if (std.mem.startsWith(u8, code, "!")) continue;
        const arrow = std.mem.indexOf(u8, code, "=>") orelse continue;
        const lhs_text = std.mem.trim(u8, code[0..arrow], " \t");
        const rhs_text = std.mem.trim(u8, code[arrow + 2 ..], " \t");
        const lhs = lastWordOf(lhs_text) orelse continue;
        const rhs = firstWordOf(rhs_text) orelse continue;
        const lhs_convention = lookupConvention(entries.items, proc_pointer_names.items, lhs) orelse continue;
        const rhs_convention = lookupConvention(entries.items, proc_pointer_names.items, rhs) orelse continue;
        if (lhs_convention == rhs_convention) continue;
        diag_bag.add(input_path, line_no, 1, catalog.parser.unexpected_token.code, "mismatch in the calling convention", code);
        reported = true;
    }
    return reported;
}

fn lookupConvention(entries: []const ConventionEntry, proc_pointer_names: []const []const u8, name: []const u8) ?CallingConvention {
    for (entries) |entry| {
        if (std.ascii.eqlIgnoreCase(entry.name, name)) return entry.convention;
    }
    for (proc_pointer_names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) return .default;
    }
    return .default;
}

fn lastWordOf(text: []const u8) ?[]const u8 {
    var end = text.len;
    while (end > 0 and (text[end - 1] == ' ' or text[end - 1] == '\t')) : (end -= 1) {}
    var start = end;
    while (start > 0 and (std.ascii.isAlphanumeric(text[start - 1]) or text[start - 1] == '_')) : (start -= 1) {}
    if (start == end) return null;
    return text[start..end];
}

fn firstWordOf(text: []const u8) ?[]const u8 {
    var start: usize = 0;
    while (start < text.len and (text[start] == ' ' or text[start] == '\t')) : (start += 1) {}
    var end = start;
    while (end < text.len and (std.ascii.isAlphanumeric(text[end]) or text[end] == '_')) : (end += 1) {}
    if (start == end) return null;
    return text[start..end];
}

fn hasUnterminatedCharacterConstant(code: []const u8) bool {
    var quote: u8 = 0;
    var idx: usize = 0;
    while (idx < code.len) : (idx += 1) {
        const ch = code[idx];
        if (quote == 0) {
            if (ch == '\'' or ch == '"') quote = ch;
            continue;
        }
        if (ch != quote) continue;
        if (idx + 1 < code.len and code[idx + 1] == quote) {
            idx += 1;
            continue;
        }
        quote = 0;
    }
    return quote != 0;
}
