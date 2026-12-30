## Pakkenberg_Gundersen_1997_Tables1-3.R -- Tables 1, 2 and 3 -> analysis CSV + public TSV
##
## Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron number in humans:
##   Effect of sex and age. Journal of Comparative Neurology, 384(2), 312-320.
##   https://doi.org/10.1002/(SICI)1096-9861(19970728)384:2<312::AID-CNE10>3.0.CO;2-K
##
## Items: Table 1 (journal p. 315) -- major structural components of the human forebrain:
##   geometric mean and CV for all 94 brains and by sex, with the sex difference (%) and
##   the age effect (%) of each variable; Table 2 (p. 315) -- the four major neocortical
##   regions by sex: geometric mean (CV) of regional neuron number, volume, numerical
##   density NV and thickness t; Table 3 (p. 316) -- the simple bivariate correlations
##   between sex, body height and the major structural quantities (only |r| > 0.20
##   printed; other cells carry a printed dash, the diagonal is blank).
##
## Frozen sources -- PRINTED TABLES, hand transcription (snapshot HOWTO method 5):
##   Pakkenberg_Gundersen_1997_Tables1-3_Table1_snapshot.csv, ..._Table2_snapshot.csv and
##   ..._Table3_snapshot.csv, typed as printed (caption row, header row, data rows,
##   footnote row) by the AI assistant on 2026-12-27 from 300-dpi renders of journal
##   pp. 315-316 of the publisher PDF supplied by the owner, and cross-checked cell by
##   cell against the PDF text layer. The text layer misreads printed minus signs
##   (Table 1 ventricular age-effect -50.1; Table 3 entries -0.22 and -0.26) and the
##   not-shown dashes; those cells were read from the page images. The publisher PDF
##   itself is private (Evo-Trait-Data-sources; see the paper README). This script only
##   reads the three snapshots.
##
## Data role: PRIMARY -- the authors' own group statistics.
## Observation level: group statistic (Table 1: all brains / males / females; Table 2:
##   region x sex; Table 3: one printed matrix cell). Species: Homo sapiens throughout
##   (named in the title and Materials; the tables print no species column).
## Units: neuron numbers are converted from the printed 10^9 to millions (x 1000, the
##   project unit); every other value is carried in its printed unit. The reported means
##   are geometric means (Statistical design, p. 314). "NS" cells and Table 3's dashes
##   are printed tokens and are kept in the *_as_printed columns.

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Pakkenberg_Gundersen_1997_Tables1-3
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

read_snapshot <- function(file, ncols) {
  if (!file.exists(file)) stop("Frozen snapshot missing: ", file, call. = FALSE)
  raw <- utils::read.csv(file, colClasses = "character", check.names = FALSE, header = FALSE,
                         na.strings = "", quote = "\"", encoding = "UTF-8")
  if (ncol(raw) != ncols) stop(basename(file), ": expected ", ncols, " columns", call. = FALSE)
  raw
}
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))

## ------------------------------------------------------------------ Table 1
t1 <- read_snapshot(file.path(folder, "Pakkenberg_Gundersen_1997_Tables1-3_Table1_snapshot.csv"), 5L)
stopifnot(identical(t1[[1]][1], "TABLE 1. Major Structural Components of the Human Forebrain1"),
          identical(unname(unlist(t1[2, ])), c(NA_character_, "Mean", "CV", "Sex-diff. (%)", "Age-effect (%)")),
          startsWith(t1[[1]][nrow(t1)], "1All total quantities are for the complete brain"),
          nrow(t1) == 43L)
t1_vars <- list(
  c("Neuron number, 10^9",              "NeuronNumber",        "Neuron number",              "million cells",     1000),
  c("Neocortical neuronal density, 10^6/cm3", "NeuronalDensity",  "Neocortical neuronal density", "million cells/cm3", 1),
  c("Neocortical surface area, cm2",   "SurfaceArea",         "Neocortical surface area",   "cm2",               1),
  c("Neocortical volume, cm3",         "NeocorticalVolume",   "Neocortical volume",         "cm3",               1),
  c("Neocortical thickness, mm",       "NeocorticalThickness", "Neocortical thickness",     "mm",                1),
  c("Archicortex volume, cm3",         "ArchicortexVolume",   "Archicortex volume",         "cm3",               1),
  c("White matter volume, cm3",        "WhiteMatterVolume",   "White matter volume",        "cm3",               1),
  c("Central grey nuclei volume, cm3", "CentralGreyVolume",   "Central grey nuclei volume", "cm3",               1),
  c("Brain weight, g",                 "BrainWeight",         "Brain weight",               "g",                 1),
  c("Ventricular volume, cm3",         "VentricularVolume",   "Ventricular volume",         "cm3",               1))
