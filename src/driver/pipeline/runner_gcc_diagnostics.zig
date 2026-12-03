// GCC directive diagnostics driven from !GCC$ attribute lines: weak symbol
// placement and calling-convention compatibility. Extracted from runner.zig to
// keep that file inside the architecture line budget; the function bodies are
// unchanged.
const std = @import("std");
const diag = @import("../../common/diagnostic.zig");
const catalog = @import("../../common/error_catalog.zig");
const runner = @import("runner.zig");

const freeFormCodePart = runner.freeFormCodePart;
const startsWithWordIgnoreCase = runner.startsWithWordIgnoreCase;

const WeakScopeKind = enum { program, module, procedure, other };

const WeakScope = struct {
    kind: WeakScopeKind,
    name: []const u8,
    header_line: usize,
    header_text: []const u8,
    args_text: []const u8,
    has_contains: bool = false,
    parent_index: ?usize = null,
};

pub fn diagnoseGccWeakAttributes(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    var scopes = std.array_list.Managed(WeakScope).init(std.heap.page_allocator);
    defer scopes.deinit();
    var pending_weak = std.array_list.Managed(WeakName).init(std.heap.page_allocator);
    defer pending_weak.deinit();
    var seen_decls = std.array_list.Managed(WeakName).init(std.heap.page_allocator);
    defer seen_decls.deinit();
    var reported = false;
    var lines = std.mem.splitScalar(u8, contents, '\n');
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const trimmed_all = std.mem.trim(u8, raw_line, " \t\r");
        if (trimmed_all.len == 0) continue;
        if (std.mem.startsWith(u8, trimmed_all, "!GCC$")) {
            const after = std.mem.trim(u8, trimmed_all["!GCC$".len..], " \t");
            if (!startsWithWordIgnoreCase(after, "attributes")) continue;
            const rest = std.mem.trim(u8, after["attributes".len..], " \t");
            if (!startsWithWordIgnoreCase(rest, "weak")) continue;
            const names_text = std.mem.trim(u8, rest["weak".len..], " \t");
            const names = if (std.mem.startsWith(u8, names_text, "::"))
                std.mem.trim(u8, names_text[2..], " \t")
            else
                names_text;
            var it = std.mem.splitScalar(u8, names, ',');
            while (it.next()) |raw_name| {
                const name = std.mem.trim(u8, raw_name, " \t");
                if (name.len == 0) continue;
                if (rejectWeakName(scopes.items, name)) |message_info| {
                    const message = weakNamedMessage("weak declaration of '{s}' must be public", name);
                    diag_bag.add(input_path, message_info.line, 1, catalog.parser.unexpected_token.code, message, message_info.text);
                    reported = true;
                    continue;
                }
                if (weakIsDummyArgument(scopes.items, name)) |scope_info| {
                    const message = weakNamedMessage("Symbol '{s}' has the WEAK attribute but is a dummy argument", name);
                    diag_bag.add(input_path, scope_info.line, 1, catalog.parser.unexpected_token.code, message, scope_info.text);
                    reported = true;
                    continue;
                }
                var matched_decl = false;
                var scan_index = seen_decls.items.len;
                while (scan_index > 0) {
                    scan_index -= 1;
                    const seen = seen_decls.items[scan_index];
                    if (!nameInListText(seen.name, name)) continue;
                    const message = weakNamedMessage("Symbol '{s}' has the WEAK attribute but is a local variable", name);
                    diag_bag.add(input_path, seen.line, 1, catalog.parser.unexpected_token.code, message, seen.name);
                    reported = true;
                    matched_decl = true;
                    break;
                }
                if (!matched_decl) pending_weak.append(.{ .name = name, .line = line_no }) catch {};
            }
            continue;
        }
        const code = std.mem.trim(u8, freeFormCodePart(raw_line).code, " \t");
        if (code.len == 0) continue;
        var lower_buf: [128]u8 = undefined;
        const code_lower = toLowerAscii(code, &lower_buf);
        if (std.mem.startsWith(u8, code_lower, "contains")) {
            if (scopes.items.len != 0) scopes.items[scopes.items.len - 1].has_contains = true;
            continue;
        }
        if (std.mem.startsWith(u8, code_lower, "end")) {
            const tail = std.mem.trim(u8, code_lower["end".len..], " \t");
            if (tail.len == 0 or std.mem.startsWith(u8, tail, "program") or std.mem.startsWith(u8, tail, "module") or
                std.mem.startsWith(u8, tail, "subroutine") or std.mem.startsWith(u8, tail, "function") or
                std.mem.startsWith(u8, tail, "interface") or std.mem.eql(u8, tail, "procedure"))
            {
                if (scopes.items.len != 0) _ = scopes.pop();
                continue;
            }
        }
        if (std.mem.startsWith(u8, code_lower, "interface")) {
            var scope = WeakScope{ .kind = .other, .name = "", .header_line = line_no, .header_text = code, .args_text = "" };
            scope.parent_index = if (scopes.items.len != 0) scopes.items.len - 1 else null;
            scopes.append(scope) catch {};
            continue;
        }
        const header_kind: ?WeakScopeKind = if (startsWithWordIgnoreCase(code, "program"))
            .program
        else if (startsWithWordIgnoreCase(code, "module") and !startsWithWordIgnoreCase(std.mem.trim(u8, code["module".len..], " \t"), "procedure") and !startsWithWordIgnoreCase(std.mem.trim(u8, code["module".len..], " \t"), "function") and !startsWithWordIgnoreCase(std.mem.trim(u8, code["module".len..], " \t"), "subroutine"))
            .module
        else if (findWordIgnoreCase(code, "subroutine") != null or findWordIgnoreCase(code, "function") != null)
            .procedure
        else
            null;
        if (scopes.items.len != 0 and scopes.items[scopes.items.len - 1].kind == .procedure) {
            if (std.mem.indexOf(u8, code, "::")) |colon| {
                const declared = std.mem.trim(u8, code[colon + 2 ..], " \t");
                seen_decls.append(.{ .name = declared, .line = line_no }) catch {};
                var pending_index: usize = 0;
                while (pending_index < pending_weak.items.len) {
                    const pending = pending_weak.items[pending_index];
                    if (nameInListText(declared, pending.name)) {
                        const message = weakNamedMessage("Symbol '{s}' has the WEAK attribute but is a local variable", pending.name);
                        diag_bag.add(input_path, line_no, 1, catalog.parser.unexpected_token.code, message, code);
                        reported = true;
                        _ = pending_weak.swapRemove(pending_index);
                        continue;
                    }
                    pending_index += 1;
                }
            }
        }
        const kind = header_kind orelse continue;
        const keyword = switch (kind) {
            .program => "program",
            .module => "module",
            else => if (findWordIgnoreCase(code, "subroutine") != null) "subroutine" else "function",
        };
        const keyword_index = (findWordIgnoreCase(code, keyword) orelse continue);
        const after_keyword = std.mem.trim(u8, code[keyword_index + keyword.len ..], " \t");
        const name_end = std.mem.indexOfAny(u8, after_keyword, " \t(") orelse after_keyword.len;
        const name = after_keyword[0..name_end];
        var scope = WeakScope{ .kind = kind, .name = name, .header_line = line_no, .header_text = code, .args_text = "" };
        if (std.mem.indexOfScalar(u8, after_keyword, '(')) |paren| {
            if (std.mem.indexOfScalarPos(u8, after_keyword, paren, ')')) |close| {
                scope.args_text = after_keyword[paren + 1 .. close];
            }
        }
        scope.parent_index = if (scopes.items.len != 0) scopes.items.len - 1 else null;
        scopes.append(scope) catch {};
    }
    return reported;
}

