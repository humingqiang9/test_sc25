import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 3.5 * X + 2.0 + np.random.randn(num_samples, 1).astype(np.float32) * 0.5  # y = 3.5x + 2 + noise
    return X, y

# Build the linear regression model
def build_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Main execution
if __name__ == "__main__":
    print("Building linear regression model...")
    
    # Generate training data
    X_train, y_train = generate_data(1000)
    X_test, y_test = generate_data(200)
    
    # Build the model
    model = build_linear_model()
    
    print("Model architecture:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(
        X_train, y_train,
        epochs=50,
        batch_size=32,
        validation_data=(X_test, y_test),
        verbose=1
    )
    
    # Evaluate the model
    print("\nEvaluating the model...")
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make predictions
    sample_predictions = model.predict(X_test[:5])
    print("\nSample predictions vs actual values:")
    for i in range(5):
        print(f"Input: {X_test[i][0]:.3f}, Predicted: {sample_predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")
    
    # Save the model
    model_name = 'linear_regression_model.h5'
    model.save(model_name)
    print(f"\nModel saved as {model_name}")