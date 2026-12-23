
# ============================================================
# Project: E. coli AMR RNA-seq and Machine Learning
# Script: 01_metadata.R
# Purpose: Download and inspect GEO sample metadata
# Dataset: GSE223493
# ============================================================

# Install GEOquery if it is not already installed
if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}

if (!requireNamespace("GEOquery", quietly = TRUE)) {
  BiocManager::install("GEOquery")
}

# Load required package
library(GEOquery)

# Download GEO dataset metadata
geo_data <- getGEO(
  "GSE223493",
  GSEMatrix = TRUE,
  getGPL = FALSE
)

# Extract the ExpressionSet object
eset <- geo_data[[1]]

# Extract sample metadata
sample_info <- pData(eset)

# Inspect dataset dimensions
cat("Number of samples and metadata columns:\n")
print(dim(sample_info))

# Display sample titles
cat("\nSample titles:\n")
print(sample_info$title)

# Display all metadata columns
cat("\nMetadata column names:\n")
print(colnames(sample_info))

# Display experimental characteristics
characteristics_cols <- grep(
  "characteristics",
  colnames(sample_info),
  value = TRUE
)

print(sample_info[, characteristics_cols, drop = FALSE])

# Save metadata for further analysis
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)

write.csv(
  sample_info,
  "data/processed/GSE223493_sample_metadata.csv",
  row.names = FALSE
)

cat("\nMetadata inspection completed.\n")
