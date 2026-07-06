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

# Return the most frequent value (mode) of a column, preserving its
# original type (numeric columns get a numeric mode back)
mode_T <- function(colomn_) {
  m <- names(which.max(table(colomn_)))
  if (is.numeric(colomn_))
    return(as.numeric((m)))
  return(m)
}

b <- null2_2(data)

# Impute each missing value with the mode of its own column
null3_3 <- function(dataset) {
  for (i in seq_along(dataset)) {
    dataset[i][is.na(dataset[i])] <- mode_T(dataset[i])
  }
  return(dataset)
}

a <- null3_3(b)
