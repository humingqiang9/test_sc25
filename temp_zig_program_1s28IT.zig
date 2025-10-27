const std = @import("std");

// This is a simple function that demonstrates basic Zig syntax
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    const result = add(5, 7);
    try stdout.print("5 + 7 = {d}\n", .{result});
    
    try stdout.print("This is a randomly named Zig file.\n", .{});
}