import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    This model takes input features and outputs a probability between 0 and 1,
    representing the probability of belonging to the positive class.
    """
    def __init__(self, input_size, hidden_size1=128, hidden_size2=64, dropout_rate=0.3):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of the first hidden layer
            hidden_size2 (int): Size of the second hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        
        # Add batch normalization for faster training and better performance
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
        # Dropout layer for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Activation functions
        self.relu = nn.ReLU()
        self.sigmoid = nn.Sigmoid()
    
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with values between 0 and 1
        """
        # First hidden layer: Linear -> BatchNorm -> ReLU -> Dropout
        x = self.fc1(x)
        x = self.bn1(x)
        x = self.relu(x)
        x = self.dropout(x)
        
        # Second hidden layer: Linear -> BatchNorm -> ReLU -> Dropout
        x = self.fc2(x)
        x = self.bn2(x)
        x = self.relu(x)
        x = self.dropout(x)
        
        # Output layer: Linear -> Sigmoid
        x = self.fc3(x)
        x = self.sigmoid(x)
        
        return x

# Example usage:
if __name__ == "__main__":
    # Example: Create a model for data with 20 features
    model = BinaryClassifier(input_size=20)
    
    # Print the model architecture
    print("Binary Classification Model Architecture:")
    print(model)
    
    # Example forward pass with dummy data
    dummy_input = torch.randn(32, 20)  # Batch of 32 samples with 20 features each
    output = model(dummy_input)
    
    print(f"\nInput shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample outputs (first 5): {output.flatten()[:5]}")
    
    # Save the model
    torch.save(model.state_dict(), "binary_classifier.pth")
    print("\nModel state dictionary saved to 'binary_classifier.pth'")
    
    # To save the entire model (not just weights):
    # torch.save(model, "full_binary_classifier.pth")