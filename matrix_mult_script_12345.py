import numpy as np

def matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)  # or equivalently: result = matrix_a @ matrix_b
    
    print("\nResult of A × B (3x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: {matrix_a.shape} × {matrix_b.shape} = {result.shape}")
    
    # Additional example with specific values
    print("\n" + "="*35)
    print("Example with predefined matrices:")
    
    A = np.array([[1, 2, 3],
                  [4, 5, 6]])
    
    B = np.array([[7, 8],
                  [9, 10],
                  [11, 12]])
    
    print("Matrix A:")
    print(A)
    print("\nMatrix B:")
    print(B)
    
    result_ab = np.dot(A, B)
    print("\nResult A × B:")
    print(result_ab)

if __name__ == "__main__":
    matrix_multiplication()