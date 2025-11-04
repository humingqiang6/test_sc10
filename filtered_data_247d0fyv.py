# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age > 25)
filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 38, 'City': 'London', 'Salary': 70000}, {'Name': 'Grace', 'Age': 30, 'City': 'Paris', 'Salary': 55000}, {'Name': 'Henry', 'Age': 27, 'City': 'Sydney', 'Salary': 60000}]

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(filtered_df)
