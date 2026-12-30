## CastroFonseca_etal_2023_Figure4.R -- snapshot -> analysis CSV + public TSV
##
## Castro-Fonseca, E., et al. (2023). The influence of age and sex on the
## absolute cell numbers of the human brain cerebral cortex. Cerebral
## Cortex, 33(13), 8654-8666. https://doi.org/10.1093/cercor/bhad148
##
## Figure 4 (journal p. 8661): per-subject plotted values -- absolute cell
## numbers (left column) and densities (right column) of the cerebral
## cortex and the frontal, parietal, temporal and occipital lobes against
## age. Symbols: circles = total amount of cells, stars = non-neuronal
## cells, triangles = neurons; the points are not split by sex. The frozen
## snapshot is the constructed figure matrix built by
## CastroFonseca_etal_2023_Figure4_snapshot.py from the raster image that
## is the figure page of the publisher PDF (calibration per panel in the
## calibrations file beside it). This reader only reads the snapshot: it
## converts the digitized absolute numbers from billions to millions
## (project unit), keeps the densities in million cells/g as digitized,
## keeps the digitized values and the source pixel coordinates, and
## writes the analysis CSV and the public TSV. Every row is a
## figure-digitized value; points are unlabelled, so no subject identity
## is claimed and no row joins to the Tables 1-2 item.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "CastroFonseca_etal_2023_Figure4"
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
stopifnot(nrow(d) == 1060L)

## 2. CONVERT -----------------------------------------------------------
y <- as.numeric(d$y_value)
is_cells <- d$y_unit == "billion cells"
final.dataframe <- data.frame(
  record_id = d$record_id,
  row_type = d$row_type,
  figure = d$figure,
  panel = d$panel,
  structure = d$structure,
  measure = d$measure,
  series_as_printed = d$series_as_printed,
  species_as_published = d$species_as_published,
  plot_symbol = d$plot_symbol,
  detection = d$detection,
  source_x_px = as.numeric(d$source_x_px),
  source_y_px = as.numeric(d$source_y_px),
  age_years = as.numeric(d$x_value),
  value_as_digitized = y,
  unit_as_digitized = d$y_unit,
  value = ifelse(is_cells, y * 1000, y),
  unit = ifelse(is_cells, "million cells", "million cells/g"),
  note = d$note,
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 1060L)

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
