const std = @import("std");

const input = @embedFile("input.txt");

pub fn main() !void {
    var sum: usize = 0;
    var lines = std.mem.splitAny(u8, input, "\r\n");
    while (lines.next()) |line| {
        if (line.len == 0) continue;
        const lIndex = std.mem.indexOfMax(u8, line[0..(line.len - 1)]);
        const rIndex = std.mem.max(u8, line[(lIndex + 1)..]);
        const joltStr = [2]u8{ line[lIndex], rIndex };
        const jolt = try std.fmt.parseInt(u8, joltStr[0..], 10);
        sum += jolt;
    }

    std.debug.print("Total joltage: {d}\n", .{sum});
}
