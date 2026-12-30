## Pelvig_etal_2008_ResultsText.R -- the group values printed in the article prose
##   -> analysis CSV + public TSV
##
## Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial
##   cell numbers in human brains. Neurobiology of Aging, 29(11), 1754-1762.
##   https://doi.org/10.1016/j.neurobiolaging.2007.04.013
##
## Item: the group values the paper PRINTS for its own data, in the Materials, Methods,
##   Results and Discussion prose (journal pp. 1755-1761): the cohort size and ages; the
##   mean numbers of oligodendrocytes, astrocytes, microglia, total glial cells, neurons
##   and all cells in the neocortex, by sex; the glial distribution percentages; the
##   correlations of the cell numbers with age, with neuron number and with neocortical
##   volume; the glia/neuron ratios and the percentage sex differences (Discussion); and
##   the coefficients of error of the estimates (Methods). Each value is captured once:
##   the totals restated in the Discussion and conclusions are the Results values and are
##   not duplicated.
##   NOT captured: per-individual values (printed only in Figures 2-5 -- the figures item);
##   values of other studies quoted in the Introduction and Discussion; the astrocyte and
##   microglia age correlations' r and P (the text reports significance only; the values
##   are printed only in Figure 3) -- those two records carry the qualifier, with no
##   invented numbers.
##
## Frozen source: Pelvig_etal_2008_ResultsText_snapshot.csv -- a constructed text snapshot
##   (snapshot HOWTO method 5) of 51 records, typed from the rendered pages. Its
##   source_wording column is the repository's redaction: the verbatim wording is held in
##   the private repository (Evo-Trait-Data-sources, same path) and each public cell
##   carries sha256:<first 16 hex digits of the SHA-256 of the wording>. The public twin
##   was written by Pelvig_etal_2008_ResultsText_snapshot.py. This reader reads the public
##   snapshot and does not carry the wording (or its hash) into the analysis table: the
##   snapshot is the wording's home; record_id + journal_page are the link.
##
## Data role: PRIMARY -- the authors' own optical-disector counts and the statistics
##   computed from them. Observation level: group summary (a sex group, or all 31
##   subjects). Conventions as printed: the estimate from one hemisphere was multiplied
##   by 2 (Methods, p. 1758); the reported means are not corrected for age (the female
##   group is older: mean 65.1 vs 57.4 years).
## Values are kept in the printed units (billion cells; percent; years; hours). P values
##   are kept as numbers and as printed text.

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Pelvig_etal_2008_ResultsText
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)
snap <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE,
                        na.strings = "", encoding = "UTF-8")
expected_cols <- c("record_id", "journal_page", "section", "structure_as_printed",
                   "group_as_printed", "measure_as_printed", "mean_as_printed", "sd_as_printed",
                   "unit_as_printed", "n_as_printed", "range_as_printed", "percent_as_printed",
                   "r_as_printed", "p_as_printed", "qualifier_as_printed", "source_wording")
if (!identical(names(snap), expected_cols)) stop("Unexpected snapshot columns", call. = FALSE)
if (nrow(snap) != 51L) stop("Expected 51 snapshot records, found ", nrow(snap), call. = FALSE)
if (anyNA(snap$record_id) || anyDuplicated(snap$record_id))
  stop("Snapshot record_id missing or duplicated", call. = FALSE)
bad_wording <- snap$source_wording[!grepl("^sha256:[0-9a-f]{16}$", snap$source_wording)]
if (length(bad_wording))
  stop("Public snapshot holds ", length(bad_wording), " unredacted wording cell(s); ",
       "the public twin must carry sha256 tokens only", call. = FALSE)

num <- function(x) {
  x <- gsub(",", "", x, fixed = TRUE)
  x <- gsub("−", "-", x, fixed = TRUE)          # printed minus sign
  v <- suppressWarnings(as.numeric(x))
  v[x == ""] <- NA_real_
  v
}
rng <- strsplit(ifelse(is.na(snap$range_as_printed), "", snap$range_as_printed), "–", fixed = TRUE)

measure_map <- c(
  "number of oligodendrocytes" = "number_of_oligodendrocytes",
  "number of astrocytes" = "number_of_astrocytes",
  "number of microglia" = "number_of_microglia",
  "total number of glial cells" = "total_glial_cells",
  "total number of neurons" = "total_neurons",
  "total number of neurons and glial cells" = "total_cells_neurons_and_glia",
  "share of glial cells (oligodendrocytes)" = "share_of_glial_cells_oligodendrocytes",
  "share of glial cells (astrocytes)" = "share_of_glial_cells_astrocytes",
  "share of glial cells (microglia)" = "share_of_glial_cells_microglia",
  "correlation of oligodendrocyte number with age" = "correlation_oligodendrocytes_age",
  "correlation of microglia number with age" = "correlation_microglia_age",
  "correlation of astrocyte number with age" = "correlation_astrocytes_age",
  "correlation of oligodendrocyte number with neuron number" = "correlation_oligodendrocytes_neurons",
  "difference between the sexes in the oligodendrocyte-neuron correlation" = "sex_difference_oligodendrocyte_neuron_correlation",
  "correlation of neuron number with neocortical volume" = "correlation_neurons_volume",
  "correlation of oligodendrocyte number with neocortical volume" = "correlation_oligodendrocytes_volume",
  "glia/neuron ratio" = "glia_neuron_ratio",
  "sex difference in total glial cell number" = "sex_difference_glial_cells",
  "sex difference in neuron number" = "sex_difference_neurons",
  "sex difference in total number of neurons and glial cells" = "sex_difference_total_cells",
  "change in oligodendrocyte number over adult life" = "change_oligodendrocytes_adult_life",
  "number of subjects" = "n_subjects",
  "age" = "age",
  "postmortem interval to fixation" = "postmortem_interval",
  "volumetric shrinkage" = "volumetric_shrinkage",
  "coefficient of error of the oligodendrocyte estimate" = "ce_oligodendrocytes",
  "coefficient of error of the astrocyte estimate" = "ce_astrocytes",
  "coefficient of error of the microglia estimate" = "ce_microglia",
  "coefficient of error of the neuron estimate" = "ce_neurons",
  "coefficient of error of the per-lobe oligodendrocyte estimate" = "ce_oligodendrocytes_per_lobe")
