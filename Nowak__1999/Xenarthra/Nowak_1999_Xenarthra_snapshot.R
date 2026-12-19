# Nowak_1999_Xenarthra_snapshot.R
#
# Snapshot for item Nowak_1999_Xenarthra: the XENARTHRA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 1, printed pp. 149-166),
# assembled from the 14 per-genus frozen snapshots, each genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 13 genus builds in the order their accounts stand
# in the book (vol. 1, printed pp. 149-166). Two first-page tie groups
# were resolved as documented judgement calls: on p. 149 Parocnus
# before Choloepus (both accounts head on p. 149; the Parocnus account
# stands in the Megalonychidae family matter at the head of the page,
# ahead of the Choloepus heading, which stands in the right-hand
# column of p. 149 -- the Choloepus build's capture record notes the
# Parocnus caption on p. 149 as a neighbouring account's matter); and
# on p. 160 Euphractus before Zaedyus (both accounts head on p. 160,
# below the end of Chaetophractus's text; Zaedyus runs on to p. 161,
# where Priodontes heads). No column-level layout record survives in
# the builds for p. 160; Euphractus stands first in the book's
# systematic sequence, and Zaedyus's own account is written looking
# back at it ("Zaedyus resembles Euphractus externally...").
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all 14 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- as filed, no
# row in this order carried the GroupSize form and nothing was
# remapped; the REVISION of 2026-12-17 folds in Tolypeutes (built
# 2026-12-17), whose build carries one GroupSize row (T. matacus,
# up to 12 individuals), remapped here, so SocialGroupSize stands
# at 1 row; the per-genus audit builds keep their as-built form in
# any case. The REVISION of 2026-12-18 folds in Parocnus (built
# 2026-12-18; the completeness audit's index-sweep addition), whose
# build carries no GroupSize row, so the remap does not fire for it
# and SocialGroupSize stands at 1 row. No tally adjustment arises in
# this order: the 12 original builds reconcile exactly with the
# Dec 12, 2026 tally (123 rows), the Tolypeutes build adds 12 rows
# (135 rows), and the Parocnus build adds 1 row (136 rows).
# All 14 builds carry the standard (section, locator,
# section_text) snapshot layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Xenarthra")

genera  <- c("Parocnus", "Choloepus", "Bradypus", "Myrmecophaga", "Tamandua", "Cyclopes", "Chaetophractus", "Euphractus", "Zaedyus", "Priodontes", "Cabassous", "Tolypeutes", "Dasypus", "Chlamyphorus")
folders <- c("parocnus", "choloepus", "bradypus", "myrmecophaga", "tamandua", "cyclopes", "chaetophractus", "euphractus", "zaedyus", "priodontes", "cabassous", "tolypeutes", "dasypus", "chlamyphorus")

# Repo writing convention: LF endings, character fields quoted, numeric
# fields and NA unquoted, UTF-8 BOM.
.fmt <- function(df, numeric_cols = character(0)) {
  esc <- function(x) paste0("\"", gsub("\"", "\"\"", x), "\"")
  num <- grepl("^-?[0-9]+(\\.[0-9]+)?$", df[[1]]) # placeholder, replaced per column below
  lines <- paste(vapply(names(df), function(n) paste0("\"", n, "\""), character(1)), collapse = ",")
  body <- character(0)
  for (i in seq_len(nrow(df))) {
    cells <- character(ncol(df))
    for (j in seq_along(df)) {
      v <- df[[j]][i]
      if (names(df)[j] %in% numeric_cols && (grepl("^-?[0-9]+(\\.[0-9]+)?$", v) || identical(v, "NA"))) cells[j] <- v else cells[j] <- esc(v)
    }
    body <- c(body, paste(cells, collapse = ","))
  }
  paste(c(lines, body), collapse = "\n")
}
.write_bom <- function(text, path) {
  con <- file(path, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(paste0(text, "\n"))), con)
  close(con)
}
.read_txt_csv <- function(path) {
  read.csv(path, colClasses = "character", na.strings = character(0),
           fileEncoding = "UTF-8-BOM", check.names = FALSE, quote = "\"")
}

parts <- vector("list", length(genera))
for (k in seq_along(genera)) {
  p <- file.path(genus_dir(folders[k]), paste0("Nowak_1999_", genera[k], "_snapshot.csv"))
  d <- .read_txt_csv(p)
  if (!"locator" %in% names(d)) d$locator <- if ("source_locator" %in% names(d)) d$source_locator else ""
  if (!"section_text" %in% names(d)) d$section_text <- d$text
  parts[[k]] <- d[, c("section", "locator", "section_text")]
}
snap <- do.call(rbind, parts)
rownames(snap) <- NULL
out <- file.path(item_dir, "Nowak_1999_Xenarthra_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Xenarthra_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Xenarthra_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Xenarthra_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
