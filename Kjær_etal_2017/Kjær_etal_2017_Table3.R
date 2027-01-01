## Kjær_etal_2017_Table3.R -- Table 3 (mean cell numbers by sex) -> analysis CSV + public TSV
##
## Kjær, M., Fabricius, K., Sigaard, R. K., & Pakkenberg, B. (2017). Neocortical
##   development in brain of young children--a stereological study. Cerebral
##   Cortex, 27(12), 5477-5484. https://doi.org/10.1093/cercor/bhw314
##
## Item: Table 3 (journal p. 5482), mean total numbers of neurons and glia
##   cells in the neocortex for males (n = 6), females (n = 4) and both sexes
##   (n = 10), in 10^9 cells with CV, and sex-difference P values (blank for
##   total cells as printed). The reader reshapes the printed wide table to
##   one row per area and sex group.
## Frozen source: Kjær_etal_2017_Table3_snapshot.csv, hand transcription
##   (caption, header, 6 area rows) typed 2027-01-01 from the rendered page
##   and cross-checked against the PDF text layer.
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

raw <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE, header = FALSE,
                       na.strings = "", quote = "\"", encoding = "UTF-8")
if (ncol(raw) != 5L) stop("snapshot: expected 5 columns", call. = FALSE)
if (!startsWith(raw[[1]][1], "Table 3 The mean total number")) stop("snapshot: unexpected caption row", call. = FALSE)
dat <- raw[3:nrow(raw), , drop = FALSE]
if (nrow(dat) != 6L) stop("snapshot: expected 6 area rows, found ", nrow(dat), call. = FALSE)
parse_mean_cv <- function(x) {
  m <- regmatches(x, regexec("^([0-9.]+) \\(([0-9.]+)\\)$", x))
  if (any(lengths(m) != 3L)) stop("snapshot: unparsable mean (CV) cell", call. = FALSE)
  list(mean = as.numeric(vapply(m, `[`, character(1), 2L)),
       cv = as.numeric(vapply(m, `[`, character(1), 3L)))
}
groups <- list(
  list(sex_group = "male", group_as_printed = "Mean males", n = 6L, col = 2L),
  list(sex_group = "female", group_as_printed = "Mean females", n = 4L, col = 3L),
  list(sex_group = "both sexes", group_as_printed = "Mean males + females", n = 10L, col = 4L))
cell_type <- c("Neurons" = "neurons", "Astrocytes" = "astrocytes",
               "Oligodendrocytes" = "oligodendrocytes", "Microglia" = "microglia",
               "Total glia" = "total glia",
               "Total cells (neuron plus glial cells)" = "total cells")
rows <- list()
for (g in groups) {
  mc <- parse_mean_cv(dat[[g$col]])
  rows[[length(rows) + 1L]] <- data.frame(
    area_as_printed = dat[[1]], structure = "Neocortex",
    cell_type = unname(cell_type[dat[[1]]]),
    sex_group = g$sex_group, group_as_printed = g$group_as_printed,
    mean_1e9_cells = mc$mean, cv = mc$cv,
    p_value_sex_difference = if (g$sex_group == "both sexes") suppressWarnings(as.numeric(dat[[5]])) else NA_real_,
    n_subjects = g$n, species_as_published = "Homo sapiens",
    observation_level = "group summary", source_locator = "Table 3, journal p. 5482",
    stringsAsFactors = FALSE, check.names = FALSE)
}
final.dataframe <- do.call(rbind, rows)
rownames(final.dataframe) <- NULL
stopifnot(nrow(final.dataframe) == 18L)
## Table checks: sex-weighted means vs the printed both-sexes mean, and
## component sums (glia subtypes, neurons + glia) within each sex group.
getv <- function(cell, sex) final.dataframe$mean_1e9_cells[
  final.dataframe$cell_type == cell & final.dataframe$sex_group == sex]
chk <- function(id, observed, printed, tolerance, note) data.frame(
  check_id = id, basis = "this item's snapshot (printed values only)",
  observed = format(observed, digits = 6), printed = format(printed, digits = 6),
  difference = abs(observed - printed), tolerance = tolerance,
  status = if (abs(observed - printed) <= tolerance) "agree" else "CHECK",
  note = note, stringsAsFactors = FALSE)
checks <- list()
for (cell in unique(final.dataframe$cell_type)) {
  checks[[length(checks) + 1L]] <- chk(
    paste0("weighted_mean_", gsub(" ", "_", cell)),
    (6 * getv(cell, "male") + 4 * getv(cell, "female")) / 10,
    getv(cell, "both sexes"), 0.06,
    "Sex-weighted mean (6 males, 4 females) vs the printed both-sexes mean (tolerance: printed rounding)")
}
for (sex in c("male", "female", "both sexes")) {
  checks[[length(checks) + 1L]] <- chk(
    paste0("glia_sum_", gsub(" ", "_", sex)),
    getv("astrocytes", sex) + getv("oligodendrocytes", sex) + getv("microglia", sex),
    getv("total glia", sex), 0.15,
    "Printed astrocytes + oligodendrocytes + microglia vs printed total glia")
  checks[[length(checks) + 1L]] <- chk(
    paste0("total_cells_sum_", gsub(" ", "_", sex)),
    getv("neurons", sex) + getv("total glia", sex), getv("total cells", sex), 0.15,
    "Printed neurons + total glia vs printed total cells")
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
message(item_name, ": ", nrow(final.dataframe), " rows (6 areas x 3 sex groups); table checks: ", sum(table_checks$status == "agree"), " of ", nrow(table_checks), " agree")
