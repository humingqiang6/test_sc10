#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

puts "Original array: #{array}"

puts "\nUsing each block to iterate through elements:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing each block with a different syntax:"
array.each { |element| puts "Item: #{element}" }

puts "\nUsing map to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers from the array: #{squared_numbers}"

puts "\nUsing select to filter elements:"
strings_only = array.select { |item| item.is_a?(String) }
puts "Strings only: #{strings_only}"