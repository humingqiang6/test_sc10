#!/usr/bin/env ruby

# Generate a random filename with .rb extension
def generate_random_filename
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  filename = (0...10).map { chars[rand(chars.length)] }.join
  "#{filename}.rb"
end

# Ruby code that uses blocks to iterate through an array
ruby_code = <<~RUBY
  #!/usr/bin/env ruby
  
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
RUBY

# Generate random filename and write the code
random_filename = generate_random_filename
File.open(random_filename, 'w') do |file|
  file.write(ruby_code)
end

puts "Created file: #{random_filename}"