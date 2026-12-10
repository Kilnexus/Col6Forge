const std = @import("std");
const ast = @import("../../input.zig");
const context = @import("../codegen/context/mod.zig");
const cfg = @import("cfg.zig");
const control = @import("../codegen/control_flow/mod.zig");
const execution = @import("execution/mod.zig");
const managed_slots = @import("../codegen/context/support/managed_slots.zig");
const io = @import("io.zig");

const Stmt = ast.Stmt;
const Context = context.Context;

const EmitError = anyerror;
const LoopAfterMode = enum {
    unit_tail_exit,
    range_end_next,
};

fn brIfNeeded(builder: anytype, next_block: []const u8) !void {
    if (next_block.len == 0) return;
    try builder.br(next_block);
}

fn resolveLoopEndIndex(
    label_index: *const std.StringHashMap(usize),
    loop_end_label: []const u8,
    i: usize,
    end_idx: usize,
) EmitError!usize {
    const end_label_idx = label_index.get(loop_end_label) orelse return error.MissingLabel;
    if (end_label_idx <= i) return error.InvalidDoLabel;
    if (end_label_idx > end_idx) return error.InvalidDoLabel;
    return end_label_idx;
}

fn tryEmitLoopForUnit(
    ctx: *Context,
    builder: anytype,
    stmt: Stmt,
    block_names: [][]const u8,
    i: usize,
    end_idx: usize,
    after_mode: LoopAfterMode,
    end_next: []const u8,
) EmitError!?usize {
    const prev_stmt = ctx.current_stmt;
    ctx.setCurrentStmt(stmt);
    defer if (prev_stmt) |previous| {
        ctx.setCurrentStmt(previous);
    } else {
        ctx.clearCurrentStmt();
    };

    const loop_end_label = switch (stmt.node) {
        .do_loop => |loop| loop.end_label,
        .do_while => |loop| loop.end_label,
        .do_infinite => |loop| loop.end_label,
        else => return null,
    };
    const end_label_idx = try resolveLoopEndIndex(&ctx.label_index, loop_end_label, i, end_idx);
    const after_loop = switch (after_mode) {
        .unit_tail_exit => if (end_label_idx + 1 < ctx.unit.stmts.len) block_names[end_label_idx + 1] else "exit",
        .range_end_next => if (end_label_idx + 1 <= end_idx) block_names[end_label_idx + 1] else end_next,
    };

    switch (stmt.node) {
        .do_loop => try control.emitDo(ctx, builder, block_names, i, end_label_idx, after_loop, emitSequenceWithEnd),
        .do_while => try control.emitDoWhile(ctx, builder, block_names, i, end_label_idx, after_loop, emitSequenceWithEnd),
        .do_infinite => try control.emitDoInfinite(ctx, builder, block_names, i, end_label_idx, after_loop, emitSequenceWithEnd),
        else => unreachable,
    }
    return end_label_idx + 1;
}

fn tryEmitLoopForList(
    ctx: *Context,
    builder: anytype,
    stmt: Stmt,
    stmts: []Stmt,
    block_names: [][]const u8,
    label_map: *const std.StringHashMap([]const u8),
    label_index: *const std.StringHashMap(usize),
    i: usize,
    end_idx: usize,
    end_next: []const u8,
) EmitError!?usize {
    const prev_stmt = ctx.current_stmt;
    ctx.setCurrentStmt(stmt);
    defer if (prev_stmt) |previous| {
        ctx.setCurrentStmt(previous);
    } else {
        ctx.clearCurrentStmt();
    };

    const loop_end_label = switch (stmt.node) {
        .do_loop => |loop| loop.end_label,
        .do_while => |loop| loop.end_label,
        .do_infinite => |loop| loop.end_label,
        else => return null,
    };
    const end_label_idx = try resolveLoopEndIndex(label_index, loop_end_label, i, end_idx);
    const after_loop = if (end_label_idx + 1 <= end_idx) block_names[end_label_idx + 1] else end_next;

    switch (stmt.node) {
        .do_loop => try control.emitDoList(ctx, builder, stmts, block_names, label_map, label_index, i, end_label_idx, after_loop, emitStmtListRange),
        .do_while => try control.emitDoWhileList(ctx, builder, stmts, block_names, label_map, label_index, i, end_label_idx, after_loop, emitStmtListRange),
        .do_infinite => try control.emitDoInfiniteList(ctx, builder, stmts, block_names, label_map, label_index, i, end_label_idx, after_loop, emitStmtListRange),
        else => unreachable,
    }
    return end_label_idx + 1;
}

