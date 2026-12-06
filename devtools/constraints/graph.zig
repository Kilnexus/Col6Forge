const std = @import("std");
const build_model = @import("build_model.zig");
const project = @import("project.zig");

pub const NamedFailure = enum {
    no_module_context,
    unwired,
    ambiguous_wiring,
    missing_target,
};

pub const Target = union(enum) {
    file: project.FileId,
    external_package,
    missing_local: []const u8,
    invalid_named: NamedFailure,
};

pub const ImportEdge = struct {
    from: project.FileId,
    import_index: u32,
    target: Target,
};

pub const Graph = struct {
    gpa: std.mem.Allocator,
    arena: std.heap.ArenaAllocator,
    edges: std.ArrayList(ImportEdge) = .empty,
    offsets: std.ArrayList(u32) = .empty,
    reverse_files: std.ArrayList(project.FileId) = .empty,
    reverse_offsets: std.ArrayList(u32) = .empty,

    /// The graph borrows file and import identities from `snapshot`. The
    /// snapshot must outlive graph queries and any findings built from them.
    pub fn build(
        gpa: std.mem.Allocator,
        snapshot: *const project.ProjectSnapshot,
    ) !Graph {
        var graph: Graph = .{
            .gpa = gpa,
            .arena = std.heap.ArenaAllocator.init(gpa),
        };
        errdefer graph.deinit();

        for (snapshot.files.items, 0..) |file, file_idx| {
            const from: project.FileId = @fromBackingInt(@intCast(@as(u32, @intCast(file_idx))));
            for (file.facts.imports, 0..) |import, import_idx| {
                try graph.edges.append(gpa, .{
                    .from = from,
                    .import_index = @intCast(import_idx),
                    .target = try resolveRelativeTarget(&graph, snapshot, file.path, import.decoded),
                });
            }
        }

        std.mem.sort(ImportEdge, graph.edges.items, {}, lessThanEdge);
        try graph.offsets.resize(gpa, snapshot.files.items.len + 1);

        var edge_idx: usize = 0;
        for (snapshot.files.items, 0..) |_, file_idx| {
            graph.offsets.items[file_idx] = @intCast(edge_idx);
            while (edge_idx < graph.edges.items.len and
                @backingInt(graph.edges.items[edge_idx].from) == file_idx)
            {
                edge_idx += 1;
            }
        }
        graph.offsets.items[snapshot.files.items.len] = @intCast(edge_idx);
        std.debug.assert(edge_idx == graph.edges.items.len);
        try graph.resolveNamedImports(snapshot);
        try graph.buildReverseIndex(snapshot.files.items.len);
        return graph;
    }

    pub fn deinit(self: *Graph) void {
        self.reverse_offsets.deinit(self.gpa);
        self.reverse_files.deinit(self.gpa);
        self.offsets.deinit(self.gpa);
        self.edges.deinit(self.gpa);
        self.arena.deinit();
        self.* = undefined;
    }

    pub fn vertexCount(self: *const Graph) usize {
        return if (self.offsets.items.len == 0) 0 else self.offsets.items.len - 1;
    }

    pub fn importsFrom(self: *const Graph, file: project.FileId) []const ImportEdge {
        const idx: usize = @backingInt(file);
        std.debug.assert(idx < self.vertexCount());
        const start: usize = self.offsets.items[idx];
        const end: usize = self.offsets.items[idx + 1];
        return self.edges.items[start..end];
    }

    pub fn importedBy(self: *const Graph, file: project.FileId) []const project.FileId {
        const idx: usize = @backingInt(file);
        std.debug.assert(idx < self.vertexCount());
        const start: usize = self.reverse_offsets.items[idx];
        const end: usize = self.reverse_offsets.items[idx + 1];
        return self.reverse_files.items[start..end];
    }

    fn buildReverseIndex(self: *Graph, vertex_count: usize) !void {
        try self.reverse_offsets.resize(self.gpa, vertex_count + 1);
        @memset(self.reverse_offsets.items, 0);
        for (self.edges.items) |edge| switch (edge.target) {
            .file => |target| self.reverse_offsets.items[@backingInt(target) + 1] += 1,
            else => {},
        };
        for (1..self.reverse_offsets.items.len) |idx| {
            self.reverse_offsets.items[idx] += self.reverse_offsets.items[idx - 1];
        }

        try self.reverse_files.resize(self.gpa, self.reverse_offsets.items[vertex_count]);
        const cursors = try self.gpa.dupe(u32, self.reverse_offsets.items[0..vertex_count]);
        defer self.gpa.free(cursors);
        for (self.edges.items) |edge| {
            const target = switch (edge.target) {
                .file => |target| target,
                else => continue,
            };
            const target_idx: usize = @backingInt(target);
            self.reverse_files.items[cursors[target_idx]] = edge.from;
            cursors[target_idx] += 1;
        }
    }

    fn resolveNamedImports(
        self: *Graph,
        snapshot: *const project.ProjectSnapshot,
    ) !void {
        const root_count = snapshot.build.roots.len;
        const vertex_count = self.vertexCount();
        if (root_count == 0 or vertex_count == 0) return;

        const ownership_count = std.math.mul(usize, root_count, vertex_count) catch {
            return error.ProjectGraphTooLarge;
        };
        const ownership = try self.gpa.alloc(bool, ownership_count);
        defer self.gpa.free(ownership);
        @memset(ownership, false);
        var queue: std.ArrayList(project.FileId) = .empty;
        defer queue.deinit(self.gpa);

        for (snapshot.build.roots, 0..) |root_module, root_idx| {
            const root_path = root_module.root_path orelse continue;
            const root_file = snapshot.findFile(root_path) orelse continue;
            const owned = ownership[root_idx * vertex_count ..][0..vertex_count];
            owned[@backingInt(root_file)] = true;
            queue.clearRetainingCapacity();
            try queue.append(self.gpa, root_file);

            var cursor: usize = 0;
            while (cursor < queue.items.len) : (cursor += 1) {
                for (self.importsFrom(queue.items[cursor])) |edge| {
                    const target = switch (edge.target) {
                        .file => |file| file,
                        else => continue,
                    };
                    const target_idx: usize = @backingInt(target);
                    if (owned[target_idx]) continue;
                    owned[target_idx] = true;
                    try queue.append(self.gpa, target);
                }
            }
        }

        for (self.edges.items) |*edge| {
            const source_file = snapshot.file(edge.from);
            const import = source_file.facts.imports[edge.import_index];
            if (std.mem.endsWith(u8, import.decoded, ".zig")) continue;
            edge.target = resolveNamedTarget(
                snapshot,
                ownership,
                vertex_count,
                edge.from,
                import.decoded,
            );
        }
    }
};

