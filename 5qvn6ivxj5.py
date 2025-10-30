import cv2
import numpy as np
import random
import string

def load_display_and_save_random():
    # Load an image
    image = cv2.imread('test_image.jpg')
    
    if image is None:
        print("Error: Could not load image")
        return
    
    # In a headless environment, we'll skip the display and just save with random name
    print("Image loaded successfully")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as {random_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    load_display_and_save_random()