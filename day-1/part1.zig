const std = @import("std");

const input = @embedFile("input.txt");

pub fn main() !void {
    var dial: i32 = 50;
    var password: i32 = 0;

    var lines = std.mem.splitAny(u8, input, "\r\n");
    while (lines.next()) |line| {
        if (line.len == 0) continue;
        const rotate = try std.fmt.parseInt(i32, line[1..], 10);
        switch (line[0]) {
            'R' => {
                dial += rotate;
                dial = @mod(dial, 100);
            },
            'L' => {
                dial -= rotate;
                dial = @mod(dial, 100);
            },
            else => {},
        }

        if (dial == 0)
            password += 1;
    }

    std.debug.print("Password: {}\n", .{password});
}
