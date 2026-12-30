## Pelvig_etal_2008_Table2.R -- Table 2 (correlations of structural quantities with age,
##   by sex) -> analysis CSV + public TSV
##
## Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial
##   cell numbers in human brains. Neurobiology of Aging, 29(11), 1754-1762.
##   https://doi.org/10.1016/j.neurobiolaging.2007.04.013
##
## Item: Table 2 -- "Correlation between age and gender for structural quantities"
##   (journal p. 1760): for each sex, the Pearson correlation with age (r) and its P value
##   for neocortical thickness, neocortical surface, neocortical volume and white matter
##   volume. The Results text (p. 1760) points to this table for these correlations and
##   prints none of its values, so the table is the only source.
##
## Frozen source -- PRINTED TABLE, hand transcription (snapshot HOWTO method 5):
##   Pelvig_etal_2008_Table2_snapshot.csv, typed as printed (caption row, header row, one
##   row per sex) by the AI assistant on 2026-12-27 from a 400-dpi render of journal
##   p. 1760, and cross-checked against the born-digital PDF's text layer: every value
##   agrees. The publisher PDF itself is private (Evo-Trait-Data-sources; see the paper
##   README). This script only reads the snapshot.
##
## THE PRINTED HEADER IS MIS-SET, and the snapshot keeps it exactly as printed: the (r)
##   and (P) sub-column markers surface as "(l)" after "Neocortical thickness" and inside
##   "White matter (r)" / "volume (P)". Each quantity nevertheless plainly has two columns
##   -- a correlation (|r| <= 1) and a probability -- in that order for all four quantities
##   and both sexes; the reader pairs them on that basis and records the header text of
##   each quantity in quantity_header_as_printed. No value is changed.
##
## Data role: PRIMARY -- the authors' own statistics. Observation level: group summary
##   (one sex group; females n = 18, males n = 13, from Table 1). P values are also kept
##   as printed text (".00018" has no leading zero in print).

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Pelvig_etal_2008_Table2
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

printed_header <- c("", "Neocortical thickness (l)", "", "Neocortical surface", "",
                    "Neocortical volume", "", "White matter (r)", "volume (P)")

snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)
raw <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE, header = FALSE,
                       na.strings = "", quote = "\"", encoding = "UTF-8")
if (ncol(raw) != 9L) stop("snapshot: expected 9 columns", call. = FALSE)
if (!identical(raw[[1]][1], "Table 2. Correlation between age and gender for structural quantities"))
  stop("snapshot: unexpected caption row", call. = FALSE)
if (!identical(unname(unlist(raw[2, ])), printed_header) &&
    !identical(unname(ifelse(is.na(unlist(raw[2, ])), "", unlist(raw[2, ]))), printed_header))
  stop("snapshot: unexpected header row", call. = FALSE)
dat <- raw[3:4, , drop = FALSE]
if (!identical(dat[[1]], c("Females", "Males"))) stop("snapshot: unexpected row labels", call. = FALSE)
if (anyNA(dat)) stop("snapshot: blank cell in the data rows", call. = FALSE)

num <- function(x) {
  v <- suppressWarnings(as.numeric(gsub("−", "-", x, fixed = TRUE)))
  if (anyNA(v)) stop("non-numeric cell: ", x[is.na(v)][1], call. = FALSE)
  v
}

quantities <- data.frame(
  quantity = c("Neocortical thickness", "Neocortical surface", "Neocortical volume",
               "White matter volume"),
  quantity_header_as_printed = c("Neocortical thickness (l)", "Neocortical surface",
                                 "Neocortical volume", "White matter (r) / volume (P)"),
  r_col = c(2L, 4L, 6L, 8L), stringsAsFactors = FALSE)

rows <- list()
for (s in 1:2) {
  for (q in 1:4) {
    rc <- quantities$r_col[q]
    rows[[length(rows) + 1L]] <- data.frame(
      sex                        = c("female", "male")[s],
      sex_as_printed             = dat[[1]][s],
      n_subjects                 = c(18L, 13L)[s],
      quantity                   = quantities$quantity[q],
      quantity_header_as_printed = quantities$quantity_header_as_printed[q],
      correlation_with_age_r     = num(dat[[rc]][s]),
      r_as_printed               = dat[[rc]][s],
      p_value                    = num(dat[[rc + 1L]][s]),
      p_as_printed               = dat[[rc + 1L]][s],
      species_as_published       = "Homo sapiens",
      observation_level          = "group summary (sex group)",
      source_locator             = "Table 2, journal p. 1760",
      stringsAsFactors = FALSE, check.names = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)
stopifnot(nrow(final.dataframe) == 8L,
          all(abs(final.dataframe$correlation_with_age_r) <= 1),
          all(final.dataframe$p_value >= 0 & final.dataframe$p_value <= 1))

## No table checks (build HOWTO sec. 7a): the table prints no totals or other relation that
## can be recomputed from its own cells, and the text prints none of its values.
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
message(item_name, ": ", nrow(final.dataframe), " rows (2 sexes x 4 quantities)")
