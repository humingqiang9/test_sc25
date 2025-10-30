import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame - for example, people older than 29
filtered_df = df[df['Age'] > 29]

print("\nFiltered DataFrame (Age > 29):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content for the new Python file
file_content = f'''# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame saved as a dictionary
filtered_data = {filtered_df.to_dict('records')}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(df_filtered)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"\nFiltered DataFrame has been saved to '{random_filename}'")