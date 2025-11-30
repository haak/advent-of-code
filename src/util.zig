const std = @import("std");

pub fn read_from_file(path: []const u8) ![]u8 {
    const file = try std.fs.cwd().openFile(path, .{});
    defer file.close();
    const file_size = try file.getEndPos();
    var buffer = std.heap.page_allocator.alloc(u8, @intCast(file_size)) catch return error.OutOfMemory;
    const read_bytes = try file.readAll(buffer);
    return buffer[0..read_bytes];
}
