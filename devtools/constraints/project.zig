const std = @import("std");
const build_model = @import("build_model.zig");
const facts = @import("facts.zig");

pub const FileId = enum(u32) { _ };

pub const Domain = enum {
    build,
    root_entry,
    ast,
    common,
    format,
    frontend,
    semantic,
    hir,
    codegen,
    driver,
    runtime,
    tools,
    constraints,
    scratch,

    pub fn label(self: Domain) []const u8 {
        return switch (self) {
            .build => "build",
            .root_entry => "root-entry",
            .ast => "ast",
            .common => "common",
            .format => "format",
            .frontend => "frontend",
            .semantic => "semantic",
            .hir => "hir",
            .codegen => "codegen",
            .driver => "driver",
            .runtime => "runtime",
            .tools => "tools",
            .constraints => "constraints",
            .scratch => "scratch",
        };
    }
};

pub const ScanPath = union(enum) {
    exact: []const u8,
    prefix: []const u8,
};

pub const default_scan_paths = [_]ScanPath{
    .{ .prefix = "src/" },
    .{ .prefix = "devtools/constraints/" },
    .{ .exact = "build.zig" },
};

const repository_anchors = [_][]const u8{
    "build.zig",
    "src/root.zig",
    "devtools/constraints/main.zig",
};

pub const ScanOptions = struct {
    paths: []const ScanPath = &default_scan_paths,
    max_file_size: usize = 16 * 1024 * 1024,
    report_errors: bool = true,
};

pub const Stats = struct {
    tree_walks: usize = 0,
    files_read: usize = 0,
    ast_parses: usize = 0,
};

pub const SourceFile = struct {
    path: []const u8,
    domain: Domain,
    source: [:0]const u8,
    facts: facts.FileFacts,

    pub fn slice(self: SourceFile, span: facts.ByteSpan) []const u8 {
        return span.slice(self.source);
    }

    pub fn lineNumber(self: SourceFile, offset: u32) usize {
        std.debug.assert(offset <= self.source.len);
        var low: usize = 0;
        var high: usize = self.facts.line_starts.len;
        while (low < high) {
            const mid = low + (high - low) / 2;
            if (self.facts.line_starts[mid] <= offset) {
                low = mid + 1;
            } else {
                high = mid;
            }
        }
        return low;
    }

    pub fn lineCount(self: SourceFile) usize {
        return if (self.source.len == 0) 0 else self.facts.line_starts.len;
    }
};

