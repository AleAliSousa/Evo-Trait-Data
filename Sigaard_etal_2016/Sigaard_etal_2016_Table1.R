## Sigaard_etal_2016_Table1.R -- Table 1 (subject characteristics) -> analysis CSV + public TSV
##
## Sigaard, R. K., Kjær, M., & Pakkenberg, B. (2016). Development of the cell
##   population in the brain white matter of young children. Cerebral Cortex,
##   26(1), 89-95. https://doi.org/10.1093/cercor/bhu178
##
## Item: Table 1 (journal p. 90), age, sex, cause of death, fixed brain weight
##   and time in fixative for the 9 infants, in printed order. Printed
##   spellings are kept ("Mb. Cordis congenitalis", "Diatesis hemorrhagica",
##   "truncus arteriosus persistens").
## Frozen source: Sigaard_etal_2016_Table1_snapshot.csv, hand transcription
##   (caption row, header row, one row per infant) typed 2027-01-01 from the
##   rendered page and cross-checked against the PDF text layer. The publisher
##   PDF is private (Evo-Trait-Data-sources; see the paper README).
## Data role: PRIMARY. Observation level: individual subject. Species: Homo
##   sapiens throughout (title and Methods; no species column is printed).
## These nine infants are nine of the ten Kjær et al. 2017 children (same
##   brains); never pool the two papers as independent samples.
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
if (!identical(raw[[1]][1], "Table 1 Subject characteristics"))
  stop("snapshot: unexpected caption row", call. = FALSE)
if (!identical(unname(unlist(raw[2, ])), c("Age of subjects", "Sex", "Cause of death",
                                           "Brain weight (g)", "Time in fixative (years)")))
  stop("snapshot: unexpected header row", call. = FALSE)
dat <- raw[3:nrow(raw), , drop = FALSE]
if (nrow(dat) != 9L) stop("snapshot: expected 9 subject rows, found ", nrow(dat), call. = FALSE)
if (anyNA(dat)) stop("snapshot: blank cell in the subject rows", call. = FALSE)
age_months <- c("Newborn (6 min)" = 0, "14 days" = 0.46, "4 months" = 4, "8 months" = 8,
                "9 months" = 9, "15 months" = 15, "19 months" = 19,
                "23 months" = 23, "33 months" = 33)[dat[[1]]]
if (anyNA(age_months)) stop("snapshot: unmapped age label", call. = FALSE)
final.dataframe <- data.frame(
  subject_order = seq_len(9L),
  age_as_printed = dat[[1]],
  age_months = unname(age_months),
  sex = unname(c("F" = "female", "M" = "male")[dat[[2]]]),
  sex_as_printed = dat[[2]],
  species_as_published = "Homo sapiens",
  cause_of_death_as_printed = dat[[3]],
  fixed_brain_weight_g = as.numeric(dat[[4]]),
  time_in_fixative_years = as.numeric(dat[[5]]),
  observation_level = "individual subject",
  source_locator = "Table 1, journal p. 90",
  stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(final.dataframe) == 9L,
          sum(final.dataframe$sex == "female") == 4L,
          sum(final.dataframe$sex == "male") == 5L)
## No table checks: the table prints no totals or other recomputable relation.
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
message(item_name, ": ", nrow(final.dataframe), " subject rows (4 female, 5 male)")
