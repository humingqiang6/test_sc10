#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印元素："
array.each do |element|
  puts element
end

# 另一种使用块的方式 - 使用花括号语法
puts "\n使用花括号语法的块："
array.each { |element| puts "元素: #{element}" }

# 使用块的其他方法示例
puts "\n使用map块转换元素："
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts doubled_numbers.inspect

puts "\n使用select块过滤元素（只选择字符串）："
strings_only = array.select { |item| item.is_a?(String) }
puts strings_only.inspect