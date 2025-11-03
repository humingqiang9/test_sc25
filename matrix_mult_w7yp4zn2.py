import numpy as np

# Create two random matrices
A = np.random.rand(3, 4)
B = np.random.rand(4, 2)

# Perform matrix multiplication
result = np.dot(A, B)
# Alternative: result = A @ B

print("Matrix A:")
print(A)
print("\nMatrix B:")
print(B)
print("\nResult of A * B:")
print(result)