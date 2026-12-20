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

paper_dir <- here::here("Karl_etal_2024")
dataset_root  <- dirname(paper_dir)
table_name    <- "Karl_etal_2024_TABLE1"
# outputs
snapshot_csv  <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv     <- file.path(paper_dir, paste0(table_name, ".csv"))
public_tsv_dir<- file.path(dataset_root, "__Public", "comparative-data")
## 1. SOURCE (frozen snapshot written by Karl_etal_2024_TABLE1_snapshot.R) ----------
library(tidyverse)
library(dplyr)
library(tidyr)
library(readxl)
df3 <- read.csv(snapshot_csv, check.names = FALSE, colClasses = "character", stringsAsFactors = FALSE)
## 4. MAKE DATA READABLE -----------------------------------------------------
## 4.1 Extract trailing reference letters from brain mass
##     (e.g. "675.0a" → Brain mass = 675.0, Reference = "a")
df4 <- df3 %>%
  mutate(
    Reference = str_extract(`Brain mass (g)`, "[A-Za-z]+$"),
    `Brain mass (g)` = str_remove(`Brain mass (g)`, "[A-Za-z]+$")
  )
## 4.2 Remove thousands separators and coerce numeric columns
numeric_cols <- c(
  "Neuron density (mm2)",
  "Mitochondria density (mm2)",
  "Synapse density (mm2)",
  "PSD length (nm)"
)
result_df <- df4 %>%
  mutate(
    across(
      all_of(numeric_cols),
      ~ as.numeric(str_remove_all(.x, ","))
    )
  )
## 5. SAVE (LOCAL CSV + PUBLIC TSV) ------------------------------------------
final.dataframe <- result_df
# Item encoded lookup uses table_name (script filename)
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
# Local output next to the paper
write.csv(final.dataframe, final_csv, row.names = FALSE)
# Public TSV output
dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
write.table(final.dataframe,
            file = file.path(public_tsv_dir, paste0(item_encoded, ".tsv")),
            sep = "\t", row.names = FALSE)
