import tensorflow as tf
import numpy as np

# Generate synthetic data for linear regression
np.random.seed(42)
X = 2 * np.random.rand(100, 1)
y = 4 + 3 * X + np.random.randn(100, 1)

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer=tf.keras.optimizers.SGD(learning_rate=0.1),
              loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Evaluate the model
loss = model.evaluate(X, y, verbose=0)
print(f"Final training loss: {loss:.4f}")

# Make predictions
X_new = np.array([[0], [2]])
predictions = model.predict(X_new)
print("\nPredictions:")
for x, pred in zip(X_new, predictions):
    print(f"For X={x[0]:.1f}, predicted y={pred[0]:.2f}")

# Save the model
model.save('linear_regression_model.h5')
print("\nModel saved to 'linear_regression_model.h5'")
