const std = @import("std");
const Col6Forge = @import("Col6Forge");
const types = @import("types.zig");
const paths = @import("paths.zig");
const pause_mode_shared = @import("../shared/pause_mode.zig");

pub fn parseArgs(allocator: std.mem.Allocator, args: []const []const u8) !types.ParseArgsOutcome {
    var fortran_inputs: std.ArrayList([]const u8) = .empty;
    var other_inputs: std.ArrayList([]const u8) = .empty;
    var module_search_dirs: std.ArrayList([]const u8) = .empty;
    var forward_args: std.ArrayList([]const u8) = .empty;
    defer {
        fortran_inputs.deinit(allocator);
        other_inputs.deinit(allocator);
        module_search_dirs.deinit(allocator);
        forward_args.deinit(allocator);
    }

    var output_path: ?[]const u8 = null;
    var module_output_dir: ?[]const u8 = null;
    var compile_only = false;
    var bounds_check = false;
    var cray_pointer = false;
    var dialect: Col6Forge.Dialect = .default;
    var pause_mode: Col6Forge.PauseMode = .auto;
    var time_report = false;
    var show_help = false;

    var passthrough = false;
    var i: usize = if (args.len >= 2 and std.mem.eql(u8, args[1], "cc")) 2 else 1;
    while (i < args.len) : (i += 1) {
        const arg = args[i];

        if (passthrough) {
            try forward_args.append(allocator, arg);
            continue;
        }
        if (std.mem.eql(u8, arg, "--")) {
            passthrough = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-h") or std.mem.eql(u8, arg, "--help")) {
            show_help = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-c")) {
            compile_only = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-o")) {
            if (i + 1 >= args.len) return .{ .failure = .missing_output_path };
            i += 1;
            output_path = args[i];
            continue;
        }
        if (std.mem.eql(u8, arg, "-J")) {
            if (i + 1 >= args.len) return .{ .failure = .missing_module_dir };
            i += 1;
            module_output_dir = args[i];
            try module_search_dirs.append(allocator, args[i]);
            continue;
        }
        if (std.mem.startsWith(u8, arg, "-J") and arg.len > 2) {
            const dir = arg[2..];
            module_output_dir = dir;
            try module_search_dirs.append(allocator, dir);
            continue;
        }
        if (std.mem.eql(u8, arg, "-I")) {
            if (i + 1 >= args.len) return .{ .failure = .missing_module_dir };
            i += 1;
            try forward_args.appendSlice(allocator, &.{ "-I", args[i] });
            try module_search_dirs.append(allocator, args[i]);
            continue;
        }
        if (std.mem.startsWith(u8, arg, "-I") and arg.len > 2) {
            try forward_args.append(allocator, arg);
            const dir = if (arg[2] == '=') arg[3..] else arg[2..];
            try module_search_dirs.append(allocator, dir);
            continue;
        }
        if (std.mem.eql(u8, arg, "-fbounds-check")) {
            bounds_check = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-fcray-pointer")) {
            cray_pointer = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-std")) {
            if (i + 1 >= args.len) return .{ .failure = .missing_std };
            const maybe_dialect = parseDialect(args[i + 1]);
            if (maybe_dialect) |resolved| {
                i += 1;
                dialect = resolved;
                continue;
            }
        }
        if (std.mem.startsWith(u8, arg, "-std=")) {
            const value = arg["-std=".len..];
            if (parseDialect(value)) |resolved| {
                dialect = resolved;
                continue;
            }
        }
        if (std.mem.eql(u8, arg, "-fpause-mode")) {
            if (i + 1 >= args.len) return .{ .failure = .missing_pause_mode };
            i += 1;
            pause_mode = pause_mode_shared.parsePauseMode(args[i]) orelse return .{ .failure = .{ .invalid_pause_mode = args[i] } };
            continue;
        }
        if (std.mem.startsWith(u8, arg, "-fpause-mode=")) {
            const value = arg["-fpause-mode=".len..];
            pause_mode = pause_mode_shared.parsePauseMode(value) orelse return .{ .failure = .{ .invalid_pause_mode = value } };
            continue;
        }
        if (std.mem.eql(u8, arg, "-ftime-report") or std.mem.eql(u8, arg, "--time-report")) {
            time_report = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "-emit-llvm")) {
            continue;
        }

        if (arg.len > 0 and arg[0] == '-') {
            try forward_args.append(allocator, arg);
            if (forwardFlagNeedsValue(arg) and !hasInlineFlagValue(arg) and i + 1 < args.len) {
                i += 1;
                try forward_args.append(allocator, args[i]);
            }
            continue;
        }

        if (paths.isFortranSource(arg)) {
            try fortran_inputs.append(allocator, arg);
        } else {
            try other_inputs.append(allocator, arg);
        }
    }

    if (!show_help and fortran_inputs.items.len == 0 and other_inputs.items.len == 0 and forward_args.items.len == 0) {
        return .{ .failure = .missing_input_file };
    }

    const owned_fortran_inputs = try fortran_inputs.toOwnedSlice(allocator);
    errdefer allocator.free(owned_fortran_inputs);
    const owned_other_inputs = try other_inputs.toOwnedSlice(allocator);
    errdefer allocator.free(owned_other_inputs);
    const owned_module_search_dirs = try module_search_dirs.toOwnedSlice(allocator);
    errdefer allocator.free(owned_module_search_dirs);
    const owned_forward_args = try forward_args.toOwnedSlice(allocator);
    errdefer allocator.free(owned_forward_args);

    return .{ .success = .{
        .fortran_inputs = owned_fortran_inputs,
        .other_inputs = owned_other_inputs,
        .module_search_dirs = owned_module_search_dirs,
        .module_output_dir = module_output_dir,
        .output_path = output_path,
        .compile_only = compile_only,
        .bounds_check = bounds_check,
        .cray_pointer = cray_pointer,
        .dialect = dialect,
        .pause_mode = pause_mode,
        .time_report = time_report,
        .show_help = show_help,
        .forward_args = owned_forward_args,
    } };
}

