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

a <- null2_2(data)

# Visualize the missingness pattern (counts and combinations of missing
# variables) using the VIM package
summary(aggr(a))
