## vonBartheld_etal_2016_Table2.R -- snapshot -> analysis CSV + public TSV
##
## von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search
## for true numbers of neurons and glial cells in the human brain: A review of
## 150 years of cell counting. Journal of Comparative Neurology, 524(18),
## 3865-3895. https://doi.org/10.1002/cne.24040
##
## TABLE 2 (printed p. 3872): reports of glia-neuron ratios (GNRs) and
## non-neuron-neuron ratios (nNNRs) in human cerebral cortex, gray matter
## only unless indicated -- a literature COMPILATION (secondary). Per-row
## sources are the Author and Year columns; resolve them with
## reference_tables/vonBartheld_etal_2016_Table2_references.csv (join
## analysis$references == ref_key). Snapshot transcribed from the publisher
## PDF by an AI assistant (2026-12-27) and cross-checked against the PMC XML;
## the PDF governs (see the paper README): the XML carries a stray "_" row
## under the header and puts the Hyden & Pigon comment in a footnote, where
## the printed table puts it in the Comments column.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "vonBartheld_etal_2016_Table2"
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
stopifnot(ncol(snap) == 5, nrow(snap) == 26)
## Layout: row 1 = table title; row 2 = printed header; rows 3-24 = data;
## rows 25-26 = the printed footnotes.

## 2. PARSE -----------------------------------------------------------
num <- function(x) suppressWarnings(as.numeric(x))
parse_ratio <- function(s) {
  out <- list(value = NA_real_, min = NA_real_, max = NA_real_,
              approx = FALSE, footnote1 = FALSE)
  if (is.na(s) || s == "") return(out)
  s <- trimws(s)
  if (grepl("¹$", s)) { out$footnote1 <- TRUE; s <- sub("¹$", "", s) }
  if (grepl("^~", s)) { out$approx <- TRUE; s <- sub("^~", "", s) }
  p <- strsplit(s, "-", fixed = TRUE)[[1]]
  if (length(p) == 2 && !is.na(num(p[1])) && !is.na(num(p[2]))) {
    out$min <- min(num(p)); out$max <- max(num(p)); out$value <- (out$min + out$max) / 2
  } else if (length(p) == 1 && !is.na(num(p[1]))) {
    out$value <- out$min <- out$max <- num(p[1])
  }
  out
}
recs <- list()
for (i in 3:24) {
  r <- snap[i, ]
  g <- parse_ratio(r[[1]]); n <- parse_ratio(r[[2]])
  recs[[length(recs) + 1]] <- data.frame(
    GNR_printed = r[[1]], GNR = g$value, GNR_min = g$min, GNR_max = g$max,
    GNR_approx = g$approx,
    nNNR_printed = r[[2]], nNNR = n$value, nNNR_min = n$min, nNNR_max = n$max,
    comments = r[[3]], author = r[[4]], year = r[[5]],
    species_as_published = "Homo sapiens", Species = "Homo sapiens",
    footnote_1 = g$footnote1,
    references = paste0(r[[4]], ", ", r[[5]]),
    data_role = "secondary",
    source_row = i,
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, recs)
stopifnot(nrow(final.dataframe) == 22,
          sum(final.dataframe$footnote_1) == 2)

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