/// Statically lower a SELECT TYPE construct whose selector type cannot be
/// extended in this unit: the single `type is (T)` clause is the only reachable
/// branch, so emit it inline with the associate name aliased to the selector.
fn emitStaticSelectType(
    ctx: *Context,
    builder: anytype,
    block: anytype,
    next_block: []const u8,
) EmitError!bool {
    const selector_name = switch (block.selector.*) {
        .identifier => |name| name,
        else => return false,
    };
    // A coindexed selector (`select type (a => x[1])`) needs image handling;
    // leave it to the run-time dispatch diagnostic.
    if (ctx.sourceForExpr(block.selector)) |source| {
        if (std.mem.indexOfScalar(u8, source.text, '[') != null) return false;
    }
    if (block.clauses.len == 1 and block.clauses[0].kind == .class_default) {
        // Only a CLASS DEFAULT clause: every dynamic type reaches it, so no
        // dispatch is needed.
        return emitStaticSelectClauseBody(ctx, builder, block, block.clauses[0], next_block);
    }
    const sym = ctx.findSymbol(selector_name) orelse return false;
    if (sym.dims.len != 0) return false;
    if (!sym.type_spec.polymorphic) return false;
    const declared_type = sym.type_spec.derived_type_name orelse return false;
    if (block.clauses.len != 1) return false;
    const clause = block.clauses[0];
    const clause_type = clause.derived_type_name orelse return false;
    if (!std.ascii.eqlIgnoreCase(clause_type, declared_type)) return false;
    switch (clause.kind) {
        // `class is (T)` also matches every extension of T, so it is
        // statically true for a `class(T)` selector regardless of descendants.
        .class_is => {},
        // `type is (T)` only matches the exact type: require no extension.
        .type_is => if (derivedTypeHasDescendant(ctx, declared_type)) return false,
        .class_default => return false,
    }

    return emitStaticSelectClauseBody(ctx, builder, block, clause, next_block);
}

/// Emit the body of the single statically-selected SELECT TYPE clause. Simple
/// statements are emitted with a shared continuation label; an empty body only
/// needs the fall-through branch. Control-flow statements inside the clause are
/// not supported yet.
fn emitStaticSelectClauseBody(
    ctx: *Context,
    builder: anytype,
    block: anytype,
    clause: anytype,
    next_block: []const u8,
) EmitError!bool {
    const selector_name = switch (block.selector.*) {
        .identifier => |name| name,
        else => return false,
    };
    if (!staticSelectStmtsSupported(block.leading_stmts)) return false;
    if (!staticSelectStmtsSupported(clause.stmts)) return false;

    var previous_alias: ?context.ValueRef = null;
    if (block.associate_name) |assoc| {
        const selector_ptr = ctx.getPointer(selector_name) catch return false;
        previous_alias = ctx.locals.get(assoc);
        try ctx.locals.put(assoc, selector_ptr);
    }
    defer if (block.associate_name) |assoc| {
        if (previous_alias) |previous| {
            ctx.locals.put(assoc, previous) catch {};
        } else {
            _ = ctx.locals.remove(assoc);
        }
    };

    if (block.leading_stmts.len + clause.stmts.len == 0) {
        if (next_block.len != 0) try brIfNeeded(builder, next_block);
        return true;
    }
    const done_label = try ctx.nextLabel("select_type_static_done");
    for (block.leading_stmts) |stmt| {
        _ = try emitStmt(ctx, builder, stmt, done_label, null);
    }
    for (clause.stmts) |stmt| {
        _ = try emitStmt(ctx, builder, stmt, done_label, null);
    }
    try builder.label(done_label);
    if (next_block.len != 0) try brIfNeeded(builder, next_block);
    return true;
}

fn staticSelectStmtsSupported(stmts: anytype) bool {
    for (stmts) |stmt| {
        switch (stmt.node) {
            .assignment, .pointer_assignment, .call, .write, .read, .allocate, .deallocate, .nullify, .use_stmt, .goto, .computed_goto, .assigned_goto => {},
            else => return false,
        }
    }
    return true;
}

fn derivedTypeHasDescendant(ctx: *Context, type_name: []const u8) bool {
    var has_descendant = false;
    var changed = true;
    var descendants = std.StringHashMap(void).init(ctx.allocator);
    defer descendants.deinit();
    while (changed) {
        changed = false;
        var it = ctx.derived_type_layouts.iterator();
        while (it.next()) |entry| {
            const parent = entry.value_ptr.parent_name orelse continue;
            const matches = std.ascii.eqlIgnoreCase(parent, type_name) or descendants.contains(parent);
            if (!matches) continue;
            if (descendants.contains(entry.key_ptr.*)) continue;
            descendants.put(entry.key_ptr.*, {}) catch return true;
            has_descendant = true;
            changed = true;
        }
    }
    return has_descendant;
}

