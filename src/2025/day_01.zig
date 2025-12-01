const std = @import("std");

// part 1 count how many times are at 0.
// must be simple way to have it rollover at 0.
// could do struct with move left and righbt by number and just check either way

const Safe = struct {
    dial: i32,
};

pub fn part1(input: []const u8) [:0]const u8 {
    _ = input;
    return "foo";
}

pub fn part2(input: []u8) !i32 {
    std.debug.print("All your codebase are belong to us.\n", .{});
    _ = input;
    return error.Overflow;
}

test "part1 returns foo" {
    const out = part1("");
    try std.testing.expectEqualStrings("foo", out);
}

test "part2 returns 42" {
    var s: [7]u8 = .{ 'i', 'g', 'n', 'o', 'r', 'e', 'd' };
    const slice = s[0..];
    const val = try part2(slice);
    try std.testing.expectEqual(42, val);
}
