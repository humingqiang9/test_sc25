import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test content"""
    test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

# Set up Chrome options (optional: run in headless mode)
chrome_options = Options()
# chrome_options.add_argument("--headless")  # Uncomment to run in headless mode

# Initialize the Chrome driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to see the page
    time.sleep(3)
    
    # Print the title of the page to confirm it loaded
    print(f"Page title: {driver.title}")
    
    print("Google opened successfully!")
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_content

# Generate a random filename
filename = create_random_filename()

# Create the test content
test_code = create_selenium_test()

# Write the test to the randomly named file
with open(filename, 'w') as f:
    f.write(test_code)

print(f"Selenium test saved to: {filename}")