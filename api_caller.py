import requests
import random
import string

def generate_random_name(length=8):
    """Generate a random string of fixed length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def call_rest_api(url):
    """Make a GET request to the specified URL and return the response"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for HTTP errors
        return response.json()  # Assuming the API returns JSON data
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    # Example usage
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API at: {api_url}")
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(data)
        
        # Save the response to a file with a random name
        random_filename = f"{generate_random_name()}.json"
        with open(random_filename, 'w') as f:
            import json
            json.dump(data, f, indent=2)
        print(f"\nResponse saved to: {random_filename}")
    else:
        print("Failed to retrieve data from the API.")