import os
import random
import string
from datetime import datetime

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the specified extension"""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    # Add timestamp to make it more unique
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{random_string}_{timestamp}{extension}"

def copy_vba_macro_to_random_file():
    # Read the original VBA macro content
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the new randomly named file
    random_file_path = os.path.join('/workspace', random_filename)
    with open(random_file_path, 'w') as random_file:
        random_file.write(vba_content)
    
    print(f"VBA macro copied to randomly named file: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    random_file_path = copy_vba_macro_to_random_file()
    print(f"Successfully created: {random_file_path}")