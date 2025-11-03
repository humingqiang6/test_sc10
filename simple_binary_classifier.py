import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string
import os

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model file."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Create an instance of the model with an example input size
input_size = 10  # Change this based on your data's feature count
model = BinaryClassifier(input_size=input_size)

print(f"Model architecture:\n{model}")

# Test the model with a random input tensor
test_input = torch.randn(5, input_size)  # Batch of 5 samples
output = model(test_input)
print(f"Input shape: {test_input.shape}")
print(f"Output shape: {output.shape}")
print(f"Output values: {output.flatten()}")

# Save the model's state dict
torch.save(model.state_dict(), "binary_classifier_weights.pth")
print("Model weights saved to 'binary_classifier_weights.pth'")

# Generate a random filename and save this code to that file
random_filename = create_random_filename()

# Read the current file content
with open(__file__, 'r') as f:
    content = f.read()

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(content)

print(f"Code saved to '{random_filename}'")