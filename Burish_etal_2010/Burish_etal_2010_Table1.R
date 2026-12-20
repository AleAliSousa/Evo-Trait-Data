## Burish_etal_2010_Table1.R -- reads Burish_etal_2010_Table1_snapshot.csv (written by Burish_etal_2010_Table1_snapshot.R); builds the analysis CSV + public TSV.
## 0. PATHS (NO setwd) -------------------------------------------------------

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))  # = file name (matches the item registry)
base <- dataset_root <- local({                                      # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

paper_dir <- here::here("Burish_etal_2010")
dataset_root  <- dirname(paper_dir)
table_name    <- "Burish_etal_2010_Table1"
snapshot_csv  <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv     <- file.path(paper_dir, paste0(table_name, ".csv"))
public_tsv_dir<- file.path(dataset_root, "__Public", "comparative-data")
## 1. PACKAGES ---------------------------------------------------------------
library(tidyverse)
library(stringr)
library(readxl)
## 2. READ SNAPSHOT ---------------------------------------------------------
# Frozen snapshot written by Burish_etal_2010_Table1_snapshot.R (this script only reads it).
df1 <- read.csv(snapshot_csv, skip = 1L, colClasses = "character", check.names = FALSE)
## 3. MAKE DATA READABLE -----------------------------------------------------
result_df <- df1
# Replace "n.a." with NA in the entire dataframe
result_df <- as.data.frame(sapply(result_df, function(x) gsub("n\\.a\\.", NA, x)))
# Delete the row where Species = "Variation"
result_df <- result_df[-which(result_df$Species == "Variation"), , drop = FALSE]
row.names(result_df) <- NULL
# For every column that carries a "±" (mean ± SD), add an empty "<col>_SD" column
for (col in colnames(result_df)) {
  if (any(grepl("±$", result_df[[col]]))) {
    new_col_name <- paste0(col, "_SD")
    result_df[[new_col_name]] <- NA
  }
}
# Copy each SD (the row below a mean that ends in "±") into its "_SD" column
for (i in 1:(nrow(result_df) - 1)) {
  if (any(sapply(result_df[i, ], function(cell) grepl("±$", cell)))) {
    cols_with_pm <- colnames(result_df)[sapply(result_df[i, ], function(cell) grepl("±$", cell))]
    for (col_pm in cols_with_pm) {
      col_sd <- paste0(col_pm, "_SD")
      result_df[i, col_sd] <- result_df[i + 1, col_pm]
    }
  }
}
# Delete rows where Species is NA, strip the trailing "±", drop blank Species rows
result_df <- result_df[!is.na(result_df$Species), ]
result_df[] <- lapply(result_df, function(x) gsub("±$", "", x))
result_df <- result_df[result_df$Species != "", ]
row.names(result_df) <- NULL
# Remove commas and convert all non-Species columns to numeric
columns_to_convert <- names(result_df)[names(result_df) != "Species"]
result_df[columns_to_convert] <- lapply(result_df[, columns_to_convert], function(x) gsub(",", "", x))
result_df[columns_to_convert] <- lapply(result_df[columns_to_convert], as.numeric)
## 4. CORRECT SPECIES NAME ---------------------------------------------------
result_df$Species[result_df$Species == "Otolemur garnetti"] <- "Otolemur garnettii"
options(scipen = 999)
## 5. SAVE (LOCAL CSV + PUBLIC TSV) ------------------------------------------
final.dataframe <- result_df
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(dataset_root, "_helpers", "item_registry.R")))) source(file.path(dataset_root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(table_name, must_exist = FALSE))
if (is.na(item_encoded)) stop("No 'Item encoded' in the item registry for: ", table_name)
write.csv(final.dataframe, final_csv, row.names = FALSE)
dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
write.table(
  final.dataframe,
  file = file.path(public_tsv_dir, paste0(item_encoded, ".tsv")),
  sep = "\t", row.names = FALSE
)
