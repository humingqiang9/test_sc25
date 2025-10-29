import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(123)  # For reproducible results
n = 100
x = np.random.normal(loc=50, scale=15, size=n)
y = 2 * x + np.random.normal(loc=0, scale=10, size=n)  # Linear relationship with some noise

# Create a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.digits, k=4)) + ".png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, color='blue')
plt.title('Scatter Plot')
plt.xlabel('X Variable')
plt.ylabel('Y Variable')

# Add a trend line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), color='red', linewidth=2)

# Save the plot
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {random_name}")