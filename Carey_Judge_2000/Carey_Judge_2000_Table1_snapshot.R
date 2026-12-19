# Carey_Judge_2000_Table1_snapshot.R
#
# Freezes the snapshot of Table 1 (Record Life Spans of Mammals) of Carey & Judge
# (2000), Longevity Records, from the book's complete online edition at the Max
# Planck Institute for Demographic Research
# (https://www.demogr.mpg.de/books/odense/6/, HTML only, no PDF), downloaded
# 2026-12-19. The mammal table is the edition's file 0203.htm.
#
# The captured HTML is a publisher-origin web capture: under the repository's
# rules it is lodged in the private repository Evo-Trait-Data-sources at
# Carey_Judge_2000/html/0203.htm and is read here only through
# evom1_source_file() (_helpers/source_files.R). Until that lodge is made this
# script stops with 'PRIVATE SOURCE NOT MOUNTED: Carey_Judge_2000/html/0203.htm'
# and writes nothing (verified 2026-12-19; the lodge is the outstanding step —
# see the item README).
#
# The page itself is Windows-1252 encoded; it is read through a windows-1252
# connection and the snapshot is written as UTF-8.
#
# The snapshot (Carey_Judge_2000_Table1_snapshot.csv) is the printed table 1:1:
# every row of the HTML table in printed order under the printed column names,
# including the 21 Order/Family heading rows and the 21 blank separator rows —
# 1,562 rows in all, of which 1,519 are data rows. Nothing is interpreted here:
# no values are carried down, split or converted; that is the item script's job.
# The script refuses to overwrite a snapshot whose content differs from what it
# reads.

## ---- 0. Paths: self-locating ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE))
  for (fr in rev(sys.frames())) {           # a source() frame carries the file in $ofile
    of <- tryCatch(fr$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && nzchar(of)) return(normalizePath(of))
  }
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R.", call. = FALSE)
})
item_dir <- dirname(.sp)
stopifnot(basename(.sp) == "Carey_Judge_2000_Table1_snapshot.R")

## ---- 1. The sanctioned read of the private source repository ----
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  source(file.path(d, "_helpers", "source_files.R"), local = FALSE)
})
html_file <- evom1_source_file("Carey_Judge_2000", "html/0203.htm")

## ---- 2. Parse the one table of 0203.htm, cell for cell ----
## The captured page is Windows-1252 (typographic quotes and apostrophes); read
## through a windows-1252 connection so the snapshot is proper UTF-8.
con <- file(html_file, encoding = "windows-1252")
html <- paste(readLines(con, warn = FALSE), collapse = "\n")
close(con)
t0 <- regexpr("<table", html, fixed = TRUE)
t1 <- regexpr("</table>", html, fixed = TRUE)
if (t0 < 0 || t1 < 0) stop("no <table> found in 0203.htm", call. = FALSE)
seg  <- substring(html, t0, t1 + attr(t1, "match.length") - 1)
rows <- regmatches(seg, gregexpr("(?s)<tr[^>]*>.*?</tr>", seg, perl = TRUE))[[1]]
cell_text <- function(r) {
  cells <- regmatches(r, gregexpr("(?s)<td[^>]*>.*?</td>", r, perl = TRUE))[[1]]
  x <- gsub("<[^>]+>", "", cells)
  x <- gsub("&nbsp;", " ", x, fixed = TRUE)
  x <- gsub("&copy;", "\u00a9", x, fixed = TRUE)
  x <- gsub("&amp;", "&", x, fixed = TRUE)
  trimws(gsub("\\s+", " ", x))
}
mat <- do.call(rbind, lapply(rows, function(r) {
  x <- cell_text(r)
  # The order headings and the blank separators are single cells spanning the
  # table (colspan="7"): the heading text belongs to the Order/Family column.
  if (length(x) == 1L) return(c(x, rep("", 6L)))
  if (length(x) != 7L) stop("a table row has neither 1 nor 7 cells", call. = FALSE)
  x
}))
header <- mat[1, ]
expected <- c("Order/Family", "Genus/Species", "Common Name", "Wild", "Capt.", "M/F", "Reference")
if (!identical(unname(header), expected))
  stop("printed header differs from the expected one: ", paste(header, collapse = " | "), call. = FALSE)
body <- as.data.frame(mat[-1, , drop = FALSE], stringsAsFactors = FALSE)
names(body) <- expected

## ---- 3. Census of the printed table (the frozen counts of this capture) ----
is_blank <- rowSums(body != "") == 0
is_order <- !is_blank & body[["Genus/Species"]] == "" & body[["Common Name"]] == "" &
            body[["Wild"]] == "" & body[["Capt."]] == "" & body[["M/F"]] == "" & body[["Reference"]] == ""
is_data  <- !is_blank & !is_order
stopifnot(nrow(body) == 1561L, sum(is_blank) == 21L, sum(is_order) == 21L, sum(is_data) == 1519L)

## ---- 4. Write the snapshot; never overwrite a differing frozen copy ----
out <- file.path(item_dir, "Carey_Judge_2000_Table1_snapshot.csv")
if (file.exists(out)) {
  old <- read.csv(out, stringsAsFactors = FALSE, colClasses = "character", na.strings = "")
  old[is.na(old)] <- ""
  if (!identical(unname(as.matrix(old)), unname(as.matrix(body))))
    stop("snapshot already exists and DIFFERS from the lodged source; not overwriting: ", out, call. = FALSE)
  message("Snapshot already frozen and identical; nothing written: ", out)
} else {
  write.csv(body, out, row.names = FALSE, fileEncoding = "UTF-8")
  message("Wrote ", out, ": ", nrow(body), " printed rows (", sum(is_data), " data, ",
          sum(is_order), " order headings, ", sum(is_blank), " blank)")
}