const WeakDiagnostic = struct { line: usize, message: []const u8, text: []const u8 };
const WeakName = struct { name: []const u8, line: usize };

fn weakNamedMessage(comptime format: []const u8, name: []const u8) []const u8 {
    return std.fmt.allocPrint(std.heap.page_allocator, format, .{name}) catch format;
}

fn rejectWeakName(scopes: []const WeakScope, name: []const u8) ?WeakDiagnostic {
    for (scopes) |scope| {
        if (scope.kind != .program and scope.kind != .procedure) continue;
        if (!std.ascii.eqlIgnoreCase(scope.name, name)) continue;
        if (scope.kind == .procedure) {
            const parent = scope.parent_index orelse return null;
            const parent_scope = scopes[parent];
            if (parent_scope.kind != .module) {
                if (parent_scope.kind == .program) {
                    return .{ .line = scope.header_line, .message = "weak declaration must be public", .text = scope.header_text };
                }
                if (parent_scope.kind == .other) return null;
                return .{ .line = scope.header_line, .message = "weak declaration must be public", .text = scope.header_text };
            }
            return null;
        }
        return .{ .line = scope.header_line, .message = "weak declaration must be public", .text = scope.header_text };
    }
    return null;
}

fn weakIsDummyArgument(scopes: []const WeakScope, name: []const u8) ?WeakDiagnostic {
    for (scopes) |scope| {
        if (scope.kind != .procedure) continue;
        if (nameInListText(scope.args_text, name)) {
            return .{ .line = scope.header_line, .message = "", .text = scope.header_text };
        }
    }
    return null;
}

