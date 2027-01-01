## Smaers_etal_2021_TableS1.R -- Supplementary Table S1 -> analysis CSV + public TSV
##
## Smaers, J. B., et al. (2021). The evolution of mammalian brain size.
## Science Advances, 7(18), eabe2101. https://doi.org/10.1126/sciadv.abe2101
##
## Frozen source: Smaers_etal_2021_TableS1_snapshot.csv, a transcription of
## Supplementary Table S1 (supplement p. 5), the clade-level list of
## literature sources from which the Data S1 values were taken. The snapshot
## keeps the 23 printed clade rows exactly, including punctuation and
## spelling slips, the trailing semicolon in the Perissodactyla row, and the
## printed caption as its last row. This script only reads that file.
##
## Data role: SECONDARY provenance metadata, not trait observations. Table S1
## lists sources by clade only, with no per-species, per-trait or
## brain-versus-body attribution, and mixes size-data compilations,
## single-taxon fossil papers and phylogeny/placement sources. One analysis
## row per clade-source citation (115 rows, 63 distinct cited works), in
## printed order. Nothing is corrected: citation labels are kept as printed,
## including two without years.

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Smaers_etal_2021_TableS1
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })
source(file.path(base, "_helpers", "item_registry.R"))

snapshot <- utils::read.csv(
  file.path(folder, paste0(item_name, "_snapshot.csv")),
  header = FALSE, skip = 1, colClasses = "character",
  col.names = c("clade_as_printed", "Source_as_printed"),
  na.strings = character(), encoding = "UTF-8", check.names = FALSE)
stopifnot(nrow(snapshot) == 24L,
          identical(snapshot$clade_as_printed[24],
                    "Table S1: List of sources from which the data was taken."))
snapshot <- snapshot[1:23, ]
stopifnot(!anyNA(snapshot$clade_as_printed), !anyNA(snapshot$Source_as_printed))

rows <- list()
for (i in seq_len(nrow(snapshot))) {
  parts <- trimws(strsplit(snapshot$Source_as_printed[i], ";", fixed = TRUE)[[1]])
  # The Perissodactyla cell ends with a printed semicolon, yielding one empty
  # trailing part; it is not a citation. The punctuation stays in the
  # snapshot and is flagged in the README.
  parts <- parts[nzchar(parts)]
  for (j in seq_along(parts)) {
    label <- parts[j]
    ref <- sub("^.*\\(([0-9]+)\\)$", "\\1", label)
    stopifnot(grepl("^[0-9]+$", ref))
    year <- regmatches(label, regexpr("[0-9]{4}", label))
    rows[[length(rows) + 1L]] <- data.frame(
      clade_as_printed = snapshot$clade_as_printed[i],
      source_order_within_clade = j,
      source_label_as_printed = label,
      reference_number = as.integer(ref),
      source_year_as_printed = if (length(year) == 0L) NA_integer_ else as.integer(year),
      stringsAsFactors = FALSE)
  }
}
body <- do.call(rbind, rows)
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(body))),
  body,
  source = item_name,
  stringsAsFactors = FALSE, check.names = FALSE)

table_checks <- data.frame(
  check = c("clade rows in snapshot", "clade-source citation rows",
            "distinct cited references", "citations without a printed year",
            "Primates citations", "Cetacea citations",
            "Perissodactyla citations (trailing semicolon dropped)"),
  expected = c(23L, 115L, 63L, 2L, 25L, 11L, 7L),
  observed = c(nrow(snapshot), nrow(final.dataframe),
               length(unique(final.dataframe$reference_number)),
               sum(is.na(final.dataframe$source_year_as_printed)),
               sum(final.dataframe$clade_as_printed == "Primates"),
               sum(final.dataframe$clade_as_printed == "Cetacea"),
               sum(final.dataframe$clade_as_printed == "Perissodactyla")),
  stringsAsFactors = FALSE)
print(table_checks)
stopifnot(all(table_checks$expected == table_checks$observed),
          setequal(unique(final.dataframe$reference_number),
                   c(2L, 17L, 18L, 53L, 54L, 58:115)))

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")
public_path <- file.path(base, "__Public", "comparative-data",
                         paste0(evom1_item_encoded(item_name), ".tsv"))
dir.create(dirname(public_path), recursive = TRUE, showWarnings = FALSE)
utils::write.table(final.dataframe, public_path, sep = "\t", quote = FALSE,
                   row.names = FALSE, na = "", fileEncoding = "UTF-8")
message(item_name, ": ", nrow(final.dataframe), " clade-source rows")
message("Wrote public TSV: ", public_path)

loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (file.exists(loader)) {
  ok <- tryCatch({ source(loader); TRUE }, error = function(e) {
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"); FALSE })
  if (ok) tryCatch(print(validate_dataset_item(
    csv_file           = file.path(folder, paste0(item_name, ".csv")),
    tsv_file           = public_path,
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = file.path(folder, paste0(item_name, "_snapshot.csv")),
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = evom1_item_encoded(item_name))), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
