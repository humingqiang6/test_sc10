import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True relationship: y = 2.5 * x + 1.3 + noise
true_slope = 2.5
true_intercept = 1.3
noise = 0.5 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_slope * X + true_intercept + noise

print("Generated synthetic data:")
print(f"X shape: {X.shape}, y shape: {y.shape}")

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,), name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

print("\nModel architecture:")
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
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Slope (weight): {weights[0][0]:.3f} (true: {true_slope})")
print(f"Intercept (bias): {bias[0]:.3f} (true: {true_intercept})")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss: {loss:.3f}")
print(f"Mean Absolute Error: {mae:.3f}")

# Make predictions on new data
test_X = np.array([[-2.0], [-1.0], [0.0], [1.0], [2.0]], dtype=np.float32)
predictions = model.predict(test_X)
print(f"\nPredictions on test data:")
for i in range(len(test_X)):
    print(f"X={test_X[i][0]:.1f} -> y_pred={predictions[i][0]:.3f}, y_true={true_slope*test_X[i][0]+true_intercept:.3f}")

print("\nLinear regression model successfully built and trained!")