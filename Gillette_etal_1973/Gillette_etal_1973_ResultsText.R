## Gillette_etal_1973_ResultsText.R -- snapshot -> analysis CSV + public TSV
##
## Gillette, R. G., Brown, R., Herman, P., Vernon, S., & Vernon, J. (1973).
## The auditory sensitivity of the lemur. American Journal of Physical
## Anthropology, 38(2), 365-370. doi:10.1002/ajpa.1330380234
##
## *** N.B. on year/filename discrepancy ***
## The source PDF supplied in this folder is filed as
## "Gillette-2005-The auditory sensitivity of the.pdf" (filename implies
## year 2005), but the PDF's own title page, running head, and every
## in-text citation confirm this is actually Gillette, Brown, Herman,
## Vernon & Vernon (1973), American Journal of Physical Anthropology 38(2):
## 365-370 (PMID 4689764; DOI 10.1002/ajpa.1330380234; confirmed against
## Sci-Hub, Europe PMC, and Wikidata, all of which list it as a March 1973
## publication). The folder name Gillette_etal_1973 is CORRECT; the PDF's
## own filename year (2005) is the erroneous label and is NOT used anywhere
## in this registry entry. See README N.B. section.
##
## Source is a born-digital PDF with a clean text layer; no printed data
## table gives a full audiogram (Table 1 is animal demographics; Table 2 is
## a test-retest method-comparison table, not the primary audiogram). The
## paper's own headline quantitative result -- a 60-dB hearing range of
## 1-32 kHz for Lemur catta -- is stated in the Abstract, and is frozen
## verbatim in the snapshot.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Gillette_etal_1973_ResultsText"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)
## step 48: the frozen snapshot is read from the private copy, not from the redacted twin
if (!exists("evom1_source_file", mode = "function")) local({
  d <- normalizePath(folder, mustWork = FALSE)      # the script has done setwd(folder): the script folder is the start of the search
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
## step 48: the frozen snapshot is a redacted twin in the public tree; its text is read from the private copy
## (sources root, same relative path).  Never returns a redacted twin; stops with PRIVATE SOURCE NOT MOUNTED instead.
.s48_snap <- function(folder, name) {
  if (!exists("evom1_verbatim_file", mode = "function")) {           # helper file without evom1_verbatim_file(): serve only an unredacted file
    p <- file.path(folder, name)
    if (file.exists(p) && grepl("sha256:[0-9a-f]{16}([|\",\t\r\n]|$)", readChar(p, min(file.size(p), 200000), useBytes = TRUE), useBytes = TRUE))
      stop("PRIVATE SOURCE NOT MOUNTED: ", basename(folder), "/", name, " (redacted twin; _helpers/source_files.R has no evom1_verbatim_file)", call. = FALSE)
    return(p)
  }
  p <- evom1_verbatim_file(basename(folder), name, must_exist = FALSE)
  if (!is.na(p)) return(p)
  if (!file.exists(file.path(folder, name))) return(file.path(folder, name))               # nothing exists yet: a first capture
  evom1_verbatim_file(basename(folder), name)                                             # only the twin exists: stops
}
snapshot_csv <- .s48_snap(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA

## 1. PACKAGES ------------------------------------------------------
library(tidyverse)
library(readxl)

## 2. LOAD ----------------------------------------------------------
# The frozen CSV has an unquoted comma in the trailing page locator.
lines <- readLines(snapshot_csv, encoding = "UTF-8")
stopifnot(length(lines) == 2L)
lines[2] <- sub(',(Abstract and Discussion \\(p\\. [0-9]+, [0-9]+\\))$',
                ',"\\1"', lines[2])
snap <- read.csv(text = paste(lines, collapse = "\n"), stringsAsFactors = FALSE,
                 check.names = FALSE, row.names = NULL)
stopifnot(ncol(snap) == 4L, snap$Species == "Lemur catta",
          snap$Location == "Abstract and Discussion (p. 365, 369)")
quote <- snap[["Quoted text (verbatim)"]]
capture <- function(pattern) {
  groups <- regmatches(quote, regexec(pattern, quote))[[1]]
  if (length(groups) < 2L) stop("Expected hearing statement missing from snapshot")
  as.numeric(groups[-1L])
}
tested <- capture("frequency range ([0-9.]+) Hz to ([0-9.]+) kHz")
limits <- capture("at least ([0-9.]+) dB below one dyne/cm2 from ([0-9.]+) kHz to ([0-9.]+) kHz")

final.dataframe <- tibble(
  species_sci = snap$Species, common_name = snap[["Common name"]],
  sensitivity_criterion_db_below_1dyne_cm2 = limits[1],
  range_low_khz = limits[2], range_high_khz = limits[3],
  tested_range_low_khz = tested[1] / 1000, tested_range_high_khz = tested[2],
  data_role = "primary",
  source = "Gillette et al. (1973) Abstract/Discussion"
)
stopifnot(nrow(final.dataframe) == nrow(snap))

## 3. WRITE CSV + PUBLIC TSV ------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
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
  item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$", item_encoded))
    stop("No usable 'Item encoded' in the item registry for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "")
} else warning("__Public not mounted; TSV not written -- copy later")
