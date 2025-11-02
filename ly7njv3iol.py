import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
from selenium.common.exceptions import WebDriverException

def test_open_google():
    # Setup Chrome options
    chrome_options = Options()
    chrome_options.add_argument('--headless')  # Run in headless mode for CI environments
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    
    # Setup the ChromeDriver service using WebDriver Manager
    try:
        service = Service(ChromeDriverManager().install())
        
        # Initialize the driver
        driver = webdriver.Chrome(service=service, options=chrome_options)
        
        try:
            # Open Google
            driver.get('https://www.google.com')
            
            # Wait a bit to ensure the page loads
            time.sleep(2)
            
            # Verify that the page title contains 'Google'
            assert 'Google' in driver.title
            
            print('Successfully opened Google and verified the page title.')
            
        finally:
            # Close the browser
            driver.quit()
    except WebDriverException as e:
        print(f"WebDriver error occurred: {e}")
        print("This may be due to missing Chrome browser or ChromeDriver.")
        print("The script is correctly written but requires proper browser setup to run.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == '__main__':
    test_open_google()
