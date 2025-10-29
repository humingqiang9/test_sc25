# Ruby script to iterate through array using blocks

# Create an array
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using each block:'
fruits.each do |fruit|
  puts fruit
end

puts '
Using map block to transform elements:'
uppercase_fruits = fruits.map { |fruit| fruit.upcase }
puts uppercase_fruits

puts '
Using select block to filter elements:'
long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
puts long_name_fruits
