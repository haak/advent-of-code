const std = @import("std");

pub fn part1(input: []const u8) u64 {
    var count: u32 = 0;
    var total: u64 = 0;

    std.debug.assert(input.len > 0);

    var it = std.mem.tokenizeAny(u8, input, ",");
    while (it.next()) |line| {
        const trimmed_line = std.mem.trim(u8, line, " \t\n\r");
        std.debug.assert(trimmed_line.len > 0);

        var split = std.mem.splitScalar(u8, trimmed_line, '-');
        const start_str = split.first();
        const end_str = split.rest();

        std.debug.assert(start_str.len > 0);
        std.debug.assert(end_str.len > 0);

        const start = std.fmt.parseInt(u64, start_str, 10) catch 0;
        const end = std.fmt.parseInt(u64, end_str, 10) catch 0;

        std.debug.assert(start > 0);
        std.debug.assert(end > 0);

        const min_val = @min(start, end);
        const max_val = @max(start, end);
        std.debug.assert(min_val <= max_val);

        for (min_val..max_val + 1) |num| {
            const numStr = std.fmt.allocPrint(std.heap.page_allocator, "{}", .{num}) catch continue;
            defer std.heap.page_allocator.free(numStr);

            if (isRepeatedNumber(numStr)) {
                count += 1;
                total += num;
            }
        }
    }

    return total;
}

fn isRepeatedNumber(s: []const u8) bool {
    std.debug.assert(s.len > 0);

    if (s.len == 0) return false;
    if (s[0] == '0') return false;
    if (s.len % 2 != 0) return false;

    const mid = s.len / 2;
    std.debug.assert(mid > 0);

    const first_half = s[0..mid];
    const second_half = s[mid..s.len];

    std.debug.assert(first_half.len == second_half.len);

    if (!std.mem.eql(u8, first_half, second_half)) return false;

    for (first_half) |char| {
        std.debug.assert(std.ascii.isDigit(char));
        if (!std.ascii.isDigit(char)) return false;
    }

    return true;
}

fn checkInvalidp2(s: []const u8) bool {
    std.debug.assert(s.len > 0);

    if (s.len == 0) return false;
    if (s[0] == '0') return false;

    var pattern_len: usize = 1;
    while (pattern_len <= s.len / 2) : (pattern_len += 1) {
        std.debug.assert(pattern_len > 0);

        const pattern = s[0..pattern_len];
        std.debug.assert(pattern.len == pattern_len);

        if (s.len % pattern_len != 0) continue;

        var valid = true;
        for (pattern_len..s.len) |i| {
            std.debug.assert(i < s.len);
            std.debug.assert(i % pattern_len < pattern_len);

            if (s[i] != pattern[i % pattern_len]) {
                valid = false;
                break;
            }
        }

        if (valid) return true;
    }

    return false;
}

pub fn part2(input: []const u8) u64 {
    var count: u32 = 0;
    var total: u64 = 0;

    std.debug.assert(input.len > 0);

    var it = std.mem.tokenizeAny(u8, input, ",");
    while (it.next()) |line| {
        const trimmed_line = std.mem.trim(u8, line, " \t\n\r");
        std.debug.assert(trimmed_line.len > 0);

        var split = std.mem.splitScalar(u8, trimmed_line, '-');
        const start_str = split.first();
        const end_str = split.rest();

        std.debug.assert(start_str.len > 0);
        std.debug.assert(end_str.len > 0);

        const start = std.fmt.parseInt(u64, start_str, 10) catch 0;
        const end = std.fmt.parseInt(u64, end_str, 10) catch 0;

        std.debug.assert(start > 0);
        std.debug.assert(end > 0);

        const min_val = @min(start, end);
        const max_val = @max(start, end);
        std.debug.assert(min_val <= max_val);

        for (min_val..max_val + 1) |num| {
            const numStr = std.fmt.allocPrint(std.heap.page_allocator, "{}", .{num}) catch continue;
            defer std.heap.page_allocator.free(numStr);

            if (checkInvalidp2(numStr)) {
                count += 1;
                total += num;
            }
        }
    }

    return total;
}

test "example input for part1" {
    const input =
        \\ 11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124
    ;
    const out = part1(input);
    try std.testing.expectEqual(1227775554, out);
}

test "example input for part2" {
    const input =
        \\ 11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124
    ;
    const out = part2(input);
    try std.testing.expectEqual(4174379265, out);
}

test "isRepeatedNumber with valid patterns" {
    try std.testing.expect(isRepeatedNumber("11"));
    try std.testing.expect(isRepeatedNumber("1212"));
    try std.testing.expect(isRepeatedNumber("123123"));
    try std.testing.expect(isRepeatedNumber("12341234"));
}

test "isRepeatedNumber with invalid patterns" {
    try std.testing.expect(!isRepeatedNumber("123"));
    try std.testing.expect(!isRepeatedNumber("121"));
    try std.testing.expect(!isRepeatedNumber("1234"));
    try std.testing.expect(!isRepeatedNumber("01"));
}

test "checkInvalidp2 with repeating sequences" {
    try std.testing.expect(checkInvalidp2("1111111"));
    try std.testing.expect(checkInvalidp2("1212121212"));
    try std.testing.expect(checkInvalidp2("123123123"));
    try std.testing.expect(checkInvalidp2("12341234"));
}

test "checkInvalidp2 with non-repeating sequences" {
    try std.testing.expect(!checkInvalidp2("123"));
    try std.testing.expect(!checkInvalidp2("1234567"));
    try std.testing.expect(!checkInvalidp2("192837"));
}

test "fuzz isRepeatedNumber" {
    var buf: [16]u8 = undefined;
    var i: u8 = 0;
    while (i < 255) : (i += 1) {
        buf[0] = if (i == 0) '1' else i;
        buf[1] = if (i == 0) '1' else i;
        const slice = buf[0..2];
        _ = isRepeatedNumber(slice);
    }
}

test "fuzz checkInvalidp2" {
    var buf: [32]u8 = undefined;
    var pattern_len: usize = 1;
    while (pattern_len <= 8) : (pattern_len += 1) {
        var j: usize = 0;
        var pos: usize = 0;
        while (j < pattern_len and pos < 32) : (j += 1) {
            buf[pos] = '1' + @as(u8, @truncate(j % 9));
            pos += 1;
        }
        while (pos < 32) : (pos += 1) {
            buf[pos] = buf[pos % pattern_len];
        }
        const slice = buf[0..];
        _ = checkInvalidp2(slice);
    }
}
