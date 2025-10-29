#!/usr/bin/env ruby

# Generate a random name for the Ruby file
def generate_random_name
  chars = ('a'..'z').to_a + ('0'..'9').to_a
  name = ""
  10.times { name += chars.sample }
  name + ".rb"
end

# Ruby code that uses blocks to iterate through an array and print elements
ruby_code = <<~RUBY
  #!/usr/bin/env ruby

  # Create an example array
  array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

  # Method 1: Using each block to iterate and print elements
  puts "Using 'each' block:"
  array.each do |element|
    puts element
  end

  puts "\\nUsing 'each' with curly braces:"
  array.each { |element| puts element }

  # Method 2: Using map to transform and print
  puts "\\nUsing 'map' block (doubling numbers, keeping strings):"
  result = array.map do |element|
    if element.is_a?(Numeric)
      element * 2
    else
      element
    end
  end
  result.each { |element| puts element }

  # Method 3: Using select to filter and print
  puts "\\nUsing 'select' block (only numbers):"
  numbers = array.select { |element| element.is_a?(Numeric) }
  numbers.each { |element| puts element }
RUBY

# Generate random filename
random_filename = generate_random_name

# Write the code to the randomly named file
File.open(random_filename, 'w') do |file|
  file.write(ruby_code)
end

puts "Ruby script with block iteration saved to: #{random_filename}"