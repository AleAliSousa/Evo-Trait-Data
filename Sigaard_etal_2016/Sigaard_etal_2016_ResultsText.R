## Sigaard_etal_2016_ResultsText.R -- group values in the prose -> analysis CSV + public TSV
##
## Sigaard, R. K., Kjær, M., & Pakkenberg, B. (2016). Development of the cell
##   population in the brain white matter of young children. Cerebral Cortex,
##   26(1), 89-95. https://doi.org/10.1093/cercor/bhu178
##
## Item: the group values the paper prints for its own infant data in the
##   Materials and Methods and Results prose (journal pp. 90-92): cohort
##   size, ages, hemisphere sides and the meningitis case; mean white-matter
##   cell numbers with range and CV; age regressions with R2, confidence
##   intervals and P values; mean distribution of counted cells; sampling
##   fractions, counted cells, coefficients of error and unidentified cells.
##   Each value is captured once. NOT captured: per-infant values (Figure 2
##   and Figure 3 items) and the unpublished adult comparison values in the
##   Discussion (3 adults in their 70s; see paper README).
## Frozen source: Sigaard_etal_2016_ResultsText_snapshot.csv, a constructed
##   text snapshot of 31 records. Its source_wording column is redacted:
##   verbatim wording is private (Evo-Trait-Data-sources, same path), each
##   public cell carries sha256:<16 hex>. This reader reads the public
##   snapshot and does not carry wording or its hash into the analysis table.
## Data role: PRIMARY. Observation level: group summary (all 9 infants
##   unless the record says otherwise). Values stay in printed units. The
##   printed microglia summary excludes the meningitis outlier unstated.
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
                        na.strings = "", encoding = "UTF-8")
expected_cols <- c("record_id", "journal_page", "section", "structure_as_printed",
                   "group_as_printed", "measure_as_printed", "mean_as_printed",
                   "sd_as_printed", "cv_as_printed", "unit_as_printed", "n_as_printed",
                   "range_as_printed", "percent_as_printed", "r_as_printed",
                   "r2_as_printed", "slope_as_printed", "intercept_as_printed",
                   "slope_ci_as_printed", "intercept_ci_as_printed", "p_as_printed",
                   "qualifier_as_printed", "source_wording")
if (!identical(names(snap), expected_cols)) stop("Unexpected snapshot columns", call. = FALSE)
if (nrow(snap) != 31) stop("Expected 31 snapshot records, found ", nrow(snap), call. = FALSE)
if (anyNA(snap$record_id) || anyDuplicated(snap$record_id))
  stop("Snapshot record_id missing or duplicated", call. = FALSE)
bad_wording <- snap$source_wording[!grepl("^sha256:[0-9a-f]{16}$", snap$source_wording)]
if (length(bad_wording))
  stop("Public snapshot holds ", length(bad_wording), " unredacted wording cell(s); ",
       "the public twin must carry sha256 tokens only", call. = FALSE)
num <- function(x) {
  x <- gsub(",", "", x, fixed = TRUE)
  x <- gsub("−", "-", x, fixed = TRUE)
  v <- suppressWarnings(as.numeric(x))
  v[x == ""] <- NA_real_
  v
}
split_range <- function(x) {
  parts <- strsplit(ifelse(is.na(x), "", x), "–", fixed = TRUE)
  list(low = vapply(parts, function(z) if (length(z) == 2) num(z[1]) else NA_real_, numeric(1)),
       high = vapply(parts, function(z) if (length(z) == 2) num(z[2]) else NA_real_, numeric(1)))
}
rng <- split_range(snap$range_as_printed)
slope_ci <- split_range(snap$slope_ci_as_printed)
intercept_ci <- split_range(snap$intercept_ci_as_printed)
measure_map <- c(
  "number of subjects" = "n_subjects",
  "hemispheres sampled by side" = "hemisphere_sides",
  "meningitis case" = "meningitis_case",
  "total number of white matter cells" = "total_cells",
  "total number of neurons" = "total_neurons",
  "total number of glial cells" = "total_glial_cells",
  "number of oligodendrocytes" = "number_of_oligodendrocytes",
  "number of astrocytes" = "number_of_astrocytes",
  "number of microglia" = "number_of_microglia",
  "regression of oligodendrocyte number on age" = "regression_oligodendrocytes_age",
  "regression of astrocyte number on age" = "regression_astrocytes_age",
  "regression of neuron number on age" = "regression_neurons_age",
  "regression of microglia number on age" = "regression_microglia_age",
  "share of counted cells (neurons)" = "share_counted_neurons",
  "share of counted cells (oligodendrocytes)" = "share_counted_oligodendrocytes",
  "share of counted cells (astrocytes)" = "share_counted_astrocytes",
  "share of counted cells (microglia)" = "share_counted_microglia",
  "section sampling fraction for volume" = "sampling_fraction_volume",
  "section sampling fraction for cell density" = "sampling_fraction_density",
  "points counted per brain" = "points_counted_volume",
  "neurons counted per brain" = "neurons_counted",
  "glial cells counted per brain" = "glial_cells_counted",
  "oligodendrocytes counted per brain" = "oligodendrocytes_counted",
  "astrocytes counted per brain" = "astrocytes_counted",
  "microglia counted per brain" = "microglia_counted",
  "coefficient of error of the neuron estimate" = "ce_neurons",
  "coefficient of error of the oligodendrocyte estimate" = "ce_oligodendrocytes",
  "coefficient of error of the astrocyte estimate" = "ce_astrocytes",
  "coefficient of error of the microglia estimate" = "ce_microglia",
  "unidentified cells counted per brain" = "unidentified_cells_counted",
  "bilateral multiplication factor" = "bilateral_factor")
