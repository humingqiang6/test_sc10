import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 38, 30, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'New York', 'London', 'Paris', 'Sydney'],
    'Salary': [50000, 65000, 30000, 80000, 45000, 70000, 55000, 60000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, people older than 25
filtered_df = df[df['Age'] > 25]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 25):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content for the new file
file_content = f'''# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age > 25)
filtered_data = {filtered_df.to_dict(orient="records")}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(filtered_df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"\nFiltered DataFrame saved to: {random_filename}")