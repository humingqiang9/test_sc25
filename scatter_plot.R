# R script to create a scatter plot and save it with a random filename

# Load required libraries (ggplot2 for enhanced plotting, though base R can also do it)
# If ggplot2 is not installed, you might need to install.packages("ggplot2")

# Generate sample data
set.seed(123)  # For reproducible results
n <- 100
x <- rnorm(n, mean = 50, sd = 15)
y <- 2 * x + rnorm(n, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)  # Open a PNG graphics device
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Variable", 
     ylab = "Y Variable",
     pch = 19,  # Solid circles
     col = "blue",
     cex = 0.8)  # Size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

dev.off()  # Close the graphics device

cat("Scatter plot saved as:", random_name, "\n")