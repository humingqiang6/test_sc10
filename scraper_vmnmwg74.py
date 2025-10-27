#!/usr/bin/env python3
"""
Web Page Title Scraper

This script uses BeautifulSoup to scrape page titles from a list of URLs.
It can save the results to a text file.
"""

import requests
from bs4 import BeautifulSoup
import time
import random
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add scheme if missing
        if not urlparse(url).scheme:
            url = 'https://' + url
            
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        
        # Be respectful and don't overload servers
        time.sleep(random.uniform(0.5, 1.5))
        
    return results


def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraping results to a text file.
    
    Args:
        results (list): List of tuples containing (url, title)
        filename (str): Name of the file to save results to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Web Page Title Scraper Results\n")
        f.write("=" * 40 + "\n\n")
        
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 40 + "\n")


def main():
    # Example URLs to scrape - replace with your own list
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",
        "https://httpbin.org/headers"  # Test page with headers
    ]
    
    print("Starting web page title scraping...")
    results = scrape_multiple_pages(urls)
    
    # Print results to console
    print("\nScraping Results:")
    print("=" * 50)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to file
    save_results_to_file(results, "scraped_titles.txt")
    print(f"\nResults saved to scraped_titles.txt")


if __name__ == "__main__":
    main()