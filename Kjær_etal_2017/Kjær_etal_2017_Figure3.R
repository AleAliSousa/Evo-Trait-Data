## Kjær_etal_2017_Figure3.R -- snapshot -> analysis CSV + public TSV
##
## Kjær, M., Fabricius, K., Sigaard, R. K., & Pakkenberg, B. (2017). Neocortical
##   development in brain of young children--a stereological study. Cerebral
##   Cortex, 27(12), 5477-5484. https://doi.org/10.1093/cercor/bhw314
##
## Figure 3 (journal p. 5482) plots total bilateral neuron numbers in the
## four cortical subregions for 9 of the 10 children, with mean +/- SEM.
## The frozen snapshot is the digitization built by
## Kjær_etal_2017_Figure3_snapshot.py (template correlation and visual
## adjudication on the 645 x 448 raster; mean/SEM lines from horizontal
## runs). Subject matching is by sex and the four-lobe sum against
## Figure 2(a); the unsubdivided child is identified as the 17-month-old
## male (inference, see item README). This reader only reads the snapshot.
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })
snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)

snap <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE,
                        na.strings = "", quote = "\"", encoding = "UTF-8")
expected_cols <- c("record_id", "row_type", "figure", "panel", "structure", "measure",
                   "series_as_printed", "species_as_published", "plot_symbol", "detection",
                   "source_x_px", "source_y_px", "x_value", "x_unit", "y_value", "y_unit",
                   "matched_subject_age_months", "matched_sex", "note")
if (!identical(names(snap), expected_cols)) stop("Unexpected snapshot columns", call. = FALSE)
dat <- snap[snap$row_type %in% c("data", "summary"), , drop = FALSE]
if (nrow(dat) != 46) stop("snapshot: expected 46 data/summary rows, found ", nrow(dat), call. = FALSE)
dat$panel[is.na(dat$panel)] <- ""
dat$matched_sex[is.na(dat$matched_sex)] <- ""
final.dataframe <- data.frame(
  record_id = dat$record_id,
  row_type = dat$row_type,
  figure = dat$figure,
  panel = dat$panel,
  structure = dat$structure,
  measure = dat$measure,
  series_as_printed = dat$series_as_printed,
  sex = dat$matched_sex,
  subject_age_months = suppressWarnings(as.numeric(dat$matched_subject_age_months)),
  species_as_published = dat$species_as_published,
  plot_symbol = dat$plot_symbol,
  detection = dat$detection,
  source_x_px = suppressWarnings(as.numeric(dat$source_x_px)),
  source_y_px = suppressWarnings(as.numeric(dat$source_y_px)),
  x_value = suppressWarnings(as.numeric(dat$x_value)),
  x_unit = dat$x_unit,
  y_value = suppressWarnings(as.numeric(dat$y_value)),
  y_unit = dat$y_unit,
  observation_level = ifelse(dat$row_type == "summary", "group summary", "individual subject"),
  source_locator = "Figure 3, journal p. 5482",
  note = dat$note,
  stringsAsFactors = FALSE, check.names = FALSE)
## Table checks: point counts per panel/series against the plotted subjects.
counts <- table(paste(final.dataframe$panel, final.dataframe$series_as_printed,
                      final.dataframe$row_type))
expected <- c(" Females data" = 16, " Males data" = 20, " Mean summary" = 4, " Mean + SEM summary" = 3, " Mean - SEM summary" = 3)
if (!identical(sort(names(counts)), sort(names(expected))) ||
    any(counts[names(expected)] != expected))
  stop("snapshot: panel/series counts differ from the plotted subjects", call. = FALSE)
table_checks <- data.frame(
  check_id = paste0("count_", gsub("[^A-Za-z0-9]+", "_", names(expected))),
  basis = "digitized points vs plotted subjects",
  observed = as.character(counts[names(expected)]),
  printed = as.character(expected),
  difference = as.numeric(counts[names(expected)]) - as.numeric(expected),
  tolerance = 0, status = "agree", note = "",
  stringsAsFactors = FALSE)

## ---- Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- Public TSV: Item encoded from the registry record, through the helper ----
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- evom1_item_encoded(item_name)
tsv_path <- file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "",
                   fileEncoding = "UTF-8")
message("Wrote public TSV: ", tsv_path)

## ---- Validate (when the dataset-builder tools are present and loadable) ----
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (file.exists(loader)) {
  ok <- tryCatch({ source(loader); TRUE }, error = function(e) {
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"); FALSE })
  if (ok) tryCatch(print(validate_dataset_item(
    csv_file           = file.path(folder, paste0(item_name, ".csv")),
    tsv_file           = tsv_path,
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = snap_file,
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = item_encoded)), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
message(item_name, ": ", nrow(final.dataframe), " rows (36 lobe points + 10 mean/SEM rows)")
