## Elston, Benavides-Piccione & DeFelipe (2001). The pyramidal cell in
## cognition: a comparative study in human and monkey. The Journal of
## Neuroscience, 21:RC163 (1-5).
## Table 1. Peak branching complexity, size, and spine density of the basal
## dendrites of layer III pyramidal cells
##
## Input  : Elston_etal_2001_Table1_snapshot.csv (hand-transcribed, verbatim
##          copy of the printed Table 1, p. 2 of the article PDF)
## Output : Elston_etal_2001_Table1.csv
##          __Public/comparative-data/<Item encoded>.tsv
##
## No numeric re-derivation is performed; peak branching complexity, basal
## dendritic field area, and maximum spine density are carried through as
## printed for each of 3 species x 3 cortical regions.

options(scipen = 999)

## Locate this script: source() or RStudio's Source button (source() keeps the path
## in `ofile`), Rscript file.R (--file=), or lines run from the RStudio editor.
.sp <- local({
  for (f in rev(sys.frames())) {
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, source() the file, or run it from the RStudio editor ",
       "(save it first).", call. = FALSE)
})

folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))

base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) {
    d <- dirname(d)
  }
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})

setwd(folder)

dat <- read.csv(
  paste0(item_name, "_snapshot.csv"),
  stringsAsFactors = FALSE,
  check.names = FALSE,
  colClasses = "character"
)
metric <- rep(NA_character_, nrow(dat))
for (i in seq_len(nrow(dat))) {
  if (dat[[1L]][i] %in% c("Peak branching complexity (mean ± SD)",
                            "Basal dendritic field areas (× 10⁴ µm²) (mean ± SD)",
                            "Maximum spine density per 10 µm (mean ± SEM)")) {
    metric[i] <- dat[[1L]][i]
  } else if (i > 1L) metric[i] <- metric[i - 1L]
}
keep <- dat[[1L]] %in% c("Marmoset", "Macaque", "Human")
source_rows <- dat[keep, , drop = FALSE]
metric <- metric[keep]
species_order <- c("Marmoset", "Macaque", "Human")
region_order <- c("Occipital", "Temporal", "Prefrontal")
split_cell <- function(x) as.numeric(trimws(strsplit(x, "±", fixed = TRUE)[[1L]]))
out <- list()
for (sp in species_order) for (region in region_order) {
  row <- list(Species = sp, Region = region)
  for (m in seq_len(3L)) {
    val <- split_cell(source_rows[source_rows[[1L]] == sp & metric == unique(metric)[m], region][[1L]])
    stem <- c("Peak_branching_complexity", "Basal_dendritic_field_area_1e4um2",
              "Max_spine_density_per_10um")[m]
    row[[paste0(stem, "_mean")]] <- val[1L]
    row[[paste0(stem, if (m == 3L) "_SEM" else "_SD")]] <- val[2L]
  }
  out[[length(out) + 1L]] <- row
}
dat <- do.call(rbind.data.frame, c(out, stringsAsFactors = FALSE))

csv_file <- paste0(item_name, ".csv")

write.csv(
  dat,
  csv_file,
  row.names = FALSE,
  na = ""
)

message("Rows: ", nrow(dat))
message("CSV: ", basename(csv_file))

if (!is.na(base)) {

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

  if (!is.na(item_encoded) && nzchar(item_encoded)) {

    write.table(
      dat,
      file.path(
        base,
        "__Public",
        "comparative-data",
        paste0(item_encoded, ".tsv")
      ),
      sep = "\t",
      row.names = FALSE,
      quote = TRUE,
      na = ""
    )

    message("Wrote public file: ", item_encoded, ".tsv")
  }
}
