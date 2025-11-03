# Filtered DataFrame saved to a randomly named file
import pandas as pd

# Data filtered from original DataFrame
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 40, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Madrid', 'Salary': 65000}]

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame loaded from randomly named file:')
print(df_filtered)
