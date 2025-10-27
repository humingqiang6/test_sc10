import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def load_display_save_image(image_path):
    """
    Load an image, display it if possible, and save this script with a random name
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image if a display is available
    try:
        # Check if we're in a headless environment
        import os
        if os.getenv('DISPLAY') is None and not os.path.exists('/tmp/.X11-unix'):
            print("No display available, skipping image display...")
        else:
            # Display the image
            cv2.imshow('Loaded Image', image)
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (running in headless environment): {e}")
    
    # Save this script with a random name
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script content to the new randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # For demonstration, we'll create a simple image if no image is provided
    test_image_path = "test_image.jpg"
    
    # Create a test image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:, :150] = [255, 0, 0]  # Blue half
        test_img[:, 150:] = [0, 255, 0]  # Green half
        
        # Add some text
        cv2.putText(test_img, 'Test Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 
                   1, (255, 255, 255), 2, cv2.LINE_AA)
        
        cv2.imwrite(test_image_path, test_img)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    load_display_save_image(test_image_path)