const std = @import("std");

const input = @embedFile("input.txt");

pub fn main() !void {
    var dial: i32 = 50;
    var password: i32 = 0;

    var lines = std.mem.splitAny(u8, input, "\r\n");
    // tired of this..., sorry for the dirty solution
    while (lines.next()) |line| {
        if (line.len == 0) continue;
        const rotate = try std.fmt.parseInt(i32, line[1..], 10);
        switch (line[0]) {
            'R' => {
                var n: i32 = rotate;
                while (n > 0) : (n -= 1) {
                    dial += 1;
                    if (dial == 100) {
                        password += 1;
                        dial = 0;
                    }
                }
            },
            'L' => {
                var n: i32 = rotate;
                while (n > 0) : (n -= 1) {
                    dial -= 1;
                    if (dial == 0)
                        password += 1;
                    if (dial == -1)
                        dial = 99;
                }
            },
            else => {},
        }

        if (dial > 99 or dial < 0) {
            std.debug.print("Something went wrong! Dial: {}\n", .{dial});
        }
    }

    std.debug.print("Password: {}\n", .{password});
}
