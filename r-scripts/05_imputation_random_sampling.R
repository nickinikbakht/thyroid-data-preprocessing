library("VIM")

# Load the thyroid dataset
data <- read.csv("../data/thyroid.csv", stringsAsFactors = FALSE)

# Convert the "", "?", and "NULL" missing-value markers to NA
null2_2 <- function(dataset) {
  dataset[dataset == ""] <- NA
  dataset[dataset == "?"] <- NA
  dataset[dataset == "NULL"] <- NA
  return(dataset)
}
b <- null2_2(data)

# Impute each missing value by randomly sampling one of the observed
# (non-missing) values from the same column
null3_2 <- function(dataset) {
  for (i in seq_along(dataset)) {
    dataset[i][is.na(dataset[i])] <- sample(dataset[i][!is.na(dataset[i])], 1, replace = TRUE)
  }
  return(dataset)
}

a <- null3_2(b)
