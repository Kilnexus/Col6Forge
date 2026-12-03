pub const parser = @import("parser.zig");

pub const parseProgram = parser.parseProgram;
pub const parseProgramWithDiagnostics = parser.parseProgramWithDiagnostics;
pub const parseProgramWithKnownModulesAndDiagnostics = parser.parseProgramWithKnownModulesAndDiagnostics;
pub const parseProgramWithKnownModulesOptionsAndDiagnostics = parser.parseProgramWithKnownModulesOptionsAndDiagnostics;
pub const Options = parser.Options;

test {
    _ = @import("tests.zig");
}
