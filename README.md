# Thyroid Dataset: Preprocessing and Exploratory Analysis

This project explores a thyroid function dataset and walks through a typical
data-preprocessing pipeline: inspecting the data, detecting missing values,
handling them with different strategies, and applying feature scaling.

## Dataset

`data/thyroid.csv` contains six clinical measurements per patient:

- `T3_resin`
- `Serum_thyroxin`
- `Serum_triiodothyronine`
- `Basal_TSH`
- `Abs_diff_TSH`
- `Outcome`

## Contents

### Notebook (Python)

`notebook/thyroid_preprocessing.ipynb` covers:

1. Dataset overview — structure, data types, and value counts per column.
2. Detecting missing values represented as empty strings, `"?"`, or `"NULL"`.
3. Replacing missing values with an explicit placeholder label.
4. Mean imputation using scikit-learn's `SimpleImputer`.
5. Feature scaling with `Normalizer`, `StandardScaler`, and `MinMaxScaler`.
6. Outlier detection using the IQR (interquartile range) method.

### R scripts

The `r-scripts/` folder mirrors the same pipeline in R, split into small,
focused scripts so each preprocessing step can be run and inspected on its
own:

| Script | Purpose |
|---|---|
| `01_load_and_summary.R` | Load the dataset and print a summary. |
| `02_missing_value_detection.R` | Detect missing values hidden as `""`, `"?"`, or `"NULL"` and count them per column. |
| `03_missing_value_replacement.R` | Replace those markers with `NA` and visualize the missingness pattern with `VIM::aggr`. |
| `04_missing_value_visualization.R` | Compare missing-value patterns before/after cleanup using `VIM::barMiss`. |
| `05_imputation_random_sampling.R` | Impute missing values by random sampling from the observed values of each column. |
| `06_imputation_mode.R` | Impute missing values using the mode of each column. |
| `07_normalization_histograms.R` | Compare raw, z-score-normalized, and min-max-normalized distributions with histograms. |

Run the R scripts from inside the `r-scripts/` folder (they reference the
dataset as `../data/thyroid.csv`), and make sure the `VIM` package is
installed:

```r
install.packages("VIM")
```

## Notes on this cleanup

The original scripts were split across several files that each redefined
the same helper functions. They have been kept logically identical, only
reorganized into a clear, numbered sequence with consistent formatting.
Two small additions were made so every script can run standalone:

- `03_missing_value_replacement.R` now loads `library("VIM")` and reads the
  CSV itself (previously these lines only existed in a different file).
- `02_missing_value_detection.R` now calls the `null2_1()` function it
  defines, so the missing-value counts are actually printed.

Nothing else was changed or removed.
