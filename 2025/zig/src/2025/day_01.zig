const std = @import("std");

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

    pub fn moveLeftBruteForce(self: *Safe, x: i32) void {
        for (0..@intCast(x)) |_| {
            self.dial -= 1;
            if (self.dial < 0) self.dial = 99;
            if (self.dial == 0) self.pass0 += 1;
        }
        if (self.dial == 0) self.count0 += 1;
    }

    pub fn moveRightBruteForce(self: *Safe, x: i32) void {
        for (0..@intCast(x)) |_| {
            self.dial += 1;
            if (self.dial >= 100) self.dial = 0;
            if (self.dial == 0) self.pass0 += 1;
        }
        if (self.dial == 0) self.count0 += 1;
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

fn processInput(input: []const u8, useBruteForce: bool) i32 {
    var safe = Safe{ .dial = 50 };
    var it = std.mem.tokenizeAny(u8, input, "\n");

    while (it.next()) |line| {
        if (line.len == 0) continue;
        const direction = line[0];
        const number_text = line[1..];
        const number = std.fmt.parseInt(i32, number_text, 10) catch unreachable;

        if (direction == 'L') {
            if (useBruteForce) {
                safe.moveLeftBruteForce(number);
            } else {
                safe.moveLeft(number);
            }
        } else if (direction == 'R') {
            if (useBruteForce) {
                safe.moveRightBruteForce(number);
            } else {
                safe.moveRight(number);
            }
        }
    }

    return if (useBruteForce) safe.pass0 else safe.count0;
}

pub fn part1(input: []const u8) i32 {
    return processInput(input, false);
}

pub fn part2(input: []const u8) i32 {
    return processInput(input, true);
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
    const input = std.fs.cwd().readFileAlloc(std.heap.page_allocator, "../input/2025/day01.txt", 1024 * 1024) catch unreachable;
    const out = part1(input);
    try std.testing.expectEqual(6, out);
}
