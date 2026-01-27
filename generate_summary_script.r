#!/usr/bin/env Rscript

# Load the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Optional: Save to a randomly named .r file
random_filename <- paste0(sample(letters, 10, replace = TRUE), collapse = "")
output_file <- paste0(random_filename, ".r")

cat("\nSaving script to:", output_file, "\n")

# Create a simple R script that loads and summarizes the data
script_content <- '
# Auto-generated R script
data <- read.csv("data.csv")
print(summary(data))
'

writeLines(script_content, output_file)

cat("Done!\n")