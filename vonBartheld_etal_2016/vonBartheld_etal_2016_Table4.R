## vonBartheld_etal_2016_Table4.R -- snapshot -> analysis CSV + public TSV
##
## von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search
## for true numbers of neurons and glial cells in the human brain: A review of
## 150 years of cell counting. Journal of Comparative Neurology, 524(18),
## 3865-3895. https://doi.org/10.1002/cne.24040
##
## TABLE 4 (printed p. 3875): estimates of cell numbers in the human
## cerebellum (both sides together), in five printed sections (Purkinje
## cells; Granule cells; Total neurons; Glial cells; Non-neuronal cells) --
## a literature COMPILATION (secondary). The section of each row is carried
## as cell_type. Per-row sources are the Author and Year column; resolve them
## with reference_tables/vonBartheld_etal_2016_Table4_references.csv (join
## analysis$references == ref_key). Snapshot transcribed from the publisher
## PDF by an AI assistant (2026-12-27) and cross-checked against the PMC XML;
## the PDF governs (see the paper README): the printed table spells the
## method "Isotropic Fractionator" where the XML abbreviates "IF".

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "vonBartheld_etal_2016_Table4"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA_character_

## 1. LOAD (frozen snapshot, read positionally as text) -------------
snap <- read.csv(snapshot_csv, header = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", check.names = FALSE)
stopifnot(ncol(snap) == 3, nrow(snap) == 36)
## Layout: row 1 = table title; row 2 = printed header; rows 3-35 = section
## headers and data rows; row 36 = the printed footnote.

## 2. PARSE -----------------------------------------------------------
num <- function(x) suppressWarnings(as.numeric(x))
parse_num4 <- function(s) {
  out <- list(value = NA_real_, min = NA_real_, max = NA_real_)
  m <- regmatches(s, regexec("^([0-9.]+)(?:-([0-9.]+))? × 10\\^(\\d+)$", s))[[1]]
  if (length(m) == 4) {
    f <- 10^(num(m[4]) - 6)   # analysis unit: million cells
    lo <- num(m[2]) * f
    hi <- if (m[3] == "") lo else num(m[3]) * f
    out$min <- lo; out$max <- hi; out$value <- (lo + hi) / 2
  }
  out
}
sections <- c("Purkinje cells", "Granule cells (granule neurons)",
              "Total neurons", "Glial cells", "Non-neuronal cells")
section <- NA_character_
recs <- list()
for (i in 3:35) {
  r <- snap[i, ]
  if (r[[1]] %in% sections && r[[2]] == "" && r[[3]] == "") {
    section <- r[[1]]; next
  }
  stopifnot(!is.na(section), r[[1]] != "")
  p <- parse_num4(r[[1]])
  recs[[length(recs) + 1]] <- data.frame(
    cell_type = section,
    number_printed = r[[1]],
    number_million = p$value, number_million_min = p$min, number_million_max = p$max,
    method = sub("¹$", "", r[[2]]),
    author_and_year = r[[3]],
    species_as_published = "Homo sapiens", Species = "Homo sapiens",
    footnote_1 = grepl("¹$", r[[2]]),
    references = r[[3]],
    data_role = "secondary",
    source_row = i,
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, recs)
stopifnot(nrow(final.dataframe) == 28,
          sum(final.dataframe$footnote_1) == 1,
          sum(final.dataframe$cell_type == "Purkinje cells") == 13,
          sum(final.dataframe$cell_type == "Granule cells (granule neurons)") == 7,
          sum(final.dataframe$cell_type == "Total neurons") == 5,
          sum(final.dataframe$cell_type == "Glial cells") == 1,
          sum(final.dataframe$cell_type == "Non-neuronal cells") == 2)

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
