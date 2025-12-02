const std = @import("std");
const assert = std.debug.assert;

// part 1 count how many times are at 0.
// must be simple way to have it rollover at 0.
// could do struct with move left and righbt by number and just check either way

// Dial should start at 50, if left descreases by x, right increases by x, if goes below 0, rollover to 99, if goes above 99, rollover to 0
const Safe = struct {
    dial: i32 = 50,
    count0: i32 = 0,
    pass0: i32 = 0,

    pub fn moveLeft(self: *Safe, x: i32) void {
        const old: i32 = self.dial;
        const k0: i32 = if (old == 0) 100 else old;
        var passes: i32 = 0;
        if (x >= k0) {
            passes = @divTrunc(x - k0, 100) + 1;
        }
        self.pass0 += passes;

        var newd: i32 = old - x;
        newd = @rem(newd, 100);
        if (newd < 0) newd += 100;
        self.dial = newd;

        if (self.dial == 0) {
            self.count0 += 1;
        }
    }

    pub fn stupidLeft(self: *Safe, x: i32) void {
        std.debug.print("Stupid left by {d}\n", .{x});
        var loop: i32 = 0;
        for (0..@intCast(x)) |_| {
            loop += 1;
            self.dial -= 1;
            if (self.dial < 0) self.dial = 99;
            if (self.dial == 0) self.pass0 += 1;
            std.debug.print("Dial after left: {d}\n", .{self.dial});
        }
        assert(loop == x);
        if (self.dial == 0) self.count0 += 1;
        std.debug.print("Finished stupid left loop of {d}\n", .{loop});
    }

    pub fn stupidRight(self: *Safe, x: i32) void {
        std.debug.print("Stupid right by {d}\n", .{x});
        var loop: i32 = 0;
        for (0..@intCast(x)) |_| {
            loop += 1;
            self.dial += 1;
            if (self.dial >= 100) self.dial = 0;
            if (self.dial == 0) self.pass0 += 1;
            std.debug.print("Dial after right: {d}\n", .{self.dial});
        }
        assert(loop == x);
        if (self.dial == 0) self.count0 += 1;
        std.debug.print("Finished stupid right loop of {d}\n", .{loop});
    }

    pub fn moveRight(self: *Safe, x: i32) void {
        const old: i32 = self.dial;
        const k0: i32 = if (old == 0) 100 else 100 - old;
        var passes: i32 = 0;
        if (x >= k0) {
            passes = @divTrunc(x - k0, 100) + 1;
        }
        self.pass0 += passes;

        var newd: i32 = old + x;
        newd = @rem(newd, 100);
        if (newd < 0) newd += 100;
        self.dial = newd;

        if (self.dial == 0) {
            self.count0 += 1;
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

        // std.debug.print("Direction: {c}, Number: {d}, Number1: {d}\n", .{ direction, number, number1 });
        // const

        // const number = try std.fmt.parseInt(u32, number_text, 10);

        if (direction == 'L') {
            safe.moveLeft(number);
        } else if (direction == 'R') {
            safe.moveRight(number);
        } else {
            // invalid direction
            continue;
        }
        std.debug.print("Dial now at: {d}\n", .{safe.dial});
        std.debug.print("Count now at: {d}\n", .{safe.count0});
    }

    return safe.count0;
}

pub fn part2(input: []const u8) i32 {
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

        // std.debug.print("Direction: {c}, Number: {d}, Number1: {d}\n", .{ direction, number, number1 });
        // const

        // const number = try std.fmt.parseInt(u32, number_text, 10);

        if (direction == 'L') {
            safe.stupidLeft(number);
        } else if (direction == 'R') {
            safe.stupidRight(number);
        } else {
            // invalid direction
            continue;
        }
        std.debug.print("Dial now at: {d}\n", .{safe.dial});
        std.debug.print("Pass now at: {d}\n", .{safe.pass0});
    }

    return safe.pass0;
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

    const out = part2(input);
    try std.testing.expectEqual(6, out);
}

test "part1 returns 6" {
    // read input from ../input/2025/day01.txt

    const input = std.fs.cwd().readFileAlloc(std.heap.page_allocator, "../input/2025/day01.txt", 1024 * 1024) catch unreachable;
    const out = part1(input);
    try std.testing.expectEqual(6, out);
}
