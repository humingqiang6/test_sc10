# Julia script for basic array operations

# Define a function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Define a function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example array
my_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Calculate sum and mean
array_sum = calculate_sum(my_array)
array_mean = calculate_mean(my_array)

println("Array: ", my_array)
println("Sum: ", array_sum)
println("Mean: ", array_mean)

# Test with another array
another_array = [10, 20, 30, 40, 50]
println("\nAnother Array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))