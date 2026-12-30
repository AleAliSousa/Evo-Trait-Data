## AndradeMoraes_etal_2013_ResultsText.R -- snapshot -> analysis CSV + public TSV
##
## Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
## disease relate to dementia, not to plaques and tangles. Brain, 136(12),
## 3738-3752. https://doi.org/10.1093/brain/awt273
##
## Item: the group values the paper PRINTS in its Results prose (journal
## pp. 3742-3747): the group means stated in the text (most also appear,
## at fuller precision, in Supplementary Tables 1-10), the prose-only
## aggregates (the cerebellar shares and the control cerebral-cortex
## totals), and the printed percent comparisons. NOT captured: values of
## other studies quoted in the Discussion; the significance stars of
## Figures 3-6 (the printed ANOVA/Tukey results are in the Supplementary
## Tables item).
##
## Frozen source: AndradeMoraes_etal_2013_ResultsText_snapshot.csv -- a
## constructed text snapshot (snapshot HOWTO method 5) of 104 records.
## Its source_wording column is the repository's redaction: the verbatim
## wording is held in the private repository (Evo-Trait-Data-sources,
## same path) and each public cell carries sha256:<first 16 hex digits
## of the SHA-256 of the wording>. The public twin was written by
## AndradeMoraes_etal_2013_ResultsText_snapshot.py. Every wording cell
## was verified against the publisher PDF's text when the snapshot was
## constructed. This reader reads the public snapshot and does not carry
## the wording (or its hash) into the analysis table: the snapshot is
## the wording's home; record_id + journal_page are the link.
##
## Data role: PRIMARY -- the authors' own isotropic-fractionator counts.
## Observation level: group summary. All cell numbers are bilateral
## (left hemisphere x 2; Results preamble, p. 3742). Values are kept as
## printed (billion or million cells; million/g; percent) and also given
## in project units (million cells; million cells/g).

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "AndradeMoraes_etal_2013_ResultsText"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA_character_

## 1. LOAD ------------------------------------------------------------
snap <- read.csv(snapshot_csv, stringsAsFactors = FALSE, check.names = FALSE,
                 colClasses = "character", na.strings = "", encoding = "UTF-8")
expected_cols <- c("record_id", "journal_page", "section", "structure_as_printed",
                   "group_as_printed", "measure_as_printed", "mean_as_printed", "sd_as_printed",
                   "unit_as_printed", "n_as_printed", "range_as_printed", "percent_as_printed",
                   "r_as_printed", "p_as_printed", "qualifier_as_printed", "source_wording")
stopifnot(identical(names(snap), expected_cols), nrow(snap) == 104L,
          !anyDuplicated(snap$record_id))
bad_wording <- snap$source_wording[!grepl("^sha256:[0-9a-f]{16}$", snap$source_wording)]
if (length(bad_wording))
  stop("Public snapshot holds ", length(bad_wording), " unredacted wording cell(s)", call. = FALSE)

num <- function(x) suppressWarnings(as.numeric(trimws(x)))

structure_map <- c(
  "Cerebellum" = "Cerebellum",
  "Hippocampal formation and amygdala" = "Hippocampal formation and amygdala",
  "Frontal lobe grey matter" = "Frontal lobe grey matter",
  "Frontal lobe white matter" = "Frontal lobe white matter",
  "Other lobes grey matter" = "Other lobes grey matter",
  "Other lobes white matter" = "Other lobes white matter",
  "Cerebral cortex (grey + white)" = "Cerebral cortex (grey + white matter)",
  "Cerebral cortex grey matter" = "Entire cerebral cortex (grey matter)",
  "Subcortical white matter" = "Subcortical white matter (total)",
  "Remaining regions" = "Remaining brain regions",
  "Whole brain" = "Whole brain")
group_map <- c(
  "control subjects" = "Control",
  "asymptomatic Alzheimer\u2019s disease" = "ASYMAD",
  "demented Alzheimer\u2019s disease" = "AD",
  "all groups (range)" = "all groups",
  "demented Alzheimer\u2019s disease vs control subjects" = "AD vs Control",
  "demented Alzheimer\u2019s disease vs asymptomatic Alzheimer\u2019s disease" = "AD vs ASYMAD")
