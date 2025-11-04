#!/usr/bin/env ruby

# Create an example array
array = ["apple", "banana", "cherry", "date", "elderberry", 1, 2, 3]

puts "Array contents:"
array.each do |element|
  puts "- #{element}"
end

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing select to filter strings:"
only_strings = array.select { |item| item.is_a?(String) }
puts "Strings only: #{only_strings}"

puts "\nUsing map to transform elements:"
capitalized = array.map do |item|
  if item.is_a?(String)
    item.capitalize
  else
    item
  end
end
puts "Capitalized strings: #{capitalized}"
