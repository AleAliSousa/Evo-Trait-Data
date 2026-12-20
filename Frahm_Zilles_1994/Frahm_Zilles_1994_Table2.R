# Frahm_Zilles_1994_Table2.R
#
# Preparation step. Turn the journal-faithful snapshot of Frahm & Zilles (1994),
# "Volumetric comparison of hippocampal regions in 44 primate species"
# (J. Hirnforsch. 35:343-354), into a lean, analysis-ready CSV. Output comes from
# the snapshot only.
#
# Printed Table 2 reports the volumes of six retrohippocampal regions:
# subiculum, CA1, CA2, CA3, hilus, and fascia dentata. All volumes are in mm3
# (no conversion). Species run in the printed taxonomic order with blank rows
# separating Insectivora / Prosimians / Simians (no grade headers or n column,
# as printed).
#
# THIS script reads past the 2 header rows, keeps species rows with a numeric CA1
# volume, and drops blank separators. It produces one row per species (48).
#
# Input  : Frahm_Zilles_1994_Table2_snapshot.xlsx   sheet: Table2
# Outputs: Frahm_Zilles_1994_Table2.csv             one row per species (48)
#          <PMID>.tsv in __Public/comparative-data/ named from the item registry

suppressPackageStartupMessages({
  library(readxl); library(readr); library(dplyr); library(stringr)
})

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
folder    <- dirname(.sp)                                # this paper's folder
item_name <- tools::file_path_sans_ext(basename(.sp))    # = file name, matches the item registry
base      <- local({                                     # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

snapshot_file <- "Frahm_Zilles_1994_Table2_snapshot.xlsx"
header_rows   <- 2L   # caption + column header

num <- function(x) parse_number(as.character(x), na = c("", "-", "–", "—", "NA", "n.a.", "__"))

# --- printed Table 2: retrohippocampal subfields ---
pos <- c("species_disp", "subiculum_mm3", "CA1_mm3", "CA2_mm3", "CA3_mm3", "hilus_mm3", "fascia_dentata_mm3")
raw <- read_excel(snapshot_file, sheet = "Table2", col_names = FALSE, col_types = "text")
if (ncol(raw) != length(pos)) {
  stop("Expected ", length(pos), " columns in sheet Table2; found ", ncol(raw), ".", call. = FALSE)
}
names(raw) <- pos

final.dataframe <- raw %>%
  slice(-(seq_len(header_rows))) %>%
  filter(!is.na(species_disp), !is.na(num(CA1_mm3))) %>%
  transmute(
    Species = str_squish(species_disp),
    subiculum_mm3 = num(subiculum_mm3),
    CA1_mm3 = num(CA1_mm3),
    CA2_mm3 = num(CA2_mm3),
    CA3_mm3 = num(CA3_mm3),
    hilus_mm3 = num(hilus_mm3),
    fascia_dentata_mm3 = num(fascia_dentata_mm3)
  )

if (anyDuplicated(final.dataframe$Species)) {
  stop("Duplicate species remained after parsing Table2.", call. = FALSE)
}
if (nrow(final.dataframe) != 48L) {
  warning("Expected 48 species; found ", nrow(final.dataframe), ".")
}

options(scipen = 999)

## ---- SAVE: local CSV + PMID-named TSV ----
write.csv(final.dataframe, file = paste0(item_name, ".csv"), row.names = FALSE)
message("Wrote ", item_name, ".csv  (", nrow(final.dataframe), " species)")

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
  warning("No 'Item encoded' (PMID) for '", item_name, "' in the item registry; TSV skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
} else {
  write.table(final.dataframe, file = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}
