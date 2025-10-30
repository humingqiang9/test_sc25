# R script to load a CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading library

# Load CSV file - replace 'data.csv' with your actual file path
# For this example, I'll use a placeholder name that the user would replace
csv_file <- "data.csv"  # Change this to your CSV file path

# Load the data
data <- read.csv(csv_file, header = TRUE, stringsAsFactors = FALSE)

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
cat("Summary statistics:\n")
print(summary(data))

# Additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nMeans for numeric columns:\n")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  
  cat("\nStandard deviations for numeric columns:\n")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
}

# Print first few rows
cat("\nFirst 6 rows of the dataset:\n")
print(head(data))