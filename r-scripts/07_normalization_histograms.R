library("VIM")

# Load the thyroid dataset
data1 <- read.csv("../data/thyroid.csv", stringsAsFactors = FALSE)

# Convert the "", "?", and "NULL" missing-value markers to NA
null2_2 <- function(dataset) {
  dataset[dataset == ""] <- NA
  dataset[dataset == "?"] <- NA
  dataset[dataset == "NULL"] <- NA
  return(dataset)
}
data <- null2_2(data1)

# Z-score normalization: (x - mean) / sd
zsc <- function(dataset) {
  z <- (dataset - mean(dataset, na.rm = T)) / sd(dataset, na.rm = T)
  return(z)
}

# Min-max normalization: rescale to the [0, 1] range
MM <- function(dataset) {
  mm <- ((dataset - min(dataset, na.rm = TRUE)) / ((max(dataset, na.rm = TRUE) - min(dataset, na.rm = TRUE))))
  return(mm)
}

# Compare the raw distribution of each feature (light blue) against its
# z-score-normalized distribution (dark blue)
par(mfrow = c(2, 6))
hist(data$T3_resin, col = "lightblue")
hist(as.numeric(data$Serum_thyroxin), col = "lightblue")
hist(as.numeric(data$Serum_triiodothyronine), col = "lightblue")
hist(as.numeric(data$Basal_TSH), col = "lightblue")
hist(as.numeric(data$Abs_diff_TSH), col = "lightblue")
hist(data$Outcome, col = "lightblue")
hist(zsc(data$T3_resin), col = "darkblue")
hist(zsc(as.numeric(data$Serum_thyroxin)), col = "darkblue")
hist(zsc(as.numeric(data$Serum_triiodothyronine)), col = "darkblue")
hist(zsc(as.numeric((data$Basal_TSH))), col = "darkblue")
hist(zsc(as.numeric((data$Abs_diff_TSH))), col = "darkblue")
hist(zsc(as.numeric(data$Outcome)), col = "darkblue")

# Compare the same raw distributions (light blue) against their
# min-max-normalized distributions (dark blue)
par(mfrow = c(2, 6))
hist(data$T3_resin, col = "lightblue")
hist(as.numeric(data$Serum_thyroxin), col = "lightblue")
hist(as.numeric(data$Serum_triiodothyronine), col = "lightblue")
hist(as.numeric(data$Basal_TSH), col = "lightblue")
hist(as.numeric(data$Abs_diff_TSH), col = "lightblue")
hist(data$Outcome, col = "lightblue")
hist(MM(data$T3_resin), col = "darkblue")
hist(MM(as.numeric(data$Serum_thyroxin)), col = "darkblue")
hist(MM(as.numeric(data$Serum_triiodothyronine)), col = "darkblue")
hist(MM(as.numeric((data$Basal_TSH))), col = "darkblue")
hist(MM(as.numeric((data$Abs_diff_TSH))), col = "darkblue")
hist(MM(as.numeric(data$Outcome)), col = "darkblue")
