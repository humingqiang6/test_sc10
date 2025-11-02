# Load CSV file and print summary statistics
# Read the CSV file (assuming it's named 'data.csv' in the current directory)
# You can change the file name/path as needed
data <- read.csv("data.csv")

# Print the structure of the data
str(data)

# Print summary statistics for each column
summary(data)

# Optionally, print the first few rows
head(data)