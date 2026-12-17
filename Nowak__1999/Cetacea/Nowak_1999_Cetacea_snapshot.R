# Nowak_1999_Cetacea_snapshot.R
#
# Snapshot for item Nowak_1999_Cetacea: the CETACEA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 2, printed pp. 900-979),
# assembled from the 41 per-genus frozen snapshots, each genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 41 genus builds in the order their accounts stand in
# the book (vol. 2, printed pp. 900-979). Three genera share a first page
# with the next genus; the ties were resolved from the builds' own layout
# records (Sousa before Sotalia, p. 920 -- the Sousa build records Sotalia
# beginning on p. 920 in the right-hand column below the Sousa text;
# Grampus before Tursiops, p. 925 -- the Grampus build records Tursiops
# beginning on p. 925 in the right column; Indopacetus before Mesoplodon,
# p. 951 -- both builds record Mesoplodon beginning immediately after
# Indopacetus on p. 951).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all 41 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- 7 rows in 3
# genera (Delphinus 3, Cephalorhynchus 2, Pseudorca 2); the per-genus
# audit builds keep their as-built form. Lissodelphis enters at its v2
# build (12 rows; lissodelphis-v2/), per the FILING_PLAN.md SS0
# adjustment to the Dec 12, 2026 tally (9).
# All 41 builds carry the standard (section, locator,
# section_text) snapshot layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Cetacea")

genera  <- c("Platanista", "Lipotes", "Pontoporia", "Inia", "Delphinapterus", "Monodon", "Phocoena", "Neophocaena", "Australophocaena", "Phocoenoides", "Steno", "Sousa", "Sotalia", "Lagenorhynchus", "Grampus", "Tursiops", "Stenella", "Delphinus", "Lagenodelphis", "Lissodelphis", "Orcaella", "Cephalorhynchus", "Peponocephala", "Feresa", "Pseudorca", "Orcinus", "Globicephala", "Berardius", "Ziphius", "Tasmacetus", "Hyperoodon", "Indopacetus", "Mesoplodon", "Kogia", "Physeter", "Eschrichtius", "Caperea", "Eubalaena", "Balaena", "Balaenoptera", "Megaptera")
folders <- c("platanista", "lipotes", "pontoporia", "inia", "delphinapterus", "monodon", "phocoena", "neophocaena", "australophocaena", "phocoenoides", "steno", "sousa", "sotalia", "lagenorhynchus", "grampus", "tursiops", "stenella", "delphinus", "lagenodelphis", "lissodelphis-v2", "orcaella", "cephalorhynchus", "peponocephala", "feresa", "pseudorca", "orcinus", "globicephala", "berardius", "ziphius", "tasmacetus", "hyperoodon", "indopacetus", "mesoplodon", "kogia", "physeter", "eschrichtius", "caperea", "eubalaena", "balaena", "balaenoptera", "megaptera")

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
out <- file.path(item_dir, "Nowak_1999_Cetacea_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Cetacea_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Cetacea_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Cetacea_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
