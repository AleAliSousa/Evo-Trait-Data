## Kjær_etal_2017_Table2.R -- Table 2 (sex, glia/neuron ratio, volumes, surface)
##   -> analysis CSV + public TSV
##
## Kjær, M., Fabricius, K., Sigaard, R. K., & Pakkenberg, B. (2017). Neocortical
##   development in brain of young children--a stereological study. Cerebral
##   Cortex, 27(12), 5477-5484. https://doi.org/10.1093/cercor/bhw314
##
## Item: Table 2 (journal p. 5479), gender, glia/neuron ratio, bilateral
##   neocortical surface area and bilateral subcortical volumes for the 10
##   children, with the printed Mean, Range and CV rows kept as summary rows.
## Frozen source: Kjær_etal_2017_Table2_snapshot.csv, hand transcription
##   (caption, header, 10 child rows, Mean/Range/CV rows, footnote) typed
##   2027-01-01 from the rendered page and cross-checked against the text layer.
## Printed fault kept as printed: the second row's age is printed "Newborn"
##   although it is the 14-day-old female of Table 1. age_as_printed keeps the
##   printed label; subject_age_months records the inferred subject (0.46).
## Units: printed cm3 volumes are kept and also converted to mm3 (x1000) in
##   the reader; surface area stays in cm2 as printed. Volumes and surface are
##   shrinkage-affected (Methods); total cell numbers are not.
## Data role: PRIMARY. Observation level: individual subject, plus group
##   summary rows for the printed Mean, Range and CV.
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

raw <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE, header = FALSE,
                       na.strings = "", quote = "\"", encoding = "UTF-8")
if (ncol(raw) != 9L) stop("snapshot: expected 9 columns", call. = FALSE)
if (!startsWith(raw[[1]][1], "Table 2 The gender")) stop("snapshot: unexpected caption row", call. = FALSE)
expected_header <- c("Age", "Gender", "Glia/neuron ratio", "Volume of neocortex (cm³)",
                     "Surface area (cm²)", "Volume of archicortex (cm³)",
                     "White matter volume (cm³)", "Central gray matter volume (cm³)",
                     "Ventricular volume (cm³)")
if (!identical(unname(unlist(raw[2, ])), expected_header))
  stop("snapshot: unexpected header row", call. = FALSE)
if (!startsWith(raw[[1]][nrow(raw)], "CV = coefficient of variation"))
  stop("snapshot: unexpected footnote row", call. = FALSE)
dat <- raw[3:(nrow(raw) - 1), , drop = FALSE]
if (nrow(dat) != 13L) stop("snapshot: expected 10 child rows + Mean/Range/CV, found ", nrow(dat), call. = FALSE)
statistic <- ifelse(dat[[1]] %in% c("Mean", "Range", "CV"), dat[[1]], "individual")
subject_age <- c(0, 0.46, 4, 8, 9, 15, 17, 19, 23, 33, NA, NA, NA)
num <- function(x) suppressWarnings(as.numeric(x))
measure_cols <- 3:9
vals <- lapply(measure_cols, function(j) num(dat[[j]]))
names(vals) <- c("glia_neuron_ratio", "neocortex_volume_cm3", "neocortical_surface_area_cm2",
                 "archicortex_volume_cm3", "white_matter_volume_cm3",
                 "central_gray_matter_volume_cm3", "ventricular_volume_cm3")