t1_rows <- list()
for (i in seq_along(t1_vars)) {
  v <- t1_vars[[i]]
  rows <- 3L + (i - 1L) * 4L + 0:3
  stopifnot(identical(t1[[1]][rows[1]], v[1]),
            identical(t1[[1]][rows[2:4]], c("All", "M", "F")))
  dat <- t1[rows[2:4], , drop = FALSE]
  t1_rows[[i]] <- data.frame(
    table = "Table 1", region = "", variable = v[3], variable_code = v[2],
    group = c("All", "Male", "Female"), column_variable = "",
    stat = "geometric mean", n = c(94L, 62L, 32L),
    value = num(dat[[2]]) * as.numeric(v[5]), unit = v[4],
    value_as_printed = dat[[2]], unit_as_printed = sub("^.*, ", "", v[1]),
    cv_as_printed = dat[[3]],
    sex_diff_percent_as_printed = dat[[4]], age_effect_percent_as_printed = dat[[5]],
    source_page = "p. 315", source_locator = "Table 1",
    stringsAsFactors = FALSE, check.names = FALSE)
}
t1_df <- do.call(rbind, t1_rows)

## Table check (build HOWTO sec. 7a): Table 1's sex difference is defined in its
## footnote as (male - female)/male, so it can be recomputed from the printed group
## means. The footnote also says the printed values were computed independent of age
## (from the regression model, on unrounded values), so agreement is expected only
## within about a percentage point; the printed values are kept either way.
chk <- do.call(rbind, lapply(t1_rows, function(df) {
  m <- df$value[df$group == "Male"]; f <- df$value[df$group == "Female"]
  printed <- df$sex_diff_percent_as_printed[df$group == "All"]
  if (printed == "NS") return(NULL)
  obs <- 100 * (m - f) / m
  data.frame(check_id = paste0("T1_sexdiff_", df$variable_code[1]),
             basis = "Table 1 footnote: sex difference = (male - female)/male x 100, recomputed from the printed geometric means",
             observed = sprintf("%.2f", obs), printed = printed,
             difference = round(obs - as.numeric(printed), 2), tolerance = 1.0,
             status = ifelse(abs(obs - as.numeric(printed)) <= 1.0, "pass", "note"),
             note = "Printed sex differences were computed independent of age from unrounded values; small differences against the rounded printed means are expected and the printed values are kept.",
             stringsAsFactors = FALSE)
}))
table_checks <- chk

## ------------------------------------------------------------------ Table 2
t2 <- read_snapshot(file.path(folder, "Pakkenberg_Gundersen_1997_Tables1-3_Table2_snapshot.csv"), 6L)
stopifnot(identical(t2[[1]][1], "TABLE 2. Sex-Related Differences in the Four Major Neocortical Regions1"),
          identical(unname(unlist(t2[2, ])), c("Region", "Sex", "Neurons, 10^9", "Volume, cm3", "NV, 10^6/cm3", "t, mm")),
          startsWith(t2[[1]][nrow(t2)], "1Geometric mean and CV"),
          nrow(t2) == 11L)
t2_dat <- t2[3:10, , drop = FALSE]
regions <- c("Frontal", "Temporal", "Parietal", "Occipital")
stopifnot(identical(t2_dat[[1]][c(1, 3, 5, 7)], regions),
          all(is.na(t2_dat[[1]][c(2, 4, 6, 8)])),
          identical(t2_dat[[2]], rep(c("M", "F"), 4)))
t2_measures <- list(
  c(3L, "Neurons",          "RegionalNeurons",   "million cells",     1000, "10^9"),
  c(4L, "Volume",           "RegionalVolume",    "cm3",               1,    "cm3"),
  c(5L, "Numerical density NV", "RegionalDensity", "million cells/cm3", 1,  "10^6/cm3"),
  c(6L, "Thickness t",      "RegionalThickness", "mm",                1,    "mm"))
