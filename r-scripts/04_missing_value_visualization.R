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

# Replace NA with the literal string "miss" so barMiss can plot missing
# values as their own bar/category
null3_1 <- function(dataset) {
  dataset[is.na(dataset)] <- "miss"
  return(dataset)
}
b <- null3_1(a)

# Compare, side by side, the missing-value pattern after cleanup ("_after")
# against the raw column before any cleanup ("_before") for each feature
par(mfrow = c(4, 3))
barMiss((b$T3_resin), xlab = "T3_resin_after")
barMiss((b$Serum_thyroxin), xlab = "Serum_thyroxin_after")
barMiss((b$Serum_triiodothyronine), xlab = "Serum_triiodothyronine_after")
barMiss((b$Basal_TSH), xlab = "Basal_TSH_after")
barMiss((b$Abs_diff_TSH), xlab = "Abs_diff_TSH_after")
barMiss((b$Outcome), xlab = "Outcome_after")
barMiss((data$T3_resin), xlab = "T3_resin_before")
barMiss((data$Serum_thyroxin), xlab = "Serum_thyroxin_before")
barMiss((data$Serum_triiodothyronine), xlab = "Serum_triiodothyronine_before")
barMiss((data$Basal_TSH), xlab = "Basal_TSH_before")
barMiss((data$Abs_diff_TSH), xlab = "Abs_diff_TSH_before")
barMiss((data$Outcome), xlab = "Outcome_before")
