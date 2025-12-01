const std = @import("std");

// part 1 count how many times are at 0.
// must be simple way to have it rollover at 0.
// could do struct with move left and righbt by number and just check either way

// Dial should start at 50, if left descreases by x, right increases by x, if goes below 0, rollover to 99, if goes above 99, rollover to 0
const Safe = struct {
    dial: i32 = 50,
    count0: i32 = 0,
    count2 : i32 = 0,

    pub fn moveLeft(self: *Safe, x: i32) void {
        self.dial -= x;
        if (self.dial < 0) {
            self.dial += 100;
            self.count2 += 1;
            std.debug.print("Rollover below 0 to {d}\n", .{self.dial});
        }
        if (self.dial == 0) {
            self.count0 += 1;
            self.count2 += 1;
        }
    }

    pub fn moveRight(self: *Safe, x: i32) void {
        self.dial += x;
        if (self.dial >= 100) {
            self.dial -= 100;
            self.count2 += 1;
            std.debug.print("Rollover above 99 to {d}\n", .{self.dial});
            if (self.dial == 0) {
                self.count0 += 1;
                self.count2 += 1;
            }
        }
    }
};
pub fn part1(input: []const u8) i32 {
    // _ = input;
    var safe = Safe{ .dial = 50 };
    // var safe: Safe.new();

    // std.debug.print("Input:\n{any}\n", .{input});

    // for loop through input

    // var it = std.mem.splitAny(u8, "a,b;c", ",;");

    var it = std.mem.tokenizeAny(u8, input, "\n");

    while (it.next()) |line| {
        std.debug.print("Line: {s}\n", .{line});
        if (line.len == 0) continue;
        const direction = line[0];

        const number_text = line[1..];

        const number = std.fmt.parseInt(i32, number_text, 10) catch unreachable;
        const number1 = @mod(number, 100);

        std.debug.print("Direction: {c}, Number: {d}, Number1: {d}\n", .{ direction, number, number1 });
        // const

        // const number = try std.fmt.parseInt(u32, number_text, 10);

        if (direction == 'L') {
            safe.moveLeft(number1);
        } else if (direction == 'R') {
            safe.moveRight(number1);
        } else {
            // invalid direction
            continue;
        }
        std.debug.print("Dial now at: {d}\n", .{safe.dial});
        std.debug.print("Count now at: {d}\n", .{safe.count0});
    }

    return safe.count0;
}

pub fn part2(input: []u8) !i32 {
    std.debug.print("All your codebase are belong to us.\n", .{});
    _ = input;
    return error.Overflow;
}

test "part1 returns foo" {
    const input =
        \\L68
        \\L30
        \\R48
        \\L5
        \\R60
        \\L55
        \\L1
        \\L99
        \\R14
        \\L82
    ;

    const out = part1(input);
    try std.testing.expectEqual(3, out);
}

test "part2 returns 42" {
    var s: [7]u8 = .{ 'i', 'g', 'n', 'o', 'r', 'e', 'd' };
    const slice = s[0..];
    const val = try part2(slice);
    try std.testing.expectEqual(42, val);
}
