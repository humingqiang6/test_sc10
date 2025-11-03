#!/usr/bin/env python3
"""
Web Scraper for extracting page titles
This script scrapes page titles from a given URL using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(url):
    """
    Scrape all page titles from a given URL
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find all title tags
        titles = []
        
        # Get the main page title
        title_tag = soup.find('title')
        if title_tag:
            titles.append(title_tag.get_text().strip())
        
        # Find other heading tags that might represent titles
        for tag in soup.find_all(['h1', 'h2', 'h3', 'h4', 'h5', 'h6']):
            title_text = tag.get_text().strip()
            if title_text:
                titles.append(title_text)
        
        return titles
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: A random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.py"

def save_titles_to_file(titles, filename):
    """
    Save the scraped titles to a Python file
    
    Args:
        titles (list): List of titles to save
        filename (str): The filename to save to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("page_titles = [\n")
        for title in titles:
            f.write(f"    \"{title}\",\n")
        f.write("]\n")
        f.write("\nprint('Scraped titles:')\n")
        f.write("for i, title in enumerate(page_titles, 1):\n")
        f.write("    print(f'{i}. {title}')\n")

def main():
    # Example URL - in a real use case, you'd get this from user input or command line
    url = input("Enter the URL to scrape (or press Enter for example.com): ").strip()
    if not url:
        url = "https://example.com"
    
    print(f"Scraping titles from {url}...")
    titles = scrape_page_titles(url)
    
    if titles:
        print(f"Found {len(titles)} titles")
        
        # Generate random filename
        random_filename = generate_random_filename()
        save_titles_to_file(titles, random_filename)
        
        print(f"Titles saved to {random_filename}")
        
        # Print the titles
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No titles found or error occurred")

if __name__ == "__main__":
    main()