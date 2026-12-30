## Azevedo_etal_2009_ResultsText.R -- snapshot -> analysis CSV + public TSV
##
## Azevedo, F. A. C., et al. (2009). Equal numbers of neuronal and
## nonneuronal cells make the human brain an isometrically scaled-up
## primate brain. Journal of Comparative Neurology, 513(5), 532-541.
## https://doi.org/10.1002/cne.21974
##
## The quantitative statements of the Results text (printed p. 535) about
## the human sample (four male brains, ages 50, 51, 54 and 71 years):
## 21 observations -- structure totals, neuronal and non-neuronal counts
## as mean +/- SD, printed percentages, nonneuronal/neuronal ratios, the
## cortical white-matter sub-analysis, and the printed range of
## whole-brain neuron numbers (78.82-95.40 billion). The frozen snapshot
## is a constructed matrix: one row per observation with the printed
## value, unit, SD, range, percentage and the source wording of the
## supporting passage. The public snapshot is the redacted twin (the
## wording column is hashed; see the redaction piece in
## reference_tables/); the unredacted snapshot is in
## Evo-Trait-Data-sources at the same path. This reader only reads the
## snapshot: it converts the printed values to the project units (cell
## numbers in millions) and writes the analysis CSV and the public TSV.
## The Expected values of the scaling-rules paragraph are predictions
## from Herculano-Houzel et al. (2007), not this paper's data, and are
## not in the snapshot.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Azevedo_etal_2009_ResultsText"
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
stopifnot(nrow(snap) == 21L, all(snap$row_type == "data"))

## 2. CONVERT -----------------------------------------------------------
v <- as.numeric(snap$value_as_printed)
conv <- function(unit) switch(unit,
  "billion cells" = c(1000, "million cells"),
  "g" = c(1, "g"),
  "%" = c(1, "%"),
  "ratio" = c(1, "ratio"),
  stop("unmapped printed unit: ", unit, call. = FALSE))
cf <- t(vapply(snap$unit_as_printed, function(u) if (is.na(u)) c(NA_character_, NA_character_) else conv(u), character(2)))
num <- function(x) ifelse(is.na(x), NA_real_, as.numeric(x))
final.dataframe <- data.frame(
  record_id = snap$record_id,
  species_as_published = snap$species_as_published,
  structure = snap$structure,
  sex = snap$sex,
  measure = snap$measure,
  stat = snap$stat,
  n = as.integer(snap$n),
  value = v * as.numeric(cf[, 1]),
  unit = cf[, 2],
  value_as_printed = v,
  unit_as_printed = snap$unit_as_printed,
  sd_as_printed = num(snap$sd_as_printed),
  sd = ifelse(snap$unit_as_printed == "billion cells" & !is.na(snap$sd_as_printed),
              as.numeric(snap$sd_as_printed) * 1000, num(snap$sd_as_printed)),
  range_low_as_printed = num(snap$range_low_as_printed),
  range_high_as_printed = num(snap$range_high_as_printed),
  percent_as_printed = snap$percent_as_printed,
  qualifier = snap$qualifier,
  source_page = snap$source_page,
  source_locator = snap$locator,
  source = item_name,
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 21L)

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
