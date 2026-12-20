# Caspar_etal_2022_Supplementaryfile3.R
#
# Purpose
#   Turn Caspar et al. 2022 eLife Supplementary File 3 (the ecology / female
#   endocranial volume / tool-use table used in their handedness analysis) into a
#   lean, analysis-ready CSV. The supplied xlsx IS the frozen snapshot.
#   Column meanings are in
#   reference_tables/Caspar_etal_2022_Supplementaryfile3_definitions.csv.
#
# Input
#   elife-77875-supp3-v1.xlsx        (one sheet)
#
# Outputs
#   Caspar_etal_2022_Supplementaryfile3.csv        one row per species (38 rows)
#   <DOI>.tsv in __Public/comparative-data/         DOI-named tab-separated copy

## step 48: the supplement is read through the helper (public tree first, then the sources root)
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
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

snapshot_file <- evom1_source_file("Caspar_etal_2022", "elife-77875-supp3-v1.xlsx")

# The header has two 'Reference' and two 'Notes' columns, so read by position.
raw <- read_excel(snapshot_file, col_names = FALSE, col_types = "text", skip = 1)
names(raw) <- c("Family","Species","ecology","ecology_ref","female_endocranial_volume_ml",
                "endocranial_volume_ref","endocranial_volume_notes","habitual_tool_use",
                "tool_use_ref","tool_use_notes","name_in_tree")

na_blank <- function(x) ifelse(is.na(x) | x %in% c("", "N.A."), NA_character_, x)

final.dataframe <- raw %>%
  filter(!is.na(Species)) %>%
  mutate(
    female_endocranial_volume_ml = suppressWarnings(as.numeric(female_endocranial_volume_ml)),
    tool_use_ref  = na_blank(tool_use_ref),
    ecology_ref   = na_blank(ecology_ref),
    endocranial_volume_notes = na_blank(endocranial_volume_notes),
    tool_use_notes           = na_blank(tool_use_notes),
    source = "Caspar_etal_2022"
  )

options(scipen = 999)

## ---- SAVE: local CSV + DOI-named TSV in the shared database folder --------
write.csv(final.dataframe, file = paste0(item_name, ".csv"), row.names = FALSE)
message("Wrote ", item_name, ".csv  (", nrow(final.dataframe), " rows)")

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
  warning("No 'Item encoded' (DOI) found for '", item_name, "' in the item registry; TSV copy skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV copy skipped.")
} else {
  write.table(final.dataframe, file = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}
message("Rows: ", nrow(final.dataframe))
