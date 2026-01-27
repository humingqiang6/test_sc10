import pandas as pd

# Create the DataFrame
data = [{'name': 'Alice', 'age': 25, 'city': 'New York', 'salary': 50000}, {'name': 'Bob', 'age': 30, 'city': 'Los Angeles', 'salary': 60000}, {'name': 'Charlie', 'age': 35, 'city': 'Chicago', 'salary': 70000}, {'name': 'David', 'age': 40, 'city': 'Houston', 'salary': 80000}, {'name': 'Eve', 'age': 45, 'city': 'Phoenix', 'salary': 90000}]
df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame
filtered_df = df[(df['age'] > 30) & (df['salary'] > 60000)]

print("Filtered DataFrame (age > 30 AND salary > 60000):")
print(filtered_df)
