import tensorflow as tf
import numpy as np
import os
from datetime import datetime

# Generate a random filename based on current time
random_filename = f"linear_regression_{datetime.now().strftime('%Y%m%d_%H%M%S')}_{np.random.randint(1000, 9999)}.py"

# Create the TensorFlow linear regression model script
script_content = '''import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 1.0
y = true_weight * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Get the learned parameters
learned_weight, learned_bias = model.layers[0].get_weights()
print(f"\\nLearned weight: {learned_weight[0][0]:.3f} (true: {true_weight})")
print(f"Learned bias: {learned_bias[0]:.3f} (true: {true_bias:.1f})")

# Make predictions
predictions = model.predict(X[:5])
print(f"\\nFirst 5 predictions: {predictions.flatten()}")
print(f"First 5 actual values: {y[:5].flatten()}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\\nFinal loss (MSE): {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression model script saved as: {random_filename}")

# Also run the script to demonstrate it works
exec(script_content)