measure <- unname(measure_map[snap$measure_as_printed])
if (anyNA(measure)) stop("Unmapped measure: ", snap$measure_as_printed[is.na(measure)][1], call. = FALSE)

final.dataframe <- data.frame(
  record_id           = snap$record_id,
  journal_page        = as.integer(snap$journal_page),
  section             = snap$section,
  structure           = unname(c("neocortex" = "Neocortex", "subjects" = "Subjects")[snap$structure_as_printed]),
  structure_as_printed = snap$structure_as_printed,
  sex_group           = unname(c("females" = "female", "males" = "male",
                                 "both sexes" = "both sexes",
                                 "males vs females" = "male vs female")[snap$group_as_printed]),
  group_as_printed    = snap$group_as_printed,
  measure             = measure,
  measure_as_printed  = snap$measure_as_printed,
  mean                = num(snap$mean_as_printed),
  sd                  = num(snap$sd_as_printed),
  unit                = snap$unit_as_printed,
  n                   = num(snap$n_as_printed),
  range_low           = vapply(rng, function(z) if (length(z) == 2) num(z[1]) else NA_real_, numeric(1)),
  range_high          = vapply(rng, function(z) if (length(z) == 2) num(z[2]) else NA_real_, numeric(1)),
  percent             = num(snap$percent_as_printed),
  r                   = num(snap$r_as_printed),
  p_value             = num(snap$p_as_printed),
  p_value_as_printed  = snap$p_as_printed,
  qualifier_as_printed = snap$qualifier_as_printed,
  species_as_published = "Homo sapiens",
  observation_level   = "group summary",
  source_locator      = paste0(snap$section, ", journal p. ", snap$journal_page),
  stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(final.dataframe) == 51L)

## ---- Table self-checks (build HOWTO sec. 7a): relations the item itself guarantees ----
## The printed totals must be the sums of their printed parts, and the printed glia/neuron
## ratios must be the ratios of the printed totals. Warned, never corrected.
getv <- function(measure, sex_group, field = "mean") {
  i <- which(final.dataframe$measure == measure & final.dataframe$sex_group == sex_group)
  if (length(i) != 1L) stop("check lookup failed: ", measure, " / ", sex_group, call. = FALSE)
  final.dataframe[[field]][i]
}
chk <- function(id, observed, printed, tolerance, note) data.frame(
  check_id = id, basis = "this item's snapshot (printed values only)",
  observed = format(observed, digits = 6), printed = format(printed, digits = 6),
  difference = abs(observed - printed), tolerance = tolerance,
  status = if (abs(observed - printed) <= tolerance) "agree" else "CHECK",
  note = note, stringsAsFactors = FALSE)
checks <- list()
for (sx in c("female", "male")) {
  checks[[length(checks) + 1L]] <- chk(
    paste0("glia_sum_", sx),
    getv("number_of_oligodendrocytes", sx) + getv("number_of_astrocytes", sx) +
      getv("number_of_microglia", sx),
    getv("total_glial_cells", sx), 0.15,
    "Printed oligodendrocytes + astrocytes + microglia vs the printed total glial cells (tolerance: four values each rounded to 0.1 billion)")
  checks[[length(checks) + 1L]] <- chk(
    paste0("total_cells_sum_", sx),
    getv("total_glial_cells", sx) + getv("total_neurons", sx),
    getv("total_cells_neurons_and_glia", sx), 0.15,
    "Printed total glial cells + total neurons vs the printed total of neurons and glial cells")
  checks[[length(checks) + 1L]] <- chk(
    paste0("glia_neuron_ratio_", sx),
    getv("total_glial_cells", sx) / getv("total_neurons", sx),
    getv("glia_neuron_ratio", sx), 0.011,
    "Ratio of the printed totals vs the printed glia/neuron ratio (tolerance: the ratio is printed to 2 decimals)")
  checks[[length(checks) + 1L]] <- chk(
    paste0("glia_shares_sum_", sx),
    getv("share_of_glial_cells_oligodendrocytes", sx, "percent") +
      getv("share_of_glial_cells_astrocytes", sx, "percent") +
      getv("share_of_glial_cells_microglia", sx, "percent"),
    100, 0.15,
    "The three printed glial distribution percentages vs 100 (tolerance: three values each rounded to 0.1). The female shares are printed as 75.6 + 17.3 + 6.5 = 99.4 and so do not reach 100; the shortfall is in the printed values and is kept as printed (see the item README)")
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
message(item_name, ": ", nrow(final.dataframe), " records; table checks: ",
        sum(table_checks$status == "agree"), " of ", nrow(table_checks), " agree")
