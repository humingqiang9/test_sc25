#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def get_page_title(url):
    """
    Fetch a web page and extract its title
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    for url in urls:
        title = get_page_title(url)
        if title:
            print(f"URL: {url}")
            print(f"Title: {title}")
            print("-" * 50)
    
    # Generate a random filename and save this script under that name
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")

if __name__ == "__main__":
    main()