fn resolveRelativeTarget(
    graph: *Graph,
    snapshot: *const project.ProjectSnapshot,
    source_path: []const u8,
    import_path: []const u8,
) !Target {
    if (!std.mem.endsWith(u8, import_path, ".zig")) return .external_package;

    const directory = std.fs.path.dirnamePosix(source_path) orelse ".";
    const resolved = try std.fs.path.resolvePosix(graph.gpa, &.{ directory, import_path });
    defer graph.gpa.free(resolved);
    if (snapshot.findFile(resolved)) |file| return .{ .file = file };
    return .{ .missing_local = try graph.arena.allocator().dupe(u8, resolved) };
}

fn resolveNamedTarget(
    snapshot: *const project.ProjectSnapshot,
    ownership: []const bool,
    vertex_count: usize,
    source: project.FileId,
    import_name: []const u8,
) Target {
    if (isBuiltinModule(import_name)) {
        return .external_package;
    }
    if (std.mem.eql(u8, import_name, "root")) {
        return resolveRootTarget(snapshot, ownership, vertex_count, source);
    }
    if (!snapshot.build.knowsLocalName(import_name)) return .external_package;

    var saw_context = false;
    var resolved: ?project.FileId = null;
    for (snapshot.build.roots, 0..) |root_module, root_idx| {
        if (!ownership[root_idx * vertex_count + @backingInt(source)]) continue;
        saw_context = true;
        const named_import = findNamedImport(root_module, import_name) orelse {
            return .{ .invalid_named = .unwired };
        };
        const target_module = snapshot.build.findModuleByBinding(named_import.module_binding) orelse {
            return .{ .invalid_named = .ambiguous_wiring };
        };
        const target_path = snapshot.build.root(target_module).root_path orelse {
            return .{ .invalid_named = .missing_target };
        };
        const target_file = snapshot.findFile(target_path) orelse {
            return .{ .invalid_named = .missing_target };
        };
        if (resolved) |previous| {
            if (previous != target_file) return .{ .invalid_named = .ambiguous_wiring };
        } else {
            resolved = target_file;
        }
    }
    if (!saw_context) return .{ .invalid_named = .no_module_context };
    return if (resolved) |target| .{ .file = target } else .{ .invalid_named = .unwired };
}

fn resolveRootTarget(
    snapshot: *const project.ProjectSnapshot,
    ownership: []const bool,
    vertex_count: usize,
    source: project.FileId,
) Target {
    var saw_context = false;
    var resolved: ?project.FileId = null;
    for (snapshot.build.roots, 0..) |root_module, root_idx| {
        if (!ownership[root_idx * vertex_count + @backingInt(source)]) continue;
        saw_context = true;
        const root_path = root_module.root_path orelse return .{ .invalid_named = .missing_target };
        const root_file = snapshot.findFile(root_path) orelse return .{ .invalid_named = .missing_target };
        if (resolved) |previous| {
            if (previous != root_file) return .{ .invalid_named = .ambiguous_wiring };
        } else {
            resolved = root_file;
        }
    }
    if (!saw_context) return .{ .invalid_named = .no_module_context };
    return if (resolved) |target| .{ .file = target } else .{ .invalid_named = .missing_target };
}

fn findNamedImport(
    root_module: build_model.RootModule,
    name: []const u8,
) ?*const build_model.NamedImport {
    var match: ?*const build_model.NamedImport = null;
    for (root_module.imports) |*named_import| {
        if (!std.mem.eql(u8, named_import.name, name)) continue;
        if (match != null) return null;
        match = named_import;
    }
    return match;
}

fn isBuiltinModule(name: []const u8) bool {
    return std.mem.eql(u8, name, "std") or
        std.mem.eql(u8, name, "builtin");
}

fn lessThanEdge(_: void, lhs: ImportEdge, rhs: ImportEdge) bool {
    const lhs_file = @backingInt(lhs.from);
    const rhs_file = @backingInt(rhs.from);
    if (lhs_file != rhs_file) return lhs_file < rhs_file;
    return lhs.import_index < rhs.import_index;
}
