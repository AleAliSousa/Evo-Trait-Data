## vonBartheld_etal_2016_Table3.R -- snapshot -> analysis CSV + public TSV
##
## von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search
## for true numbers of neurons and glial cells in the human brain: A review of
## 150 years of cell counting. Journal of Comparative Neurology, 524(18),
## 3865-3895. https://doi.org/10.1002/cne.24040
##
## TABLE 3 (printed p. 3874): types of glial cells contributing to the total
## number of glia in the human brain (percentages of oligodendrocytes,
## astrocytes and microglia) -- a literature COMPILATION. Rows shaded in gray
## in print report the cited study's own primary data (printed footnote);
## the reader carries the shading, read from the page render on 2026-12-27,
## as primary_data_shaded and as the per-row data_role. Per-row sources are
## the Authors and Year columns; resolve them with
## reference_tables/vonBartheld_etal_2016_Table3_references.csv (join
## analysis$references == ref_key). Snapshot transcribed from the publisher
## PDF by an AI assistant (2026-12-27) and cross-checked against the PMC XML;
## the PDF governs (see the paper README): the XML prints a microglia value
## (6%) for Pelvig et al. 2003 that the PDF leaves blank, and merges the
## Comments and Authors cells of the Pelvig et al. 2008 row.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "vonBartheld_etal_2016_Table3"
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
stopifnot(ncol(snap) == 6, nrow(snap) == 29)
## Layout: row 1 = table title; row 2 = printed header; rows 3-26 = body
## (row 9 is the printed continuation line of the Glees 1955 entry);
## rows 27-29 = the printed footnotes.

## 2. PARSE -----------------------------------------------------------
num <- function(x) suppressWarnings(as.numeric(x))
parse_pct <- function(s) {
  out <- list(value = NA_real_, min = NA_real_, max = NA_real_, bound = "",
              footnote1 = FALSE, footnote2 = FALSE)
  if (is.na(s) || s == "") return(out)
  s <- trimws(s)
  if (grepl("¹$", s)) { out$footnote1 <- TRUE; s <- sub("¹$", "", s) }
  if (grepl("²$", s)) { out$footnote2 <- TRUE; s <- sub("²$", "", s) }
  s <- sub("%$", "", s)
  if (grepl("^<", s)) { out$bound <- "<"; s <- sub("^<", "", s) }
  if (grepl("^>", s)) { out$bound <- ">"; s <- sub("^>", "", s) }
  p <- strsplit(s, "-", fixed = TRUE)[[1]]
  if (length(p) == 2 && !is.na(num(p[1])) && !is.na(num(p[2]))) {
    out$min <- num(p[1]); out$max <- num(p[2]); out$value <- (out$min + out$max) / 2
  } else if (length(p) == 1 && !is.na(num(p[1]))) {
    out$value <- out$min <- out$max <- num(p[1])
  }
  out
}
## Shading in print (footnote: "studies reporting primary data are shaded in
## gray"), read from the publisher PDF page render, 2026-12-27.
shaded <- function(authors, year) {
  (authors == "Kryspin-Exner") |
    (authors == "Brownson") |
    (authors == "Pope" & year %in% c("1958", "1959")) |
    (authors == "Schlote") |
    (authors == "Pelvig et al." & year == "2008") |
    (authors == "Lyck et al." & year == "2009")
}
recs <- list()
for (i in 3:26) {
  r <- snap[i, ]
  if (r[[5]] == "") {
    ## printed continuation line of the previous entry (Glees 1955)
    stopifnot(r[[4]] == "Review of Kryspin-Exner’s work", length(recs) > 0)
    recs[[length(recs)]]$comments <- paste0(recs[[length(recs)]]$comments, "; ", r[[4]])
    next
  }
  o <- parse_pct(r[[1]]); a <- parse_pct(r[[2]]); m <- parse_pct(r[[3]])
  sh <- shaded(r[[5]], r[[6]])
  recs[[length(recs) + 1]] <- data.frame(
    oligodendrocytes_printed = r[[1]], oligodendrocytes_pct = o$value,
    oligodendrocytes_pct_min = o$min, oligodendrocytes_pct_max = o$max,
    oligodendrocytes_bound = o$bound,
    astrocytes_printed = r[[2]], astrocytes_pct = a$value,
    astrocytes_pct_min = a$min, astrocytes_pct_max = a$max,
    astrocytes_bound = a$bound,
    microglia_printed = r[[3]], microglia_pct = m$value,
    microglia_pct_min = m$min, microglia_pct_max = m$max,
    microglia_bound = m$bound,
    comments = r[[4]], authors = r[[5]], year = r[[6]],
    species_as_published = "Homo sapiens", Species = "Homo sapiens",
    footnote_1 = o$footnote1 | a$footnote1 | m$footnote1,
    footnote_2 = o$footnote2 | a$footnote2 | m$footnote2,
    primary_data_shaded = sh,
    references = paste0(r[[5]], ", ", r[[6]]),
    data_role = if (sh) "primary" else "secondary",
    source_row = i,
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, recs)
stopifnot(nrow(final.dataframe) == 23,
          sum(final.dataframe$primary_data_shaded) == 14)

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