range_text <- lapply(measure_cols, function(j) ifelse(statistic == "Range", dat[[j]], NA_character_))
names(range_text) <- paste0(names(vals), "_range_as_printed")
final.dataframe <- data.frame(
  record_order = seq_len(13L),
  statistic = statistic,
  age_as_printed = dat[[1]],
  subject_age_months = subject_age,
  sex = unname(c("Female" = "female", "Male" = "male")[dat[[2]]]),
  sex_as_printed = dat[[2]],
  species_as_published = "Homo sapiens",
  glia_neuron_ratio = vals$glia_neuron_ratio,
  neocortex_volume_cm3 = vals$neocortex_volume_cm3,
  neocortex_volume_mm3 = vals$neocortex_volume_cm3 * 1000,
  neocortical_surface_area_cm2 = vals$neocortical_surface_area_cm2,
  archicortex_volume_cm3 = vals$archicortex_volume_cm3,
  archicortex_volume_mm3 = vals$archicortex_volume_cm3 * 1000,
  white_matter_volume_cm3 = vals$white_matter_volume_cm3,
  white_matter_volume_mm3 = vals$white_matter_volume_cm3 * 1000,
  central_gray_matter_volume_cm3 = vals$central_gray_matter_volume_cm3,
  central_gray_matter_volume_mm3 = vals$central_gray_matter_volume_cm3 * 1000,
  ventricular_volume_cm3 = vals$ventricular_volume_cm3,
  ventricular_volume_mm3 = vals$ventricular_volume_cm3 * 1000,
  glia_neuron_ratio_range_as_printed = range_text$glia_neuron_ratio_range_as_printed,
  neocortex_volume_cm3_range_as_printed = range_text$neocortex_volume_cm3_range_as_printed,
  neocortical_surface_area_cm2_range_as_printed = range_text$neocortical_surface_area_cm2_range_as_printed,
  archicortex_volume_cm3_range_as_printed = range_text$archicortex_volume_cm3_range_as_printed,
  white_matter_volume_cm3_range_as_printed = range_text$white_matter_volume_cm3_range_as_printed,
  central_gray_matter_volume_cm3_range_as_printed = range_text$central_gray_matter_volume_cm3_range_as_printed,
  ventricular_volume_cm3_range_as_printed = range_text$ventricular_volume_cm3_range_as_printed,
  observation_level = ifelse(statistic == "individual", "individual subject", "group summary"),
  source_locator = "Table 2, journal p. 5479",
  stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(sum(final.dataframe$statistic == "individual") == 10L,
          sum(final.dataframe$sex == "female", na.rm = TRUE) == 4L,
          sum(final.dataframe$sex == "male", na.rm = TRUE) == 6L)
## Table checks (build HOWTO sec. 7a): printed Mean, Range and CV recomputed
## from the 10 child rows. Tolerances allow the printed rounding of each cell.
chk <- function(id, observed, printed, tolerance, note) data.frame(
  check_id = id, basis = "printed Mean/Range/CV row vs the 10 child rows",
  observed = format(observed, digits = 6), printed = format(printed, digits = 6),
  difference = abs(observed - printed), tolerance = tolerance,
  status = if (abs(observed - printed) <= tolerance) "agree" else "CHECK",
  note = note, stringsAsFactors = FALSE)
checks <- list()
for (nm in names(vals)) {
  x <- vals[[nm]][statistic == "individual"]
  mean_printed <- vals[[nm]][statistic == "Mean"]
  cv_printed <- vals[[nm]][statistic == "CV"]
  rng <- strsplit(dat[[match(nm, names(vals)) + 2L]][statistic == "Range"], "–", fixed = TRUE)[[1]]
  tol_mean <- if (nm %in% c("neocortex_volume_cm3", "neocortical_surface_area_cm2",
                            "white_matter_volume_cm3")) 0.6 else 0.011
  checks[[length(checks) + 1L]] <- chk(paste0(nm, "_mean"), mean(x), mean_printed, tol_mean,
    "Mean of the 10 printed child values vs the printed Mean row (tolerance: printed rounding)")
  checks[[length(checks) + 1L]] <- chk(paste0(nm, "_cv"), stats::sd(x) / mean(x), cv_printed, 0.011,
    "SD/mean of the 10 printed child values vs the printed CV row (footnote: CV = SD/mean)")
  checks[[length(checks) + 1L]] <- chk(paste0(nm, "_range_low"), min(x), as.numeric(rng[1]), 0.011,
    "Minimum child value vs the printed Range row")
  checks[[length(checks) + 1L]] <- chk(paste0(nm, "_range_high"), max(x), as.numeric(rng[2]), 0.011,
    "Maximum child value vs the printed Range row")
}
table_checks <- do.call(rbind, checks)
if (any(table_checks$status != "agree"))
  warning("Table check(s) to review: ",
          paste(table_checks$check_id[table_checks$status != "agree"], collapse = ", "))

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
message(item_name, ": ", nrow(final.dataframe), " rows (10 children + Mean/Range/CV); table checks: ", sum(table_checks$status == "agree"), " of ", nrow(table_checks), " agree")
