## ============================================================================
## Stacho_etal_2024_Table1.R
##
## Build script for Stacho_etal_2024_Table1 -- reads ONLY this item's
## frozen snapshot (Stacho_etal_2024_Table1_snapshot.csv) and writes
## the analysis CSV (Stacho_etal_2024_Table1.csv) and the DOI-coded
## public TSV named by the registry row's "Item encoded".
##
## Table 1 ("Overview of postmortem human brains") of Stacho et al.
## (2024), Frontiers in Neuroanatomy 18:1331305, lists the 11
## postmortem human brains of the study: specimen ID, section type,
## sex (printed heading "Gender"), age (years) and fresh brain
## weight (g). The build strips the printed thousands separators
## from the weights and renames the ID column "Specimen".
##
## pm20 carries the table's footnote marker (kept in the snapshot as
## "pm20*"): "*High-resolution brain model BigBrain (Amunts et al.,
## 2013)". The build strips the marker and records the footnote in
## the row's Note. Table 3's human means use n = 10, so one of these
## 11 brains is excluded there -- most plausibly pm20, the model
## brain; the paper does not say, and the build does not decide it.
## ============================================================================

## ---- self-locating header ---------------------------------------------------
me <- "Stacho_etal_2024_Table1.R"
script_path <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a) && basename(sub("^--file=", "", a[1])) == me)
    return(normalizePath(sub("^--file=", "", a[1])))
  hits <- list.files(getwd(), pattern = paste0("^", me, "$"),
                     recursive = TRUE, full.names = TRUE)
  if (length(hits) != 1L) stop("Cannot locate script: ", me)
  normalizePath(hits)
})
folder <- dirname(script_path)
base <- tools::file_path_sans_ext(basename(script_path))
item_name <- base
root <- folder
while (!file.exists(file.path(root, "_PUBLIC_ROOT.md")) && dirname(root) != root)
  root <- dirname(root)
if (!file.exists(file.path(root, "_PUBLIC_ROOT.md"))) stop("Repository root not found")

snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                        check.names = FALSE, colClasses = "character")
stopifnot(nrow(snap) == 11L)
bw <- as.numeric(gsub(",", "", snap$`Fresh brain weight (g)`, fixed = TRUE))
age <- as.numeric(snap$Age)
stopifnot(!any(is.na(bw)), !any(is.na(age)), all(bw > 800 & bw < 1800))

note <- character(11)
note[snap$ID == "pm20*"] <-
  "Footnote in the paper: 'High-resolution brain model BigBrain (Amunts et al., 2013)'"

final.dataframe <- data.frame(
  Specimen = sub("\\*$", "", snap$ID),
  `Section type` = snap$`Section type`,
  Sex = snap$Gender,
  `Age, years` = age,
  `Fresh brain weight, g` = bw,
  Note = note,
  check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 11L,
          identical(final.dataframe$Specimen[11], "pm20"))

options(scipen = 999)
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")

if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- as.character(unname(evom1_item_encoded(item_name, must_exist = FALSE)))
if (is.na(item_encoded)) stop("Expected one registry row for ", item_name)
if (is.na(item_encoded) || !nzchar(item_encoded) || endsWith(item_encoded, "_"))
  stop("Invalid Item encoded for ", item_name)
public <- file.path(root, "__Public", "comparative-data")
dir.create(public, recursive = TRUE, showWarnings = FALSE)
utils::write.table(final.dataframe, file.path(public, paste0(item_encoded, ".tsv")),
                   sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
cat(item_name, ": ", nrow(final.dataframe), " rows x ", ncol(final.dataframe),
    " columns\n", sep = "")
