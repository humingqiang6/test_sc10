import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate random filename
def generate_random_filename():
    # Create a random name using random characters
    import string
    name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{name}_linear_regression.py"

# Generate some sample data for linear regression
X = np.random.randn(1000, 1).astype(np.float32)
y = 3 * X + 2 + np.random.randn(1000, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise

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
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}, MAE: {mae:.4f}")

# Print the learned parameters (should be close to slope=3 and intercept=2)
slope, intercept = model.layers[0].get_weights()
print(f"Learned slope: {slope[0][0]:.4f}, intercept: {intercept[0]:.4f}")

# Generate random filename and save this script
random_filename = generate_random_filename()
print(f"Saving this script as: {random_filename}")

# Save the model itself
model.save('linear_regression_trained_model.h5')
print("Trained model saved as 'linear_regression_trained_model.h5'")

# Create the content for the random filename
script_content = '''import tensorflow as tf
import numpy as np

# Simple linear regression model
def create_and_train_model():
    # Generate sample data
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 3 * X + 2 + np.random.randn(1000, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise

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
    history = model.fit(X, y, epochs=50, verbose=1)

    # Evaluate the model
    loss, mae = model.evaluate(X, y, verbose=0)
    print(f"Final loss: {loss:.4f}, MAE: {mae:.4f}")

    # Print the learned parameters (should be close to slope=3 and intercept=2)
    slope, intercept = model.layers[0].get_weights()
    print(f"Learned slope: {slope[0][0]:.4f}, intercept: {intercept[0]:.4f}")
    
    return model

if __name__ == "__main__":
    model = create_and_train_model()
    model.save('simple_linear_regression_model.h5')
    print("Model saved successfully!")
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Randomly named script saved as: {random_filename}")