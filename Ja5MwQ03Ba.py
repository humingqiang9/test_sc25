import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Load an image (using a placeholder - in a real scenario you'd have an actual image file)
    # For demonstration, let's create a simple image if no image exists
    sample_image_path = 'sample_image.jpg'
    
    # Check if an image exists, if not create one
    if not os.path.exists(sample_image_path):
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Show image info instead of displaying (since we're in a headless environment)
    print(f"Image loaded successfully with shape: {image.shape}")
    print(f"Image data type: {image.dtype}")
    
    # Generate a random filename and save the script with that name
    random_filename = generate_random_filename('.py')
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()