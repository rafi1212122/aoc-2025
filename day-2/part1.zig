const std = @import("std");

const input = @embedFile("input.txt");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var invalidIds = try std.ArrayList(usize).initCapacity(allocator, 10000);
    defer invalidIds.deinit(allocator);

    var idRanges = std.mem.splitAny(u8, input, ",");
    while (idRanges.next()) |range| {
        var ids = std.mem.splitScalar(u8, range, '-');
        const idLeft = ids.next() orelse continue;
        const idRight = ids.next() orelse continue;
        const idLeftNum = try std.fmt.parseInt(u64, idLeft, 10);
        const idRightNum = try std.fmt.parseInt(u64, idRight, 10);

        for (idLeftNum..idRightNum) |i| {
            const numStr = std.fmt.allocPrint(std.heap.page_allocator, "{d}", .{i}) catch continue;
            const middle = try std.math.divCeil(usize, numStr.len, 2);
            if (@mod(numStr.len, 2) == 0 and std.mem.eql(u8, numStr[0..middle], numStr[middle..])) {
                try invalidIds.append(allocator, i);
            }

            std.heap.page_allocator.free(numStr);
        }
    }

    var sum: usize = 0;
    for (invalidIds.items) |d| {
        sum += d;
    }

    std.debug.print("Total invalid IDs: {d}\n", .{sum});
}