fn nameInListText(list_text: []const u8, name: []const u8) bool {
    var it = std.mem.splitScalar(u8, list_text, ',');
    while (it.next()) |raw| {
        const item = std.mem.trim(u8, raw, " \t");
        const cleaned = if (std.mem.indexOfScalar(u8, item, '*')) |star| std.mem.trim(u8, item[star + 1 ..], " \t") else item;
        if (std.ascii.eqlIgnoreCase(cleaned, name)) return true;
    }
    return false;
}

fn findWordIgnoreCase(code: []const u8, word: []const u8) ?usize {
    var i: usize = 0;
    while (i + word.len <= code.len) : (i += 1) {
        if (!std.ascii.eqlIgnoreCase(code[i .. i + word.len], word)) continue;
        const before_ok = i == 0 or !(std.ascii.isAlphanumeric(code[i - 1]) or code[i - 1] == '_');
        const after = i + word.len;
        const after_ok = after >= code.len or !(std.ascii.isAlphanumeric(code[after]) or code[after] == '_');
        if (before_ok and after_ok) return i;
    }
    return null;
}

fn toLowerAscii(text: []const u8, buffer: *[128]u8) []const u8 {
    const len = @min(text.len, buffer.len);
    for (0..len) |i| buffer[i] = std.ascii.toLower(text[i]);
    return buffer[0..len];
}

const CallingConvention = enum { default, cdecl, stdcall, fastcall };

const ConventionEntry = struct {
    name: []const u8,
    convention: CallingConvention,
};

fn conventionFromWord(word: []const u8) ?CallingConvention {
    const trimmed = std.mem.trim(u8, word, " \t,");
    if (std.ascii.eqlIgnoreCase(trimmed, "cdecl")) return .cdecl;
    if (std.ascii.eqlIgnoreCase(trimmed, "stdcall")) return .stdcall;
    if (std.ascii.eqlIgnoreCase(trimmed, "fastcall")) return .fastcall;
    return null;
}

fn conventionName(convention: CallingConvention) []const u8 {
    return switch (convention) {
        .default => "default",
        .cdecl => "cdecl",
        .stdcall => "stdcall",
        .fastcall => "fastcall",
    };
}