fn parseDialect(value: []const u8) ?Col6Forge.Dialect {
    if (std.ascii.eqlIgnoreCase(value, "default")) return .default;
    if (std.ascii.eqlIgnoreCase(value, "f95")) return .default;
    if (std.ascii.eqlIgnoreCase(value, "f77")) return .f77_legacy;
    if (std.ascii.eqlIgnoreCase(value, "legacy")) return .f77_legacy;
    return null;
}

pub fn forwardFlagNeedsValue(flag: []const u8) bool {
    const flags = [_][]const u8{
        "-I",
        "-L",
        "-F",
        "-D",
        "-U",
        "-std",
        "-x",
        "-target",
        "--target",
        "-mcpu",
        "-mcmodel",
        "--sysroot",
        "-T",
        "--script",
        "--dynamic-linker",
        "--version-script",
        "-rpath",
        "-framework",
        "-needed_framework",
        "-needed_library",
        "-weak_framework",
        "-l",
        "--library",
        "-needed-l",
        "--needed-library",
        "-weak-l",
        "-weak_library",
        "--name",
        "-idirafter",
        "-isystem",
        "-include",
        "--cache-dir",
        "--global-cache-dir",
        "--zig-lib-dir",
        "--libc",
    };
    for (flags) |needle| {
        if (std.mem.eql(u8, flag, needle)) return true;
    }
    return false;
}

pub fn hasInlineFlagValue(flag: []const u8) bool {
    if (std.mem.indexOfScalar(u8, flag, '=')) |_| return true;
    if (std.mem.startsWith(u8, flag, "-I") and flag.len > 2) return true;
    if (std.mem.startsWith(u8, flag, "-L") and flag.len > 2) return true;
    if (std.mem.startsWith(u8, flag, "-F") and flag.len > 2) return true;
    if (std.mem.startsWith(u8, flag, "-D") and flag.len > 2) return true;
    if (std.mem.startsWith(u8, flag, "-U") and flag.len > 2) return true;
    if (std.mem.startsWith(u8, flag, "-l") and flag.len > 2) return true;
    return false;
}

pub fn extractRuntimeBuildConfig(forward_args: []const []const u8) types.RuntimeBuildConfig {
    var cfg: types.RuntimeBuildConfig = .{};
    var i: usize = 0;
    while (i < forward_args.len) : (i += 1) {
        const arg = forward_args[i];
        if (std.mem.eql(u8, arg, "-target") or std.mem.eql(u8, arg, "--target")) {
            if (i + 1 < forward_args.len) {
                i += 1;
                cfg.target = forward_args[i];
            }
            continue;
        }
        if (std.mem.startsWith(u8, arg, "-target=")) {
            cfg.target = arg["-target=".len..];
            continue;
        }
        if (std.mem.startsWith(u8, arg, "--target=")) {
            cfg.target = arg["--target=".len..];
            continue;
        }
        if (std.mem.eql(u8, arg, "-mcpu")) {
            if (i + 1 < forward_args.len) {
                i += 1;
                cfg.cpu = forward_args[i];
            }
            continue;
        }
        if (std.mem.startsWith(u8, arg, "-mcpu=")) {
            cfg.cpu = arg["-mcpu=".len..];
            continue;
        }
        if (std.mem.eql(u8, arg, "-ofmt")) {
            if (i + 1 < forward_args.len) {
                i += 1;
                cfg.ofmt = forward_args[i];
            }
            continue;
        }
        if (std.mem.startsWith(u8, arg, "-ofmt=")) {
            cfg.ofmt = arg["-ofmt=".len..];
            continue;
        }
    }
    return cfg;
}

