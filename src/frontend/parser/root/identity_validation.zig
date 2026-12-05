const std = @import("std");
const ast = @import("../../../ast/nodes.zig");
const decl_queries = @import("../../../ast/decl_queries.zig");
const catalog = @import("../../../common/error_catalog.zig");
const parse_diag = @import("../diagnostic.zig");

pub fn validate(program: ast.Program, diag_bag: *parse_diag.Bag) void {
    for (program.units) |unit| {
        validateCommonProcedureNames(unit, diag_bag);
        validateFunctionResultTypeNames(unit, diag_bag);
    }
    for (program.units, 0..) |unit, idx| {
        if (unit.kind != .subroutine and unit.kind != .function) continue;
        validateContainedNameAgainstPrelude(program, unit, diag_bag);
        const unit_owner = enclosingOwnerIndex(program, unit, idx);
        for (program.units[0..idx], 0..) |prior, prior_idx| {
            if (prior.kind != .subroutine and prior.kind != .function) continue;
            if (!std.ascii.eqlIgnoreCase(prior.name, unit.name)) continue;
            // Same-named procedures in *different* scopes are distinct entities;
            // compare owners by the owning unit, not by the owner name alone.
            const same_lexical_owner = unit_owner != null and
                sameOwner(prior.owner_name, unit.owner_name) and
                unit_owner == enclosingOwnerIndex(program, prior, prior_idx);
            if (!same_lexical_owner and !importsProcedure(program, unit, prior)) continue;
            noteDuplicate(program, diag_bag, prior, unit);
            break;
        }
    }
}

fn validateFunctionResultTypeNames(unit: ast.ProgramUnit, diag_bag: *parse_diag.Bag) void {
    if (unit.kind != .function) return;
    const result_name = unit.result_name orelse unit.name;
    for (unit.decls, 0..) |decl, decl_idx| {
        if (decl != .derived_type_def or !std.ascii.eqlIgnoreCase(decl.derived_type_def.name, result_name)) continue;
        const source = if (decl_idx < unit.decl_sources.len) unit.decl_sources[decl_idx] else unit.source;
        note(diag_bag, source, "Function result already has a basic type");
        note(diag_bag, unit.source, "Expecting END FUNCTION statement");
    }
}

fn validateCommonProcedureNames(unit: ast.ProgramUnit, diag_bag: *parse_diag.Bag) void {
    for (unit.decls, 0..) |decl, decl_idx| {
        if (decl != .common) continue;
        const source = if (decl_idx < unit.decl_sources.len) unit.decl_sources[decl_idx] else ast.DeclSource{};
        for (decl.common.blocks) |block| {
            const name = block.name orelse continue;
            for (unit.stmts) |stmt| {
                if (stmt.node != .call) continue;
                if (!std.ascii.eqlIgnoreCase(stmt.node.call.name, name)) continue;
                const message = "is already being used as a COMMON";
                note(diag_bag, source, message);
                noteStmt(diag_bag, stmt, message);
            }
        }
    }
}

fn importsProcedure(program: ast.Program, unit: ast.ProgramUnit, prior: ast.ProgramUnit) bool {
    const owner = prior.owner_name orelse return false;
    if (!procedureIsPublic(program, owner, prior.name)) return false;
    if (useImportsProcedure(unit.use_imports, owner, prior.name, unit.name)) return true;
    const lexical_owner = unit.owner_name orelse return false;
    for (program.units) |candidate| {
        if (candidate.owner_name != null) continue;
        if (!std.ascii.eqlIgnoreCase(candidate.name, lexical_owner)) continue;
        return useImportsProcedure(candidate.use_imports, owner, prior.name, unit.name);
    }
    return false;
}

fn procedureIsPublic(program: ast.Program, owner: []const u8, name: []const u8) bool {
    for (program.units) |unit| {
        if (unit.owner_name != null or unit.kind != .module) continue;
        if (!std.ascii.eqlIgnoreCase(unit.name, owner)) continue;
        return unit.module_access.isPublic(name, false, false);
    }
    return false;
}

fn useImportsProcedure(imports: []const ast.UseStmt, owner: []const u8, remote_name: []const u8, local_name: []const u8) bool {
    for (imports) |use_stmt| {
        if (!std.ascii.eqlIgnoreCase(use_stmt.module_name, owner)) continue;
        if (use_stmt.has_only) {
            for (use_stmt.only_items) |item| {
                if (!std.ascii.eqlIgnoreCase(item.remote_name, remote_name)) continue;
                if (std.ascii.eqlIgnoreCase(item.local_name, local_name)) return true;
            }
            continue;
        }
        for (use_stmt.only_items) |item| {
            if (!std.ascii.eqlIgnoreCase(item.remote_name, remote_name)) continue;
            return std.ascii.eqlIgnoreCase(item.local_name, local_name);
        }
        return std.ascii.eqlIgnoreCase(remote_name, local_name);
    }
    return false;
}

