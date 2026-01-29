import cv2
import random
import string
import numpy as np


def generate_random_filename(length=8):
    """Generate a random filename with the given length."""
    letters = string.ascii_lowercase + string.digits
    return ''.join(random.choices(letters, k=length)) + '.py'


def main():
    # Load an image (using OpenCV's default test image if available)
    # You can replace this path with your own image path
    image_path = 'lena.png'  # Default test image
    
    # Try to load an image - if lena.png doesn't exist, create a sample one
    try:
        img = cv2.imread(image_path)
        if img is None:
            # Create a sample image if file doesn't exist
            print(f"Image '{image_path}' not found, creating a sample image...")
            img = cv2.imread('test.jpg')
            if img is None:
                # Create a simple colored image as fallback
                img = 255 * np.ones((300, 400, 3), dtype=np.uint8)
                # Add some colored rectangles
                cv2.rectangle(img, (50, 50), (150, 150), (255, 0, 0), -1)  # Blue
                cv2.rectangle(img, (200, 50), (300, 150), (0, 255, 0), -1)  # Green
                cv2.rectangle(img, (50, 200), (150, 300), (0, 0, 255), -1)  # Red
                cv2.putText(img, 'Sample Image', (50, 275), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    except Exception as e:
        print(f"Error loading image: {e}")
        img = 255 * np.ones((300, 400, 3), dtype=np.uint8)
        cv2.putText(img, 'Sample Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    # Try to display the image (may not work in headless environments)
    try:
        cv2.imshow('Image Display', img)
        # Wait for a key press and close the window
        print("Image displayed. Press any key to close...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Display not available (headless environment): {e}")
        print("Saving image file instead...")
        # Save a copy of the image for verification
        cv2.imwrite('displayed_image.jpg', img)
        print("Image saved as 'displayed_image.jpg'")
    
    # Generate random filename and save this script
    random_filename = generate_random_filename()
    print(f"Saving script to: {random_filename}")
    
    # Get current script content
    import inspect
    current_script = inspect.getsource(inspect.getmodule(main))
    
    # Save to randomly named .py file
    with open(random_filename, 'w') as f:
        f.write(current_script)
    
    print(f"Successfully saved to {random_filename}")


if __name__ == "__main__":
    main()
