const std = @import("std");
const contract = @import("contract.zig");
const facts = @import("facts.zig");
const project = @import("project.zig");

pub const SourceRef = struct {
    file: project.FileId,
    span: facts.ByteSpan,
};

pub const Evidence = union(enum) {
    none,
    source: SourceRef,
    related: SourceRef,
    limit: struct {
        actual: usize,
        maximum: usize,
    },
    dependency: struct {
        from: project.FileId,
        to: project.FileId,
    },
    duplicate: struct {
        body_hash: u64,
        members: usize,
        normalized_len: usize,
    },
    count: struct {
        actual: usize,
        expected: usize,
    },
};

/// All strings are static data from the Contract catalog. Source evidence is
/// represented by stable snapshot IDs and byte spans, so a finding has no
/// hidden allocation ownership.
pub const Finding = struct {
    contract_id: []const u8,
    policy_id: []const u8,
    enforcement: contract.Enforcement,
    primary: ?SourceRef = null,
    related: ?SourceRef = null,
    evidence: Evidence = .none,
};

pub const List = struct {
    gpa: std.mem.Allocator,
    items: std.ArrayList(Finding) = .empty,

    pub fn init(gpa: std.mem.Allocator) List {
        return .{ .gpa = gpa };
    }

    pub fn deinit(self: *List) void {
        self.items.deinit(self.gpa);
        self.* = undefined;
    }

    pub fn append(self: *List, value: Finding) !void {
        try self.items.append(self.gpa, value);
    }

    pub fn sort(self: *List, snapshot: *const project.ProjectSnapshot) void {
        std.mem.sort(Finding, self.items.items, snapshot, lessThan);
    }

    pub fn blockingCount(self: *const List) usize {
        var count: usize = 0;
        for (self.items.items) |item| {
            if (item.enforcement == .blocking) count += 1;
        }
        return count;
    }

    fn lessThan(snapshot: *const project.ProjectSnapshot, lhs: Finding, rhs: Finding) bool {
        if (lhs.primary) |lhs_ref| {
            if (rhs.primary) |rhs_ref| {
                const lhs_file = snapshot.file(lhs_ref.file);
                const rhs_file = snapshot.file(rhs_ref.file);
                const path_order = std.mem.order(u8, lhs_file.path, rhs_file.path);
                if (path_order != .eq) return path_order == .lt;
                if (lhs_ref.span.start != rhs_ref.span.start) return lhs_ref.span.start < rhs_ref.span.start;
            } else return true;
        } else if (rhs.primary != null) return false;

        const contract_order = std.mem.order(u8, lhs.contract_id, rhs.contract_id);
        if (contract_order != .eq) return contract_order == .lt;
        return std.mem.order(u8, lhs.policy_id, rhs.policy_id) == .lt;
    }
};
