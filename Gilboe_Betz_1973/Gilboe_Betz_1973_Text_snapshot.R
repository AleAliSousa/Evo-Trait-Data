# Gilboe_Betz_1973_Text_snapshot.R ------------------------------------------------------
#
# Freezes the snapshot (ONLY Gilboe_Betz_1973_Text_snapshot.csv) of Gilboe, D. D., & Betz, A. L. (1973). Oxygen uptake in the isolated canine brain. American Journal of Physiology, 224(3), 588-595.
# DOI 10.1152/ajplegacy.1973.224.3.588. Source PDF: gilboe_betz_1973.pdf (journal pp. 588-595 (PDF pages 1-8)).
#
# Source: OCR text layer, partly garbled (± as zt/&); values read from 300/500-dpi renders. The printed layout of each table
# is written out verbatim below (method 5 / the Jacobs_etal_2018_extract_snapshot.R
# pattern); this script freezes the Text block to <paper>_<locus>_snapshot.csv and the
# item build script Gilboe_Betz_1973_Text.R READS that frozen file. No cleaning happens here.
#
# Fidelity conventions: one snapshot row per printed row (caption, header tiers,
# section rows, footnotes included); blank padding under spanning headers;
# a cell printed on two lines is one cell holding a newline; superscript footnote
# letters are written ^a; asterisks, daggers and parenthesised numbers as printed;
# subscripts are written inline (CMRO2, Paco2); a printed superscript that is a
# typesetting slip is kept (^2).
#
# Transcribed by an AI assistant (Claude) on 2026-11-02 from page renders at
# 300 and 500 dpi, read at 2-5x zoom; verified by re-reading every row across
# against fresh crops after the tables' own arithmetic was run (see README).
# ---------------------------------------------------------------------------

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp)
paper  <- basename(folder)


## Parse a printed block: one line per printed row, cells separated by "|";
## "\\n" inside a field is a printed line break within one cell.
as_grid <- function(block, ncol) {
  lines <- strsplit(sub("^\n", "", sub("\n$", "", block)), "\n", fixed = TRUE)[[1]]
  g <- do.call(rbind, lapply(lines, function(line) {
    x <- strsplit(line, "|", fixed = TRUE)[[1]]
    if (length(x) > ncol) stop("row has more than ", ncol, " cells: ", line, call. = FALSE)
    length(x) <- ncol; x[is.na(x)] <- ""; x }))
  g[] <- gsub("\\n", "\n", g, fixed = TRUE)
  Encoding(g) <- "UTF-8"   # the source file is UTF-8 whatever the session locale
  g
}
read_frozen <- function(file, header) {
  x <- read.csv(file, header = header, colClasses = "character", na.strings = character(0),
                check.names = FALSE, encoding = "UTF-8")
  x <- as.matrix(x); dimnames(x) <- NULL; x
}
## Refuse to silently overwrite a frozen copy that differs: a snapshot is
## evidence, and a changed value must be a deliberate, reviewed edit.
freeze <- function(grid, locus, header = NULL) {
  file <- file.path(folder, paste0(paper, "_", locus, "_snapshot.csv"))
  if (file.exists(file)) {
    old <- read_frozen(file, header = !is.null(header))
    if (!identical(dim(old), dim(grid)) || !identical(unname(old), unname(grid)))
      stop(paper, "_", locus, ": the frozen snapshot on disk differs from the block in this ",
           "script. Refusing to overwrite. Reconcile the difference against the PDF and move ",
           "the superseded file to archive/ before re-running.", call. = FALSE)
    message(paper, "_", locus, ": frozen snapshot already on disk and identical; nothing written.")
  } else {
    ## written byte-for-byte as UTF-8 (every field quoted, quotes doubled), so the
    ## result does not depend on the session locale
    q <- function(x) paste0('"', gsub('"', '""', x, fixed = TRUE), '"')
    rows <- c(if (!is.null(header)) paste(q(header), collapse = ","),
              apply(grid, 1, function(r) paste(q(r), collapse = ",")))
    con <- file(file, open = "wb"); writeLines(enc2utf8(rows), con, useBytes = TRUE); close(con)
    message(paper, "_", locus, ": wrote ", basename(file), " (", nrow(grid), " rows x ", ncol(grid), " cols)")
  }
  invisible(file)
}


