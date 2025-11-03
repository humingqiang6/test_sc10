import tensorflow as tf
import numpy as np

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model using tf.keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model with a simple optimizer
model.compile(optimizer=tf.keras.optimizers.SGD(learning_rate=0.01), 
              loss='mean_squared_error', 
              metrics=['mae'])

# Print model summary
print("Model Summary:")
model.summary()

# Train the model for a few epochs
print("\nTraining the model...")
history = model.fit(X, y, epochs=10, verbose=1)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.2f}")
print(f"Learned bias: {bias[0]:.2f}")
print(f"True weight: 2.00, True bias: 1.00")

# Make predictions
predictions = model.predict(X[:5])  # Predict on first 5 samples
print(f"\nFirst 5 actual values: {y[:5].flatten()}")
print(f"First 5 predicted values: {predictions.flatten()}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss: {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

print("\nLinear regression model created and trained successfully!")