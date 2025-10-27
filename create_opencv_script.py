import cv2
import numpy as np
import os
import random
import string

def create_sample_image():
    """Create a simple sample image for demonstration"""
    # Create a sample image with different colors and shapes
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Add some shapes and text
    cv2.rectangle(img, (50, 50), (250, 100), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(img, (150, 200), 50, (0, 255, 0), -1)  # Green circle
    cv2.putText(img, 'OpenCV Demo', (80, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)
    
    return img

def main():
    # Create a sample image
    img = create_sample_image()
    
    # Display the image
    cv2.imshow('Sample Image', img)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename for the saved image
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")
    
    # Also create the OpenCV script with image loading, displaying and saving functionality
    script_content = '''import cv2
import numpy as np
import random
import string

def main():
    # Load an image (replace with your image path)
    # For demo purposes, we'll create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(img, (50, 50), (250, 100), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(img, (150, 200), 50, (0, 255, 0), -1)  # Green circle
    cv2.putText(img, 'OpenCV Demo', (80, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random name for the Python script
    random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    
    # Write the script to a randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV script saved as: {random_script_name}")

if __name__ == "__main__":
    main()