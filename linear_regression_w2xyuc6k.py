import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True relationship: y = 2*x + 1 + noise
true_weights = 2.0
true_bias = 1.0
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

print(f"Generated {num_samples} samples for linear regression")
print(f"True weights: {true_weights}, True bias: {true_bias}")

# Create the model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Get the learned parameters
learned_weights, learned_bias = model.layers[0].get_weights()
print(f"\nLearned weights: {learned_weights[0][0]:.4f}")
print(f"Learned bias: {learned_bias[0]:.4f}")
print(f"True weights: {true_weights:.4f}")
print(f"True bias: {true_bias:.4f}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss (MSE): {loss:.4f}")
print(f"Final MAE: {mae:.4f}")

# Make predictions
predictions = model.predict(X[:5])
print(f"\nFirst 5 actual values: {y[:5].flatten()}")
print(f"First 5 predicted values: {predictions.flatten()}")

# Optional: Plot results
plt.figure(figsize=(12, 4))

# Plot training history
plt.subplot(1, 2, 1)
plt.plot(history.history['loss'], label='Training Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')
plt.title('Model Loss During Training')
plt.xlabel('Epoch')
plt.ylabel('Loss (MSE)')
plt.legend()

# Plot predictions vs actual
plt.subplot(1, 2, 2)
plt.scatter(X[:100], y[:100], alpha=0.5, label='Actual', s=20)
plt.scatter(X[:100], predictions[:100], alpha=0.5, label='Predicted', s=20)
plt.title('Predicted vs Actual Values (First 100 samples)')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()

plt.tight_layout()
plt.show()

print("\nLinear regression model training completed successfully!")