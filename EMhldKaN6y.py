# Filtered DataFrame saved as Python code

import pandas as pd

# Data for the filtered DataFrame
filtered_data = {'Name': ['Bob', 'David', 'Frank'], 'Age': [32, 47, 35], 'City': ['London', 'Tokyo', 'Berlin'], 'Salary': [60000, 80000, 70000]}

# Create the DataFrame
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
