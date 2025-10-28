# Ruby script to iterate through an array using blocks

# Create an example array
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Use each block to iterate and print elements
puts 'Using each block:'
my_array.each do |element|
  puts element
end

# Alternative syntax with curly braces
puts "\nUsing each block with curly braces:"
my_array.each { |element| puts element.upcase }

# Using map to transform and print
puts "\nUsing map block:"
result = my_array.map { |element| "Fruit: #{element}" }
result.each { |item| puts item }