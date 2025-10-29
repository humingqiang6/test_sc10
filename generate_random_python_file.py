import random
import string

def generate_random_name():
    """Generate a random name for the Python file"""
    chars = string.ascii_lowercase + string.digits
    name = ''.join(random.choice(chars) for _ in range(10))
    return name + ".py"

# Python code that demonstrates iteration similar to Ruby blocks
python_code = '''#!/usr/bin/env python3

# Create an example list
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Method 1: Using for loop to iterate and print elements
print("Using for loop:")
for element in array:
    print(element)

# Method 2: Using list comprehension to transform and print
print("\\nUsing list comprehension (doubling numbers, keeping strings):")
result = [element * 2 if isinstance(element, (int, float)) else element for element in array]
for element in result:
    print(element)

# Method 3: Using filter to filter and print
print("\\nUsing filter (only numbers):")
numbers = list(filter(lambda x: isinstance(x, (int, float)), array))
for element in numbers:
    print(element)

# Method 4: Using map function to transform elements
print("\\nUsing map function (doubling numbers):")
def transform_element(element):
    if isinstance(element, (int, float)):
        return element * 2
    return element

result_map = list(map(transform_element, array))
for element in result_map:
    print(element)
'''

# Generate random filename
random_filename = generate_random_name()

# Write the code to the randomly named file
with open(random_filename, 'w') as file:
    file.write(python_code)

print(f"Python script with iteration examples saved to: {random_filename}")