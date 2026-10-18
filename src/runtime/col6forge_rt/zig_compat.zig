const std = @import("std");

threadlocal var threaded_io_ready: bool = false;
threadlocal var threaded_io: std.Io.Threaded = undefined;

pub fn io() std.Io {
    if (!threaded_io_ready) {
        threaded_io = std.Io.Threaded.init(std.heap.page_allocator, .{});
        threaded_io_ready = true;
    }
    return threaded_io.io();
}

pub const Mutex = struct {
    raw: std.Io.Mutex = .init,

    pub fn lock(self: *Mutex) void {
        self.raw.lockUncancelable(io());
    }

    pub fn unlock(self: *Mutex) void {
        self.raw.unlock(io());
    }
};

pub fn fileExists(path: []const u8) bool {
    std.Io.Dir.cwd().access(io(), path, .{}) catch return false;
    return true;
}

pub fn stdinIsTty() bool {
    return std.Io.File.stdin().isTty(io()) catch false;
}

pub fn stderrIsTty() bool {
    return std.Io.File.stderr().isTty(io()) catch false;
}
