# Baron, Stephan & Frahm 1996, Table42: Lutgemeier's (1962) subdivision of the semicortex, reprinted in the book. Secondary. The four sub-region keys are printed as abbreviations only and are not expanded in the book's Table 1 abbreviation key, so they are carried verbatim.
# Frozen source: Baron_etal_1996_Table42_snapshot.csv, produced by the coordinate-based
# PDF transcription in Baron_etal_1996_Table42_snapshot.R, which is checked on
# every run against the frozen Table 10 and Table 32 snapshots.

suppressPackageStartupMessages(library(readxl))

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
paper_dir <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
root_dir <- local({
  d <- paper_dir
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})

source(file.path(paper_dir, "_read_small_printed_table.R"))
snapshot <- read_small_printed_table(
  file.path(paper_dir, paste0(item_name, "_snapshot.csv")),
  c("SEMI", "PRPI", "TOL", "PSD", "PAM"), 162L)
stopifnot(nrow(snapshot) == 6L, identical(snapshot$species_row, seq_len(6L)))

final.dataframe <- data.frame(
  species_row = snapshot$species_row,
  Species_Baron1996 = trimws(snapshot$species_printed),
  semicortex_mm2 = as.numeric(snapshot$SEMI),
  PRPI_mm2 = as.numeric(snapshot$PRPI),
  TOL_mm2 = as.numeric(snapshot$TOL),
  PSD_mm2 = as.numeric(snapshot$PSD),
  PAM_mm2 = as.numeric(snapshot$PAM),
  source_pdf_page = snapshot$source_pdf_page,
  stringsAsFactors = FALSE
)

required <- c("species_row", "Species_Baron1996", "semicortex_mm2", "PRPI_mm2", "TOL_mm2", "PSD_mm2", "PAM_mm2")
if (any(!complete.cases(final.dataframe[required]))) {
  stop("Unexpected missing species or measurement in ", item_name)
}

local_csv <- file.path(paper_dir, paste0(item_name, ".csv"))
write.csv(final.dataframe, local_csv, row.names = FALSE, na = "")

if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root_dir, "_helpers", "item_registry.R")))) source(file.path(root_dir, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
  stop("No cached Item encoded value for ", item_name, " in the item registry")
}
public_tsv <- file.path(root_dir, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
write.table(final.dataframe, public_tsv, sep = "\t", row.names = FALSE, quote = FALSE, na = "")
message("Wrote ", local_csv, " and ", public_tsv, " (", nrow(final.dataframe), " rows)")

