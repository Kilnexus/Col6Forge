const std = @import("std");
const builtin = @import("builtin");
const Col6Forge = @import("Col6Forge");
const zig_api = Col6Forge.zig_api;

pub const AtomicOutput = struct {
    atomic_file: std.Io.File.Atomic,

    pub fn init(path: []const u8) !AtomicOutput {
        return .{
            .atomic_file = try std.Io.Dir.cwd().createFileAtomic(
                zig_api.defaultIo(),
                path,
                .{ .replace = true },
            ),
        };
    }

    pub fn deinit(self: *AtomicOutput) void {
        self.atomic_file.deinit(zig_api.defaultIo());
    }

    pub fn file(self: *AtomicOutput) zig_api.File {
        return .{ .raw = self.atomic_file.file };
    }

    pub fn commit(self: *AtomicOutput) !void {
        try self.atomic_file.replace(zig_api.defaultIo());
    }
};

pub const StagedPath = struct {
    allocator: std.mem.Allocator,
    final_path: []const u8,
    temp_path: []const u8,
    committed: bool = false,

    pub fn init(allocator: std.mem.Allocator, final_path: []const u8) !StagedPath {
        const owned_final_path = try allocator.dupe(u8, final_path);
        errdefer allocator.free(owned_final_path);

        var attempt: usize = 0;
        while (attempt < 32) : (attempt += 1) {
            const temp_path = try siblingTempPath(allocator, final_path, zig_api.nowNs(), attempt);
            const file = zig_api.cwd().createFile(temp_path, .{ .exclusive = true }) catch |err| switch (err) {
                error.PathAlreadyExists => {
                    allocator.free(temp_path);
                    continue;
                },
                else => {
                    allocator.free(temp_path);
                    return err;
                },
            };
            file.close();
            // Reserve a unique sibling name, then let the external tool create
            // it so executable outputs receive the toolchain's normal mode bits.
            zig_api.cwd().deleteFile(temp_path) catch |err| {
                allocator.free(temp_path);
                return err;
            };
            return .{
                .allocator = allocator,
                .final_path = owned_final_path,
                .temp_path = temp_path,
            };
        }
        return error.PathAlreadyExists;
    }

    pub fn deinit(self: *StagedPath) void {
        if (!self.committed) zig_api.cwd().deleteFile(self.temp_path) catch {};
        self.allocator.free(self.temp_path);
        self.allocator.free(self.final_path);
        self.* = undefined;
    }

    pub fn path(self: *const StagedPath) []const u8 {
        return self.temp_path;
    }

    pub fn commit(self: *StagedPath) !void {
        try zig_api.cwd().rename(self.temp_path, self.final_path);
        self.committed = true;
    }
};

fn siblingTempPath(
    allocator: std.mem.Allocator,
    final_path: []const u8,
    nonce: i128,
    attempt: usize,
) ![]const u8 {
    const directory = std.fs.path.dirname(final_path) orelse ".";
    const basename = std.fs.path.basename(final_path);
    const extension = std.fs.path.extension(basename);
    const stem = basename[0 .. basename.len - extension.len];
    const temp_basename = try std.fmt.allocPrint(
        allocator,
        ".{s}.col6forge-{x}-{d}{s}",
        .{ stem, nonce, attempt, extension },
    );
    defer allocator.free(temp_basename);
    return std.fs.path.join(allocator, &.{ directory, temp_basename });
}

pub fn findInputOutputCollision(
    allocator: std.mem.Allocator,
    inputs: []const []const u8,
    output_path: []const u8,
) !?[]const u8 {
    for (inputs) |input_path| {
        if (try pathsReferToSameFile(allocator, input_path, output_path)) return input_path;
    }
    return null;
}

pub fn writeCollisionError(file: zig_api.File, input_path: []const u8, output_path: []const u8) !void {
    var buffer: [512]u8 = undefined;
    var writer = file.writer(&buffer);
    try writer.interface.print(
        "error: output path resolves to input file: {s} (-o {s})\n",
        .{ input_path, output_path },
    );
    try writer.interface.flush();
}

