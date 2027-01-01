## Mortensen_etal_2014_Table2.R -- Table 2 group means -> analysis CSV + public TSV
##
## Mortensen, H. S., Pakkenberg, B., Dam, M., Dietz, R., Sonne, C., Mikkelsen, B., & Eriksen, N. (2014). Quantitative relationships in delphinid neocortex. Frontiers in Neuroanatomy, 8, 132. https://doi.org/10.3389/fnana.2014.00132
##
## Item: sex and overall means (CE, CV) for neuron and glial number, density
##   and volume in neocortex, auditory and visual cortex, and the glial/
##   neuron ratio, Table 2, article p. 4. Long format, 48 rows.
## Frozen source: Mortensen_etal_2014_Table2_snapshot.csv (caption row,
##   header row, block heading rows and F/M/All rows as printed; the glial
##   number heading omits the 10^9 unit as printed).
## Data role: PRIMARY. Observation level: group summary.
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
stopifnot(grepl("Table 2", snap[1, 1]), snap[2, 2] == "Neocortex")
blocks <- list(
  list("MEAN NEURON NUMBER", "neuron number", "10^9 cells"),
  list("MEAN GLIAL CELL NUMBER", "glial cell number", "10^9 cells"),
  list("MEAN DENSITY OF NEURONS", "neuron density", "10^6/cm3"),
  list("MEAN DENSITY OF GLIAL CELLS", "glial cell density", "10^6/cm3"),
  list("MEAN VOLUME", "volume", "cm3"),
  list("GLIAL CELL/NEURON RATIO", "glial cell/neuron ratio", "ratio"))
regions <- c("Neocortex", "Auditory cortex", "Visual cortex")
rows <- list(); heading <- NA; measure <- NA; unit <- NA
for (i in 3:nrow(snap)) {
  lab <- snap[i, 1]
  hit <- Filter(function(b) startsWith(lab, b[[1]]), blocks)
  if (length(hit)) { heading <- lab; measure <- hit[[1]][[2]]; unit <- hit[[1]][[3]]; next }
  stopifnot(lab %in% c("F", "M", "All"))
  for (j in 1:3) {
    v <- snap[i, 2 * j]; ce_cv <- snap[i, 2 * j + 1]
    note <- ""
    if (heading == "MEAN GLIAL CELL NUMBER")
      note <- "Printed block heading omits the 10^9 unit; values are 10^9 cells as in the text (proposed errata)."
    if (measure == "glial cell/neuron ratio")
      note <- paste0("Printed as ", v, "; mean carries the numeric ratio.")
    rows[[length(rows) + 1]] <- data.frame(
      structure = regions[j], measure = measure, measure_as_printed = heading,
      sex_group = c(F = "female", M = "male", All = "all")[[lab]],
      group_as_printed = lab,
      mean = as.numeric(sub("/1$", "", v)),
      ce = if (is.na(ce_cv)) NA_real_ else as.numeric(sub(" .*", "", ce_cv)),
      cv = if (is.na(ce_cv)) NA_real_ else as.numeric(gsub("[()]", "", sub("^[^ ]+ ", "", ce_cv))),
      unit = unit, n = c(F = 3L, M = 7L, All = 10L)[[lab]],
      species_as_published = "Globicephala melas",
      observation_level = "group summary",
      source_locator = "Table 2, article p. 4", note = note,
      stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)
stopifnot(nrow(final.dataframe) == 48)

## Recomputable relations, kept as printed: density ~ number / volume and
## ratio ~ glia / neurons for the All group; All mean ~ n-weighted sex means.
get <- function(m, s, g) final.dataframe$mean[final.dataframe$measure == m &
  final.dataframe$structure == s & final.dataframe$group_as_printed == g]
chk <- list()
add <- function(id, basis, observed, printed, tol, note) {
  d <- observed - printed
  chk[[length(chk) + 1]] <<- data.frame(check_id = id, basis = basis,
    observed = format(observed, digits = 6), printed = format(printed, digits = 6),
    difference = d, tolerance = tol,
    status = if (abs(d) <= tol) "agree" else "CHECK", note = note,
    stringsAsFactors = FALSE)
}
for (s in regions) {
  add(paste0("density_neurons_", s), "neuron number / volume x 1000 vs printed neuron density (All)",
      get("neuron number", s, "All") / get("volume", s, "All") * 1000,
      get("neuron density", s, "All"), 1.5, "Means of ratios need not equal ratio of means.")
  add(paste0("density_glia_", s), "glial number / volume x 1000 vs printed glial density (All)",
      get("glial cell number", s, "All") / get("volume", s, "All") * 1000,
      get("glial cell density", s, "All"), 3, "Means of ratios need not equal ratio of means.")
  add(paste0("ratio_", s), "glial / neuron number vs printed ratio (All)",
      get("glial cell number", s, "All") / get("neuron number", s, "All"),
      get("glial cell/neuron ratio", s, "All"), 0.15, "")
  add(paste0("all_mean_neurons_", s), "n-weighted sex means vs printed All neuron number",
      (3 * get("neuron number", s, "F") + 7 * get("neuron number", s, "M")) / 10,
      get("neuron number", s, "All"), 0.15, "Printed means are rounded.")
}
table_checks <- do.call(rbind, chk)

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
message(item_name, ": ", nrow(final.dataframe), " group-summary rows")