pub fn emitStmt(
    ctx: *Context,
    builder: anytype,
    stmt: Stmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    const prev_source = ctx.current_source;
    const prev_stmt = ctx.current_stmt;
    ctx.setCurrentStmt(stmt);
    ctx.clearCurrentSource();
    defer if (prev_stmt) |previous| {
        ctx.setCurrentStmt(previous);
    } else {
        ctx.clearCurrentStmt();
    };
    defer ctx.setCurrentSource(prev_source);

    return emitStmtInner(ctx, builder, stmt, next_block, local_label_map) catch |err| {
        if (ctx.current_source) |source| {
            ctx.setDiagnosticFromSource(source, err);
        } else {
            ctx.setDiagnosticFromStmt(stmt, err);
        }
        return err;
    };
}

fn emitStmtInner(
    ctx: *Context,
    builder: anytype,
    stmt: Stmt,
    next_block: []const u8,
    local_label_map: ?*const std.StringHashMap([]const u8),
) EmitError!bool {
    switch (stmt.node) {
        .assignment => |assign| {
            try execution.emitAssignment(ctx, builder, assign);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .pointer_assignment => |assign| {
            try execution.emitPointerAssignment(ctx, builder, assign);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .nullify => |nullify| {
            try execution.emitNullify(ctx, builder, nullify);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .associate_block => |block| {
            if (block.select_rank != null) return error.SelectRankUnsupported;
            return error.AssociateNotLowered;
        },
        .select_type_block => |block| {
            if (!try emitStaticSelectType(ctx, builder, block, next_block)) return error.SelectTypeUnsupported;
            return true;
        },
        .orphan_select_type_clause => return error.OrphanSelectTypeClause,
        .assign_label => |assign| {
            try execution.emitAssignLabel(ctx, builder, assign);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .use_stmt => {
            try brIfNeeded(builder, next_block);
            return true;
        },
        .call => |call| {
            if (execution.callHasAltReturns(call)) {
                try execution.emitCallWithAlternateReturns(ctx, builder, call, next_block, local_label_map);
                return true;
            }
            try execution.emitCall(ctx, builder, call);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .write => |write| {
            const terminated = try io.emitWrite(ctx, builder, write, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .read => |read| {
            const terminated = try io.emitRead(ctx, builder, read, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .open => |open_stmt| {
            const terminated = try io.emitOpen(ctx, builder, open_stmt, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .inquire => |inquire| {
            try io.emitInquire(ctx, builder, inquire);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .close => |close_stmt| {
            const terminated = try io.emitClose(ctx, builder, close_stmt, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .allocate => |allocate| {
            try execution.emitAllocate(ctx, builder, allocate);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .deallocate => |deallocate| {
            try execution.emitDeallocate(ctx, builder, deallocate);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .flush, .wait => return false,
        .rewind => |rewind| {
            const terminated = try io.emitRewind(ctx, builder, rewind, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .backspace => |backspace| {
            const terminated = try io.emitBackspace(ctx, builder, backspace, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .endfile => |endfile| {
            const terminated = try io.emitEndfile(ctx, builder, endfile, next_block, local_label_map);
            if (!terminated) {
                try brIfNeeded(builder, next_block);
            }
            return true;
        },
        .data => |data| {
            try execution.emitData(ctx, builder, data);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .format => {
            try brIfNeeded(builder, next_block);
            return true;
        },
        .arith_if => |arith| {
            try control.emitArithIf(ctx, builder, arith, local_label_map);
            return true;
        },
        .pause => |pause_stmt| {
            try execution.emitPause(ctx, builder, pause_stmt);
            try brIfNeeded(builder, next_block);
            return true;
        },
        .stop => |stop| {
            try execution.emitStop(ctx, builder, stop);
            return true;
        },
        .goto => |gt| {
            const target = cfg.resolveLabel(ctx, local_label_map, gt.label) orelse return error.MissingLabel;
            try builder.br(target);
            return true;
        },
        .computed_goto => |gt| {
            try control.emitComputedGoto(ctx, builder, gt, next_block, local_label_map);
            return true;
        },
        .assigned_goto => |gt| {
            try control.emitAssignedGoto(ctx, builder, gt, next_block, local_label_map);
            return true;
        },
        .do_loop => return error.UnexpectedToken,
        .do_while => return error.UnexpectedToken,
        .do_infinite => return error.UnexpectedToken,
        .ret => |ret| {
            try execution.emitReturnStmt(ctx, builder, ret);
            return true;
        },
        .cont => {
            if (try execution.emitContinuationDirective(ctx, builder, stmt)) {
                try brIfNeeded(builder, next_block);
                return true;
            }
        },
        .entry => {},
        .if_single => |ifs| {
            return control.emitIfSingle(ctx, builder, ifs, next_block, local_label_map, emitStmt);
        },
        .if_block => |ifb| {
            return control.emitIfBlock(ctx, builder, ifb, next_block, local_label_map, emitStmtListRange);
        },
        .where_stmt => |where| {
            return control.emitWhere(ctx, builder, where, next_block, local_label_map, emitStmt);
        },
    }
    try brIfNeeded(builder, next_block);
    return true;
}

/// Reloads allocatable locals whose storage lives in a managed slot. Called when
/// emission crosses a basic-block boundary, where a pointer value produced in the
/// previous block no longer dominates every use.
fn reloadManagedAllocatableLocals(ctx: *Context, builder: anytype) EmitError!void {
    var it = ctx.locals.iterator();
    while (it.next()) |entry| {
        const name = entry.key_ptr.*;
        const sym = ctx.findSymbol(name) orelse continue;
        if (!sym.is_allocatable or sym.storage == .dummy) continue;
        const slot = managed_slots.get(ctx, name) orelse continue;
        const reloaded = try ctx.nextTemp();
        try builder.load(reloaded, .ptr, slot);
        entry.value_ptr.* = .{ .name = reloaded, .ty = .ptr, .is_ptr = true };
    }
}
pub fn emitSequence(ctx: *Context, builder: anytype, block_names: [][]const u8, start_idx: usize, end_idx: usize) EmitError!void {
    var i = start_idx;
    while (i <= end_idx) {
        const stmt = ctx.unit.stmts[i];
        const block_name = block_names[i];
        if (i == start_idx or !std.mem.eql(u8, block_names[i - 1], block_name)) {
            try builder.label(block_name);
            // A managed slot is the allocation's truth across a block boundary: a
            // pointer published inside the previous block cannot be used after the
            // merge, so reload it here.
            try reloadManagedAllocatableLocals(ctx, builder);
        }
        if (try tryEmitLoopForUnit(ctx, builder, stmt, block_names, i, end_idx, .unit_tail_exit, "exit")) |next_i| {
            i = next_i;
            continue;
        }
        const immediate_next = if (i + 1 <= end_idx) block_names[i + 1] else "exit";
        const next_block = if (std.mem.eql(u8, immediate_next, block_name)) "" else immediate_next;
        _ = try emitStmt(ctx, builder, stmt, next_block, null);
        i += 1;
    }
}

pub fn emitSequenceWithEnd(
    ctx: *Context,
    builder: anytype,
    block_names: [][]const u8,
    start_idx: usize,
    end_idx: usize,
    end_next: []const u8,
) EmitError!void {
    var i = start_idx;
    while (i <= end_idx) {
        const stmt = ctx.unit.stmts[i];
        const block_name = block_names[i];
        if (i == start_idx or !std.mem.eql(u8, block_names[i - 1], block_name)) {
            try builder.label(block_name);
            // A managed slot is the allocation's truth across a block boundary: a
            // pointer published inside the previous block cannot be used after the
            // merge, so reload it here.
            try reloadManagedAllocatableLocals(ctx, builder);
        }
        if (try tryEmitLoopForUnit(ctx, builder, stmt, block_names, i, end_idx, .range_end_next, end_next)) |next_i| {
            i = next_i;
            continue;
        }
        const immediate_next = if (i == end_idx) end_next else block_names[i + 1];
        const next_block = if (std.mem.eql(u8, immediate_next, block_name)) "" else immediate_next;
        _ = try emitStmt(ctx, builder, stmt, next_block, null);
        i += 1;
    }
}

pub fn emitStmtListRange(
    ctx: *Context,
    builder: anytype,
    stmts: []Stmt,
    block_names: [][]const u8,
    label_map: *const std.StringHashMap([]const u8),
    label_index: *const std.StringHashMap(usize),
    start_idx: usize,
    end_idx: usize,
    end_next: []const u8,
) EmitError!void {
    var i = start_idx;
    while (i <= end_idx) {
        const stmt = stmts[i];
        const block_name = block_names[i];
        if (i == start_idx or !std.mem.eql(u8, block_names[i - 1], block_name)) {
            try builder.label(block_name);
            // A managed slot is the allocation's truth across a block boundary: a
            // pointer published inside the previous block cannot be used after the
            // merge, so reload it here.
            try reloadManagedAllocatableLocals(ctx, builder);
        }
        if (try tryEmitLoopForList(ctx, builder, stmt, stmts, block_names, label_map, label_index, i, end_idx, end_next)) |next_i| {
            i = next_i;
            continue;
        }
        const immediate_next = if (i == end_idx) end_next else block_names[i + 1];
        const next_block = if (std.mem.eql(u8, immediate_next, block_name)) "" else immediate_next;
        _ = try emitStmt(ctx, builder, stmt, next_block, label_map);
        i += 1;
    }
}
