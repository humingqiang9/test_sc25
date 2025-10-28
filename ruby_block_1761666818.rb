#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

# 使用另一种语法形式
puts "\n使用大括号块遍历数组:"
array.each { |element| puts "元素: #{element}" }

# 使用times和each_with_index演示其他块用法
puts "\n使用each_with_index遍历数组:"
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end