fn pathsReferToSameFile(allocator: std.mem.Allocator, lhs: []const u8, rhs: []const u8) !bool {
    const lhs_resolved = try std.fs.path.resolve(allocator, &.{lhs});
    defer allocator.free(lhs_resolved);
    const rhs_resolved = try std.fs.path.resolve(allocator, &.{rhs});
    defer allocator.free(rhs_resolved);
    if (pathsEqual(lhs_resolved, rhs_resolved)) return true;

    const lhs_real = realPathAlloc(allocator, lhs) catch |err| switch (err) {
        error.FileNotFound => return false,
        else => return err,
    };
    defer allocator.free(lhs_real);
    const rhs_real = realPathAlloc(allocator, rhs) catch |err| switch (err) {
        error.FileNotFound => return false,
        else => return err,
    };
    defer allocator.free(rhs_real);
    if (pathsEqual(lhs_real, rhs_real)) return true;

    const io = zig_api.defaultIo();
    const lhs_file = std.Io.Dir.cwd().openFile(io, lhs_real, .{}) catch |err| switch (err) {
        error.FileNotFound => return false,
        else => return err,
    };
    defer lhs_file.close(io);
    const rhs_file = std.Io.Dir.cwd().openFile(io, rhs_real, .{}) catch |err| switch (err) {
        error.FileNotFound => return false,
        else => return err,
    };
    defer rhs_file.close(io);

    if (builtin.os.tag == .windows) {
        const lhs_identity = try windowsFileIdentity(lhs_file);
        const rhs_identity = try windowsFileIdentity(rhs_file);
        return lhs_identity.volume_serial_number == rhs_identity.volume_serial_number and
            lhs_identity.index_number == rhs_identity.index_number;
    }
    if (builtin.os.tag == .linux) {
        const lhs_identity = try linuxFileIdentity(lhs_file);
        const rhs_identity = try linuxFileIdentity(rhs_file);
        return lhs_identity.device_major == rhs_identity.device_major and
            lhs_identity.device_minor == rhs_identity.device_minor and
            lhs_identity.inode == rhs_identity.inode;
    }

    return false;
}

const WindowsFileIdentity = struct {
    volume_serial_number: std.os.windows.ULONG,
    index_number: std.os.windows.LARGE_INTEGER,
};

fn windowsFileIdentity(file: std.Io.File) !WindowsFileIdentity {
    const windows = std.os.windows;
    var io_status: windows.IO_STATUS_BLOCK = undefined;
    var volume_info: windows.FILE.FS_VOLUME_INFORMATION = undefined;
    switch (windows.ntdll.NtQueryVolumeInformationFile(
        file.handle,
        &io_status,
        &volume_info,
        @sizeOf(windows.FILE.FS_VOLUME_INFORMATION),
        .Volume,
    )) {
        .SUCCESS, .BUFFER_OVERFLOW => {},
        else => |status| return windows.unexpectedStatus(status),
    }

    var internal_info: windows.FILE.INTERNAL_INFORMATION = undefined;
    switch (windows.ntdll.NtQueryInformationFile(
        file.handle,
        &io_status,
        &internal_info,
        @sizeOf(windows.FILE.INTERNAL_INFORMATION),
        .Internal,
    )) {
        .SUCCESS => {},
        else => |status| return windows.unexpectedStatus(status),
    }

    return .{
        .volume_serial_number = volume_info.VolumeSerialNumber,
        .index_number = internal_info.IndexNumber,
    };
}

const LinuxFileIdentity = struct {
    device_major: u32,
    device_minor: u32,
    inode: u64,
};

fn linuxFileIdentity(file: std.Io.File) !LinuxFileIdentity {
    const linux = std.os.linux;
    var statx = std.mem.zeroes(linux.Statx);
    while (true) switch (linux.errno(linux.statx(
        file.handle,
        "",
        linux.AT.EMPTY_PATH,
        .{ .INO = true },
        &statx,
    ))) {
        .SUCCESS => break,
        .INTR => continue,
        else => |err| return std.posix.unexpectedErrno(err),
    };
    if (!statx.mask.INO) return error.Unexpected;
    return .{
        .device_major = statx.dev_major,
        .device_minor = statx.dev_minor,
        .inode = statx.ino,
    };
}

fn realPathAlloc(allocator: std.mem.Allocator, path: []const u8) ![:0]u8 {
    return std.Io.Dir.cwd().realPathFileAlloc(zig_api.defaultIo(), path, allocator);
}

fn pathsEqual(lhs: []const u8, rhs: []const u8) bool {
    return if (builtin.os.tag == .windows)
        std.os.windows.eqlIgnoreCaseWtf8(lhs, rhs)
    else
        std.mem.eql(u8, lhs, rhs);
}

const windows_test = struct {
    extern "kernel32" fn CreateHardLinkW(
        new_file_name: std.os.windows.LPCWSTR,
        existing_file_name: std.os.windows.LPCWSTR,
        security_attributes: ?*std.os.windows.SECURITY_ATTRIBUTES,
    ) callconv(.winapi) std.os.windows.BOOL;
};

fn createHardLinkForTest(allocator: std.mem.Allocator, existing_path: []const u8, new_path: []const u8) !void {
    if (builtin.os.tag != .windows) {
        return std.Io.Dir.cwd().hardLink(existing_path, .cwd(), new_path, zig_api.defaultIo(), .{});
    }

    const existing_path_w = try std.unicode.wtf8ToWtf16LeAllocZ(allocator, existing_path);
    defer allocator.free(existing_path_w);
    const new_path_w = try std.unicode.wtf8ToWtf16LeAllocZ(allocator, new_path);
    defer allocator.free(new_path_w);
    if (!windows_test.CreateHardLinkW(new_path_w.ptr, existing_path_w.ptr, null).toBool()) {
        return std.os.windows.unexpectedError(std.os.windows.GetLastError());
    }
}

