# Verify that the multidimensional array can be loaded from the file

using Serialization

# Find the file with the random name
files = filter(x -> startswith(x, "array_") && endswith(x, ".dat"), readdir("."))

if !isempty(files)
    filename = files[1]
    println("Loading array from file: ", filename)
    
    # Load the array from the file
    loaded_array = open(filename, "r") do io
        deserialize(io)
    end
    
    println("Array dimensions: ", size(loaded_array))
    println("Array type: ", typeof(loaded_array))
    println("First few elements: ", loaded_array[1:2, 1:2, 1])
else
    println("No array file found!")
end