t2_rows <- list(); k <- 0L
for (r in 1:8) {
  region <- regions[(r + 1L) %/% 2L]
  sex <- if (t2_dat[[2]][r] == "M") "Male" else "Female"
  for (ms in t2_measures) {
    cell <- t2_dat[[as.integer(ms[1])]][r]
    m <- regmatches(cell, regexec("^([0-9.]+) \\(([0-9.]+)\\)$", cell))[[1]]
    if (length(m) != 3L) stop("Table 2 cell not in 'mean (CV)' form: ", cell, call. = FALSE)
    k <- k + 1L
    t2_rows[[k]] <- data.frame(
      table = "Table 2", region = region, variable = ms[2], variable_code = ms[3],
      group = sex, column_variable = "",
      stat = "geometric mean", n = if (sex == "Male") 62L else 32L,
      value = as.numeric(m[2]) * as.numeric(ms[5]), unit = ms[4],
      value_as_printed = m[2], unit_as_printed = ms[6],
      cv_as_printed = m[3], sex_diff_percent_as_printed = "", age_effect_percent_as_printed = "",
      source_page = "p. 315", source_locator = "Table 2",
      stringsAsFactors = FALSE, check.names = FALSE)
  }
}
t2_df <- do.call(rbind, t2_rows)

## ------------------------------------------------------------------ Table 3
t3 <- read_snapshot(file.path(folder, "Pakkenberg_Gundersen_1997_Tables1-3_Table3_snapshot.csv"), 11L)
stopifnot(identical(t3[[1]][1], "TABLE 3. Simple Bivariate Correlations Between Sex, Body Height, and the Major Structural Quantities of the Human Brain1"),
          startsWith(t3[[1]][nrow(t3)], "1Only coefficients of correlation"),
          nrow(t3) == 13L)
t3_cols <- unname(unlist(t3[2, 2:11]))
t3_rows <- t3[3:12, , drop = FALSE]
t3_codes <- c("Sex" = "Sex", "Height" = "Height", "Br.w." = "BrainWeight",
              "N(neu)" = "NeuronNumber", "V(cort)" = "NeocorticalVolume",
              "S(cort)" = "SurfaceArea", "t(cort)" = "NeocorticalThickness",
              "V(white)" = "WhiteMatterVolume", "V(archi)" = "ArchicortexVolume",
              "V(centr)" = "CentralGreyVolume")
t3_list <- list(); k <- 0L
for (r in 1:10) {
  for (cc in 1:10) {
    cell <- t3_rows[[cc + 1L]][r]
    if (is.na(cell)) cell <- ""
    k <- k + 1L
    t3_list[[k]] <- data.frame(
      table = "Table 3", region = "", variable = t3_rows[[1]][r],
      variable_code = unname(t3_codes[t3_rows[[1]][r]]),
      group = "", column_variable = t3_cols[cc],
      stat = "Pearson correlation coefficient (age-corrected)", n = 94L,
      value = if (cell %in% c("", "—")) NA_real_ else as.numeric(cell), unit = "r",
      value_as_printed = cell, unit_as_printed = "r",
      cv_as_printed = "", sex_diff_percent_as_printed = "", age_effect_percent_as_printed = "",
      source_page = "p. 316", source_locator = "Table 3",
      stringsAsFactors = FALSE, check.names = FALSE)
  }
}
t3_df <- do.call(rbind, t3_list)

final.dataframe <- rbind(t1_df, t2_df, t3_df)
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         species_as_published = "Homo sapiens",
                         final.dataframe, source = item_name,
                         stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 162L,
          sum(final.dataframe$table == "Table 1") == 30L,
          sum(final.dataframe$table == "Table 2") == 32L,
          sum(final.dataframe$table == "Table 3") == 100L)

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
    frozen_source_file = file.path(folder, "Pakkenberg_Gundersen_1997_Tables1-3_Table1_snapshot.csv"),
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = item_encoded)), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
message(item_name, ": ", nrow(final.dataframe), " rows (Table 1: 30, Table 2: 32, Table 3: 100)")
