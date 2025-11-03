import tensorflow as tf
import numpy as np

print("TensorFlow version:", tf.__version__)

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

print(f"Data shape - X: {X.shape}, y: {y.shape}")

# Define the model using the Functional API to avoid initialization issues
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='adam', 
              loss='mean_squared_error', 
              metrics=['mae'])

# Print model summary
print("\nModel Summary:")
model.summary()

# Train the model for just 5 epochs to keep it quick
print("\nTraining the model...")
history = model.fit(X, y, epochs=5, verbose=1)

# Get the learned parameters
weights, bias = model.layers[1].get_weights()  # Dense layer is the second layer (index 1)
print(f"\nLearned weight: {weights[0][0]:.2f}")
print(f"Learned bias: {bias[0]:.2f}")
print(f"True weight: 2.00, True bias: 1.00")

# Make predictions on a few samples
sample_predictions = model.predict(X[:3])
print(f"\nSample predictions vs actuals:")
for i in range(3):
    print(f"  X={X[i][0]:.2f} -> Predicted: {sample_predictions[i][0]:.2f}, Actual: {y[i][0]:.2f}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss (MSE): {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

print("\nLinear regression model created and trained successfully!")