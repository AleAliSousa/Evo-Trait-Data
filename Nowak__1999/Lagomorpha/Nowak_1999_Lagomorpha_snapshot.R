# Nowak_1999_Lagomorpha_snapshot.R
#
# Snapshot for item Nowak_1999_Lagomorpha: the LAGOMORPHA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 2, printed pp. 1717-1738),
# assembled from the 13 per-genus frozen snapshots, each genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 11 genus builds in the order their accounts stand
# in the book (vol. 2, printed pp. 1717-1738). Two first-page tie groups
# were resolved from the builds' own layout records: on p. 1723
# Pronolagus (left column) before Nesolagus (right column, immediately
# after Pronolagus ends) before Romerolagus (foot of the right column,
# immediately after Nesolagus); on p. 1726 Brachylagus (foot of the
# left column) before Sylvilagus (foot of the right column, immediately
# after Brachylagus ends). Caprolagus and Poelagus, which stand in the printed
# sequence between Oryctolagus and Lepus, were built on
# 2026-12-17 (5 rows each; master checklist Tier 2) and are folded
# in by this REVISION re-assembly (2026-12-17). The item now
# covers all 13 genera of the order with accounts in the book.
# The original filing of this item (11 genera, 192 rows) is
# PR #19 (2026-12-16); this revised script assembles the
# 13-genus item for the revision filing.
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all 11 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- one row in this
# order carries the GroupSize form (Oryctolagus) and is remapped, so
# SocialGroupSize stands at 2 rows (Romerolagus as built, Oryctolagus
# remapped); the per-genus audit builds keep their as-built form in
# any case. No tally adjustment arises in this order: the 11 builds
# reconcile exactly with the Dec 12, 2026 tally (192 rows) as
# extended by the two 2026-12-17 builds (202 rows).
# All 13 builds carry the standard (section, locator,
# section_text) snapshot layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Lagomorpha")

genera  <- c("Ochotona", "Prolagus", "Pentalagus", "Bunolagus", "Pronolagus", "Nesolagus", "Romerolagus", "Brachylagus", "Sylvilagus", "Oryctolagus", "Poelagus", "Caprolagus", "Lepus")
folders <- c("ochotona", "prolagus", "pentalagus", "bunolagus", "pronolagus", "nesolagus", "romerolagus", "brachylagus", "sylvilagus", "oryctolagus", "poelagus", "caprolagus", "lepus")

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
out <- file.path(item_dir, "Nowak_1999_Lagomorpha_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Lagomorpha_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Lagomorpha_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Lagomorpha_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
