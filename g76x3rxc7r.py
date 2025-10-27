import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # True relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate the data
X_train, y_train = generate_data(100)
X_test, y_test = generate_data(20)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Evaluate the model
print("Evaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Make a prediction
sample_prediction = model.predict(X_test[:5])
print(f"\nSample predictions vs actual values:")
for i in range(5):
    print(f"Input: {X_test[i][0]:.3f}, Predicted: {sample_prediction[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

# Print model summary
print("\nModel Summary:")
model.summary()

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.3f}, Learned bias: {bias[0]:.3f}")
print(f"True relationship: y = 2*x + 1")