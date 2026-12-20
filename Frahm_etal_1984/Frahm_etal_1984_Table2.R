## Frahm HD, Stephan H, Baron G (1984). Comparison of brain structure volumes...
## Table 2.
##
## Build step only: frozen snapshot -> clean analysis CSV -> DOI/PMID-coded public TSV.
## Input : <script stem>_snapshot.xlsx
## Output: <script stem>.csv
##         <Item encoded>.tsv in __Public/comparative-data/ (named from the item registry)

options(scipen = 999)
suppressPackageStartupMessages({
  library(readxl); library(readr); library(dplyr); library(stringr)
})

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
folder        <- dirname(.sp)
item_name     <- tools::file_path_sans_ext(basename(.sp))
source_name   <- sub("_Table[^_]*$", "", item_name)
snapshot_xlsx <- paste0(item_name, "_snapshot.xlsx")
output_csv    <- paste0(item_name, ".csv")
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## ---- read the frozen snapshot ----
header_rows <- 5L
cols <- c(
  "species_disp", "ASV_percent_BrW", "ASV_percent_TV", "ASV_percent_NV",
  "ASW_percent_NW", "ASG_percent_NG", "ASG1_percent_NG1",
  "ASG2_6_percent_NG2_6", "ASG_percent_ASV", "ASG1_percent_ASG",
  "ASG_to_CGL_ratio"
)
num <- function(x) parse_number(as.character(x), na = c("", "-", "–", "—", "NA", "n.a.", "__"))
raw <- read_excel(snapshot_xlsx, sheet = "Table2", col_names = FALSE,
                  col_types = "text", .name_repair = "minimal")
stopifnot(ncol(raw) == 13L)
dat <- raw[-seq_len(header_rows), c(1L, 4L:13L)]
names(dat) <- cols
lookup <- read.csv("reference_tables/Frahm_etal_1984_Table2_species_lookup.csv",
                   stringsAsFactors = FALSE)

## Table 2 shares the Tables 1-3 species-name footnote.
footnote_file <- file.path("reference_tables", "Frahm_etal_1984_Table1_footnotes.csv")
if (!file.exists(footnote_file)) {
  stop("Missing shared Tables 1-3 footnote file: ", footnote_file, call. = FALSE)
}
footnotes <- read_csv(footnote_file, show_col_types = FALSE)

clean <- dat %>%
  inner_join(lookup, by = c("species_disp" = "source_label")) %>%
  arrange(analysis_order) %>%
  transmute(
    Species = str_squish(species_disp),
    across(all_of(cols[-1]), num),
    source = source_name
  ) %>%
  left_join(
    footnotes %>% select(species_in_table, former_name_stephan1981),
    by = c(Species = "species_in_table")
  )

if (nrow(clean) != 44L) stop("Expected 44 species rows; found ", nrow(clean), ".", call. = FALSE)
if (anyDuplicated(clean$Species)) stop("Duplicate species remained after parsing Table 2.", call. = FALSE)
if (any(clean$ASG_percent_ASV <= 0 | clean$ASG_percent_ASV > 100, na.rm = TRUE)) {
  stop("ASG_percent_ASV contains values outside (0, 100].", call. = FALSE)
}
write.csv(clean, output_csv, row.names = FALSE)

## ---- public TSV: look up the DOI/PMID code from the item registry ----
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
  write.table(clean, file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")))
}
message("Wrote ", output_csv, " (", nrow(clean), " species)")
