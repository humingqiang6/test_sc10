# R script to load a CSV file and print summary statistics

# Load CSV file (assuming the file is named 'data.csv' in the current directory)
# You can change the file name as needed
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the dataset:")
str(data)

print("Dimensions of the dataset:")
print(dim(data))

# If the dataset has numeric columns, show correlations
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Correlation matrix for numeric columns:")
  print(cor(data[numeric_cols]))
}