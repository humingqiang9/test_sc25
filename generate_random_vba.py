import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.vba"

def main():
    # Source VBA macro file
    source_file = "/workspace/format_excel_macro.bas"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    destination_file = f"/workspace/{random_filename}"
    
    # Copy the source file to the destination with the random name
    shutil.copy2(source_file, destination_file)
    
    print(f"VBA macro saved to: {destination_file}")
    return destination_file

if __name__ == "__main__":
    main()