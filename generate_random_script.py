import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def copy_script_to_random_file():
    """Copy the API script to a randomly named .py file"""
    # Read the original API script
    with open('/workspace/api_script.py', 'r') as source_file:
        content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_file_path = f"/workspace/{random_filename}"
    
    # Write the content to the new file
    with open(random_file_path, 'w') as dest_file:
        dest_file.write(content)
    
    print(f"API script copied to randomly named file: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    copy_script_to_random_file()