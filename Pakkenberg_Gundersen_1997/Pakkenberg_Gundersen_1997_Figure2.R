## Pakkenberg_Gundersen_1997_Figure2.R -- snapshot -> analysis CSV + public TSV
##
## Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron
## number in humans: Effect of sex and age. Journal of Comparative
## Neurology, 384(2), 312-320.
## https://doi.org/10.1002/(SICI)1096-9861(19970728)384:2<312::AID-CNE10>3.0.CO;2-K
##
## Figure 2 (journal p. 314) plots the individual brains: panel a, total
## neocortical neuron number against age (solid circles = males, open
## circles = females); panel b, neuron number against body height in
## males; panel c, the same in females. The frozen snapshot is a
## constructed matrix written by the snapshot script (programmatic
## raster digitization of the figure's single 1-bit raster image:
## per-panel tick calibration, ring detection, visual adjudications).
## This reader only reads the snapshot: it takes the data rows (the
## printed mean crosses of panels b and c are context rows of the
## snapshot, not data, and are not carried into the analysis CSV),
## converts the neuron numbers to the project units (millions), and
## writes the analysis CSV and the public TSV.
##
## Yield: panel a carries all 94 brains (62 males, 32 females);
## panel c carries all 32 females; panel b carries 61 of the 62 males
## -- one male glyph (neuron number about 19.4 billion, from its panel a
## value) is merged into the stack of filled glyphs at figure pixels
## x 1858-1881, y 230-264 and cannot be separated into its own centre;
## see the item README and internal_checks/.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Pakkenberg_Gundersen_1997_Figure2"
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
dat <- snap[snap$row_type == "data", ]
stopifnot(nrow(dat) == 187L,
          sum(dat$panel == "a") == 94L,
          sum(dat$panel == "b") == 61L,
          sum(dat$panel == "c") == 32L)

## 2. CONVERT -----------------------------------------------------------
sex <- ifelse(dat$series_as_printed == "Males", "male", "female")
final.dataframe <- data.frame(
  record_id = dat$record_id,
  panel = dat$panel,
  series_as_printed = dat$series_as_printed,
  sex = sex,
  species_as_published = dat$species_as_published,
  structure = dat$structure,
  x_variable = ifelse(dat$panel == "a", "Age", "Body height"),
  x_value = as.numeric(dat$x_value),
  x_unit = dat$x_unit,
  neuron_number = as.numeric(dat$y_value) * 1000,
  neuron_number_unit = "million cells",
  neuron_number_as_printed = as.numeric(dat$y_value),
  neuron_number_unit_as_printed = dat$y_unit,
  plot_symbol = dat$plot_symbol,
  detection = dat$detection,
  source_x_px = as.integer(dat$source_x_px),
  source_y_px = as.integer(dat$source_y_px),
  source = item_name,
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 187L,
          all(final.dataframe$neuron_number > 10000),
          all(final.dataframe$neuron_number < 33000))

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
