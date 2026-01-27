#!/usr/bin/env python3
"""
Script to filter a DataFrame using Pandas and save results.
"""

import pandas as pd
import random
import string

def generate_random_filename(length=8):
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}.py"

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'age': [25, 30, 35, 28, 32],
        'city': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
        'salary': [50000, 60000, 70000, 55000, 65000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df, column, condition, value):
    """
    Filter a DataFrame based on a condition.
    
    Args:
        df: Input DataFrame
        column: Column name to filter on
        condition: Comparison operator ('>', '<', '>=', '<=', '==', '!=')
        value: Value to compare against
    
    Returns:
        Filtered DataFrame
    """
    if condition == '>':
        filtered = df[df[column] > value]
    elif condition == '<':
        filtered = df[df[column] < value]
    elif condition == '>=':
        filtered = df[df[column] >= value]
    elif condition == '<=':
        filtered = df[df[column] <= value]
    elif condition == '==':
        filtered = df[df[column] == value]
    elif condition == '!=':
        filtered = df[df[column] != value]
    else:
        raise ValueError(f"Unsupported condition: {condition}")
    
    return filtered

def main():
    # Create sample DataFrame
    df = create_sample_dataframe()
    
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame (e.g., age > 30)
    filtered_df = filter_dataframe(df, 'age', '>', 30)
    
    print("Filtered DataFrame (age > 30):")
    print(filtered_df)
    print("\n")
    
    # Generate random filename
    filename = generate_random_filename()
    
    # Create script content that will recreate the filtering
    script_content = f'''#!/usr/bin/env python3
"""
Automatically generated script to filter a DataFrame.
This script was created by the DataFrame filtering tool.
"""

import pandas as pd

# Sample data
data = {{
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 28, 32],
    'city': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
    'salary': [50000, 60000, 70000, 55000, 65000]
}}

# Create DataFrame
df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\\n")

# Filter DataFrame (age > 30)
filtered_df = df[df['age'] > 30]

print("Filtered DataFrame (age > 30):")
print(filtered_df)
'''
    
    # Write to file
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {filename}")

if __name__ == "__main__":
    main()
