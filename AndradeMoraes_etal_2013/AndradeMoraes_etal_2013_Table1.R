## AndradeMoraes_etal_2013_Table1.R -- snapshot -> analysis CSV + public TSV
##
## Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
## disease relate to dementia, not to plaques and tangles. Brain, 136(12),
## 3738-3752. https://doi.org/10.1093/brain/awt273
##
## Table 1 ("Subjects demographic data"): the 14 female cases with age,
## group, brain mass, CDR, IQCODE, Braak stage, CERAD score, histopathology
## and cause of death. The frozen snapshot is built from the publisher PDF
## by AndradeMoraes_etal_2013_Table1_snapshot.py and keeps the printed
## layout (caption, headers, values as printed, footnotes). This reader
## only reads the snapshot: it parses age and mass to numbers, keeps the
## clinical columns as printed, and adds the paper's own short group
## labels (Control / ASYMAD / AD, as used in the figure legends) beside
## the printed group names. The table prints no totals or mean row, so
## there are no section-7a table checks; the group means of these masses
## are cross-checked against Supplementary Table 10 in internal_checks/
## instead.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "AndradeMoraes_etal_2013_Table1"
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
                 colClasses = "character", na.strings = "", encoding = "UTF-8",
                 skip = 1)   # the snapshot's first row is the printed caption
is_case <- grepl("^[0-9]+$", snap[["Age (years)"]])
cases_snap <- snap[is_case, , drop = FALSE]
stopifnot(nrow(cases_snap) == 14L)

num <- function(x) suppressWarnings(as.numeric(trimws(x)))

## 2. ANALYSIS TABLE ----------------------------------------------------
group_short <- function(g) {
  ifelse(g == "Control", "Control",
  ifelse(grepl("^Asymptomatic", g), "ASYMAD",
  ifelse(grepl("^Demented", g), "AD", NA_character_)))
}
final.dataframe <- data.frame(
  species_as_published = "Homo sapiens",
  case_no = seq_len(nrow(cases_snap)),
  sex = "Female",
  group_as_printed = cases_snap$Group,
  diagnosis_group = group_short(cases_snap$Group),
  age_years = num(cases_snap[["Age (years)"]]),
  mass_g = num(cases_snap[["Mass (g)"]]),
  cdr_as_printed = cases_snap$CDR,
  iqcode_as_printed = cases_snap$IQCODE,
  braak_as_printed = cases_snap$Braak,
  cerad_as_printed = cases_snap$CERAD,
  histopathology_as_printed = cases_snap$Histopathology,
  cause_of_death_as_printed = cases_snap[["Cause of death"]],
  row_type = "data",
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 14L,
          identical(as.integer(table(final.dataframe$diagnosis_group)[c("Control", "ASYMAD", "AD")]),
                    c(5L, 4L, 5L)))

## 3. WRITE CSV + PUBLIC TSV ----------------------------------------------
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

## 4. VALIDATE --------------------------------------------------------------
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
