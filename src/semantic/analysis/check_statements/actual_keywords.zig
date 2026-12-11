const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const source_keywords = @import("../../../common/source_keywords.zig");
const context = @import("../context.zig");

pub fn exprHasOwnKeyword(self: *context.Context, arg: *ast.Expr, keyword: []const u8) bool {
    return source_keywords.hasOwnKeyword(self.sourceForExpr(arg), keyword);
}

pub const sourceHasKeywordAssignment = source_keywords.sourceHasKeywordAssignment;