pub fn diagnoseGccCallingConventions(
    input_path: []const u8,
    contents: []const u8,
    diag_bag: *diag.Bag,
) bool {
    const allocator = std.heap.page_allocator;
    var entries = std.array_list.Managed(ConventionEntry).init(allocator);
    defer entries.deinit();
    var proc_pointer_names = std.array_list.Managed([]const u8).init(allocator);
    defer proc_pointer_names.deinit();
    var reported = false;

    var collect_lines = std.mem.splitScalar(u8, contents, '\n');
    var collect_line_no: usize = 0;
    while (collect_lines.next()) |raw_line| {
        collect_line_no += 1;
        const trimmed_all = std.mem.trim(u8, raw_line, " \t\r");
        if (trimmed_all.len == 0) continue;
        const code = std.mem.trim(u8, freeFormCodePart(raw_line).code, " \t");
        if (std.mem.startsWith(u8, trimmed_all, "!") and !std.mem.startsWith(u8, trimmed_all, "!GCC$") and !std.mem.startsWith(u8, trimmed_all, "!gcc$")) {
            continue;
        }
        if (std.mem.startsWith(u8, trimmed_all, "!GCC$") or std.mem.startsWith(u8, trimmed_all, "!gcc$")) {
            const after = std.mem.trim(u8, trimmed_all[5..], " \t");
            if (!startsWithWordIgnoreCase(after, "attributes")) continue;
            const rest = std.mem.trim(u8, after["attributes".len..], " \t");
            const separator = std.mem.indexOf(u8, rest, "::") orelse continue;
            const conventions_text = rest[0..separator];
            const names_text = std.mem.trim(u8, rest[separator + 2 ..], " \t");
            var conventions = std.array_list.Managed(CallingConvention).init(allocator);
            defer conventions.deinit();
            var conv_it = std.mem.splitScalar(u8, conventions_text, ',');
            while (conv_it.next()) |word| {
                const convention = conventionFromWord(word) orelse continue;
                conventions.append(convention) catch {};
            }
            if (conventions.items.len == 0) continue;
            var names_it = std.mem.splitScalar(u8, names_text, ',');
            while (names_it.next()) |raw_name| {
                const name = std.mem.trim(u8, raw_name, " \t");
                if (name.len == 0) continue;
                var existing_index: ?usize = null;
                for (entries.items, 0..) |entry, index| {
                    if (std.ascii.eqlIgnoreCase(entry.name, name)) {
                        existing_index = index;
                        break;
                    }
                }
                if (existing_index) |index| {
                    const existing = entries.items[index];
                    if (conventions.items[0] != existing.convention) {
                        const message = std.fmt.allocPrint(
                            allocator,
                            "{s} and {s} attributes are not compatible",
                            .{ conventionName(existing.convention), conventionName(conventions.items[0]) },
                        ) catch "calling convention attributes are not compatible";
                        diag_bag.add(input_path, collect_line_no, 1, catalog.parser.unexpected_token.code, message, trimmed_all);
                        reported = true;
                    }
                    continue;
                }
                entries.append(.{ .name = name, .convention = conventions.items[0] }) catch {};
            }
            continue;
        }
        if (code.len == 0) continue;
        if (std.mem.indexOf(u8, code, "::")) |colon| {
            const prefix = code[0..colon];
            if (startsWithWordIgnoreCase(prefix, "procedure") or findWordIgnoreCase(prefix, "procedure") != null) {
                const declared = std.mem.trim(u8, code[colon + 2 ..], " \t");
                var names_it = std.mem.splitScalar(u8, declared, ',');
                while (names_it.next()) |raw_name| {
                    const name = std.mem.trim(u8, raw_name, " \t");
                    if (name.len == 0) continue;
                    proc_pointer_names.append(name) catch {};
                }
            }
        }
    }

    var lines = std.mem.splitScalar(u8, contents, '\n');
    var line_no: usize = 0;
    while (lines.next()) |raw_line| {
        line_no += 1;
        const code = std.mem.trim(u8, freeFormCodePart(raw_line).code, " \t");
        if (code.len == 0) continue;
        if (std.mem.startsWith(u8, code, "!")) continue;
        const arrow = std.mem.indexOf(u8, code, "=>") orelse continue;
        const lhs_text = std.mem.trim(u8, code[0..arrow], " \t");
        const rhs_text = std.mem.trim(u8, code[arrow + 2 ..], " \t");
        const lhs = lastWordOf(lhs_text) orelse continue;
        const rhs = firstWordOf(rhs_text) orelse continue;
        const lhs_convention = lookupConvention(entries.items, proc_pointer_names.items, lhs) orelse continue;
        const rhs_convention = lookupConvention(entries.items, proc_pointer_names.items, rhs) orelse continue;
        if (lhs_convention == rhs_convention) continue;
        diag_bag.add(input_path, line_no, 1, catalog.parser.unexpected_token.code, "mismatch in the calling convention", code);
        reported = true;
    }
    return reported;
}

fn lookupConvention(entries: []const ConventionEntry, proc_pointer_names: []const []const u8, name: []const u8) ?CallingConvention {
    for (entries) |entry| {
        if (std.ascii.eqlIgnoreCase(entry.name, name)) return entry.convention;
    }
    for (proc_pointer_names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) return .default;
    }
    return .default;
}

fn lastWordOf(text: []const u8) ?[]const u8 {
    var end = text.len;
    while (end > 0 and (text[end - 1] == ' ' or text[end - 1] == '\t')) : (end -= 1) {}
    var start = end;
    while (start > 0 and (std.ascii.isAlphanumeric(text[start - 1]) or text[start - 1] == '_')) : (start -= 1) {}
    if (start == end) return null;
    return text[start..end];
}

fn firstWordOf(text: []const u8) ?[]const u8 {
    var start: usize = 0;
    while (start < text.len and (text[start] == ' ' or text[start] == '\t')) : (start += 1) {}
    var end = start;
    while (end < text.len and (std.ascii.isAlphanumeric(text[end]) or text[end] == '_')) : (end += 1) {}
    if (start == end) return null;
    return text[start..end];
}

pub fn hasUnterminatedCharacterConstant(code: []const u8) bool {
    var quote: u8 = 0;
    var idx: usize = 0;
    while (idx < code.len) : (idx += 1) {
        const ch = code[idx];
        if (quote == 0) {
            if (ch == '\'' or ch == '"') quote = ch;
            continue;
        }
        if (ch != quote) continue;
        if (idx + 1 < code.len and code[idx + 1] == quote) {
            idx += 1;
            continue;
        }
        quote = 0;
    }
    return quote != 0;
}
