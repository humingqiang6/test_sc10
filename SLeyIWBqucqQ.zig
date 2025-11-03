// Zig error handling with union enums

// Define a custom error set
const MyErrors = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define a union type that can hold either an error or a success value
const Result = union(enum) {
    ok: i32,      // Success case with a value
    err: MyErrors, // Error case
};

// Function that demonstrates error handling with union enums
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyErrors.InvalidInput };
    }
    
    return Result{ .ok = a / b };
}

// Another function that can fail
fn processNumber(x: i32) Result {
    if (x < 0) {
        return Result{ .err = MyErrors.InvalidInput };
    }
    
    if (x > 1000) {
        return Result{ .err = MyErrors.OutOfMemory }; // Just as an example
    }
    
    return Result{ .ok = x * 2 };
}

// Function showing how to handle union results
fn handleResult(result: Result) void {
    // Pattern matching with switch statement
    switch (result) {
        .ok => |value| {
            std.debug.print("Success! Result: {d}\n", .{value});
        },
        .err => |err| {
            std.debug.print("Error occurred: {any}\n", .{err});
        },
    }
}

const std = @import("std");

pub fn main() void {
    std.debug.print("Zig Error Handling with Union Enums\n", .{});
    std.debug.print("========================\n", .{});
    
    // Test division function
    var result1 = divide(10, 2);
    handleResult(result1);  // Should print success
    
    var result2 = divide(10, 0);
    handleResult(result2);  // Should print error
    
    // Test processing function
    var result3 = processNumber(50);
    handleResult(result3);  // Should print success
    
    var result4 = processNumber(-5);
    handleResult(result4);  // Should print error
    
    // Demonstrating try operator with error unions
    std.debug.print("\nUsing error unions with try operator:\n", .{});
    
    // Error union type: MyErrors!i32 means either MyErrors or i32
    const ErrorResult = MyErrors!i32;
    
    // Function that returns an error union
    const processWithErrorUnion = struct {
        fn process(x: i32) ErrorResult {
            if (x == 42) return MyErrors.PermissionDenied;
            if (x < 0) return MyErrors.InvalidInput;
            return x * 3;
        }
    }.process;
    
    // Using the try operator to propagate errors
    var test_values = [_]i32{ 10, -1, 42, 5 };
    
    for (test_values) |val| {
        std.debug.print("\nProcessing {d}: ", .{val});
        var processed = processWithErrorUnion(val) catch |err| {
            std.debug.print("Caught error: {any}\n", .{err});
            continue;
        };
        std.debug.print("Success! Result: {d}\n", .{processed});
    }
}