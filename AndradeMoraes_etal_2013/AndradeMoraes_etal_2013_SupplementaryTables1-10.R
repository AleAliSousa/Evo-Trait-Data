## AndradeMoraes_etal_2013_SupplementaryTables1-10.R -- snapshot -> analysis CSV + public TSV
##
## Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
## disease relate to dementia, not to plaques and tangles. Brain, 136(12),
## 3738-3752. https://doi.org/10.1093/brain/awt273
##
## Supplementary Tables 1-10 (publisher's supplementary data file
## brain-2012-01920-File003.doc): for each of ten brain structures, the
## group means (control n = 5, ASYMAD n = 4, demented Alzheimer's disease
## n = 5) of mass, absolute cell numbers, percentages, the
## non-neuronal/neuronal ratio and cell densities, with the one-way ANOVA
## result and Tukey's multiple comparison results. The frozen snapshot is
## built from the .doc by
## AndradeMoraes_etal_2013_SupplementaryTables1-10_snapshot.py and keeps
## the printed layout (per table: caption, structure name, the three
## header rows, then the measure rows). This reader only reads the
## snapshot: it reshapes the measure rows to long form (one row per
## structure x measure x group), converts absolute cell numbers from
## billions to millions, and carries the printed ANOVA and Tukey cells on
## every group row of their measure. Values are never altered; the
## cross-checks against the Results text, the Figures 3-6 bar heights and
## the tables' own component sums live in internal_checks/.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "AndradeMoraes_etal_2013_SupplementaryTables1-10"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA_character_

## 1. LOAD + PARSE ---------------------------------------------------
snap <- read.csv(snapshot_csv, stringsAsFactors = FALSE, check.names = FALSE,
                 colClasses = "character", na.strings = "", encoding = "UTF-8",
                 header = FALSE)   # the snapshot has no header row; its first row is Table 1's caption
names(snap) <- c("c1", "c2", "c3", "c4", "c5", "c6", "c7", "c8")
is_caption <- grepl("^Supplementary Table [0-9]+\\.", snap$c1)
cap_idx <- which(is_caption)
stopifnot(length(cap_idx) == 10L)

structure_of <- c(
  "CEREBELLUM" = "Cerebellum",
  "2. HIPPOCAMPAL FORMATION + AMYGDALA" = "Hippocampal formation and amygdala",
  "3. FRONTAL LOBE GRAY MATTER" = "Frontal lobe grey matter",
  "4. FRONTAL LOBE WHITE MATTER" = "Frontal lobe white matter",
  "5. OTHER LOBES GRAY MATTER" = "Other lobes grey matter",
  "6. OTHER LOBES WHITE MATTER" = "Other lobes white matter",
  "7. ENTIRE CORTEX" = "Entire cerebral cortex (grey matter)",
  "8. TOTAL SUBCORTICAL WHITE MATTER" = "Subcortical white matter (total)",
  "9. REMAINING BRAIN REGIONS (BASAL NUCLEI + DIENCEPHALON + BRAINSTEM)" = "Remaining brain regions",
  "10. WHOLE BRAIN" = "Whole brain")
measure_of <- list(
  "Mass (g)" = c("Mass", "g", "g", 1),
  "% Total brain mass" = c("MassShare", "% of whole-brain mass", "%", 1),
  "Absolute neuronal number (billion)" = c("Neurons", "billion cells", "million cells", 1000),
  "Absolute non-neuronal number (billion)" = c("NonNeuronalCells", "billion cells", "million cells", 1000),
  "Absolute total cell number (billion)" = c("TotalCells", "billion cells", "million cells", 1000),
  "% Neurons" = c("NeuronsPct", "% of the structure's cells", "%", 1),
  "% Non-neuronal cells" = c("NonNeuronalPct", "% of the structure's cells", "%", 1),
  "Non-neuronal/neuronal ratio" = c("NonNeuronalPerNeuronalRatio", "ratio", "ratio", 1),
  "Neuronal density (million cells/gram)" = c("NeuronalDensity", "million cells/gram", "million cells/g", 1),
  "Non-neuronal cell density (million cells/gram)" = c("NonNeuronalDensity", "million cells/gram", "million cells/g", 1),
  "Total cell density (million cells/gram)" = c("TotalDensity", "million cells/gram", "million cells/g", 1))
groups <- data.frame(name = c("Control", "ASYMAD", "AD"), n = c(5L, 4L, 5L),
                     stringsAsFactors = FALSE)

rows <- list()
for (ti in seq_along(cap_idx)) {
  start <- cap_idx[ti]
  end <- if (ti < length(cap_idx)) cap_idx[ti + 1] - 1L else nrow(snap)
  block <- snap[start:end, , drop = FALSE]
  table_no <- as.integer(sub("^Supplementary Table ([0-9]+)\\..*$", "\\1", block$c1[1]))
  structure_printed <- block$c1[2]
  stopifnot(structure_printed %in% names(structure_of))
  data_rows <- block[6:nrow(block), , drop = FALSE]   # caption, structure, 3 header rows precede
  stopifnot(nrow(data_rows) == if (table_no == 10L) 10L else 11L)
  for (ri in seq_len(nrow(data_rows))) {
    dr <- data_rows[ri, ]
    stopifnot(dr$c1 %in% names(measure_of))
    mm <- measure_of[[dr$c1]]
    for (gi in 1:3) {
      v_printed <- dr[[paste0("c", gi + 1)]]
      rows[[length(rows) + 1L]] <- data.frame(
        species_as_published = "Homo sapiens",
        table_no = table_no,
        structure_as_printed = structure_printed,
        structure = unname(structure_of[structure_printed]),
        measure_as_printed = dr$c1,
        measure = mm[1],
        diagnosis_group = groups$name[gi],
        n = groups$n[gi],
        value_as_printed = v_printed,
        unit_as_printed = mm[2],
        value = as.numeric(v_printed) * as.numeric(mm[4]),
        unit = mm[3],
        anova_as_printed = dr$c5,
        tukey_control_x_asymad = dr$c6,
        tukey_control_x_ad = dr$c7,
        tukey_asymad_x_ad = dr$c8,
        row_type = "data",
        stringsAsFactors = FALSE)
    }
  }
}
final.dataframe <- do.call(rbind, rows)
stopifnot(nrow(final.dataframe) == 327L)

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
