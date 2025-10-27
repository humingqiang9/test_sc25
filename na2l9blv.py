#!/usr/bin/env python3
"""
Web Scraper - Page Title Extractor
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
import random
from urllib.parse import urljoin, urlparse


def scrape_page_titles(urls, output_file='scraped_titles.csv'):
    """
    Scrapes page titles from a list of URLs
    
    Args:
        urls: List of URLs to scrape or a single URL string
        output_file: CSV file to save the results
    
    Returns:
        List of tuples containing (url, title)
    """
    if isinstance(urls, str):
        urls = [urls]
    
    results = []
    
    for url in urls:
        try:
            print(f"Scraping: {url}")
            
            # Add headers to mimic a real browser request
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            print(f"Title: {title}\n")
            
            # Be respectful - add a small delay between requests
            time.sleep(random.uniform(0.5, 1.5))
            
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    # Save results to CSV
    with open(output_file, 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['URL', 'Title'])  # Header
        writer.writerows(results)
    
    print(f"Results saved to {output_file}")
    return results


def main():
    """Main function to demonstrate the scraper"""
    # Example URLs to scrape - replace with your target URLs
    test_urls = [
        'https://httpbin.org/html',  # A test page with HTML content
        'https://example.com',
        'https://httpbin.org/robots.txt'  # This will likely have no title
    ]
    
    print("Starting web scraping for page titles...\n")
    
    results = scrape_page_titles(test_urls)
    
    print("\nScraping completed!")
    print(f"Found titles from {len(results)} pages")
    
    # Print summary
    for url, title in results:
        print(f"- {url}: {title}")


if __name__ == "__main__":
    main()