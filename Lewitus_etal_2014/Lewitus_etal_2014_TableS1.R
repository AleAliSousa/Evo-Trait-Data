# Lewitus et al. 2014 — Table S1 (physiological & life-history variables) -> CSV + TSV
#
# DIGITAL-NATIVE build from an exact frozen copy of the journal workbook.
# The snapshot retains the publisher worksheet, including source row order.
# All cleaning and species mapping occur below.
#   doi:10.1371/journal.pbio.1002000
#
# 104 mammal species; 40 physiological / life-history columns. The journal's own
# header carries three spelling typos, corrected here (documented in the README):
#   Neuronal_denisty -> Neuronal_density
#   Glial_cell_denisty -> Glial_cell_density
#   Basal_metaboic_rate -> Basal_metabolic_rate
#
# Source : Lewitus_etal_2014_TableS1_snapshot.xlsx, exact copy of
#          pbio.1002000.s013.xlsx (sheet "Sheet1")
# Outputs: Lewitus_etal_2014_TableS1.csv              (104 species)
#          10.1371%2Fjournal.pbio.1002000_TableS1.tsv in __Public/comparative-data/
# QA     : private restricted_checks/Lewitus_etal_2014/comparison/
#          audits this output against the founder public TSV (0 mismatches).

library(readxl)

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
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
item_name <- tools::file_path_sans_ext(basename(.sp))          # = "Lewitus_etal_2014_TableS1"
base      <- local({                                           # repo root; NA if run alone
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

source_file <- paste0(item_name, "_snapshot.xlsx")  # frozen copy of publisher supplement

## ---- species resolver (single source of truth = _keys) ----------------------
resolve <- local({
  keydir <- if (!is.na(base)) base else folder
  key <- read.csv(file.path(keydir, "_keys/Stephan/species_key.csv"), stringsAsFactors = FALSE)
  ref <- read.csv(file.path(keydir, "_keys/species_reference.csv"),   stringsAsFactors = FALSE)$accepted_name
  km  <- setNames(key$accepted_name, tolower(trimws(key$variant_name)))
  clean_sp <- function(x) trimws(gsub("\\s+", " ", gsub("_", " ", gsub("\\*", "", x))))
  function(x) { c <- clean_sp(x)
    h <- match(tolower(c), tolower(ref)); if (!is.na(h)) return(ref[h])
    a <- km[tolower(c)]; if (!is.na(a)) return(unname(a)); c }
})

## ---- read the frozen source grid (row 1 = title, row 2 = header) ------------
src <- read_excel(source_file, sheet = "Sheet1", skip = 1, .name_repair = "minimal")
src <- as.data.frame(src, check.names = FALSE)
src <- src[!is.na(src$Species) & nzchar(trimws(src$Species)), ]   # drop any trailing blank rows

## ---- correct the journal's header typos (documented in README) --------------
typo_fix <- c(Neuronal_denisty = "Neuronal_density",
              Glial_cell_denisty = "Glial_cell_density",
              Basal_metaboic_rate = "Basal_metabolic_rate")
nm <- names(src); hit <- nm %in% names(typo_fix)
nm[hit] <- typo_fix[nm[hit]]; names(src) <- nm

## ---- harmonise species (printed name kept as Species) -----------------------
df <- cbind(species_sci = vapply(src$Species, resolve, character(1)),
            src, stringsAsFactors = FALSE)

## ---- write analysis CSV + DOI-coded public TSV -------------------------------
write.csv(df, file.path(folder, paste0(item_name, ".csv")),
          row.names = FALSE, fileEncoding = "UTF-8")

item_encoded <- if (!is.na(base)) {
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
tsv_dir <- if (!is.na(base)) file.path(base, "__Public/comparative-data") else NA_character_
if (!is.na(item_encoded) && !is.na(tsv_dir) && dir.exists(tsv_dir)) {
  write.table(df, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
} else {
  warning("Public TSV not written (item_encoded or __Public missing); wrote local CSV only.")
}
cat("Lewitus TableS1 (digital-native):", nrow(df), "species written\n")