pub const ProjectSnapshot = struct {
    gpa: std.mem.Allocator,
    arena: std.heap.ArenaAllocator,
    files: std.ArrayList(SourceFile) = .empty,
    path_index: std.StringHashMapUnmanaged(FileId) = .{},
    build: build_model.Model = .{},
    stats: Stats = .{},

    pub fn loadCwd(
        gpa: std.mem.Allocator,
        io: std.Io,
        options: ScanOptions,
    ) !ProjectSnapshot {
        var root_dir = try std.Io.Dir.cwd().openDir(io, ".", .{ .iterate = true });
        defer root_dir.close(io);
        var snapshot = try load(gpa, io, root_dir, options);
        errdefer snapshot.deinit();
        try snapshot.validateRepositoryIdentity(options.report_errors);
        return snapshot;
    }

    /// `root_dir` is borrowed and must have iteration access. It is not closed.
    pub fn load(
        gpa: std.mem.Allocator,
        io: std.Io,
        root_dir: std.Io.Dir,
        options: ScanOptions,
    ) !ProjectSnapshot {
        var snapshot: ProjectSnapshot = .{
            .gpa = gpa,
            .arena = std.heap.ArenaAllocator.init(gpa),
        };
        errdefer snapshot.deinit();

        var walker = try root_dir.walkSelectively(gpa);
        defer walker.deinit();
        snapshot.stats.tree_walks = 1;

        while (try walker.next(io)) |entry| {
            switch (entry.kind) {
                .directory => {
                    const path = try normalizePath(gpa, entry.path);
                    defer gpa.free(path);
                    if (directoryCanContain(path, options.paths)) {
                        try walker.enter(io, entry);
                    }
                },
                .file => {
                    if (!std.mem.endsWith(u8, entry.basename, ".zig")) continue;

                    const path = try normalizePath(snapshot.arena.allocator(), entry.path);
                    if (!pathMatches(path, options.paths)) continue;
                    const domain = classifyDomain(path) orelse {
                        std.log.err("{s}: unclassified Zig source in project snapshot", .{path});
                        return error.UnclassifiedSourceFile;
                    };

                    const source = try entry.dir.readFileAllocOptions(
                        io,
                        entry.basename,
                        snapshot.arena.allocator(),
                        .limited(options.max_file_size),
                        .of(u8),
                        0,
                    );
                    snapshot.stats.files_read += 1;

                    var tree = try std.zig.Ast.parse(gpa, source, .{});
                    snapshot.stats.ast_parses += 1;
                    defer tree.deinit(gpa);
                    if (tree.errors.len != 0) {
                        if (options.report_errors) reportParseErrors(path, source, tree);
                        return error.InvalidZigSource;
                    }

                    const file_facts = try facts.extract(
                        gpa,
                        snapshot.arena.allocator(),
                        &tree,
                    );
                    if (domain == .build) {
                        std.debug.assert(snapshot.build.roots.len == 0);
                        snapshot.build = try build_model.extract(
                            gpa,
                            snapshot.arena.allocator(),
                            &tree,
                        );
                    }

                    try snapshot.files.append(gpa, .{
                        .path = path,
                        .domain = domain,
                        .source = source,
                        .facts = file_facts,
                    });
                },
                else => {
                    const path = try normalizePath(gpa, entry.path);
                    defer gpa.free(path);
                    if (!directoryCanContain(path, options.paths)) continue;
                    if (options.report_errors) {
                        std.log.err("{s}: non-regular entry can hide selected project sources", .{path});
                    }
                    return error.UnsupportedSourceEntry;
                },
            }
        }

        std.mem.sort(SourceFile, snapshot.files.items, {}, lessThanSourceFile);
        for (snapshot.files.items, 0..) |source_file, idx| {
            const result = try snapshot.path_index.getOrPut(gpa, source_file.path);
            if (result.found_existing) {
                std.log.err("duplicate canonical source path in project snapshot: {s}", .{source_file.path});
                return error.DuplicateSourcePath;
            }
            result.value_ptr.* = @fromBackingInt(@intCast(@as(u32, @intCast(idx))));
        }

        std.debug.assert(snapshot.stats.tree_walks == 1);
        std.debug.assert(snapshot.stats.files_read == snapshot.files.items.len);
        std.debug.assert(snapshot.stats.ast_parses == snapshot.files.items.len);
        return snapshot;
    }

    pub fn deinit(self: *ProjectSnapshot) void {
        self.path_index.deinit(self.gpa);
        self.files.deinit(self.gpa);
        self.arena.deinit();
        self.* = undefined;
    }

    pub fn file(self: *const ProjectSnapshot, id: FileId) *const SourceFile {
        return &self.files.items[@backingInt(id)];
    }

    pub fn findFile(self: *const ProjectSnapshot, canonical_path: []const u8) ?FileId {
        return self.path_index.get(canonical_path);
    }

    fn validateRepositoryIdentity(self: *const ProjectSnapshot, report_errors: bool) !void {
        for (repository_anchors) |path| {
            if (self.findFile(path) != null) continue;
            if (report_errors) std.log.err("{s}: required project snapshot anchor is missing", .{path});
            return error.RepositoryAnchorMissing;
        }
    }
};

