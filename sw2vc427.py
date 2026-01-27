import requests
import json

# Example REST API call - using JSONPlaceholder as a sample API
url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    # Make GET request
    response = requests.get(url)
    
    # Check if request was successful
    response.raise_for_status()
    
    # Parse JSON response
    data = response.json()
    
    print("Successfully retrieved data:")
    print(json.dumps(data, indent=2))
    
except requests.exceptions.RequestException as e:
    print(f"Error making request: {e}")
except json.JSONDecodeError as e:
    print(f"Error parsing JSON: {e}")
