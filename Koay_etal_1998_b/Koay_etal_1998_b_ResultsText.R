## Koay_etal_1998_b_ResultsText.R -- snapshot -> analysis CSV + public TSV
##
## Koay, G., Kearns, D., Heffner, H. E., & Heffner, R. S. (1998). Passive
## sound-localization ability of the big brown bat (Eptesicus fuscus).
## Hear Res, 119, 37-48. doi:10.1016/s0378-5955(98)00037-9
##
## NOTE ON FOLDER IDENTITY: this is the "_b" folder for the big brown bat
## (Eptesicus fuscus) sound-localization paper, NOT the unrelated,
## already-FINISHED "Koay_etal_1998" (no suffix) folder, which is a
## different DOI (10.1037%2F0735-7036.112.4.371) about a different genus
## entirely. The registry rows for this folder originally had
## H = "Koay_etal_1998" (missing the "_b") on all three candidate rows;
## these have been corrected to H = "Koay_etal_1998_b" with J/K updated to
## include the "_b" marker.
##
## Source is a born-digital PDF; the three Results-text values
## transcribed here (minimum audible angle, use of binaural cues, width of
## field of best vision) were cross-checked word-for-word against the
## extracted text layer.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Koay_etal_1998_b_ResultsText"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA

## 1. PACKAGES ------------------------------------------------------
library(tidyverse)
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, stringsAsFactors = FALSE, check.names = FALSE,
                  colClasses = "character", encoding = "UTF-8")
stopifnot(nrow(snap) == 1)

## 3. CLEAN -----------------------------------------------------------
## MAA average of 14 deg is computed by the paper's authors as the mean of
## three individual bats' thresholds (16, 12, 13 deg) -- reproduced here as
## printed, not recomputed.
final.dataframe <- tibble(
  species_row = seq_len(nrow(snap)),
  binomial    = "Eptesicus fuscus",
  common_name = "Big brown bat",
  sound_localization_threshold_deg = as.numeric(snap$`MAA average (deg)`),
  binaural_intensity_difference_cue = snap$`Binaural intensity-difference cue used`,
  binaural_phase_cue = snap$`Binaural time-difference cue used`,
  field_of_best_vision_width_deg = as.numeric(snap$`Field of best vision width (deg)`),
  data_role = "primary",
  source = "this study (Results text)"
)

## 4. WRITE CSV + PUBLIC TSV ------------------------------------------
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
