# R Script: Load CSV and Print Summary Statistics
# This script loads a CSV file and displays summary statistics

# Specify the path to your CSV file
csv_file_path <- "data.csv"

# Check if the file exists
if (!file.exists(csv_file_path)) {
  stop(paste("Error: File not found -", csv_file_path))
}

# Load the CSV file into a data frame
data <- read.csv(csv_file_path, header = TRUE, stringsAsFactors = FALSE)

# Print basic information about the data
cat("=== Dataset Information ===\n")
cat("Number of rows:", nrow(data), "\n")
cat("Number of columns:", ncol(data), "\n\n")

# Print column names
cat("Column names:\n")
print(names(data))
cat("\n")

# Print summary statistics for each column
cat("=== Summary Statistics ===\n")
summary_output <- summary(data)
print(summary_output)

# Print structure of the data
cat("\n=== Data Structure ===\n")
str(data)

# Additional statistics for numeric columns
cat("\n=== Numeric Column Statistics ===\n")
numeric_cols <- sapply(data, is.numeric)
if (sum(numeric_cols) > 0) {
  numeric_data <- data[, numeric_cols, drop = FALSE]
  cat("Mean (numeric columns):\n")
  print(colMeans(numeric_data, na.rm = TRUE))
  cat("\nStandard Deviation (numeric columns):\n")
  print(apply(numeric_data, 2, sd, na.rm = TRUE))
} else {
  cat("No numeric columns found.\n")
}
