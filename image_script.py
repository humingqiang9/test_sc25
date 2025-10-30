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
    # Load an image (using a placeholder - you can replace this with any image path)
    # For demonstration, I'll create a simple image if no image exists
    img_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(img_path):
        print("Sample image not found. Creating a sample image...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(img_path, sample_img)
        print(f"Sample image created: {img_path}")
    
    # Load the image
    image = cv2.imread(img_path)
    
    if image is None:
        print(f"Error: Could not load image from {img_path}")
        return
    
    # Check if running in a headless environment before trying to display
    display_env = os.environ.get('DISPLAY')
    
    if display_env:
        # Display the image (only if running in an environment with display support)
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key to close the window and continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except:
            print("Could not display image in this environment")
            print("Image loaded successfully but cannot be displayed without a GUI environment")
    else:
        print("Running in headless environment - skipping image display")
        print("Image loaded successfully but cannot be displayed without a GUI environment")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()