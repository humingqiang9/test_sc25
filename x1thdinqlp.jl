# 创建一个矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("转置后的矩阵:")
display(transposed_matrix)

# 创建另一个示例矩阵 (2x4)
matrix2 = [10 11 12 13; 14 15 16 17]

println("\n第二个矩阵:")
display(matrix2)

println("第二个矩阵的转置:")
display(transpose(matrix2))