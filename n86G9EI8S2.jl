# Julia程序：创建矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix' (prime operator)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机矩阵作为示例
random_matrix = rand(Int, 3, 4)  # 生成3x4的随机整数矩阵
println("\n随机矩阵:")
display(random_matrix)

println("\n随机矩阵的转置:")
display(transpose(random_matrix))

# 使用不同的方法进行转置
println("\n使用 ' 操作符进行转置:")
display(random_matrix')