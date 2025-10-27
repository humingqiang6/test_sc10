import cv2
import numpy as np
import random
import string

def main():
    # Load an image (replace with your image path for actual use)
    # For demo purposes, we'll create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(img, (50, 50), (250, 100), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(img, (150, 200), 50, (0, 255, 0), -1)  # Green circle
    cv2.putText(img, 'OpenCV Demo', (80, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    main()
