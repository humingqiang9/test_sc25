import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank'],
        'Age': [25, 32, 18, 47, 22, 35],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 45000, 80000, 55000, 70000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame: Select people older than 25
    filtered_df = df[df['Age'] > 25]
    print("Filtered DataFrame (Age > 25):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved as Python code\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict(orient='list')}\n\n")
        f.write("# Create the DataFrame\n")
        f.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(filtered_df)\n")
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    return random_filename

if __name__ == "__main__":
    filename = filter_and_save_dataframe()
    print(f"\nThe filtered DataFrame has been saved to {filename}")