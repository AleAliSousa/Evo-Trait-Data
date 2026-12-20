# Matano_etal_1985_a_Table1.R
#
# Preparation step. Turn the journal-faithful snapshot of Matano, Baron, Stephan &
# Frahm (1985), "Volume comparisons in the cerebellar complex of primates. II.
# Cerebellar nuclei" (Folia Primatol. 44:182-203, DOI 10.1159/000156212) Table I
# into a lean, analysis-ready CSV. Output comes from the snapshot only.
#
# (Folder/registry now consistent: this folder = registry sequence 'a' = the
# cerebellar-nuclei paper; the data token is Matano1985a throughout.)
#
# Snapshot layout (the volumes columns of the printed Table I): row1 caption, row2
# headers, row3 printed column numbers (1)-(8), then species rows in code order
# with grade header rows (Insectivora / Scandentia / Prosimians / Simians). The
# four measured nuclear volumes are total (TCN), medial (MCN), interpositus (ICN),
# lateral (LCN); the printed size-index / ratio / percentage columns are derived
# and recomputed downstream (not transcribed).
#
# Input  : Matano_etal_1985_a_Table1_snapshot.xlsx       sheet: Table1
# Outputs: Matano_etal_1985_a_Table1.csv                 one row per species (56)
#          <DOI>.tsv in __Public/comparative-data/         named from the item registry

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
snapshot_file  <- "Matano_etal_1985_a_Table1_snapshot.xlsx"
snapshot_sheet <- "Table1"
output_file    <- "Matano_etal_1985_a_Table1.csv"
header_rows    <- 3L

pos <- c("code","species_disp","n_raw","body_weight_g","TCN_mm3","MCN_mm3","ICN_mm3","LCN_mm3")
num <- function(x) parse_number(as.character(x), na = c("", "-", "–", "—", "NA", "n.a.", "__"))

raw <- read_excel(snapshot_file, sheet = snapshot_sheet, col_names = FALSE, col_types = "text")
dat <- raw %>% slice(-(seq_len(header_rows)))
names(dat)[seq_along(pos)] <- pos

final.dataframe <- dat %>%
  filter(!is.na(num(TCN_mm3))) %>%   # species rows = numeric total-nuclei volume (drops grade headers)
  transmute(
    code                = as.integer(num(code)),
    Species = str_squish(species_disp),
    n                   = as.integer(num(n_raw)),
    body_weight_g       = num(body_weight_g),
    TCN_mm3             = num(TCN_mm3),   # total cerebellar nuclei
    MCN_mm3             = num(MCN_mm3),   # medial
    ICN_mm3             = num(ICN_mm3),   # interpositus
    LCN_mm3             = num(LCN_mm3)    # lateral
  )

options(scipen = 999)

## ---- SAVE: local CSV + DOI-named TSV (standard registry lookup by Item name) ----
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
  warning("No 'Item encoded' for '", item_name, "' in the item registry; TSV skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
} else {
  write.table(final.dataframe, file = file.path(tsv_dir, paste0(item_encoded, ".tsv")), sep = "	", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}
