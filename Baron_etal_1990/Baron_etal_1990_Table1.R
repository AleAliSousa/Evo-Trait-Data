# Baron et al. (1990). Comparison of brain structure volumes... trigeminal complex. Table 1.
# Build step only: frozen snapshot -> clean analysis CSV -> DOI-coded public TSV.
# Output file names are derived from this script name.

suppressPackageStartupMessages({
  library(readxl)
  library(readr)
  library(dplyr)
  library(stringr)
})

options(scipen = 999)

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run / line-by-line
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source/Run (save first).", call. = FALSE)
})

folder       <- dirname(.sp)
item_name    <- tools::file_path_sans_ext(basename(.sp))
snapshot_xlsx <- paste0(item_name, "_snapshot.xlsx")
output_csv   <- paste0(item_name, ".csv")
base         <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## ---- read the frozen snapshot ----
header_rows <- 3L

num <- function(x) parse_number(as.character(x), na = c("", "-", "NA", "n.a.", "__"))

raw <- read_excel(
  snapshot_xlsx,
  sheet = "Table1",
  col_names = FALSE,
  col_types = "text"
)

dat <- raw %>% slice(-(seq_len(header_rows)))
stopifnot(ncol(dat) == 9L)
lookup <- read.csv(file.path("reference_tables", paste0(item_name, "_species_lookup.csv")),
                   stringsAsFactors = FALSE)

side_data <- function(side, species_col, volume_col) {
  tibble(
    source_side = side,
    source_label = dat[[species_col]],
    volume = num(dat[[volume_col]])
  ) %>% filter(!is.na(volume))
}

measurements <- bind_rows(side_data("L", 1L, 2L), side_data("R", 6L, 7L))
stopifnot(nrow(measurements) == 78L)

clean <- measurements %>%
  left_join(lookup, by = c("source_side", "source_label")) %>%
  { if (anyNA(.$species)) stop("Unmapped source species label", call. = FALSE); . } %>%
  arrange(analysis_order) %>%
  transmute(
    Species = species,
    Complexus_sensorius_trigeminalis_mm3 = volume
  )

write.csv(clean, output_csv, row.names = FALSE)

## ---- public TSV: look up DOI/PMID code from the item registry ----
tsv_dir <- file.path(base, "__Public/comparative-data")
item_encoded <- if (!is.na(base) && file.exists(file.path(base, "_PUBLIC_ROOT.md"))) {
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
  unname(evom1_item_encoded(item_name, must_exist = FALSE))
} else NA_character_

if (is.na(item_encoded) || !nzchar(item_encoded)) {
  warning("No 'Item encoded' for '", item_name, "' in the item registry; TSV skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
} else {
  write.table(
    clean,
    file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")),
    sep = "\t",
    row.names = FALSE
  )
}
