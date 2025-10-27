# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation of mean
println("Mean of array (manual): ", mean_result)

# Alternatively, using Julia's built-in mean function
using Statistics
mean_builtin = mean(arr)
println("Mean of array (built-in function): ", mean_builtin)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array for demonstration
arr2 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Perform operations on a 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\nMatrix: ")
println(matrix)
println("Sum of matrix: ", sum(matrix))
println("Mean of matrix: ", mean(matrix))