# Create a multidimensional array in Julia
using Random

# Create a 3D array (3x4x2)
array = Array{Int64, 3}(undef, 3, 4, 2)

# Fill the array with random values
for i in 1:3
    for j in 1:4
        for k in 1:2
            array[i, j, k] = rand(1:100)
        end
    end
end

# Print the array to verify
println("Created 3D array:")
println(array)

# Generate a random filename
random_name = "array_" * randstring(10) * ".bson"

# Save the array to the file using built-in Serialization
using Serialization
serialize(random_name, array)

println("Array saved to file: ", random_name)