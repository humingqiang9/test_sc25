import tensorflow as tf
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
print("\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
print("\nFinal loss:", history.history['loss'][-1])

# Print the learned parameters
print("\nLearned weight:", model.get_weights()[0][0][0])
print("Learned bias:", model.get_weights()[1][0])

print("\nLinear regression model training completed!")
