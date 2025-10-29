# Matrix creation and transpose example
using Random

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
println("Transposed Matrix:")
display(transposed_matrix)
println()

# Generate a random filename
random_filename = "matrix_transpose_" * randstring(8) * ".jl"

# Write the Julia code to the file
code = """# Matrix creation and transpose example
# Original matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
display(matrix)
println()

# Transposed matrix
transposed_matrix = transpose(matrix)
println("Transposed Matrix:")
display(transposed_matrix)
println()
"""

write(random_filename, code)
println("Code saved to: ", random_filename)