# Load the thyroid dataset
data <- read.csv("../data/thyroid.csv", stringsAsFactors = FALSE)

# Print a summary of every column (min/max/quartiles for numeric columns,
# counts for character columns)
summary(data)