pub fn classifyDomain(path: []const u8) ?Domain {
    if (std.mem.eql(u8, path, "build.zig")) return .build;
    if (std.mem.startsWith(u8, path, "devtools/constraints/")) return .constraints;

    if (std.mem.eql(u8, path, "src/main.zig") or
        std.mem.eql(u8, path, "src/root.zig") or
        std.mem.eql(u8, path, "src/core_tests.zig") or
        std.mem.eql(u8, path, "src/lexer_fuzz_tests.zig")) return .root_entry;
    if (std.mem.startsWith(u8, path, "src/tmp_") and std.mem.endsWith(u8, path, ".zig")) return .scratch;
    if (std.mem.startsWith(u8, path, "src/tmp/")) return .scratch;
    if (std.mem.startsWith(u8, path, "src/ast/")) return .ast;
    if (std.mem.startsWith(u8, path, "src/compat/") or std.mem.startsWith(u8, path, "src/common/")) return .common;
    if (std.mem.startsWith(u8, path, "src/format/")) return .format;
    if (std.mem.startsWith(u8, path, "src/frontend/")) return .frontend;
    if (std.mem.startsWith(u8, path, "src/semantic/")) return .semantic;
    if (std.mem.startsWith(u8, path, "src/hir/")) return .hir;
    if (std.mem.startsWith(u8, path, "src/codegen/")) return .codegen;
    if (std.mem.startsWith(u8, path, "src/driver/")) return .driver;
    if (std.mem.startsWith(u8, path, "src/runtime/")) return .runtime;
    if (std.mem.startsWith(u8, path, "src/tools/")) return .tools;
    return null;
}

fn reportParseErrors(path: []const u8, source: []const u8, tree: std.zig.Ast) void {
    for (tree.errors) |parse_error| {
        const offset = tree.errorOffset(parse_error);
        const line = 1 + std.mem.count(u8, source[0..@as(usize, offset)], "\n");
        const kind = if (parse_error.is_note) "parse note" else "parse error";
        std.log.err("{s}:{d}: {s}: {s}", .{ path, line, kind, @tagName(parse_error.tag) });
    }
}

fn normalizePath(allocator: std.mem.Allocator, native_path: []const u8) ![]u8 {
    const path = try allocator.dupe(u8, native_path);
    for (path) |*ch| {
        if (ch.* == '\\') ch.* = '/';
    }
    return path;
}

fn pathMatches(path: []const u8, paths: []const ScanPath) bool {
    for (paths) |scan_path| {
        switch (scan_path) {
            .exact => |exact| if (std.mem.eql(u8, path, exact)) return true,
            .prefix => |prefix| if (std.mem.startsWith(u8, path, prefix)) return true,
        }
    }
    return false;
}

fn directoryCanContain(directory: []const u8, paths: []const ScanPath) bool {
    for (paths) |scan_path| {
        const target = switch (scan_path) {
            .exact => |exact| exact,
            .prefix => |prefix| prefix,
        };
        if (isSameOrDescendant(directory, target) or isSameOrDescendant(target, directory)) return true;
    }
    return false;
}

fn isSameOrDescendant(path: []const u8, ancestor: []const u8) bool {
    const trimmed = std.mem.trimEnd(u8, ancestor, "/");
    if (std.mem.eql(u8, path, trimmed)) return true;
    return std.mem.startsWith(u8, path, ancestor) or
        (std.mem.startsWith(u8, path, trimmed) and path.len > trimmed.len and path[trimmed.len] == '/');
}

fn lessThanSourceFile(_: void, lhs: SourceFile, rhs: SourceFile) bool {
    return std.mem.order(u8, lhs.path, rhs.path) == .lt;
}

test "repository identity rejects partial snapshots" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data = "pub const value = 1;\n",
    });

    var snapshot = try ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{});
    defer snapshot.deinit();
    try std.testing.expectError(error.RepositoryAnchorMissing, snapshot.validateRepositoryIdentity(false));
}

test "selected source symlinks fail closed" {
    var tmp = std.testing.tmpDir(.{ .iterate = true });
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "outside.zig",
        .data = "pub const value = 1;\n",
    });
    tmp.dir.symLink(std.testing.io, "../outside.zig", "src/root.zig", .{}) catch |err| switch (err) {
        error.AccessDenied, error.PermissionDenied => return error.SkipZigTest,
        else => return err,
    };

    try std.testing.expectError(
        error.UnsupportedSourceEntry,
        ProjectSnapshot.load(std.testing.allocator, std.testing.io, tmp.dir, .{ .report_errors = false }),
    );
}
