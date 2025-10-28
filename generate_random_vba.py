import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with timestamp for uniqueness
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"excel_formatter_{random_string}_{timestamp}.vba"
    return filename

def copy_macro_to_random_vba():
    """Copy the macro from the .bas file to a randomly named .vba file"""
    source_file = "/workspace/format_excel_macro.bas"
    
    # Read the content of the macro file
    with open(source_file, 'r') as f:
        macro_content = f.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the content to the new file
    with open(random_filepath, 'w') as f:
        f.write(macro_content)
    
    print(f"VBA macro saved to randomly named file: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_macro_to_random_vba()