pub const root = @import("root/mod.zig");
pub const context = @import("token_stream.zig");
pub const expr = @import("expr.zig");
pub const stmt = @import("stmt/mod.zig");
pub const decl = @import("decl/mod.zig");
pub const diagnostic = @import("diagnostic.zig");
const root_prelude = @import("root/prelude.zig");

pub const parseProgram = root.parseProgram;
pub const parseProgramWithDiagnostics = root.parseProgramWithDiagnostics;
pub const parseProgramWithKnownModulesAndDiagnostics = root.parseProgramWithKnownModulesAndDiagnostics;
pub const parseProgramWithKnownModulesOptionsAndDiagnostics = root.parseProgramWithKnownModulesOptionsAndDiagnostics;
pub const Options = root.Options;
pub const ModulePrelude = root_prelude.ModulePrelude;
pub const KnownModulePrelude = root_prelude.KnownModulePrelude;