measure_map <- c(
  "absolute neuronal number" = "Neurons",
  "absolute non-neuronal cell number" = "NonNeuronalCells",
  "neuronal density" = "NeuronalDensity",
  "non-neuronal cell density" = "NonNeuronalDensity",
  "share of total brain mass" = "MassShare",
  "share of brain mass" = "MassShare",
  "share of all brain neurons" = "NeuronsShareOfBrain")
is_pct <- grepl("\\(percent difference\\)$", snap$measure_as_printed)
base_measure <- sub(" \\(percent difference\\)$", "", snap$measure_as_printed)
measure <- unname(measure_map[base_measure])
stopifnot(!anyNA(measure), !anyNA(unname(structure_map[snap$structure_as_printed])),
          !anyNA(unname(group_map[snap$group_as_printed])))

grp <- unname(group_map[snap$group_as_printed])
n_map <- c("Control" = 5L, "ASYMAD" = 4L, "AD" = 5L)
mean_printed <- num(snap$mean_as_printed)
value <- ifelse(snap$unit_as_printed == "billion", mean_printed * 1000, mean_printed)
unit <- ifelse(snap$unit_as_printed == "billion", "million cells",
        ifelse(snap$unit_as_printed == "million", "million cells",
        ifelse(snap$unit_as_printed == "million/g", "million cells/g",
        ifelse(snap$unit_as_printed == "%", "%", snap$unit_as_printed))))
rng <- strsplit(ifelse(is.na(snap$range_as_printed), "", snap$range_as_printed), "\u2013", fixed = TRUE)

final.dataframe <- data.frame(
  record_id = snap$record_id,
  journal_page = as.integer(snap$journal_page),
  section = snap$section,
  structure = unname(structure_map[snap$structure_as_printed]),
  structure_as_printed = snap$structure_as_printed,
  diagnosis_group = grp,
  group_as_printed = snap$group_as_printed,
  measure = measure,
  measure_as_printed = snap$measure_as_printed,
  record_kind = ifelse(is_pct, "percent_difference",
                ifelse(snap$range_as_printed != "" & !is.na(snap$range_as_printed), "range", "group_mean")),
  mean = value,
  unit = unit,
  mean_as_printed = mean_printed,
  unit_as_printed = snap$unit_as_printed,
  n = ifelse(grp %in% names(n_map), unname(n_map[grp]), NA_integer_),
  range_low = vapply(rng, function(z) if (length(z) == 2) num(z[1]) else NA_real_, numeric(1)),
  range_high = vapply(rng, function(z) if (length(z) == 2) num(z[2]) else NA_real_, numeric(1)),
  percent_as_printed = snap$percent_as_printed,
  qualifier_as_printed = snap$qualifier_as_printed,
  species_as_published = "Homo sapiens",
  observation_level = "group summary",
  source_locator = paste0("Results, journal p. ", snap$journal_page),
  row_type = "data",
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 104L)

## 2. WRITE CSV + PUBLIC TSV ----------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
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
write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
            sep = "\t", row.names = FALSE, na = "", quote = FALSE)

## 3. VALIDATE --------------------------------------------------------------
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (!is.na(base) && file.exists(loader)) {
  source(loader)
  reg <- suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE))
  registry <- data.frame(`Item name` = as.character(reg[["Item name"]]),
                         `Item encoded` = as.character(reg[["Item encoded"]]),
                         check.names = FALSE, stringsAsFactors = FALSE)
  print(tryCatch(validate_dataset_item(
    csv_file           = final_csv,
    tsv_file           = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = snapshot_csv,
    registry           = registry,
    item_name          = item_name,
    item_encoded       = item_encoded),
    error = function(e) warning("validate_dataset_item() could not run on this machine: ",
                                conditionMessage(e), call. = FALSE)))
}
message(item_name, ": ", nrow(final.dataframe), " rows")
