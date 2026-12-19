# Carey_Judge_2000_Table1.R
#
# Build: frozen snapshot -> analysis CSV -> public TSV, plus the references table.
#
# Source: Carey, J. R., & Judge, D. S. (2000). Longevity records: Life spans of
# mammals, birds, amphibians, reptiles, and fish. Odense University Press
# (Monographs on Population Aging, 8). ISBN 8778385393. Table 1, 'Record Life
# Spans of Mammals': one printed row per published record life span, with the
# record's origin (Wild / Capt., in years), the sex of the record animal where
# distinguished (M/F) and the numbered references behind the record.
#
# Built from the book's complete online edition at the Max Planck Institute for
# Demographic Research (https://www.demogr.mpg.de/books/odense/6/), HTML only
# (no PDF exists there), downloaded 2026-12-19 — a database-style release of the
# book's tables, so the source's field names and record structure are kept as
# printed. The captured HTML is a publisher-origin web capture, lodged in the
# private repository Evo-Trait-Data-sources (Carey_Judge_2000/html/) and read
# only through evom1_source_file(): the snapshot script reads 0203.htm (the
# table), this script reads 0204.htm (the reference list). Until that lodge is
# made both scripts stop with 'PRIVATE SOURCE NOT MOUNTED' and write nothing
# (verified 2026-12-19; the lodge is the outstanding step — see the item README).
#
# Trait mapping: the Wild and Capt. columns are record (maximum) life spans in
# years — the database's maximum-longevity variable (Structure = Longevity,
# Measure = Time.yrs, Stat = max; compare AnAge's Maximum_longevity_yrs and
# Weigl 2005), split by the record's origin into Wild_max_longevity_yrs and
# Capt_max_longevity_yrs and never merged into a single number. One output row
# per printed record row (1,519). Data role: secondary (a compilation).
#
# Base R only. `Item encoded` comes from the registry record through
# _helpers/item_registry.R (step 52c); this script never reads a workbook.

## ---- 0. Paths: self-locating, so it runs from any working directory ----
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
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
item_dir  <- dirname(.sp)
item_name <- sub("\\.R$", "", basename(.sp))          # Carey_Judge_2000_Table1
stopifnot(item_name == "Carey_Judge_2000_Table1")

## ---- 1. Registry identity and the private source, via the sanctioned helpers ----
local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- evom1_item_encoded(item_name)         # ISBN%3A8778385393_Table1
root <- evom1_repo_root()
source(file.path(root, "_tools", "dataset_builder", "load_dataset_builder.R"))

if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  source(file.path(d, "_helpers", "source_files.R"), local = FALSE)
})
# Read first, before anything is written: an unmounted sources repository stops
# the build here and leaves every output untouched.
refs_file <- evom1_source_file("Carey_Judge_2000", "html/0204.htm")

## ---- 2. The frozen snapshot ----
snapshot_file <- file.path(item_dir, "Carey_Judge_2000_Table1_snapshot.csv")
if (!file.exists(snapshot_file))
  stop("snapshot not frozen yet: run Carey_Judge_2000_Table1_snapshot.R first", call. = FALSE)
snap <- read.csv(snapshot_file, stringsAsFactors = FALSE, colClasses = "character",
                 na.strings = "", check.names = FALSE)
snap[is.na(snap)] <- ""
stopifnot(identical(names(snap),
  c("Order/Family", "Genus/Species", "Common Name", "Wild", "Capt.", "M/F", "Reference")),
  nrow(snap) == 1561L)

is_blank <- rowSums(snap != "") == 0
is_order <- !is_blank & snap[["Genus/Species"]] == "" & snap[["Common Name"]] == "" &
            snap[["Wild"]] == "" & snap[["Capt."]] == "" & snap[["M/F"]] == "" & snap[["Reference"]] == ""
stopifnot(sum(is_blank) == 21L, sum(is_order) == 21L)

## ---- 3. Carry the order headings and the family names down ----
## The printed Order/Family column works in two parts: the order stands on the
## section heading rows, and the family is printed in the column on the first
## record row of each family, blank (a printed &nbsp;) on the rows that follow.
ord <- fam <- ""
ords <- fams <- character(nrow(snap))
for (i in seq_len(nrow(snap))) {
  if (is_order[i]) { ord <- snap[["Order/Family"]][i]; fam <- "" }
  if (!is_blank[i] && !is_order[i] && nzchar(snap[["Order/Family"]][i]))
    fam <- snap[["Order/Family"]][i]
  ords[i] <- ord; fams[i] <- fam
}
keep <- !is_blank & !is_order
dat <- snap[keep, , drop = FALSE]
stopifnot(nrow(dat) == 1519L, all(nzchar(ords[keep])), all(nzchar(fams[keep])))

still_alive <- grepl("(+)", dat[["Common Name"]], fixed = TRUE)
out <- data.frame(
  Species_CareyJudge2000     = dat[["Genus/Species"]],
  Order                      = ords[keep],
  Family                     = fams[keep],
  Common_name                = trimws(gsub("(+)", "", dat[["Common Name"]], fixed = TRUE)),
  Wild_max_longevity_yrs     = dat[["Wild"]],
  Capt_max_longevity_yrs     = dat[["Capt."]],
  Sex_of_record_holder       = dat[["M/F"]],
  still_alive_at_publication = ifelse(still_alive, "1", ""),
  refs                       = gsub("] [", "]; [", dat[["Reference"]], fixed = TRUE),
  stringsAsFactors = FALSE)

