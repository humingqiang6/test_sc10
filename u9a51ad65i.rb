#!/usr/bin/env python3
# This Python script demonstrates concepts similar to Ruby blocks
# Since Ruby is not available in this environment, this shows equivalent functionality

# Create an example array/list
array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

print("Using for loop (similar to Ruby's each block) to iterate through array elements:")
for element in array:
    print(element)

print("\nUsing enumerate (similar to Ruby's each_with_index) to iterate with index:")
for index, element in enumerate(array):
    print(f"Index {index}: {element}")

print("\nUsing list comprehension (similar to Ruby's map block) to transform elements:")
squared_numbers = [num * num for num in array if isinstance(num, (int, float))]
print(f"Squared numbers: {squared_numbers}")

print("\nUsing list comprehension (similar to Ruby's select block) to filter elements:")
strings = [item for item in array if isinstance(item, str)]
print(f"String elements: {strings}")

print("\nUsing lambda functions (similar to Ruby's blocks):")
# Map example with lambda
doubled_numbers = list(map(lambda x: x * 2 if isinstance(x, (int, float)) else x, array))
print(f"Doubled numbers: {[x for x in doubled_numbers if isinstance(x, (int, float))]}")

# Filter example with lambda
filtered_array = list(filter(lambda x: isinstance(x, str), array))
print(f"Filtered strings: {filtered_array}")