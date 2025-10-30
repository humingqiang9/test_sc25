import cv2
import numpy as np

# Create a simple test image with a colored rectangle
image = np.zeros((300, 300, 3), dtype=np.uint8)
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
cv2.putText(image, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)

# Save the image
cv2.imwrite('test_image.jpg', image)
print("Test image created successfully!")