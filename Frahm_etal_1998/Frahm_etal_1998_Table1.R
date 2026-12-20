## Frahm HD, Zilles K, Schleicher A, Stephan H (1998). The size of the middle temporal area in primates. J Hirnforsch 39(1):45-54. Table 1. PMID 9672110.
## Build step only: frozen snapshot -> clean analysis CSV -> PMID-coded public TSV.
## Input : <script stem>_snapshot.xlsx
## Output: <script stem>.csv
##         <Item encoded>.tsv in __Public/comparative-data/ (named from the item registry)

options(scipen = 999)
suppressPackageStartupMessages({
  library(readxl)
  library(readr)
  library(dplyr)
  library(stringr)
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
folder        <- dirname(.sp)                              # this paper's folder
item_name     <- tools::file_path_sans_ext(basename(.sp))  # = file name, matches the item registry
source_name   <- sub("_(Table|TABLE).*", "", item_name)   # e.g., Frahm_etal_1998_Table1 -> Frahm_etal_1998
snapshot_xlsx <- paste0(item_name, "_snapshot.xlsx")
output_csv    <- paste0(item_name, ".csv")                 # project convention: output derives from script name
base          <- local({                                   # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## ---- read the frozen snapshot ----
snapshot_sheet <- "Table1"
header_rows <- 3L   # caption, headings, and units as in the printed table

pos <- c(
  "species_disp",
  "body_weight_g",
  "brain_weight_mg",
  "Area_striata_grey_matter_mm3",
  "Middle_temporal_visual_area_mm3",
  "Corpus_geniculatum_laterale_mm3"
)

num <- function(x) parse_number(as.character(x), na = c("", "-", "NA", "n.a.", "__"))

raw <- read_excel(snapshot_xlsx, sheet = snapshot_sheet, col_names = FALSE, col_types = "text")

dat <- raw %>%
  slice(-(seq_len(header_rows)))

names(dat)[seq_along(pos)] <- pos

lookup <- read.csv(file.path("reference_tables", paste0(item_name, "_species_lookup.csv")),
                   stringsAsFactors = FALSE)
stopifnot(!anyDuplicated(lookup$source_label), !anyDuplicated(lookup$species))

## ---- clean ----
clean <- dat %>%
  filter(!is.na(num(Middle_temporal_visual_area_mm3))) %>%
  left_join(lookup, by = c("species_disp" = "source_label")) %>%
  { if (anyNA(.$species)) stop("Unmapped source species label in snapshot", call. = FALSE); . } %>%
  arrange(analysis_order) %>%
  transmute(
    species = species,
    n = as.integer(num(str_extract(species_disp, "(?<=\\(n=)\\d+(?=\\))"))),
    middle_temporal_visual_area_mm3 = num(Middle_temporal_visual_area_mm3),
    area_striata_grey_matter_mm3 = num(Area_striata_grey_matter_mm3),
    corpus_geniculatum_laterale_mm3 = num(Corpus_geniculatum_laterale_mm3),
    body_weight_g = num(body_weight_g),
    brain_weight_mg = num(brain_weight_mg),
    source = source_name
  )

write.csv(clean, output_csv, row.names = FALSE)

## ---- public TSV: look up the DOI/PMID code from the item registry (don't hardcode) ----
tsv_dir <- file.path(base, "__Public/comparative-data/")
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
  write.table(clean, file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
}
