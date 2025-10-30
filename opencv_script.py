import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (we'll create a simple test image since we don't know if a specific image exists)
    # Create a sample image with OpenCV
    width, height = 400, 300
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image interesting
    cv2.rectangle(image, (50, 50), (350, 100), (0, 255, 0), -1)  # Green rectangle
    cv2.circle(image, (200, 200), 50, (255, 0, 0), -1)  # Blue circle
    cv2.putText(image, 'OpenCV Test', (100, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we can't display in this environment, we'll just save the image
    print("Image created successfully (display skipped in this environment)")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write('# This is a randomly named Python file\n')
        f.write('# Created by OpenCV script\n')
        f.write('print("Hello from a randomly named Python file!")\n')
    
    print(f"Created random Python file: {random_filename}")
    
    # Also save the image as an actual image file for reference
    cv2.imwrite('test_output_image.png', image)
    print("Also saved the test image as 'test_output_image.png'")

if __name__ == "__main__":
    main()