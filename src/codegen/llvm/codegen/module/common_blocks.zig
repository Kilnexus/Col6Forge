const std = @import("std");
const input = @import("../../../input.zig");
const context = @import("../context/mod.zig");
const common = @import("../common.zig");

// Program-wide COMMON block storage merging.
//
// Layout compatibility is decided once in semantic analysis
// (`semantic/split/common_validation.zig`), which has the declared types.
// Codegen deliberately does not re-derive that rule: it only merges the
// per-unit layouts by taking the largest storage sequence, matching the
// reference compiler, which tolerates differently sized COMMON declarations.

pub fn buildCommonBlocks(
    scratch: std.mem.Allocator,
    program: input.HirProgram,
    options: context.CodegenOptions,
) !std.StringHashMap(common.CommonBlockInfo) {
    var common_blocks = std.StringHashMap(common.CommonBlockInfo).init(scratch);
    errdefer common_blocks.deinit();

    for (program.units) |hir_unit| {
        const unit = hir_unit.syntax;
        const sem_unit = &hir_unit.semantic;
        const layouts = try common.buildUnitCommonLayoutsWithOptions(scratch, unit, sem_unit, .{
            .target_layout = options.target_layout,
        });
        for (layouts) |layout| {
            if (common_blocks.getPtr(layout.key)) |info| {
                if (layout.items.len > info.items.len) info.items = layout.items;
                if (layout.size > info.size) info.size = layout.size;
                if (layout.alignment > info.alignment) info.alignment = layout.alignment;
            } else {
                try common_blocks.put(layout.key, .{
                    .global_name = layout.global_name,
                    .size = layout.size,
                    .alignment = layout.alignment,
                    .items = layout.items,
                });
            }
        }
    }

    return common_blocks;
}

pub fn emitCommonGlobals(builder: anytype, common_blocks: *const std.StringHashMap(common.CommonBlockInfo)) !void {
    var it = common_blocks.iterator();
    while (it.next()) |entry| {
        const info = entry.value_ptr.*;
        try builder.commonGlobal(info.global_name, info.size, info.alignment);
    }
}
