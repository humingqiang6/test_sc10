#!/usr/bin/env python3
"""
Generate an R script that loads a CSV file and prints summary statistics.
The R script is saved to a randomly named .r file.
"""
import os
import random
import string

# Generate a random filename for the R script
random_suffix = ''.join(random.choices(string.ascii_lowercase, k=8))
r_script_filename = f"analysis_{random_suffix}.r"

# R script content
r_script_content = '''# R Script: Load CSV and Print Summary Statistics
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
cat("=== Dataset Information ===\\n")
cat("Number of rows:", nrow(data), "\\n")
cat("Number of columns:", ncol(data), "\\n\\n")

# Print column names
cat("Column names:\\n")
print(names(data))
cat("\\n")

# Print summary statistics for each column
cat("=== Summary Statistics ===\\n")
summary_output <- summary(data)
print(summary_output)

# Print structure of the data
cat("\\n=== Data Structure ===\\n")
str(data)

# Additional statistics for numeric columns
cat("\\n=== Numeric Column Statistics ===\\n")
numeric_cols <- sapply(data, is.numeric)
if (sum(numeric_cols) > 0) {
  numeric_data <- data[, numeric_cols, drop = FALSE]
  cat("Mean (numeric columns):\\n")
  print(colMeans(numeric_data, na.rm = TRUE))
  cat("\\nStandard Deviation (numeric columns):\\n")
  print(apply(numeric_data, 2, sd, na.rm = TRUE))
} else {
  cat("No numeric columns found.\\n")
}
'''

# Write the R script to a file
with open(r_script_filename, 'w') as f:
    f.write(r_script_content)

print(f"R script saved to: {r_script_filename}")
print(f"\nR script content:\n{'='*50}\n{r_script_content}\n{'='*50}")
