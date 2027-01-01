## Sigaard_etal_2016_Figure2.R -- snapshot -> analysis CSV + public TSV
##
## Sigaard, R. K., Kjær, M., & Pakkenberg, B. (2016). Development of the cell
##   population in the brain white matter of young children. Cerebral Cortex,
##   26(1), 89-95. https://doi.org/10.1093/cercor/bhu178
##
## Figure 2 (journal p. 92) plots per-infant total bilateral white-matter
## cell numbers by type for the 9 infants. Individual cell numbers are not
## tabulated; the frozen snapshot is the digitization built by
## Sigaard_etal_2016_Figure2_snapshot.py (template correlation on the
## 878 x 750 raster, per-panel tick calibration, adjudications for the
## overlapping newborn/14-day markers). The gray microglia symbol is the
## 23-month-old meningitis case. This reader only reads the snapshot.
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
if (nrow(dat) != 36) stop("snapshot: expected 36 data/summary rows, found ", nrow(dat), call. = FALSE)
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
  source_locator = "Figure 2, journal p. 92",
  note = dat$note,
  stringsAsFactors = FALSE, check.names = FALSE)
## Table checks: point counts per panel/series against the plotted subjects.
counts <- table(paste(final.dataframe$panel, final.dataframe$series_as_printed,
                      final.dataframe$row_type))
expected <- c("a Neurons data" = 9, "b Microglia data" = 9, "c Oligodendrocytes data" = 9, "d Astrocytes data" = 9)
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
message(item_name, ": ", nrow(final.dataframe), " rows (9 infants x 4 cell types)")
