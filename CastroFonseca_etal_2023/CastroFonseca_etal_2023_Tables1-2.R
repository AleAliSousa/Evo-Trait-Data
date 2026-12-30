## CastroFonseca_etal_2023_Tables1-2.R -- Tables 1 and 2 (per-subject clinical and demographic
##   variables) -> analysis CSV + public TSV
##
## Castro-Fonseca, E., Morais, V., da Silva, C. G., Wollner, J., Freitas, J., Mello-Neto, A. F.,
##   Oliveira, L. E., de Oliveira, V. C., Leite, R. E. P., Alho, A. T., Rodriguez, R. D.,
##   Ferretti-Rebustini, R. E. L., Suemoto, C. K., Jacob-Filho, W., Nitrini, R., Pasqualucci, C. A.,
##   Grinberg, L. T., Tovar-Moll, F., & Lent, R. (2023). The influence of age and sex on the
##   absolute cell numbers of the human brain cerebral cortex. Cerebral Cortex, 33(13), 8654-8666.
##   https://doi.org/10.1093/cercor/bhad148
##
## Item: Tables 1 and 2 -- one printed table split by sex (Table 1: 32 male subjects, journal
##   p. 8658; Table 2: 11 female subjects, journal p. 8659), identical columns. The 43 subjects
##   are the study's included cases (55 eligible, 12 excluded; Results, p. 8658).
##
## Frozen sources -- PRINTED TABLES, hand transcription (snapshot HOWTO method 5):
##   CastroFonseca_etal_2023_Tables1-2_Table1_snapshot.csv and ..._Table2_snapshot.csv, typed as
##   printed (caption row, header row, one row per subject, footnote row) by the AI assistant on
##   2026-12-21 from 200-dpi renders of journal pp. 8658-8659, and cross-checked cell by cell
##   against the born-digital PDF's text layer (positional extraction): no differences.
##   The publisher PDF itself is private (Evo-Trait-Data-sources; see the paper README).
##   This script only reads the two snapshots.
##
## Data role: PRIMARY -- the authors' own subject data.
## Observation level: individual subject (one row per subject). Species: Homo sapiens throughout
##   (the species is named in the title and Methods; the tables print no species column).
## Units: as printed (age and education in years, brain mass in g, postmortem interval in h).
##   Brain mass is printed with a thousands comma ("1,136"); the comma is stripped here, in the
##   reader, never in the snapshot. "NA" cells are printed tokens (not available) and are kept as
##   printed text in the *_as_printed columns.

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # CastroFonseca_etal_2023_Tables1-2
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

printed_header <- c("ID", "Age (y)", "Ed (y)", "Hd", "Brain mass (g)", "Braak AD stage",
                    "CERAD AD score", "Other NP findings", "PMI (h)", "Cause of death")

read_table_snapshot <- function(file, caption, n_subjects) {
  if (!file.exists(file)) stop("Frozen snapshot missing: ", file, call. = FALSE)
  raw <- utils::read.csv(file, colClasses = "character", check.names = FALSE, header = FALSE,
                         na.strings = "", quote = "\"", encoding = "UTF-8")
  if (ncol(raw) != 10L) stop(basename(file), ": expected 10 columns", call. = FALSE)
  if (!identical(raw[[1]][1], caption)) stop(basename(file), ": unexpected caption row", call. = FALSE)
  if (!identical(unname(unlist(raw[2, ])), printed_header))
    stop(basename(file), ": unexpected header row", call. = FALSE)
  foot <- raw[[1]][nrow(raw)]
  if (is.na(foot) || !startsWith(foot, "AGD, argyrophilic grain disease"))
    stop(basename(file), ": unexpected footnote row", call. = FALSE)
  dat <- raw[3:(nrow(raw) - 1), , drop = FALSE]
  if (nrow(dat) != n_subjects)
    stop(basename(file), ": expected ", n_subjects, " subject rows, found ", nrow(dat), call. = FALSE)
  if (anyNA(dat)) stop(basename(file), ": blank cell in the subject rows", call. = FALSE)
  dat
}

num <- function(x, col) {
  v <- suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))
  if (anyNA(v)) stop("non-numeric cell in ", col, call. = FALSE)
  v
}

build_part <- function(file, caption, n_subjects, table_label, sex, page) {
  dat <- read_table_snapshot(file, caption, n_subjects)
  data.frame(
    table                     = table_label,
    sex                       = sex,
    subject_id                = num(dat[[1]], "ID"),
    species_as_published      = "Homo sapiens",
    age_y                     = num(dat[[2]], "Age (y)"),
    education_y               = num(dat[[3]], "Ed (y)"),
    handedness_as_printed     = dat[[4]],
    brain_mass_g              = num(dat[[5]], "Brain mass (g)"),
    braak_ad_stage_as_printed = dat[[6]],
    cerad_ad_score_as_printed = dat[[7]],
    other_np_findings         = dat[[8]],
    pmi_h                     = num(dat[[9]], "PMI (h)"),
    cause_of_death            = dat[[10]],
    observation_level         = "individual subject",
    source_locator            = paste0(table_label, ", journal p. ", page),
    stringsAsFactors = FALSE, check.names = FALSE)
}

final.dataframe <- rbind(
  build_part(file.path(folder, "CastroFonseca_etal_2023_Tables1-2_Table1_snapshot.csv"),
             "Table 1. Clinical and demographic variables of male subjects.", 32L,
             "Table 1", "male", "8658"),
  build_part(file.path(folder, "CastroFonseca_etal_2023_Tables1-2_Table2_snapshot.csv"),
             "Table 2. Clinical and demographic variables of female subjects.", 11L,
             "Table 2", "female", "8659"))
stopifnot(nrow(final.dataframe) == 43L,
          all(final.dataframe$subject_id == c(1:32, 1:11)))

## No table checks (build HOWTO sec. 7a): the tables print no totals or other relation that can be
## recomputed from their own cells. The printed group means of the Results text are checked
## against these tables in internal_checks/ (a cross-item check, sec. 7b).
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
    frozen_source_file = file.path(folder, "CastroFonseca_etal_2023_Tables1-2_Table1_snapshot.csv"),
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = item_encoded)), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
message(item_name, ": ", nrow(final.dataframe), " rows (32 male + 11 female subjects)")
