import random
import string

def generate_random_filename():
    """Generate a random filename with .rb extension"""
    filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{filename}.rb"

# Ruby code that uses blocks to iterate through an array
ruby_code = '''#!/usr/bin/env ruby

# Create an example array
array = ["apple", "banana", "cherry", "date", "elderberry", 1, 2, 3]

puts "Array contents:"
array.each do |element|
  puts "- #{element}"
end

puts "\\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\\nUsing select to filter strings:"
only_strings = array.select { |item| item.is_a?(String) }
puts "Strings only: #{only_strings}"

puts "\\nUsing map to transform elements:"
capitalized = array.map do |item|
  if item.is_a?(String)
    item.capitalize
  else
    item
  end
end
puts "Capitalized strings: #{capitalized}"
'''

# Generate random filename and write the code
random_filename = generate_random_filename()
with open(f"/workspace/{random_filename}", 'w') as file:
    file.write(ruby_code)

print(f"Created file: {random_filename}")