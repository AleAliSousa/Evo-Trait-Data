# Baron, Stephan & Frahm 1996, Table8: volumes of net brain (NET), ventricles (VENT) and rests (REST). Only the mm3 columns are printed measurements; the percentage columns are the book's own derivation against the standard brain volume and are carried for reference.
# Frozen source: Baron_etal_1996_Table8_snapshot.csv, produced by the coordinate-based
# PDF transcription in Baron_etal_1996_Table8_snapshot.R, which is checked on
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

source(file.path(paper_dir, "_read_baron_multpage.R"))
snapshot <- read_baron_multpage(
  file.path(paper_dir, paste0(item_name, "_snapshot.csv")),
  "Table8", c("n", "NET_mm3", "NET_pct", "VENT_mm3", "VENT_pct", "REST_mm3", "REST_pct"), 46L
)
if (!is.null(snapshot$is_header)) {
  ## read.csv() types an is_header column holding only "TRUE"/"" as LOGICAL
  ## (TRUE/NA), and an all-blank one as all-NA. `is_header != "TRUE"` is then
  ## NA on every species row, and indexing with NA turns those rows into all-NA
  ## rows -- which is what tripped the missing-species stop below. Compare as
  ## text and treat blank/NA as "not a header".
  hdr <- toupper(trimws(as.character(snapshot$is_header)))
  hdr <- !is.na(hdr) & hdr == "TRUE"
  snapshot <- snapshot[!hdr, , drop = FALSE]
  snapshot$species_row <- seq_len(nrow(snapshot))
}
stopifnot(nrow(snapshot) == 272L, identical(snapshot$species_row, seq_len(272L)))

final.dataframe <- data.frame(
  species_row = snapshot$species_row,
  Species_Baron1996 = trimws(snapshot$species_printed),
  n = as.numeric(snapshot$n),
  net_brain_mm3 = as.numeric(snapshot$NET_mm3),
  net_brain_pct_of_standard = as.numeric(snapshot$NET_pct),
  ventricles_mm3 = as.numeric(snapshot$VENT_mm3),
  ventricles_pct_of_standard = as.numeric(snapshot$VENT_pct),
  rests_mm3 = as.numeric(snapshot$REST_mm3),
  rests_pct_of_standard = as.numeric(snapshot$REST_pct),
  source_pdf_page = snapshot$source_pdf_page,
  stringsAsFactors = FALSE
)

required <- c("species_row", "Species_Baron1996", "net_brain_mm3", "ventricles_mm3", "rests_mm3")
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

