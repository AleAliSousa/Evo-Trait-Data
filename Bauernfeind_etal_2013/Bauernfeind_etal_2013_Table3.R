# Bauernfeind_etal_2013_Table3.R
#
# Preparation step. Turn the journal-faithful snapshot of Bauernfeind et al. (2013)
# Table 3 -- SPECIES AVERAGES (mean +/- SD) of left and right insular subdivision
# volumes in humans and great apes -- into a tidy, analysis-ready CSV. Output comes
# from the snapshot only.
#
# Table 3 is the species-mean summary of the per-individual Tables 1 (left) and 2
# (right). It is kept as its own faithful snapshot/CSV for traceability; the merge
# (__merging_volumes) recomputes species means from the per-individual tables.
#
# Snapshot layout (Bauernfeind_etal_2013_Table3_snapshot.xlsx, sheet Table3):
# caption, left/right block headings, printed header, then 6 species rows.
# Two side-by-side blocks (left | right), each: n + the five
# subdivisions (Granular, Dysgranular, Agranular, FI, Total) printed as "mean +/- SD"
# (single value where n = 1). Volumes are cm3, exactly as printed.
#
# THIS script reshapes to tidy long form, splitting "mean +/- SD" into numeric mean / sd
# and converting cm3 -> mm3 (x1000).
#
# Input  : Bauernfeind_etal_2013_Table3_snapshot.xlsx   sheet: Table3
# Output : Bauernfeind_etal_2013_Table3.csv   (Species x hemisphere x subdivision, long)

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

suppressPackageStartupMessages({
  library(readxl); library(readr); library(dplyr); library(tidyr); library(stringr)
})
options(scipen = 999)

snapshot_file  <- paste0(item_name, "_snapshot.xlsx")
raw <- read_excel(snapshot_file, sheet = "Table3", skip = 3,
                  .name_repair = "minimal")
names(raw) <- c("Species", "n_left", "Granular_left", "Dysgranular_left",
                "Agranular_left", "FI_left", "Total_left", "n_right",
                "Granular_right", "Dysgranular_right", "Agranular_right",
                "FI_right", "Total_right")

split_mean <- function(x) suppressWarnings(as.numeric(str_trim(str_extract(x, "^[^\u00b1]+"))))
split_sd   <- function(x) suppressWarnings(as.numeric(str_trim(str_extract(x, "(?<=\u00b1).+"))))

subdiv <- c("Granular", "Dysgranular", "Agranular", "FI", "Total")
long <- bind_rows(lapply(c("left", "right"), function(side) {
  cols <- paste0(subdiv, "_", side)
  raw %>%
    select(Species, n = all_of(paste0("n_", side)), all_of(cols)) %>%
    pivot_longer(all_of(cols), names_to = "subdivision", values_to = "cell") %>%
    mutate(Species     = str_squish(Species),
           hemisphere  = side,
           n           = as.integer(n),
           subdivision = str_remove(subdivision, paste0("_", side)),
           mean_mm3    = split_mean(cell) * 1000,
           sd_mm3      = split_sd(cell)   * 1000) %>%
    select(Species, hemisphere, n, subdivision, mean_mm3, sd_mm3)
}))

write.csv(long, paste0(item_name, ".csv"), row.names = FALSE)
message("Wrote ", item_name, ".csv  (", nrow(long), " rows = ",
        n_distinct(long$Species), " species x 2 hemispheres x ", length(subdiv), " subdivisions)")

## ---- DOI-coded public TSV (__HOWTO_build_a_dataset_file.md sec 4, invariant 2) -----------
## Added 2026-08-05: the script wrote the analysis CSV but never the public TSV, so the table
## was built but unpublished. Same object, same columns - only the separator differs.
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA_character_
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
  warning("No 'Item encoded' for '", item_name, "' in the item registry; public TSV skipped.")
} else if (is.na(tsv_dir) || !dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; public TSV skipped.")
} else {
  write.table(long, file = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}
