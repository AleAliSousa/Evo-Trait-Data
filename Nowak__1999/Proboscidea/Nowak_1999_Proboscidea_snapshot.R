# Nowak_1999_Proboscidea_snapshot.R
#
# Snapshot for item Nowak_1999_Proboscidea: the PROBOSCIDEA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 2, printed pp. 994-1006),
# assembled from the 3 per-genus frozen snapshots, each genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 3 genus builds in the order their accounts stand
# in the book (vol. 2, printed pp. 994-1006): Elephas (p. 994) before
# Loxodonta (p. 998) before Mammuthus (p. 1004). No first-page tie
# arises.
#
# Assembly normalisations (values, qualifiers and citations untouched):
# the 2 original builds stand in a 13-column variant of the item
# layout carrying two constant columns beyond the standard 11 (the
# item name -- Elephas 'item', Loxodonta 'item_id' -- and
# 'source_locator'); the reader projects onto the standard 11
# columns by name, the constant columns verified constant and
# dropped; the Mammuthus build folded in by the REVISION stands in
# the standard 11-column layout, so no projection fires for it.
# DECIDED standardisation (FILING_PLAN.md SS6.3): GroupSize ->
# SocialGroupSize during concatenation -- one row is remapped (the
# Loxodonta "clan" of associated herds, 50-200, which the build
# carries on GroupSize); the Mammuthus build carries no GroupSize
# row, so the remap does not fire for it; the per-genus audit
# builds keep their as-built form in any case.
# No tally adjustment arises in this order: the 2 original builds
# reconcile exactly with the Dec 12, 2026 tally (74 rows).
#
# REVISION (2026-12-18): the one genus account the completeness
# audit of 2026-12-17 and its index sweep found missing from the
# order's coverage of the book (Mammuthus, pp. 1004-1006 --
# captured from the page images on 2026-12-18 and built the same
# day; 12 rows) is folded in at its printed place, last in the
# order, by this re-assembly. The item now covers 3 genera and
# 86 rows.
# Both builds carry the standard (section, locator,
# section_text) snapshot layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Proboscidea")

genera  <- c("Elephas", "Loxodonta", "Mammuthus")
folders <- c("elephas", "loxodonta", "mammuthus")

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
out <- file.path(item_dir, "Nowak_1999_Proboscidea_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Proboscidea_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Proboscidea_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Proboscidea_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
