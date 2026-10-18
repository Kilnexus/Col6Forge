const std = @import("std");
const ast = @import("../../ast/nodes.zig");

pub fn duplicateRoutineName(program: ast.Program, line: usize, directive: []const u8) ?[]const u8 {
    const marker = "!$accROUTINE(";
    const marker_idx = std.ascii.indexOfIgnoreCase(directive, marker) orelse return null;
    const name_start = marker_idx + marker.len;
    const close_rel = std.mem.indexOfScalar(u8, directive[name_start..], ')') orelse return null;
    const name = std.mem.trim(u8, directive[name_start .. name_start + close_rel], " \t");
    if (name.len == 0) return null;

    const active = activeProcedure(program, line) orelse return null;
    var matches: usize = 0;
    for (program.units) |unit| {
        if (unit.kind != .subroutine and unit.kind != .function) continue;
        if (!sameOwner(unit.owner_name, active.owner_name)) continue;
        if (!std.ascii.eqlIgnoreCase(unit.name, name)) continue;
        matches += 1;
        if (matches > 1) return name;
    }
    return null;
}

fn activeProcedure(program: ast.Program, line: usize) ?ast.ProgramUnit {
    var active: ?ast.ProgramUnit = null;
    for (program.units) |unit| {
        if (unit.kind != .subroutine and unit.kind != .function) continue;
        if (unit.source.line == 0 or unit.source.line > line) continue;
        if (active == null or unit.source.line > active.?.source.line) active = unit;
    }
    return active;
}

fn sameOwner(left: ?[]const u8, right: ?[]const u8) bool {
    if (left == null or right == null) return left == null and right == null;
    return std.ascii.eqlIgnoreCase(left.?, right.?);
}
