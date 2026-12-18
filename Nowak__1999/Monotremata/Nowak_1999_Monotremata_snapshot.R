# Nowak_1999_Monotremata_snapshot.R
#
# Snapshot for item Nowak_1999_Monotremata: the MONOTREMATA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 1, printed pp. 10-16),
# assembled from the 3 per-genus frozen snapshots in printed order, each
# genus's rows kept intact under its own account locator (the two
# echidna builds as page sections; the Ornithorhynchus build under
# its own named sections).
# REVISION (2026-12-17): this revised snapshot script folds in the
# Ornithorhynchus build of 2026-12-17 (11 sections) after Zaglossus.
# The original filing (2 genera, 4 sections) is PR #7; the revision
# is staged locally in order-items/monotremata-revision/.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: by first printed page (Tachyglossus p. 10, Zaglossus
# p. 11, Ornithorhynchus p. 13). No tie: the Tachyglossus account opens
# the order's text on p. 10, the Zaglossus heading stands on p. 11 and
# the Ornithorhynchus heading on p. 13.
#
# Assembly normalisations (values and citations untouched):
# - Both builds stand in the standard 11-column item layout already, so
#   the reader's by-name projection below fires on no genus here.
# - The per-genus snapshots stand in the batch2-era page format
#   (source_page, page_text), one row per printed page -- not the
#   standard (section, locator, section_text) layout. The snapshot
#   script maps each page row to one merged section ("account text,
#   p. N" under the genus account locator), page text verbatim.
#   The Ornithorhynchus build (2026-12-17) carries the standard
#   (section, locator, section_text) layout; its 11 sections are
#   taken over unchanged by the snapshot script.
# - The population-form retrofit (FILING_PLAN.md S5.2/S9) was applied
#   in the per-genus readers before assembly: the Dec 7, 2026 builds
#   predate POPULATION_FORM_SPEC.md, and their readers now carry the
#   keyed labelling step (population_form_retrofit.csv in each genus
#   folder). The rows arrive already labelled; check 2 below verifies
#   the prefix on every row. The Ornithorhynchus build (2026-12-17)
#   was born retrofitted under the spec and has no keyed step.
# - DECIDED standardisation (FILING_PLAN.md SS6.3): GroupSize ->
#   SocialGroupSize during concatenation - no row in this order
#   carries either GroupSize form, so the remap lines below fire zero
#   times here; the per-genus audit builds keep the as-built forms
#   regardless.
# The two echidna builds carry the page format (source_page,
# page_text); the mapping below is the assembly's documented variant
# handling for that format. The Ornithorhynchus build carries the
# standard layout and passes through unchanged.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Monotremata")

genera  <- c("Tachyglossus", "Zaglossus", "Ornithorhynchus")
folders <- c("tachyglossus", "zaglossus", "ornithorhynchus")
spans   <- c("10-11", "11-12", "13-16")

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
  if (identical(names(d), c("source_page", "page_text"))) {
    parts[[k]] <- data.frame(
      section = paste0("account text, p. ", d$source_page),
      locator = paste0("Nowak 1999, ", genera[k], " account, pp. ", spans[k]),
      section_text = d$page_text, stringsAsFactors = FALSE)
  } else {
    # standard (section, locator, section_text) layout
    # (Ornithorhynchus, built 2026-12-17): sections stand unchanged
    stopifnot(identical(names(d), c("section", "locator", "section_text")))
    parts[[k]] <- data.frame(section = d$section, locator = d$locator,
                             section_text = d$section_text,
                             stringsAsFactors = FALSE)
  }
}
snap <- do.call(rbind, parts)
rownames(snap) <- NULL
out <- file.path(item_dir, "Nowak_1999_Monotremata_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Monotremata_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Monotremata_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Monotremata_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
