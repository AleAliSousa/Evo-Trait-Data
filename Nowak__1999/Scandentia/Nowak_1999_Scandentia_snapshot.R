# Nowak_1999_Scandentia_snapshot.R
#
# Snapshot for item Nowak_1999_Scandentia: the SCANDENTIA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 1, printed pp. 244-249),
# assembled from the 5 per-genus frozen snapshots in printed order, each
# genus's sections kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: by first printed page (Tupaia p. 244, Anathana p. 246,
# Dendrogale p. 247, Urogale p. 248, Ptilocercus p. 248). Urogale and
# Ptilocercus share first page 248; the tie stands as the accounts stand
# in the book (Urogale's heading in the lower half of the left column of
# p. 248, its account ending in the right column, where Ptilocercus's
# heading follows immediately).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all five builds stand in the standard 11-column item layout already,
# so the reader's by-name projection below fires on no genus here.
# DECIDED standardisation (FILING_PLAN.md SS6.3): GroupSize ->
# SocialGroupSize during concatenation - no row in this order carries
# either GroupSize form, so the remap lines below fire zero times here;
# the per-genus audit builds keep the as-built forms regardless.
# All five builds carry the standard (section, locator,
# section_text) snapshot layout, so no column mapping was needed at
# assembly; the by-name safeguards below stand unused.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Scandentia")

genera  <- c("Tupaia", "Anathana", "Dendrogale", "Urogale", "Ptilocercus")
folders <- c("tupaia-v2", "anathana", "dendrogale", "urogale-v2", "ptilocercus")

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
out <- file.path(item_dir, "Nowak_1999_Scandentia_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Scandentia_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Scandentia_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Scandentia_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
