import torch
import torch.nn as nn


class BinaryClassifier(nn.Module):
    """A simple neural network for binary classification."""

    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.network = nn.Sequential(
            nn.Linear(input_size, hidden_size),
            nn.ReLU(),
            nn.Linear(hidden_size, hidden_size // 2),
            nn.ReLU(),
            nn.Linear(hidden_size // 2, 1),
            nn.Sigmoid()
        )

    def forward(self, x):
        return self.network(x)


if __name__ == "__main__":
    # Example usage
    model = BinaryClassifier(input_size=10)
    print(model)

    # Dummy input
    x = torch.randn(32, 10)
    output = model(x)
    print(f"Output shape: {output.shape}")
