import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(42)  # For reproducible results
x = np.random.normal(50, 15, 100)
y = 2 * x + np.random.normal(0, 10, 100)

# Generate a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.xlabel('X Values')
plt.ylabel('Y Values')
plt.title('Scatter Plot')

# Add a regression line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "red", linewidth=2)

# Save the plot with the random filename
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")