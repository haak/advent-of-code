const std = @import("std");

pub fn part1(input: []const u8) [:0]const u8 {
    _ = input;
    return "foo";
}

pub fn part2(input: []u8) !i32 {
    std.debug.print("All your codebase are belong to us.\n", .{});
    _ = input;
    // return error.Overflow;
    return 42;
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

test "example input for part1" {
    const input =
        \\ 11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124
    ;
    const out = part1(input);
    try std.testing.expectEqualStrings("1227775554", out);
}
