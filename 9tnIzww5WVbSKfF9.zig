// Zig error handling using union enums
const std = @import("std");

// Define a custom error set
const MyError = error{
    FileNotFound,
    InvalidData,
    OutOfMemory,
};

// Define a union enum for result type
const Result = union(enum) {
    value: i32,
    err: MyError,
};

// Function that might return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidData };
    }
    return Result{ .value = a / b };
}

// Another function that demonstrates error handling
fn processData(input: i32) Result {
    if (input < 0) {
        return Result{ .err = MyError.InvalidData };
    }
    
    // Simulate a possible error condition
    if (input > 1000) {
        return Result{ .err = MyError.OutOfMemory };
    }
    
    return Result{ .value = input * 2 };
}

pub fn main() void {
    const stdout = std.io.getStdOut().writer();
    
    // Test the divide function
    const result1 = divide(10, 2);
    switch (result1) {
        .value => |val| {
            stdout.print("Division result: {d}\n", .{val}) catch return;
        },
        .err => |err| {
            stdout.print("Division error: {any}\n", .{err});
        },
    }
    
    // Test division by zero
    const result2 = divide(10, 0);
    switch (result2) {
        .value => |val| {
            stdout.print("Division result: {d}\n", .{val}) catch return;
        },
        .err => |err| {
            stdout.print("Division error: {any}\n", .{err});
        },
    }
    
    // Test the processData function
    const result3 = processData(50);
    switch (result3) {
        .value => |val| {
            stdout.print("Process result: {d}\n", .{val}) catch return;
        },
        .err => |err| {
            stdout.print("Process error: {any}\n", .{err});
        },
    }
    
    // Test with negative input
    const result4 = processData(-5);
    switch (result4) {
        .value => |val| {
            stdout.print("Process result: {d}\n", .{val}) catch return;
        },
        .err => |err| {
            stdout.print("Process error: {any}\n", .{err});
        },
    }
    
    // Test with large input
    const result5 = processData(1500);
    switch (result5) {
        .value => |val| {
            stdout.print("Process result: {d}\n", .{val}) catch return;
        },
        .err => |err| {
            stdout.print("Process error: {any}\n", .{err});
        },
    }
    
    // Using if/else pattern with optional types as another error handling approach
    const safeDivide = struct {
        fn calculate(a: f32, b: f32) ?f32 {
            if (b == 0) return null;
            return a / b;
        }
    }.calculate;
    
    if (safeDivide(10.0, 3.0)) |result| {
        stdout.print("Safe division result: {d}\n", .{result}) catch return;
    } else |_| {
        stdout.print("Safe division failed\n", .{}) catch return;
    }
    
    if (safeDivide(10.0, 0.0)) |result| {
        stdout.print("Safe division result: {d}\n", .{result}) catch return;
    } else |_| {
        stdout.print("Safe division failed\n", .{}) catch return;
    }
}