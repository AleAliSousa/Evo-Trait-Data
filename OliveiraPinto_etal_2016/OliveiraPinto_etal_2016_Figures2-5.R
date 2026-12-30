## OliveiraPinto_etal_2016_Figures2-5.R -- snapshot -> analysis CSV + public TSV
##
## Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute
## cell numbers of human brain regions? Brain Structure and Function, 221,
## 3547-3559. https://doi.org/10.1007/s00429-015-1118-4
##
## Figures 2-5 (printed pp. 3552-3555): per-case plotted values -- number of
## cells and mass of the medial temporal lobe (Figs. 2, 4) and cerebellum
## (Figs. 3, 5), by sex (Figs. 2-3) and against age (Figs. 4-5). The frozen
## snapshot is the constructed figure matrix built by
## OliveiraPinto_etal_2016_Figures2-5_snapshot.py from the raster images
## embedded in the publisher PDF (calibration per panel in the calibrations
## file beside it). This reader only reads the snapshot: it converts the
## digitized cell numbers from billions to millions (project unit), keeps
## the digitized values and the source pixel coordinates, and writes the
## analysis CSV and the public TSV. Every row is a figure-digitized value;
## points are unlabelled, so no case identity is claimed between figures.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "OliveiraPinto_etal_2016_Figures2-5"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA_character_

## 1. LOAD ------------------------------------------------------------
snap <- read.csv(snapshot_csv, stringsAsFactors = FALSE, check.names = FALSE,
                 colClasses = "character", na.strings = "", encoding = "UTF-8")
d <- snap[snap$row_type == "data", , drop = FALSE]
stopifnot(nrow(d) == 502L)

## 2. CONVERT -----------------------------------------------------------
y <- as.numeric(d$y_value)
is_cells <- d$y_unit == "billion cells"
final.dataframe <- data.frame(
  record_id = d$record_id,
  row_type = d$row_type,
  figure = d$figure,
  panel = d$panel,
  series_as_printed = d$series_as_printed,
  species_as_published = d$species_as_published,
  sex = d$sex,
  diagnosis_group = d$diagnosis_group,
  plot_symbol = d$plot_symbol,
  detection = d$detection,
  source_x_px = as.numeric(d$source_x_px),
  source_y_px = as.numeric(d$source_y_px),
  age_years = ifelse(is.na(d$x_value), NA_real_, as.numeric(d$x_value)),
  value_as_digitized = y,
  unit_as_digitized = d$y_unit,
  value = ifelse(is_cells, y * 1000, y),
  unit = ifelse(is_cells, "million cells", "g"),
  note = d$note,
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 502L)

## 3. WRITE CSV + PUBLIC TSV ----------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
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
write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
            sep = "\t", row.names = FALSE, na = "", quote = FALSE)

## 4. VALIDATE --------------------------------------------------------------
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (!is.na(base) && file.exists(loader)) {
  source(loader)
  reg <- suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE))
  registry <- data.frame(`Item name` = as.character(reg[["Item name"]]),
                         `Item encoded` = as.character(reg[["Item encoded"]]),
                         check.names = FALSE, stringsAsFactors = FALSE)
  print(tryCatch(validate_dataset_item(
    csv_file           = final_csv,
    tsv_file           = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = snapshot_csv,
    registry           = registry,
    item_name          = item_name,
    item_encoded       = item_encoded),
    error = function(e) warning("validate_dataset_item() could not run on this machine: ",
                                conditionMessage(e), call. = FALSE)))
}
message(item_name, ": ", nrow(final.dataframe), " rows")
