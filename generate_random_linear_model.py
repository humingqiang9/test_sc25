import tensorflow as tf
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    return random_name

def create_linear_regression_script():
    """Create the content for a linear regression script"""
    script_content = '''import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate some sample data for linear regression
# y = 2x + 1 + noise
X = np.random.randn(1000, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
print("\\nFinal loss:", history.history['loss'][-1])

# Print the learned parameters
print("\\nLearned weight:", model.get_weights()[0][0][0])
print("Learned bias:", model.get_weights()[1][0])

print("\\nLinear regression model training completed!")
'''
    return script_content

def main():
    # Generate the linear regression script content
    script_content = create_linear_regression_script()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Linear regression script created: {random_filename}")
    
    # Also create a simple linear regression model in this script
    print("Building and training linear regression model...")
    
    # Generate some sample data for linear regression
    # y = 2x + 1 + noise
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)

    # Build the model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])

    # Compile the model
    model.compile(optimizer='adam',
                  loss='mean_squared_error',
                  metrics=['mae'])

    # Print model summary
    print("Model Summary:")
    model.summary()

    # Train the model
    print("\nTraining the model...")
    history = model.fit(X, y, epochs=20, verbose=0)

    # Evaluate the model
    print("\nFinal loss:", history.history['loss'][-1])
    
    print(f"\nSuccessfully created linear regression model and saved script to {random_filename}")

if __name__ == "__main__":
    main()