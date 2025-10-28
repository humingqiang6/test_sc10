import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_save_image_random_name(image_path):
    """
    Load an image and save it with a random name.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image loaded from {image_path}")
        print(f"Image saved successfully as: {random_filename}")
        return random_filename
    else:
        print("Error: Could not save the image")
        return None

# Example usage
if __name__ == "__main__":
    # Since we don't have a specific image provided, 
    # let's create a sample image to demonstrate
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Generate a random filename for the sample image
    temp_filename = generate_random_filename('.jpg')
    cv2.imwrite(temp_filename, sample_image)
    
    print(f"Created sample image: {temp_filename}")
    
    # Now load and save it again with another random name
    result_filename = load_and_save_image_random_name(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
    
    # Also clean up the result file if created
    if result_filename and os.path.exists(result_filename):
        os.remove(result_filename)