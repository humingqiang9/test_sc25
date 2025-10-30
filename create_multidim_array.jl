# Create a multidimensional array in Julia and save it to a file with a random name

using Serialization
using Random

# Create a 3-dimensional array (4x3x2)
multidim_array = Array{Int64, 3}(undef, 4, 3, 2)

# Fill the array with random values
for i in 1:4
    for j in 1:3
        for k in 1:2
            multidim_array[i, j, k] = rand(1:100)
        end
    end
end

# Display the array
println("Multidimensional Array (4x3x2):")
for k in 1:size(multidim_array, 3)
    println("Layer $k:")
    for i in 1:size(multidim_array, 1)
        for j in 1:size(multidim_array, 2)
            print(multidim_array[i, j, k], " ")
        end
        println()
    end
    println()
end

# Generate a random filename
random_name = "array_" * randstring(10) * ".dat"

# Save the array to the file
open(random_name, "w") do io
    serialize(io, multidim_array)
end

println("Array saved to file: ", random_name)