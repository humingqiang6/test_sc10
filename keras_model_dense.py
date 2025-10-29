import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,)),  # Input shape of 10, 64 neurons, ReLU activation
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mse',
    metrics=['mae']
)

# Print model summary
model.summary()

# Example of how to use the model
# Generate dummy data for demonstration
x_train = np.random.random((100, 10))
y_train = np.random.random((100, 1))

# Train the model for a few epochs
history = model.fit(x_train, y_train, epochs=5, verbose=1)

# Save the model in Keras format
model.save('simple_model.keras')

print("Model created, trained, and saved successfully!")