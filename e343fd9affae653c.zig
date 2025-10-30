// Function that returns the maximum of two numbers
fn max(a: i32, b: i32) i32 {
    return if (a > b) a else b;
}

// Example usage
pub fn main() void {
    const result = max(10, 20);
    std.debug.print("Max of 10 and 20 is: {}\n", .{result});
}

const std = @import("std");