test "parse cc args supports multi fortran and passthrough" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const outcome = try parseArgs(allocator, &[_][]const u8{
        "col6forge",
        "cc",
        "a.f",
        "b.f90",
        "c.o",
        "-O2",
        "-L",
        "libdir",
    });
    try testing.expect(outcome == .success);

    var parsed = outcome.success;
    defer parsed.deinit(allocator);

    try testing.expectEqual(@as(usize, 2), parsed.fortran_inputs.len);
    try testing.expectEqual(@as(usize, 1), parsed.other_inputs.len);
    try testing.expectEqualStrings("a.f", parsed.fortran_inputs[0]);
    try testing.expectEqualStrings("b.f90", parsed.fortran_inputs[1]);
    try testing.expectEqualStrings("c.o", parsed.other_inputs[0]);
    try testing.expectEqual(@as(usize, 3), parsed.forward_args.len);
    try testing.expectEqualStrings("-O2", parsed.forward_args[0]);
    try testing.expectEqualStrings("-L", parsed.forward_args[1]);
    try testing.expectEqualStrings("libdir", parsed.forward_args[2]);
    try testing.expect(parsed.pause_mode == .auto);
}

test "parse cc args supports direct driver invocation" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const outcome = try parseArgs(allocator, &[_][]const u8{
        "col6forge-cc",
        "a.f",
        "-c",
        "-O2",
    });
    try testing.expect(outcome == .success);

    var parsed = outcome.success;
    defer parsed.deinit(allocator);

    try testing.expectEqual(@as(usize, 1), parsed.fortran_inputs.len);
    try testing.expectEqualStrings("a.f", parsed.fortran_inputs[0]);
    try testing.expect(parsed.compile_only);
    try testing.expectEqual(@as(usize, 1), parsed.forward_args.len);
    try testing.expectEqualStrings("-O2", parsed.forward_args[0]);
    try testing.expect(parsed.pause_mode == .auto);
}

test "parse cc args accepts -fpause-mode" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const outcome = try parseArgs(allocator, &[_][]const u8{
        "col6forge-cc",
        "a.f",
        "-fpause-mode=stop",
    });
    try testing.expect(outcome == .success);

    var parsed = outcome.success;
    defer parsed.deinit(allocator);
    try testing.expect(parsed.pause_mode == .stop);
}

test "parse cc args consumes Fortran -std=f77" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const outcome = try parseArgs(allocator, &[_][]const u8{
        "col6forge",
        "cc",
        "-std=f77",
        "a.f",
    });
    var parsed = outcome.success;
    defer parsed.deinit(allocator);

    try testing.expectEqual(Col6Forge.Dialect.f77_legacy, parsed.dialect);
    try testing.expectEqual(@as(usize, 0), parsed.forward_args.len);
}

test "parse cc args consumes module output and search directories" {
    const testing = std.testing;
    const allocator = testing.allocator;

    const outcome = try parseArgs(allocator, &[_][]const u8{
        "col6forge-cc",
        "provider.f90",
        "-J",
        "mods",
        "-Iinclude",
    });
    try testing.expect(outcome == .success);

    var parsed = outcome.success;
    defer parsed.deinit(allocator);
    try testing.expectEqualStrings("mods", parsed.module_output_dir.?);
    try testing.expectEqual(@as(usize, 2), parsed.module_search_dirs.len);
    try testing.expectEqualStrings("mods", parsed.module_search_dirs[0]);
    try testing.expectEqualStrings("include", parsed.module_search_dirs[1]);
    try testing.expectEqualSlices([]const u8, &.{"-Iinclude"}, parsed.forward_args);
}

fn parseArgsAllocationCheck(allocator: std.mem.Allocator) !void {
    const outcome = try parseArgs(allocator, &.{
        "col6forge-cc",
        "provider.f90",
        "support.o",
        "-Jmods",
        "-Iinclude",
        "-O2",
    });
    if (outcome != .success) return error.TestUnexpectedResult;
    var parsed = outcome.success;
    defer parsed.deinit(allocator);
}

test "parse cc args propagates allocation failures" {
    try std.testing.checkAllAllocationFailures(std.testing.allocator, parseArgsAllocationCheck, .{});
}