## ---- Text: constructed snapshot, one row per printed number --------
## Columns up to region_as_printed are printed text (quoted, page-located);
## curator_* columns are the curator's classification of each value and are
## the only constructed content (see README).
txt_header <- c("text_row", "page", "location", "passage_as_printed", "value_printed", "dispersion_printed", "n_printed", "units_printed", "subjects_as_printed", "state_as_printed", "region_as_printed", "curator_value_role", "curator_cited_refs", "curator_note")
txt_printed <- "
1|588|Abstract|sha256:c58f6739911c3521|3.39|0.12||milliliters/100 g per min|isolated canine brains|halothane|isolated brain|restatement||O2 uptake; restates TABLE 2
2|588|Abstract|sha256:c58f6739911c3521|2.54|0.06||milliliters/100 g per min|isolated canine brains|sodium pentobarbital|isolated brain|restatement||O2 uptake; restates TABLE 2
3|588|Abstract|sha256:f6e43e5cafa8ded0|3.50|0.17||milliliters/100 g per min|isolated canine brains|halothane|isolated brain|restatement||CO2 efflux; restates TABLE 2
4|588|Abstract|sha256:f6e43e5cafa8ded0|2.52|0.30||milliliters/100 g per min|isolated canine brains|sodium pentobarbital|isolated brain|restatement||CO2 efflux; restates TABLE 2
5|591|Discussion|sha256:6ca2d9c381aa77a7|3.35|0.05|159|ml/100 g per min|unanesthetized human|unanesthetized|brain|cited|30; 31; 32; 35; 36; 37|pooled literature average
6|591|Discussion|sha256:2c0990c1aa54f148|2.83|0.13|192|ml/100 g per min|monkey|sodium pentobarbital|in situ brain|cited|44; 57|
7|591|Discussion|sha256:7a77626eba755763|<2.25||3|ml/100 g per min|monkey|sodium pentobarbital|isolated brain|cited|27|printed as an upper bound
8|591|Discussion|sha256:0f1503d1133bb47f|2.24|0.05|4|ml/100 g per min|cat|sodium pentobarbital|isolated brain|cited|65|
9|592|Discussion|sha256:7f2c0e8c83c7b9b7|3.37|0.58|7|ml/100 g per min|dogs|sodium pentobarbital|brain|cited|12|
10|592|Discussion|sha256:e840e0f76f3335bc|5.59|0.26|12|ml/100 g per min|dog|unanesthetized|sagittal sinus drainage|cited|63|
11|592|Discussion|sha256:d7b759af96461e06|4.85|0.31|165|ml/100 g per min|dog|anesthetized|sagittal sinus drainage|cited|1; 19; 24; 46; 48; 49; 62; 63|
12|593|Footnote 1|sha256:bb1d54fc06d44f0c|3.70||163|mg/100 g per min|isolated canine brains|halothane|isolated brain|new||regression intercept of O2 uptake on time; printed unit mg/100 g per min (see errata)
13|593|Footnote 1|sha256:ab5f145612d63d8a|2.58||245|mg/100 g per min|isolated canine brains|sodium pentobarbital|isolated brain|new||regression intercept of O2 uptake on time; printed unit mg/100 g per min (see errata)
14|593|Footnote 1|sha256:4ede97ff54a38efd|-0.00026||163|ml/100 g per min²|isolated canine brains|halothane|isolated brain|new||regression slope (not significantly different from 0)
15|593|Footnote 1|sha256:ab5f145612d63d8a|-0.0024||245|ml/100 g per min²|isolated canine brains|sodium pentobarbital|isolated brain|new||regression slope (not significantly different from 0)
"
g <- as_grid(txt_printed, 14L)
stopifnot(nrow(g) == 15L, identical(g[, 1], as.character(seq_len(nrow(g)))))
freeze(g, "Text", header = txt_header)
