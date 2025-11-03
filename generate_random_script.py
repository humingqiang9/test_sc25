import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}.py"

# Linear regression model code
linear_regression_code = '''import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)
random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
y = true_weights * X + true_bias + np.random.randn(num_samples, 1).astype(np.float32) * 0.1

# Split data into train and test sets
train_size = int(0.8 * num_samples)
X_train, X_test = X[:train_size], X[train_size:]
y_train, y_test = y[:train_size], y[train_size:]

# Build the linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Make predictions
print("\\nMaking predictions...")
predictions = model.predict(X_test[:5])
print("First 5 predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

# Print learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\\nLearned weight: {weights[0][0]:.3f} (true: {true_weights})")
print(f"Learned bias: {bias[0]:.3f} (true: {true_bias})")

print("\\nModel training and evaluation completed successfully!")
'''

# Generate random filename
random_filename = generate_random_filename()

# Write the code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(linear_regression_code)

print(f"TensorFlow linear regression model saved to: {random_filename}")