# Verify that the array was saved correctly
using Serialization

# Find the array file
files = filter(x -> startswith(x, "array_") && endswith(x, ".bson"), readdir("."))
if !isempty(files)
    filename = files[1]
    println("Loading array from: ", filename)
    
    # Load the array
    loaded_array = deserialize(filename)
    
    println("Loaded array dimensions: ", size(loaded_array))
    println("Loaded array type: ", typeof(loaded_array))
    println("First few elements: ", loaded_array[1, 1, 1], ", ", loaded_array[1, 2, 1], ", ", loaded_array[1, 1, 2])
else
    println("No array files found!")
end