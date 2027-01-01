## Andersen_etal_2003_Table5.R -- Table 5 layer volumes/thicknesses/surface -> analysis CSV + public TSV
## Geometric means, CV/RCV and age effects by layer and region, journal p. 363.
## Printed volume header reads mm3; values are cm3 (see errata) - unit recorded as cm3, header kept as printed in snapshot.
## Data role: PRIMARY. Observation level: group summary (19 men).
##
## Andersen, B. B., Gundersen, H. J. G., & Pakkenberg, B. (2003). Aging of the human cerebellum: A stereological study. Journal of Comparative Neurology, 466, 356–365. https://doi.org/10.1002/cne.10884
##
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

snap <- utils::read.csv(snap_file, header = FALSE, colClasses = "character",
                        check.names = FALSE, na.strings = "", encoding = "UTF-8")
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))
block <- NA; layer <- NA; out <- list()
for (i in 4:nrow(snap)) {
  lab <- snap[i, 1]
  if (is.na(snap[i, 2]) || !nzchar(snap[i, 2])) {
    if (grepl("^(VOLUME|THICKNESS|SURFACE)", lab)) { block <- lab; layer <- NA }
    else if (!grepl("^[0-9] ", lab)) layer <- lab
    next
  }
  eff <- snap[i, 4]
  unit <- if (grepl("^VOLUME", block)) "cm3" else if (grepl("^THICKNESS", block)) "µm" else "cm2"
  out[[length(out) + 1]] <- data.frame(
    measure_block_as_printed = block,
    layer = ifelse(is.na(layer), "surface", layer), region = lab,
    geometric_mean = num(snap[i, 2]), cv_rcv = num(snap[i, 3]),
    age_effect_percent = num(sub("\\s*\\(.*", "", gsub("−", "-", eff))),
    p_value = num(gsub(".*\\((.*)\\)2?$", "\\1", eff)),
    significant_0_05 = as.integer(grepl("\\)2$", eff)), unit = unit,
    unit_as_printed = ifelse(grepl("^VOLUME", block), "mm3 (as printed; values are cm3)", unit),
    n = 19, sex = "male", species_as_published = "Homo sapiens",
    observation_level = "group summary", source_locator = "Table 5, journal p. 363",
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, out)
final.dataframe$cv_type <- ifelse(final.dataframe$significant_0_05 == 1, "RCV", "CV")
final.dataframe <- final.dataframe[, c("measure_block_as_printed","layer","region","geometric_mean",
  "cv_rcv","cv_type","age_effect_percent","p_value","significant_0_05","unit","unit_as_printed","n",
  "sex","species_as_published","observation_level","source_locator")]
table_checks <- data.frame(check_id = character(0), basis = character(0), observed = character(0),
  printed = character(0), difference = numeric(0), tolerance = numeric(0), status = character(0),
  note = character(0), stringsAsFactors = FALSE)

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
message(item_name, ": ", nrow(final.dataframe), " layer/region rows")
