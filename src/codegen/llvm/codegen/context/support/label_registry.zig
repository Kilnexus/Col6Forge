const std = @import("std");
const input = @import("../../../../input.zig");
const utils = @import("../../utils.zig");

pub fn registerNested(ctx: anytype, stmts: []const input.Stmt) anyerror!void {
    for (stmts) |stmt| {
        if (stmt.label) |label| try registerLabel(ctx, label);
        try registerNode(ctx, stmt.node);
    }
}

fn registerLabel(ctx: anytype, label: []const u8) !void {
    const canonical = utils.canonicalNumericLabel(label);
    if (ctx.label_map.contains(label) or ctx.label_map.contains(canonical)) return;
    const block_name = try std.fmt.allocPrint(ctx.allocator, "L{s}", .{label});
    try ctx.ownLabelName(block_name);
    try ctx.label_map.put(label, block_name);
    if (!std.mem.eql(u8, canonical, label)) try ctx.label_map.put(canonical, block_name);
}

fn registerNode(ctx: anytype, node: input.StmtNode) anyerror!void {
    switch (node) {
        .if_single => |ifs| try registerNode(ctx, ifs.stmt.*),
        .if_block => |ifb| {
            try registerNested(ctx, ifb.then_stmts);
            try registerNested(ctx, ifb.else_stmts);
        },
        .associate_block => |block| {
            try registerNested(ctx, block.stmts);
            if (block.select_rank) |rank| {
                for (rank.clauses) |clause| try registerNested(ctx, clause.stmts);
            }
        },
        .select_type_block => |block| {
            try registerNested(ctx, block.leading_stmts);
            for (block.clauses) |clause| try registerNested(ctx, clause.stmts);
        },
        .orphan_select_type_clause => |clause| try registerNested(ctx, clause.stmts),
        else => {},
    }
}
