# Bauernfeind_etal_2013_Table2.R
#
# Preparation step. Turn the journal-faithful snapshot of Bauernfeind et al. (2013)
# Table 2 -- the per-INDIVIDUAL, shrinkage-corrected volumes of the RIGHT insula and
# its subdivisions in humans and great apes -- into a lean, analysis-ready CSV/TSV.
# Output comes from the snapshot only.  This is the right-hemisphere counterpart of
# Table 1 (left); together they give whole-insula (both-hemisphere) volumes downstream
# (see __merging_volumes/volumes_compiled.R, Phase-4 hemisphere reconciliation).
#
# Snapshot layout (Bauernfeind_etal_2013_Table2_snapshot.xlsx, sheet Table2):
# caption, volume-block heading, printed column header, then 15 individual rows.
# Full binomial on the first individual of each species,
# abbreviated ("H. sapiens") thereafter.  Volumes are cm3, exactly as printed.
#
# THIS script expands the abbreviated species names (carry the genus down) and converts
# cm3 -> mm3 (x1000).  Because the table is the RIGHT insula, the five insula columns
# carry the Barger-style _R side tag.  One row per individual (15).
#
# Input  : Bauernfeind_etal_2013_Table2_snapshot.xlsx   sheet: Table2
# Outputs: Bauernfeind_etal_2013_Table2.csv             one row per individual (15)
#          <DOI>.tsv in __Public/comparative-data/        named from the item registry

suppressPackageStartupMessages({
  library(readxl); library(readr); library(dplyr); library(tidyr); library(stringr)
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
options(scipen = 999)

snapshot_file  <- paste0(item_name, "_snapshot.xlsx")
snapshot_sheet <- "Table2"

num <- function(x) parse_number(as.character(x), na = c("", "-", "\u2013", "\u2014", "NA", "n.a."))

raw <- read_excel(snapshot_file, sheet = snapshot_sheet, skip = 3,
                  col_types = "text")
names(raw) <- c("species_disp", "individual", "granular_cm3", "dysgranular_cm3",
                "agranular_cm3", "FI_cm3", "total_insula_cm3")

# expand abbreviated species: carry the most recent full genus down onto "H. sapiens" rows
dat <- raw %>%
  filter(!is.na(individual), str_squish(individual) != "") %>%
  mutate(genus_tok  = word(str_squish(species_disp), 1),
         full_genus = ifelse(str_detect(genus_tok, "\\.$"), NA_character_, genus_tok)) %>%
  fill(full_genus, .direction = "down") %>%
  mutate(Species = ifelse(str_detect(genus_tok, "\\.$"),
            str_squish(paste(full_genus, word(str_squish(species_disp), 2, -1))),
            str_squish(species_disp)))

final.dataframe <- dat %>% transmute(
  Species,
  Individual         = str_squish(individual),
  # Table 2 is the RIGHT insula; tag the five insula measures with _R. cm3 -> mm3.
  granular_R_mm3     = num(granular_cm3)     * 1000,
  dysgranular_R_mm3  = num(dysgranular_cm3)  * 1000,
  agranular_R_mm3    = num(agranular_cm3)    * 1000,
  FI_R_mm3           = num(FI_cm3)           * 1000,
  total_insula_R_mm3 = num(total_insula_cm3) * 1000)

## ---- SAVE: local CSV + DOI-named TSV ----
write.csv(final.dataframe, file = paste0(item_name, ".csv"), row.names = FALSE)
message("Wrote ", item_name, ".csv  (", nrow(final.dataframe), " individuals, ",
        dplyr::n_distinct(final.dataframe$Species), " species)")

## ---- also write the DOI-coded TSV to __Public/comparative-data/ (skipped if shared repo absent) ----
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
  warning("No 'Item encoded' (DOI) for '", item_name, "' in the item registry; TSV skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
} else {
  write.table(final.dataframe, file = file.path(tsv_dir, paste0(item_encoded, ".tsv")), sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}
