## Smaers JB et al. (2011) Brain Behav Evol 77:67-78 — Supplementary Table 2
## Cumulative white/grey volume (cm3) up to the 5th section of the anterior frontal (Figs 2,4,5).
## Source: 000323671_sm_suppltables.pdf (p.2). Snapshot -> clean.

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

setwd(folder)
options(scipen = 999)
raw <- read.csv("Smaers_etal_2011_a_SupplementaryTable2_snapshot.csv", skip = 1, check.names = FALSE, stringsAsFactors = FALSE)
names(raw) <- c("Individual", "Section interval 5 left white", "Section interval 5 left grey", "Section interval 5 right white", "Section interval 5 right grey")
sp  <- sub("^([A-Z][a-z]+ [a-z]+).*$", "\\1", raw$Individual)
cat <- trimws(sub("^[A-Z][a-z]+ [a-z]+", "", raw$Individual))
g <- function(col) raw[[col]]
clean <- data.frame(species=sp, catalogue_number=cat,
  sec5_white_left_cm3=g("Section interval 5 left white"), sec5_grey_left_cm3=g("Section interval 5 left grey"),
  sec5_white_right_cm3=g("Section interval 5 right white"), sec5_grey_right_cm3=g("Section interval 5 right grey"),
  sec5_white_total_cm3=g("Section interval 5 left white")+g("Section interval 5 right white"),
  sec5_grey_total_cm3 =g("Section interval 5 left grey") +g("Section interval 5 right grey"),
  source="Smaers_etal_2011", stringsAsFactors=FALSE)

## ---- SAVE: local CSV + DOI-named TSV ----
library(readxl)
final.dataframe <- clean
write.csv(final.dataframe, file = file.path(folder, paste0(item_name, ".csv")), row.names = FALSE)
message("Wrote ", item_name, ".csv  (", nrow(final.dataframe), " rows)")

if (is.na(base)) {
  warning("Repo root not found; TSV skipped.")
} else {
  tsv_dir     <- file.path(base, "__Public", "comparative-data")
  
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  filecodes <- evom1_registry_items(table = "main", na_empty = TRUE)
  
  norm_key <- function(x) tolower(gsub("[ _]", "", as.character(x)))
  item_encoded <- filecodes$"Item encoded"[match(norm_key(item_name), norm_key(filecodes$"Item name"))]
  
  if (is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' (DOI) for '", item_name, "' in the item registry; TSV skipped.")
  } else if (!dir.exists(tsv_dir)) {
    warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
  } else {
    write.table(final.dataframe,
                file = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
                sep = "\t", row.names = FALSE)
    message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
  }
}
