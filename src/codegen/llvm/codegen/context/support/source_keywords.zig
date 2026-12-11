//! Keyword-argument roles for codegen call sites, backed by the shared source
//! rule in `src/common/source_keywords.zig`.

const input = @import("../../../../input.zig");
const common_keywords = @import("../../../../../common/source_keywords.zig");
const Context = @import("../mod.zig").Context;

/// True when `arg` was written as `keyword=<expr>` in the source line.
pub fn exprHasOwnKeyword(ctx: *const Context, arg: *const input.Expr, keyword: []const u8) bool {
    return common_keywords.hasOwnKeyword(ctx.sourceForExpr(arg), keyword);
}
