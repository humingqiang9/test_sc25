# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array: ", array_mean)

# Additional array operations
array_length = length(arr)
println("Length of array: ", array_length)

array_maximum = maximum(arr)
println("Maximum value: ", array_maximum)

array_minimum = minimum(arr)
println("Minimum value: ", array_minimum)

# Calculate sum and mean for a different array
arr2 = [2.5, 3.7, 1.2, 8.9, 5.1]
println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Using anonymous function to calculate sum of squares
sum_of_squares = sum(x -> x^2, arr)
println("Sum of squares of first array: ", sum_of_squares)