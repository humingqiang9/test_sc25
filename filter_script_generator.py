import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def create_filtered_dataframe_script():
    """Create a script that demonstrates filtering a DataFrame."""
    script_content = '''import pandas as pd

# Create sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 28, 32],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
    'Salary': [50000, 60000, 70000, 55000, 65000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: People older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Save the filtered DataFrame to CSV
filtered_df.to_csv('filtered_data.csv', index=False)
print("\\nFiltered data saved to 'filtered_data.csv'")
'''
    return script_content

def main():
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Get the script content
    script_content = create_filtered_dataframe_script()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created filtered DataFrame script: {random_filename}")
    
    # Execute the generated script to demonstrate it works
    print("\\nExecuting the generated script:")
    exec(script_content)
    
    return random_filename

if __name__ == "__main__":
    main()