test "input and output path aliases collide" {
    const allocator = std.testing.allocator;
    const io = zig_api.defaultIo();
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    {
        const source = try tmp.dir.createFile(io, "source.f", .{ .truncate = true });
        defer source.close(io);
        try source.writeStreamingAll(io, "      END\n");
    }

    const source_path = try tmp.dir.realPathFileAlloc(io, "source.f", allocator);
    defer allocator.free(source_path);
    const alias_path = try std.fs.path.join(allocator, &.{ std.fs.path.dirname(source_path).?, ".", "source.f" });
    defer allocator.free(alias_path);
    const inputs = [_][]const u8{source_path};

    try std.testing.expectEqualStrings(
        source_path,
        (try findInputOutputCollision(allocator, &inputs, alias_path)).?,
    );
}

test "input and output hard links collide" {
    if (builtin.os.tag != .windows and builtin.os.tag != .linux) return error.SkipZigTest;
    const allocator = std.testing.allocator;
    const io = zig_api.defaultIo();
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    {
        const source = try tmp.dir.createFile(io, "source.f", .{ .truncate = true });
        defer source.close(io);
        try source.writeStreamingAll(io, "      END\n");
    }

    const source_path = try tmp.dir.realPathFileAlloc(io, "source.f", allocator);
    defer allocator.free(source_path);
    const output_path = try std.fs.path.join(allocator, &.{ std.fs.path.dirname(source_path).?, "output.ll" });
    defer allocator.free(output_path);
    try createHardLinkForTest(allocator, source_path, output_path);
    const inputs = [_][]const u8{source_path};

    try std.testing.expectEqualStrings(
        source_path,
        (try findInputOutputCollision(allocator, &inputs, output_path)).?,
    );
}

test "atomic output preserves the old file until commit" {
    const allocator = std.testing.allocator;
    const io = zig_api.defaultIo();
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    {
        const target = try tmp.dir.createFile(io, "output.ll", .{ .truncate = true });
        defer target.close(io);
        try target.writeStreamingAll(io, "old");
    }
    const output_path = try tmp.dir.realPathFileAlloc(io, "output.ll", allocator);
    defer allocator.free(output_path);

    {
        var output = try AtomicOutput.init(output_path);
        defer output.deinit();
        var file = output.file();
        try file.writeAll("discarded");
    }
    const preserved = try tmp.dir.readFileAlloc(io, "output.ll", allocator, .limited(32));
    defer allocator.free(preserved);
    try std.testing.expectEqualStrings("old", preserved);

    {
        var output = try AtomicOutput.init(output_path);
        defer output.deinit();
        var file = output.file();
        try file.writeAll("new");
        try output.commit();
    }
    const replaced = try tmp.dir.readFileAlloc(io, "output.ll", allocator, .limited(32));
    defer allocator.free(replaced);
    try std.testing.expectEqualStrings("new", replaced);
}

test "staged path preserves the old file until commit" {
    const allocator = std.testing.allocator;
    const io = zig_api.defaultIo();
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    {
        const target = try tmp.dir.createFile(io, "output.obj", .{ .truncate = true });
        defer target.close(io);
        try target.writeStreamingAll(io, "old");
    }
    const output_path = try tmp.dir.realPathFileAlloc(io, "output.obj", allocator);
    defer allocator.free(output_path);

    var staged = try StagedPath.init(allocator, output_path);
    defer staged.deinit();
    try std.testing.expectEqualStrings(".obj", std.fs.path.extension(staged.path()));
    {
        const file = try zig_api.cwd().createFile(staged.path(), .{ .truncate = true });
        defer file.close();
        try file.writeAll("new");
    }
    const preserved = try tmp.dir.readFileAlloc(io, "output.obj", allocator, .limited(32));
    defer allocator.free(preserved);
    try std.testing.expectEqualStrings("old", preserved);

    try staged.commit();
    const replaced = try tmp.dir.readFileAlloc(io, "output.obj", allocator, .limited(32));
    defer allocator.free(replaced);
    try std.testing.expectEqualStrings("new", replaced);
}

test "uncommitted staged path is removed" {
    const allocator = std.testing.allocator;
    const io = zig_api.defaultIo();
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    const output_path = try tmp.dir.realPathFileAlloc(io, ".", allocator);
    defer allocator.free(output_path);
    const final_path = try std.fs.path.join(allocator, &.{ output_path, "output.exe" });
    defer allocator.free(final_path);
    var staged = try StagedPath.init(allocator, final_path);
    const staged_path = try allocator.dupe(u8, staged.path());
    defer allocator.free(staged_path);
    staged.deinit();

    try std.testing.expectError(error.FileNotFound, zig_api.cwd().access(staged_path, .{}));
}
