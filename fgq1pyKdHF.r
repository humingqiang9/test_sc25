# Load a CSV file and print summary statistics
# Load the CSV file (assuming it's named 'data.csv' in the working directory)
# You can change the filename as needed
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics for all columns
print("Summary statistics:")
print(summary(data))

# Print the structure of the dataset
print("Dataset structure:")
print(str(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print column names
print("Column names:")
print(colnames(data))