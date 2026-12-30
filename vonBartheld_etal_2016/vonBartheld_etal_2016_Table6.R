## vonBartheld_etal_2016_Table6.R -- snapshot -> analysis CSV + public TSV
##
## von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search
## for true numbers of neurons and glial cells in the human brain: A review of
## 150 years of cell counting. Journal of Comparative Neurology, 524(18),
## 3865-3895. https://doi.org/10.1002/cne.24040
##
## TABLE 6 (printed p. 3881): reports of glia-neuron ratios (GNRs) and of
## numbers of total cells, glia and neurons in the human brain, 1895-2015 --
## a literature COMPILATION. Rows shaded in gray in print are based on the
## cited author's own data (printed footnote); the reader carries the
## shading, read from the publisher PDF page render on 2026-12-27, as
## primary_data_shaded and as the per-row data_role. Bracketed numbers are
## implied, not stated explicitly (printed footnote). Per-row sources are
## the Reference column; resolve them with
## reference_tables/vonBartheld_etal_2016_Table6_references.csv (join
## analysis$references == ref_key). Snapshot transcribed from the publisher
## PDF by an AI assistant (2026-12-27) and cross-checked against the PMC XML;
## the PDF governs (see the paper README): the XML omits empty interior
## cells and shifts values between columns, so the column placement was
## verified against the PDF text layer's word coordinates.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "vonBartheld_etal_2016_Table6"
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
stopifnot(ncol(snap) == 6, nrow(snap) == 66)
## Layout: row 1 = table title; row 2 = printed header; rows 3-65 = data;
## row 66 = the printed footnote.

## 2. PARSE -----------------------------------------------------------
num <- function(x) suppressWarnings(as.numeric(x))
parse_gnr <- function(s) {
  out <- list(value = NA_real_, min = NA_real_, max = NA_real_, approx = FALSE)
  if (is.na(s) || s == "") return(out)
  s <- trimws(s)
  if (grepl("^~", s)) { out$approx <- TRUE; s <- sub("^~", "", s) }
  m <- regmatches(s, regexec("^([0-9.]+):1\\s*-\\s*([0-9.]+):1", s))[[1]]
  if (length(m) == 3) {
    out$min <- num(m[2]); out$max <- num(m[3]); out$value <- (out$min + out$max) / 2; return(out)
  }
  m <- regmatches(s, regexec("^([0-9.]+):1\\s+or\\s+([0-9.]+):1", s))[[1]]
  if (length(m) == 3) {
    out$min <- num(m[2]); out$max <- num(m[3]); out$value <- (out$min + out$max) / 2; return(out)
  }
  m <- regmatches(s, regexec("^([0-9.]+):1", s))[[1]]
  if (length(m) == 2) { out$value <- out$min <- out$max <- num(m[2]) }
  out
}
parse_bn <- function(s) {
  out <- list(value = NA_real_, min = NA_real_, max = NA_real_,
              approx = FALSE, implied = FALSE, bound = "", note = "")
  if (is.na(s) || s == "") return(out)
  s <- trimws(s)
  m <- regmatches(s, regexec("^(.*?)\\s*(\\([^()]*\\))$", s))[[1]]
  if (length(m) == 3) { out$note <- m[3]; s <- m[2] }
  if (grepl("^\\[.*\\]$", s)) { out$implied <- TRUE; s <- sub("^\\[(.*)\\]$", "\\1", s) }
  if (grepl("^~", s)) { out$approx <- TRUE; s <- sub("^~", "", s) }
  if (grepl("^<", s)) { out$bound <- "<"; s <- sub("^<", "", s) }
  if (grepl("^>", s)) { out$bound <- ">"; s <- sub("^>", "", s) }
  conv <- function(v, u) if (u == "trn") v * 1000 else v
  m <- regmatches(s, regexec("^([0-9.]+)(?:\\s*(bn|trn))?\\s*-\\s*([0-9.]+)(?:\\s*(bn|trn))?(.*)$", s))[[1]]
  if (length(m) == 6) {
    u1 <- m[3]; u2 <- m[5]
    if (u1 == "") u1 <- u2
    if (u2 == "") u2 <- u1
    if (u1 == "") u1 <- u2 <- "bn"
    out$min <- conv(num(m[2]), u1); out$max <- conv(num(m[4]), u2)
    out$value <- (out$min + out$max) / 2
    rest <- trimws(m[6])
    if (rest != "") out$note <- paste(c(out$note, rest), collapse = " ")
    return(out)
  }
  m <- regmatches(s, regexec("^([0-9.]+)(?:\\s*(bn|trn))?$", s))[[1]]
  if (length(m) == 3) {
    u <- if (m[3] == "") "bn" else m[3]
    out$value <- out$min <- out$max <- conv(num(m[2]), u)
  }
  out
}
## Shading in print (footnote: "shaded: Reports based on the author's own
## data"), read from the publisher PDF page render, 2026-12-27.
own_data_refs <- c("Blinkov & Glezer, 1968", "Szentagothai, 1983", "Haug, 1986",
                   "Azevedo et al., 2009", "Andrade-Moraes et al., 2013")
recs <- list()
for (i in 3:65) {
  r <- snap[i, ]
  g <- parse_gnr(r[[1]]); t <- parse_bn(r[[2]]); gl <- parse_bn(r[[3]]); ne <- parse_bn(r[[4]])
  sh <- r[[6]] %in% own_data_refs
  recs[[length(recs) + 1]] <- data.frame(
    GNR_printed = r[[1]], GNR = g$value, GNR_min = g$min, GNR_max = g$max,
    GNR_approx = g$approx,
    total_printed = r[[2]], total_bn = t$value, total_bn_min = t$min, total_bn_max = t$max,
    total_approx = t$approx, total_implied = t$implied, total_note = t$note,
    glia_printed = r[[3]], glia_bn = gl$value, glia_bn_min = gl$min, glia_bn_max = gl$max,
    glia_approx = gl$approx, glia_implied = gl$implied, glia_bound = gl$bound, glia_note = gl$note,
    neuron_printed = r[[4]], neuron_bn = ne$value, neuron_bn_min = ne$min, neuron_bn_max = ne$max,
    neuron_approx = ne$approx, neuron_implied = ne$implied, neuron_note = ne$note,
    method = r[[5]], reference = r[[6]],
    species_as_published = "Homo sapiens", Species = "Homo sapiens",
    primary_data_shaded = sh,
    references = r[[6]],
    data_role = if (sh) "primary" else "secondary",
    source_row = i,
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, recs)
stopifnot(nrow(final.dataframe) == 63,
          sum(final.dataframe$primary_data_shaded) == 5)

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
