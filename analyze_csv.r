# R script to load a CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading library

# Function to load CSV and print summary statistics
analyze_csv <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
  
  cat("Summary Statistics for:", file_path, "\n")
  cat("=" * 50, "\n")
  
  # Print basic information about the dataset
  cat("Dimensions (rows x columns):", dim(data), "\n")
  cat("Column names:", names(data), "\n\n")
  
  # Print summary statistics
  print(summary(data))
  
  # Print structure of the dataset
  cat("\nDataset structure:\n")
  str(data)
  
  # Print first few rows
  cat("\nFirst 6 rows:\n")
  print(head(data))
  
  return(data)
}

# Example usage (uncomment the line below and provide your CSV file path)
# analyze_csv("your_file.csv")