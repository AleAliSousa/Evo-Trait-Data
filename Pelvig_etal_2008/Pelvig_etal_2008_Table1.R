## Pelvig_etal_2008_Table1.R -- Table 1 (clinical data of the 31 subjects)
##   -> analysis CSV + public TSV
##
## Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial
##   cell numbers in human brains. Neurobiology of Aging, 29(11), 1754-1762.
##   https://doi.org/10.1016/j.neurobiolaging.2007.04.013
##
## Item: Table 1 -- the clinical data of the study's 31 subjects (18 females, 13 males),
##   printed on journal p. 1755 in that order (females first, each sex by increasing age):
##   sex, age, height, body weight, total weight of brain, cause of death.
##
## Frozen source -- PRINTED TABLE, hand transcription (snapshot HOWTO method 5):
##   Pelvig_etal_2008_Table1_snapshot.csv, typed as printed (caption row, header row, one row
##   per subject, footnote row) by the AI assistant on 2026-12-27 from a 400-dpi render of
##   journal p. 1755, and cross-checked cell by cell against the born-digital PDF's text
##   layer: every token agrees. The publisher PDF itself is private (Evo-Trait-Data-sources;
##   see the paper README). This script only reads the snapshot.
##
## Data role: PRIMARY -- the authors' own subject data.
## Observation level: individual subject (one row per subject). Species: Homo sapiens
##   throughout (named in the paper's title and Methods; the table prints no species column).
## Units: as printed (age in years, height in cm, weights in kg and g).
## The printed dash ("–") marks "unknown" (the table's footnote): in the numeric columns it
##   becomes NA here, in the reader, never in the snapshot; in the cause-of-death column the
##   dash is kept as printed text. Causes of death keep the printed spellings, including the
##   misprints "Exsanguinatio", "Institua cordis", "pulmomalis"/"pulmomales" and "poisening".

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Pelvig_etal_2008_Table1
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

printed_header <- c("Sex", "Age", "Height (cm)", "Weight (kg)", "Total weight of brain (g)",
                    "Cause of death")

snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)
raw <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE, header = FALSE,
                       na.strings = "", quote = "\"", encoding = "UTF-8")
if (ncol(raw) != 6L) stop("snapshot: expected 6 columns", call. = FALSE)
if (!identical(raw[[1]][1], "Table 1. Clinical data"))
  stop("snapshot: unexpected caption row", call. = FALSE)
if (!identical(unname(unlist(raw[2, ])), printed_header))
  stop("snapshot: unexpected header row", call. = FALSE)
foot <- raw[[1]][nrow(raw)]
if (is.na(foot) || !startsWith(foot, "F: female, M: male, AMI: acute myocardial infarctation"))
  stop("snapshot: unexpected footnote row", call. = FALSE)
dat <- raw[3:(nrow(raw) - 1), , drop = FALSE]
if (nrow(dat) != 31L) stop("snapshot: expected 31 subject rows, found ", nrow(dat), call. = FALSE)
if (anyNA(dat)) stop("snapshot: blank cell in the subject rows", call. = FALSE)

num <- function(x, col) {
  v <- suppressWarnings(as.numeric(x))
  v[x == "–"] <- NA_real_
  if (anyNA(v) != any(x == "–")) stop("non-numeric cell in ", col, call. = FALSE)
  v
}

final.dataframe <- data.frame(
  subject_order             = seq_len(31L),
  sex                       = unname(c("F" = "female", "M" = "male")[dat[[1]]]),
  sex_as_printed            = dat[[1]],
  species_as_published      = "Homo sapiens",
  age_y                     = num(dat[[2]], "Age"),
  height_cm                 = num(dat[[3]], "Height (cm)"),
  body_weight_kg            = num(dat[[4]], "Weight (kg)"),
  brain_weight_g            = num(dat[[5]], "Total weight of brain (g)"),
  cause_of_death_as_printed = dat[[6]],
  observation_level         = "individual subject",
  source_locator            = "Table 1, journal p. 1755",
  stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(final.dataframe) == 31L,
          sum(final.dataframe$sex == "female") == 18L,
          sum(final.dataframe$sex == "male") == 13L,
          all(diff(final.dataframe$age_y[final.dataframe$sex == "female"]) >= 0),
          all(diff(final.dataframe$age_y[final.dataframe$sex == "male"]) >= 0))

## No table checks (build HOWTO sec. 7a): the table prints no totals or other relation that
## can be recomputed from its own cells. The printed group age statistics of the abstract
## and Materials are checked against this table in internal_checks/ (a cross-item check,
## sec. 7b).
table_checks <- data.frame(check_id = character(0), basis = character(0),
                           observed = character(0), printed = character(0),
                           difference = numeric(0), tolerance = numeric(0),
                           status = character(0), note = character(0),
                           stringsAsFactors = FALSE)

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
## The tool layer needs packages beyond base R (e.g. fs); where they are not installed the
## validation is skipped with this note, and the invariants are covered by the registry
## assembler and the repository checks instead.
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
message(item_name, ": ", nrow(final.dataframe), " rows (18 female + 13 male subjects)")
