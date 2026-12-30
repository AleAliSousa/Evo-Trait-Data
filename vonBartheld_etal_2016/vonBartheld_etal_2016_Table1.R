## vonBartheld_etal_2016_Table1.R -- snapshot -> analysis CSV + public TSV
##
## von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search
## for true numbers of neurons and glial cells in the human brain: A review of
## 150 years of cell counting. Journal of Comparative Neurology, 524(18),
## 3865-3895. https://doi.org/10.1002/cne.24040
##
## TABLE 1 (printed p. 3870): estimates of numbers of neurons (N), non-neurons
## (nN) and glia (G) in human cerebral cortex, in billion -- a literature
## COMPILATION (secondary): every row is another study's value as compiled by
## the review. Per-row sources are the Author and Year columns; resolve them
## with reference_tables/vonBartheld_etal_2016_Table1_references.csv (join
## analysis$references == ref_key). Snapshot transcribed from the publisher
## PDF by an AI assistant (2026-12-27) and cross-checked cell by cell against
## the PMC XML of the same article; the PDF governs (see the paper README).

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "vonBartheld_etal_2016_Table1"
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
stopifnot(ncol(snap) == 6, nrow(snap) == 36)
## Layout: row 1 = table title; row 2 = printed header; rows 3-35 = data;
## row 36 = the printed footnote (brackets include white matter).

## 2. PARSE -----------------------------------------------------------
num <- function(x) suppressWarnings(as.numeric(x))
parse_cell <- function(s) {
  out <- list(value = NA_real_, min = NA_real_, max = NA_real_, sd = NA_real_,
              approx = FALSE, bracket = FALSE, note = "")
  if (is.na(s) || s == "") return(out)
  s <- trimws(s)
  if (grepl("^\\[.*\\]$", s)) { out$bracket <- TRUE; s <- sub("^\\[(.*)\\]$", "\\1", s) }
  if (grepl("^~", s)) { out$approx <- TRUE; s <- sub("^~", "", s) }
  m <- regmatches(s, regexec("^([0-9.]+) ± ([0-9.]+)$", s))[[1]]
  if (length(m) == 3) {
    out$value <- out$min <- out$max <- num(m[2]); out$sd <- num(m[3]); return(out)
  }
  m <- regmatches(s, regexec("^(.*?) (\\[range: [^]]+\\])$", s))[[1]]
  if (length(m) == 3) { out$note <- m[3]; s <- m[2] }
  p <- strsplit(s, "-", fixed = TRUE)[[1]]
  if (length(p) == 2 && !is.na(num(p[1])) && !is.na(num(p[2]))) {
    out$min <- num(p[1]); out$max <- num(p[2]); out$value <- (out$min + out$max) / 2
  } else if (length(p) == 1 && !is.na(num(p[1]))) {
    out$value <- out$min <- out$max <- num(p[1])
  }
  out
}
recs <- list()
for (i in 3:35) {
  r <- snap[i, ]
  pc <- lapply(r[3:6], parse_cell)
  get <- function(k, f) vapply(pc, function(z) z[[f]], k)
  recs[[length(recs) + 1]] <- data.frame(
    author = r[[1]], year = r[[2]],
    species_as_published = "Homo sapiens", Species = "Homo sapiens",
    N_one_side_printed = r[[3]], N_one_side_bn = get(NA_real_, "value")[1],
    N_one_side_bn_min = get(NA_real_, "min")[1], N_one_side_bn_max = get(NA_real_, "max")[1],
    N_total_printed = r[[4]], N_total_bn = get(NA_real_, "value")[2],
    N_total_bn_min = get(NA_real_, "min")[2], N_total_bn_max = get(NA_real_, "max")[2],
    N_total_sd_bn = get(NA_real_, "sd")[2],
    N_total_approx = get(NA, "approx")[2],
    N_total_includes_wm = get(NA, "bracket")[2],
    N_total_note = get("", "note")[2],
    nN_total_printed = r[[5]], nN_total_bn = get(NA_real_, "value")[3],
    nN_total_bn_min = get(NA_real_, "min")[3], nN_total_bn_max = get(NA_real_, "max")[3],
    nN_total_includes_wm = get(NA, "bracket")[3],
    G_total_printed = r[[6]], G_total_bn = get(NA_real_, "value")[4],
    G_total_bn_min = get(NA_real_, "min")[4], G_total_bn_max = get(NA_real_, "max")[4],
    G_total_includes_wm = get(NA, "bracket")[4],
    references = paste0(r[[1]], ", ", r[[2]]),
    data_role = "secondary",
    source_row = i,
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, recs)
## The Pakkenberg & Gundersen 1997 cell note carries the full printed range.
j <- which(final.dataframe$author == "Pakkenberg & Gundersen")
stopifnot(length(j) == 1, final.dataframe$N_total_note[j] == "[range: 14.7-32.0]")
final.dataframe$N_total_range_low_bn  <- NA_real_
final.dataframe$N_total_range_high_bn <- NA_real_
final.dataframe$N_total_range_low_bn[j]  <- 14.7
final.dataframe$N_total_range_high_bn[j] <- 32.0
stopifnot(nrow(final.dataframe) == 33)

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
