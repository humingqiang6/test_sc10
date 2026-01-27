import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 40, 45],
    'city': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
    'salary': [50000, 60000, 70000, 80000, 90000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame (example: age > 30 and salary > 60000)
filtered_df = df[(df['age'] > 30) & (df['salary'] > 60000)]

print("Filtered DataFrame (age > 30 AND salary > 60000):")
print(filtered_df)
print("\n")

# Generate a random filename
def generate_random_filename(extension='.py', length=8):
    """Generate a random filename with specified extension"""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"{random_part}{extension}"

random_filename = generate_random_filename()

# Create the script content
script_content = f'''import pandas as pd

# Create the DataFrame
data = {df.to_dict('records')}
df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\\n")

# Filter the DataFrame
filtered_df = df[(df['age'] > 30) & (df['salary'] > 60000)]

print("Filtered DataFrame (age > 30 AND salary > 60000):")
print(filtered_df)
'''

# Write the script to a file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved to: {random_filename}")
print(f"\nTo run the script: python {random_filename}")
