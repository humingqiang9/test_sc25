# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
csv_data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_data))

# Print structure of the data
print("Data Structure:")
str(csv_data)

# Print dimensions of the data
print(paste("Dimensions:", dim(csv_data)[1], "rows and", dim(csv_data)[2], "columns"))

# Print first 6 rows of the data
print("First 6 rows:")
print(head(csv_data))

# Print column names
print("Column names:")
print(names(csv_data))