## ---- 4. Value discipline ----
num_ok <- function(x) all(grepl("^[0-9]*\\.?[0-9]+$", x[nzchar(x)]))
stopifnot(num_ok(out$Wild_max_longevity_yrs), num_ok(out$Capt_max_longevity_yrs),
          all(out$Sex_of_record_holder %in% c("x", "f", "m", "")),
          all(nzchar(out$Species_CareyJudge2000)), all(nzchar(out$refs)),
          all(nzchar(out$Wild_max_longevity_yrs) | nzchar(out$Capt_max_longevity_yrs)))

## ---- 5. The reference list (0204.htm) and the join ----
con <- file(refs_file, encoding = "windows-1252")
txt <- paste(readLines(con, warn = FALSE), collapse = "\n")
close(con)
txt <- gsub("<[^>]+>", "", txt)
txt <- gsub("&nbsp;", " ", txt, fixed = TRUE)
txt <- gsub("&copy;", "\u00a9", txt, fixed = TRUE)
txt <- gsub("&amp;", "&", txt, fixed = TRUE)
## The list runs [1]..[336], each entry starting at a line start ('\n[<n>]').
## (The page's JavaScript holds a stray '[0]' mid-line; it is not an entry.)
gm <- gregexpr("\n\\[[0-9]+\\]", txt, perl = TRUE)[[1]]
gmlen <- attr(gm, "match.length")
gtxt <- regmatches(txt, gregexpr("\n\\[[0-9]+\\]", txt, perl = TRUE))[[1]]
nums <- as.integer(sub("\n\\[([0-9]+)\\]", "\\1", gtxt))
first <- which(nums == 1L)[1]
run <- first:(first + 335L)
if (is.na(first) || !identical(nums[run], 1:336))
  stop("the reference list does not run [1]..[336] in order", call. = FALSE)
starts <- gm[run]
ends <- c(starts[-1], {
  off <- starts[336] + gmlen[run][336]               # just past the '[336]' itself
  rest <- substring(txt, off)
  nxt <- regexpr("\n[", rest, fixed = TRUE)          # the footer nav, '[ Return ...'
  if (nxt < 0) nchar(txt) + 1 else off + nxt - 1
})
segs <- substring(txt, starts + gmlen[run], ends - 1)
references <- data.frame(
  ref_key         = paste0("[", 1:336, "]"),
  cited_in_column = "refs",
  citation        = trimws(gsub("\\s+", " ", segs)),
  note            = "",
  stringsAsFactors = FALSE)
used <- sort(unique(unlist(strsplit(out$refs, "; ", fixed = TRUE))))
missing_keys <- setdiff(used, references$ref_key)
if (length(missing_keys))
  stop("refs keys with no entry in the reference list: ", paste(missing_keys, collapse = ", "), call. = FALSE)
references$note[!references$ref_key %in% used] <- "listed in the book's reference list but not cited in Table 1"

## ---- 6. Table checks (HOWTO section 7a) ----
table_checks <- data.frame(
  check_id  = c("data_rows", "references_join"),
  basis     = c("the captured table's own census: 1,562 <tr> = 1 header + 21 order headings + 21 blank separators + 1,519 data rows",
                "the reference list of the same online edition (0204.htm): entries [1]..[336]"),
  observed  = c(nrow(out), nrow(references)),
  printed   = c(1519, 336),
  tolerance = c(0, 0),
  note      = c("the acquisition note's count of 1,477 rows / 896 distinct names could not be reproduced from the files and is not used; see the item README",
                "333 of the 336 entries are cited in Table 1 and every cited key resolves to an entry (the script stops otherwise); the 3 uncited entries ([53], [302], [315]) are noted in the references table"),
  stringsAsFactors = FALSE)
table_checks$difference <- table_checks$observed - table_checks$printed
table_checks$status <- ifelse(abs(table_checks$difference) <= table_checks$tolerance, "pass", "mismatch")
table_checks <- table_checks[, c("check_id", "basis", "observed", "printed", "difference", "tolerance", "status", "note")]
if (any(table_checks$status != "pass")) stop("table checks failed", call. = FALSE)

## ---- 7. Write the references table, the analysis CSV and the public TSV ----
write.csv(references, file.path(item_dir, "reference_tables", "Carey_Judge_2000_Table1_references.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
csv_file <- file.path(item_dir, paste0(item_name, ".csv"))
write.csv(out, csv_file, row.names = FALSE, fileEncoding = "UTF-8")
tsv_path <- file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
write.table(out, tsv_path, sep = "\t", row.names = FALSE, na = "")
message("Built ", item_name, ": ", nrow(out), " rows -> CSV + ", basename(tsv_path), "; ",
        length(unique(out$Species_CareyJudge2000)), " distinct printed name strings; ",
        sum(still_alive), " records marked still alive")
