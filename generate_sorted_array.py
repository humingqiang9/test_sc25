#!/usr/bin/env python3

# Creates a list (array), sorts it, and saves it to a file with a random name

import random
import os

# Create a list with random integers
array = [random.randint(1, 100) for _ in range(10)]

print(f"Original array: {array}")

# Sort the array
sorted_array = sorted(array)
print(f"Sorted array: {sorted_array}")

# Generate a random filename
random_filename = f"array_{random.randint(100000, 999999)}.txt"

# Write the sorted array to the file
with open(random_filename, 'w') as f:
    f.write(", ".join(map(str, sorted_array)) + "\n")

print(f"Sorted array saved to {random_filename}")