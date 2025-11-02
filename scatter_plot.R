# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)

# Create a data frame
data <- data.frame(x = x, y = y)

# Load required library for random filename generation
if (!require("stringi")) {
  install.packages("stringi", repos = "https://cran.rstudio.com/")
  library(stringi)
}

# Generate a random filename
random_filename <- paste0("scatter_plot_", stri_rand_strings(1, 8, pattern = "[A-Za-z0-9]"), ".png")

# Create the scatter plot
png(filename = random_filename, width = 800, height = 600)
plot(data$x, data$y, 
     main = "Scatter Plot", 
     xlab = "X Variable", 
     ylab = "Y Variable",
     pch = 19,  # Solid circles
     col = "blue",
     cex = 0.8)  # Point size

# Add a trend line
abline(lm(y ~ x, data = data), col = "red", lwd = 2)

# Close the PNG device
dev.off()

cat("Scatter plot saved as:", random_filename, "\n")