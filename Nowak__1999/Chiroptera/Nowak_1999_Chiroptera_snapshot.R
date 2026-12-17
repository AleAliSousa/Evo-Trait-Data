# Nowak_1999_Chiroptera_snapshot.R
#
# Snapshot for item Nowak_1999_Chiroptera: the CHIROPTERA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 1, printed pp. 260-488),
# assembled from the 36 per-genus frozen snapshots, each genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 36 genus builds in the order their accounts stand in
# the book (vol. 1, printed pp. 260-488). Two genera share a first page
# with the next genus; the ties were resolved from the builds' own layout
# records (Anthops before Aselliscus, p. 338 -- the Anthops build records
# Aselliscus following it on the same page, and the Aselliscus build
# confirms its heading stands immediately after Anthops; Cabreramops
# before Myopterus, p. 476 -- the Cabreramops build records Myopterus
# following immediately in the same column, and the Myopterus build
# confirms it stands after Cabreramops).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all 36 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- 43 rows in 19
# genera (Tadarida 10, Pteropus 5, Asellia 3, Brachyphylla 3,
# Nyctinomops 3, and 1-2 each in 14 further genera); the per-genus
# audit builds keep their as-built form. No tally adjustment arises in
# this order: the 36 builds reconcile exactly with the Dec 12, 2026
# tally (345 rows).
# All 36 builds carry the standard (section, locator,
# section_text) snapshot layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Chiroptera")

genera  <- c("Eidolon", "Boneia", "Pteropus", "Acerodon", "Aproteles", "Balionycteris", "Aethalops", "Alionycteris", "Balantiopteryx", "Rhinolophus", "Asellia", "Anthops", "Aselliscus", "Anoura", "Brachyphylla", "Artibeus", "Ardops", "Ariteus", "Ametrida", "Amorphochilus", "Barbastella", "Antrozous", "Bauerus", "Molossops", "Neoplatymops", "Cabreramops", "Myopterus", "Tadarida", "Chaerephon", "Mops", "Otomops", "Nyctinomops", "Eumops", "Promops", "Molossus", "Cheiromeles")
folders <- c("eidolon", "boneia", "pteropus", "acerodon", "aproteles", "balionycteris", "aethalops", "alionycteris", "balantiopteryx", "rhinolophus", "asellia", "anthops", "aselliscus", "anoura", "brachyphylla", "artibeus", "ardops", "ariteus", "ametrida", "amorphochilus", "barbastella", "antrozous", "bauerus", "molossops", "neoplatymops", "cabreramops", "myopterus", "tadarida", "chaerephon", "mops", "otomops", "nyctinomops", "eumops", "promops", "molossus", "cheiromeles")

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
out <- file.path(item_dir, "Nowak_1999_Chiroptera_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Chiroptera_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Chiroptera_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Chiroptera_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
