const core = @import("core.zig");
const format_prep = @import("format_prep.zig");

pub const emitDirectWrite = core.emitDirectWrite;
pub const emitDirectRead = core.emitDirectRead;
pub const lookupDirectRecl = format_prep.lookupDirectRecl;
