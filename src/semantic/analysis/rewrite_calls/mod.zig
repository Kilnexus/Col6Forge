const associate = @import("associate.zig");
const legacy_dialect = @import("legacy_dialect.zig");

pub const lowerAssociateBlocks = associate.lowerAssociateBlocks;
pub const lowerLegacyDialectLoops = legacy_dialect.lowerLegacyDialectLoops;
