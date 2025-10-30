// Zig error handling with union enums
const std = @import("std");

// Define a custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    InvalidInput,
    OutOfMemory,
};

// Define a union enum for result type
const Result = union(enum) {
    ok: i32,
    err: MyError,
};

// Function that might fail
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    return Result{ .ok = a / b };
}

// Function that demonstrates error handling
fn processNumbers(x: i32, y: i32) !i32 {
    const result = divide(x, y);
    
    return switch (result) {
        .ok => |value| value,
        .err => |err| {
            std.debug.print("Error occurred: {any}\n", .{err});
            return err;
        },
    };
}

// Alternative approach using Zig's built-in error union type
fn safeDivide(a: i32, b: i32) MyError!i32 {
    if (b == 0) {
        return MyError.InvalidInput;
    }
    return a / b;
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Example 1: Using our custom union enum
    std.debug.print("Example 1: Custom union enum\n", .{});
    const result1 = divide(10, 2);
    switch (result1) {
        .ok => |value| {
            try stdout.print("Result: {d}\n", .{value});
        },
        .err => |err| {
            std.debug.print("Error: {any}\n", .{err});
        },
    }
    
    const result2 = divide(10, 0);
    switch (result2) {
        .ok => |value| {
            try stdout.print("Result: {d}\n", .{value});
        },
        .err => |err| {
            std.debug.print("Error: {any}\n", .{err});
        },
    }
    
    std.debug.print("\nExample 2: Using Zig's built-in error union\n", .{});
    
    // Example 2: Using Zig's built-in error union type
    const result3 = safeDivide(15, 3) catch |err| {
        std.debug.print("Caught error: {any}\n", .{err});
        return;
    };
    try stdout.print("Division result: {d}\n", .{result3});
    
    // This will cause an error
    const result4 = safeDivide(15, 0) catch |err| {
        std.debug.print("Caught error: {any}\n", .{err});
        -1 // Return a default value
    };
    try stdout.print("Division result: {d}\n", .{result4});
    
    // Example 3: Propagating errors with try and catch
    std.debug.print("\nExample 3: Error propagation\n", .{});
    const result5 = processNumbers(20, 4);
    if (result5) |value| {
        try stdout.print("Success: {d}\n", .{value});
    } else |err| {
        std.debug.print("Function returned error: {any}\n", .{err});
    }
    
    const result6 = processNumbers(20, 0);
    if (result6) |value| {
        try stdout.print("Success: {d}\n", .{value});
    } else |err| {
        std.debug.print("Function returned error: {any}\n", .{err});
    }
}

// Test function to demonstrate error handling in tests
test "error handling with union enums" {
    const result = divide(10, 2);
    try std.testing.expect(result == Result{ .ok = 5 });
    
    const error_result = divide(10, 0);
    try std.testing.expect(error_result == Result{ .err = MyError.InvalidInput });
    
    // Test with error union
    const ok_result = safeDivide(10, 2) catch |err| {
        return err;
    };
    try std.testing.expect(ok_result == 5);
    
    const err_result = safeDivide(10, 0);
    try std.testing.expect(err_result == MyError.InvalidInput);
}