fn validateContainedNameAgainstPrelude(program: ast.Program, unit: ast.ProgramUnit, diag_bag: *parse_diag.Bag) void {
    _ = unit.owner_name orelse return;
    const prelude_len = @min(unit.prelude_decl_count, unit.decls.len);
    for (unit.decls[0..prelude_len], 0..) |decl, idx| {
        if (!decl_queries.exportsName(decl, unit.name)) continue;
        if (decl == .interface_block) continue;
        const source = if (idx < unit.decl_sources.len) unit.decl_sources[idx] else ast.DeclSource{};
        const message = "Invalid procedure pointer assignment: is host associated; an internal procedure of the same name has an explicit interface from a previous declaration";
        note(diag_bag, source, message);
        note(diag_bag, unit.source, message);
        noteContainedRecovery(program, diag_bag, unit);
        return;
    }
}

/// Index of the program unit that lexically encloses `unit`, found by scanning
/// backwards for the matching owner name. Two procedures share a scope only
/// when they resolve to the same owner *unit*, not merely the same owner name.
fn enclosingOwnerIndex(program: ast.Program, unit: ast.ProgramUnit, unit_idx: usize) ?usize {
    const owner_name = unit.owner_name orelse return null;
    var idx = unit_idx;
    while (idx > 0) {
        idx -= 1;
        if (std.ascii.eqlIgnoreCase(program.units[idx].name, owner_name)) return idx;
    }
    return null;
}
fn sameOwner(left: ?[]const u8, right: ?[]const u8) bool {
    if (left == null or right == null) return left == null and right == null;
    return std.ascii.eqlIgnoreCase(left.?, right.?);
}

fn noteDuplicate(
    program: ast.Program,
    diag_bag: *parse_diag.Bag,
    prior: ast.ProgramUnit,
    duplicate: ast.ProgramUnit,
) void {
    const message = std.fmt.allocPrint(
        diag_bag.allocator,
        "Procedure '{s}' at (1) is already defined at (2)",
        .{duplicate.name},
    ) catch "Procedure is already defined";
    defer if (!std.mem.eql(u8, message, "Procedure is already defined")) diag_bag.allocator.free(message);
    note(diag_bag, prior.source, message);
    note(diag_bag, duplicate.source, message);

    noteContainedRecovery(program, diag_bag, duplicate);
}

fn noteContainedRecovery(program: ast.Program, diag_bag: *parse_diag.Bag, duplicate: ast.ProgramUnit) void {
    const local_start = @min(duplicate.prelude_decl_count, duplicate.decls.len);
    for (duplicate.decls[local_start..], local_start..) |decl, decl_idx| {
        const source = if (decl_idx < duplicate.decl_sources.len) duplicate.decl_sources[decl_idx] else ast.DeclSource{};
        note(
            diag_bag,
            source,
            if (decl == .import)
                "Unexpected IMPORT statement"
            else
                "Unexpected data declaration statement in CONTAINS section",
        );
    }
    for (duplicate.stmts) |stmt| switch (stmt.node) {
        .assignment, .pointer_assignment => noteStmt(diag_bag, stmt, "Unexpected assignment statement in CONTAINS section"),
        .write => noteStmt(diag_bag, stmt, "Unexpected WRITE statement in CONTAINS section"),
        else => {},
    };

    const end_message = if (ownerKind(program, duplicate.owner_name)) |kind|
        switch (kind) {
            .module => "Expecting END MODULE statement",
            .program => "Expecting END PROGRAM statement",
            .subroutine => "Expecting END SUBROUTINE statement",
            .function => "Expecting END FUNCTION statement",
            .block_data => "Expecting END PROGRAM statement",
        }
    else
        "Expecting END PROGRAM statement";
    note(diag_bag, duplicate.source, end_message);
    for (program.units) |unit_item| {
        if (unit_item.owner_name != null) continue;
        if (unit_item.kind != .program) continue;
        note(diag_bag, unit_item.end_source, "Syntax error in END PROGRAM statement");
        break;
    }
}

fn ownerKind(program: ast.Program, owner_name: ?[]const u8) ?ast.ProgramUnitKind {
    const name = owner_name orelse return null;
    for (program.units) |unit| {
        if (unit.owner_name != null) continue;
        if (std.ascii.eqlIgnoreCase(unit.name, name)) return unit.kind;
    }
    return null;
}

fn note(diag_bag: *parse_diag.Bag, source: ast.DeclSource, message: []const u8) void {
    diag_bag.set(
        if (source.line == 0) 1 else source.line,
        if (source.column == 0) 1 else source.column,
        catalog.semantic.duplicate_declaration.code,
        message,
        source.text,
    );
}

fn noteStmt(diag_bag: *parse_diag.Bag, stmt: ast.Stmt, message: []const u8) void {
    diag_bag.set(
        if (stmt.source_line == 0) 1 else stmt.source_line,
        if (stmt.source_column == 0) 1 else stmt.source_column,
        catalog.parser.unexpected_token.code,
        message,
        stmt.source_text,
    );
}
