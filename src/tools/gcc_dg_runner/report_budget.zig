//! Category budget for the GCC failure ledger.
//!
//! The budget is a small JSON file that records the accepted count for each
//! failure category. A run fails when any category grows beyond its budget;
//! shrinking categories is always allowed.
const std = @import("std");
const common = @import("common.zig");
const Col6Forge = common.Col6Forge;
const zig_api = Col6Forge.zig_api;
const report = @import("report.zig");

pub const Budget = struct {
    not_supported: usize = 0,
    wrong_reject: usize = 0,
    missed_reject: usize = 0,
    diag_mismatch: usize = 0,
    backend_failure: usize = 0,
    infra: usize = 0,

    pub fn allowed(self: Budget, category: report.Category) ?usize {
        return switch (category) {
            .ok => null,
            .not_supported => self.not_supported,
            .wrong_reject => self.wrong_reject,
            .missed_reject => self.missed_reject,
            .diag_mismatch => self.diag_mismatch,
            .backend_failure => self.backend_failure,
            .infra => self.infra,
        };
    }
};

pub const Violation = struct {
    category: report.Category,
    actual: usize,
    budget: usize,
};

pub const ParseError = error{
    InvalidBudgetFile,
    MissingBudgetCategory,
    BudgetCountOverflow,
};

pub fn loadFile(allocator: std.mem.Allocator, path: []const u8) !Budget {
    const text = try zig_api.cwd().readFileAlloc(allocator, path, 1 << 20);
    defer allocator.free(text);
    return parse(allocator, text);
}

pub fn parse(allocator: std.mem.Allocator, text: []const u8) !Budget {
    var parsed = try std.json.parseFromSlice(std.json.Value, allocator, text, .{});
    defer parsed.deinit();
    if (parsed.value != .object) return error.InvalidBudgetFile;
    const categories = parsed.value.object.get("categories") orelse return error.InvalidBudgetFile;
    if (categories != .object) return error.InvalidBudgetFile;

    var budget = Budget{};
    inline for (@typeInfo(Budget).@"struct".field_names) |name| {
        const value = categories.object.get(name) orelse return error.MissingBudgetCategory;
        if (value != .integer or value.integer < 0) return error.InvalidBudgetFile;
        @field(budget, name) = std.math.cast(usize, value.integer) orelse return error.BudgetCountOverflow;
    }
    return budget;
}

pub fn check(report_value: report.Report, budget: Budget) ?Violation {
    return checkCounts(report_value.categories, budget);
}

pub fn checkCounts(actual: []const report.CategoryCount, budget: Budget) ?Violation {
    for (actual) |entry| {
        const allowed = budget.allowed(entry.category) orelse continue;
        if (entry.count > allowed) {
            return .{ .category = entry.category, .actual = entry.count, .budget = allowed };
        }
    }
    return null;
}

test "parse accepts a category budget" {
    const text =
        \\{
        \\  "schema_version": 1,
        \\  "categories": {
        \\    "ok": 2790,
        \\    "not_supported": 12,
        \\    "wrong_reject": 239,
        \\    "diag_mismatch": 224,
        \\    "missed_reject": 189,
        \\    "backend_failure": 5,
        \\    "infra": 0
        \\  }
        \\}
    ;
    const budget = try parse(std.testing.allocator, text);
    try std.testing.expectEqual(@as(usize, 12), budget.not_supported);
    try std.testing.expectEqual(@as(usize, 239), budget.wrong_reject);
    try std.testing.expectEqual(@as(usize, 0), budget.infra);
}

test "parse rejects missing categories and negative counts" {
    const missing =
        \\{"categories":{"not_supported":0,"wrong_reject":1,"diag_mismatch":0,"missed_reject":0,"backend_failure":0}}
    ;
    try std.testing.expectError(error.MissingBudgetCategory, parse(std.testing.allocator, missing));

    const negative =
        \\{"categories":{"not_supported":0,"wrong_reject":-1,"diag_mismatch":0,"missed_reject":0,"backend_failure":0,"infra":0}}
    ;
    try std.testing.expectError(error.InvalidBudgetFile, parse(std.testing.allocator, negative));
}

test "checkCounts fails only when a failure category grows" {
    const actual = [_]report.CategoryCount{
        .{ .category = .ok, .count = 1 },
        .{ .category = .wrong_reject, .count = 3 },
        .{ .category = .missed_reject, .count = 2 },
        .{ .category = .diag_mismatch, .count = 0 },
        .{ .category = .backend_failure, .count = 0 },
        .{ .category = .infra, .count = 0 },
    };
    const fits = Budget{ .wrong_reject = 3, .missed_reject = 2 };
    try std.testing.expect(checkCounts(&actual, fits) == null);

    const shrunk = Budget{ .wrong_reject = 2, .missed_reject = 2 };
    const violation = checkCounts(&actual, shrunk) orelse return error.TestExpectedViolation;
    try std.testing.expectEqual(report.Category.wrong_reject, violation.category);
    try std.testing.expectEqual(@as(usize, 3), violation.actual);
    try std.testing.expectEqual(@as(usize, 2), violation.budget);

    const ok_growth_is_ignored = Budget{ .wrong_reject = 3, .missed_reject = 2 };
    const more_ok = [_]report.CategoryCount{
        .{ .category = .ok, .count = 9999 },
        .{ .category = .wrong_reject, .count = 3 },
    };
    try std.testing.expect(checkCounts(&more_ok, ok_growth_is_ignored) == null);
}
