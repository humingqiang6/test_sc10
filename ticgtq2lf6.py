#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will be saved with a randomly generated filename.
"""

import requests
import json
import random
import string
import os


def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None


def main():
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling REST API: {api_url}")
    
    # Call the API
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script with random filename: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Write the script content to the new file with random name
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script successfully saved as: {random_filename}")
        print(f"File exists: {os.path.exists(random_filename)}")


if __name__ == "__main__":
    main()