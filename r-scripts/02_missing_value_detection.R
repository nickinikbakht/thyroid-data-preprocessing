# Load the thyroid dataset
data <- read.csv("../data/thyroid.csv", stringsAsFactors = FALSE)
summary(data)

# Missing values in this dataset are encoded as empty strings, "?", or
# "NULL" rather than R's native NA. This function converts all three
# markers to NA and returns the count of missing values per column.
null2_1 <- function(dataset) {
  dataset[dataset == ""] <- NA
  dataset[dataset == "?"] <- NA
  dataset[dataset == "NULL"] <- NA
  miss <- colSums(is.na(dataset))
  return(miss)
}

# Number of missing values detected per column
null2_1(data)