measure <- unname(measure_map[snap$measure_as_printed])
if (anyNA(measure)) stop("Unmapped measure: ", snap$measure_as_printed[is.na(measure)][1], call. = FALSE)
final.dataframe <- data.frame(
  record_id = snap$record_id,
  journal_page = as.integer(snap$journal_page),
  section = snap$section,
  structure = unname(c("subcortical white matter" = "Subcortical white matter", "subjects" = "Subjects")[snap$structure_as_printed]),
  structure_as_printed = snap$structure_as_printed,
  sex_group = unname(c("females" = "female", "males" = "male",
                       "both sexes" = "both sexes",
                       "males vs females" = "male vs female")[snap$group_as_printed]),
  group_as_printed = snap$group_as_printed,
  measure = measure,
  measure_as_printed = snap$measure_as_printed,
  mean = num(snap$mean_as_printed),
  sd = num(snap$sd_as_printed),
  cv = num(snap$cv_as_printed),
  unit = snap$unit_as_printed,
  n = num(snap$n_as_printed),
  range_low = rng$low,
  range_high = rng$high,
  percent = num(snap$percent_as_printed),
  r = num(snap$r_as_printed),
  r2 = num(snap$r2_as_printed),
  slope = num(snap$slope_as_printed),
  intercept = num(snap$intercept_as_printed),
  slope_ci_low = slope_ci$low,
  slope_ci_high = slope_ci$high,
  intercept_ci_low = intercept_ci$low,
  intercept_ci_high = intercept_ci$high,
  p_value = num(snap$p_as_printed),
  p_value_as_printed = snap$p_as_printed,
  qualifier_as_printed = snap$qualifier_as_printed,
  species_as_published = "Homo sapiens",
  observation_level = "group summary",
  source_locator = paste0(snap$section, ", journal p. ", snap$journal_page),
  stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(final.dataframe) == 31)
## Table checks: printed component sums within this item's own records.
getv <- function(measure) {
  i <- which(final.dataframe$measure == measure)
  if (length(i) != 1L) stop("check lookup failed: ", measure, call. = FALSE)
  final.dataframe$mean[i]
}
chk <- function(id, observed, printed, tolerance, note) data.frame(
  check_id = id, basis = "this item's snapshot (printed values only)",
  observed = format(observed, digits = 6), printed = format(printed, digits = 6),
  difference = abs(observed - printed), tolerance = tolerance,
  status = if (abs(observed - printed) <= tolerance) "agree" else "CHECK",
  note = note, stringsAsFactors = FALSE)
share_sum <- sum(final.dataframe$percent[grepl("^share_counted_", final.dataframe$measure)])
table_checks <- do.call(rbind, list(
  chk("glia_sum", getv("number_of_oligodendrocytes") + getv("number_of_astrocytes") +
        getv("number_of_microglia"), getv("total_glial_cells"), 0.15,
      "Printed oligodendrocytes + astrocytes + microglia vs printed total glia. The microglia mean excludes the meningitis outlier unstated, so this agreement is on the printed summaries as printed"),
  chk("total_cells_sum", getv("total_neurons") + getv("total_glial_cells"),
      getv("total_cells"), 0.11,
      "Printed neurons + total glia vs printed total white-matter cells; the printed total is 0.12 x 10^9 above the component sum, beyond printed rounding (unidentified cells are a possible contributor; see item README)"),
  chk("counted_shares_sum", share_sum, 100, 0.2,
      "The four printed mean shares of counted cells vs 100 percent (unidentified cells are not in the four shares)")))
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
message(item_name, ": ", nrow(final.dataframe), " records; table checks: ", sum(table_checks$status == "agree"), " of ", nrow(table_checks), " agree")
