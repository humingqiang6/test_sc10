import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(42)  # For reproducible results
x = np.random.normal(loc=50, scale=15, size=100)
y = 2 * x + np.random.normal(loc=0, scale=10, size=100)

# Generate a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
filename = f"scatter_plot_{random_string}.png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.7, color='blue')

# Fit and plot a trend line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

plt.title("Scatter Plot")
plt.xlabel("X Variable")
plt.ylabel("Y Variable")

# Save the plot with the random filename
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved as: {filename}")