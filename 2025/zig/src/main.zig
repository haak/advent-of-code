const std = @import("std");
const util = @import("util.zig");
const zig_of_code = @import("zig_of_code");

pub fn main() !void {
    // Prints to stderr, ignoring potential errors.
    std.debug.print("All your {s} are belong to us.\n", .{"codebase"});
    try zig_of_code.bufferedPrint();
}

// fn read_from_file(path: []const u8) ![]u8 {
//     const file = try std.fs.cwd().openFile(path, .{});
//     defer file.close();
//     const file_size = try file.getEndPos();
//     var buffer = std.heap.page_allocator.alloc(u8, @intCast(file_size)) catch return error.OutOfMemory;
//     const read_bytes = try file.readAll(buffer);
//     return buffer[0..read_bytes];
// }

fn day01_part1(input: []const u8) u32 {
    std.debug.print("Input: {s}\n", .{input});
    return 0;
}

test "simple test" {
    const gpa = std.testing.allocator;
    var list: std.ArrayList(i32) = .empty;
    defer list.deinit(gpa); // Try commenting this out and see if zig detects the memory leak!
    try list.append(gpa, 42);
    try std.testing.expectEqual(@as(i32, 42), list.pop());
}

test "fuzz example" {
    const Context = struct {
        fn testOne(context: @This(), input: []const u8) anyerror!void {
            _ = context;
            // Try passing `--fuzz` to `zig build test` and see if it manages to fail this test case!
            try std.testing.expect(!std.mem.eql(u8, "canyoufindme", input));
        }
    };
    try std.testing.fuzz(Context{}, Context.testOne, .{});
}

test "2023-day-01-example" {
    const input =
        \\1abc2
        \\pqr3stu8vwx
        \\a1b2c3d4e5f
        \\treb7uchet
    ;
    try std.testing.expectEqual(@as(u32, 142), day01_part1(input));
}

test "2023-day-01-input" {
    const input = try util.read_from_file("input/2023-day1.txt");
    try std.testing.expectEqual(@as(u32, 0), day01_part1(input));
}
