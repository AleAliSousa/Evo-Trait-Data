# Nowak_1999_Chiroptera.R
#
# Reader for item Nowak_1999_Chiroptera (Nowak 1999,
# CHIROPTERA, vol. 1, printed pp. 260-488; 36 genera, 345 rows expected).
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
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Chiroptera")

genera   <- c("Eidolon", "Boneia", "Pteropus", "Acerodon", "Aproteles", "Balionycteris", "Aethalops", "Alionycteris", "Balantiopteryx", "Rhinolophus", "Asellia", "Anthops", "Aselliscus", "Anoura", "Brachyphylla", "Artibeus", "Ardops", "Ariteus", "Ametrida", "Amorphochilus", "Barbastella", "Antrozous", "Bauerus", "Molossops", "Neoplatymops", "Cabreramops", "Myopterus", "Tadarida", "Chaerephon", "Mops", "Otomops", "Nyctinomops", "Eumops", "Promops", "Molossus", "Cheiromeles")
folders  <- c("eidolon", "boneia", "pteropus", "acerodon", "aproteles", "balionycteris", "aethalops", "alionycteris", "balantiopteryx", "rhinolophus", "asellia", "anthops", "aselliscus", "anoura", "brachyphylla", "artibeus", "ardops", "ariteus", "ametrida", "amorphochilus", "barbastella", "antrozous", "bauerus", "molossops", "neoplatymops", "cabreramops", "myopterus", "tadarida", "chaerephon", "mops", "otomops", "nyctinomops", "eumops", "promops", "molossus", "cheiromeles")
expected <- c(12L, 4L, 29L, 8L, 4L, 4L, 4L, 3L, 12L, 21L, 10L, 3L, 7L, 14L, 8L, 20L, 3L, 3L, 4L, 4L, 7L, 13L, 4L, 11L, 10L, 3L, 4L, 31L, 20L, 7L, 6L, 11L, 15L, 8L, 11L, 7L)
names(expected) <- genera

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

item_hdr <- c("species_as_printed", "scope", "variable", "value_as_printed", "value_low",
              "value_high", "unit", "qualifier", "source_page", "nowak_source", "data_role")
parts <- vector("list", length(genera))
for (k in seq_along(genera)) {
  p <- file.path(genus_dir(folders[k]), paste0("Nowak_1999_", genera[k], ".csv"))
  d <- .read_txt_csv(p)
  if ("taxonomic_scope" %in% names(d)) names(d)[names(d) == "taxonomic_scope"] <- "scope"
  if ("nowak_page" %in% names(d)) names(d)[names(d) == "nowak_page"] <- "source_page"
  if ("unit_as_printed" %in% names(d)) names(d)[names(d) == "unit_as_printed"] <- "unit"
  d <- d[, item_hdr]
  d$variable[d$variable == "GroupSize"] <- "SocialGroupSize"
  d$variable[d$variable == "GroupSize_max"] <- "SocialGroupSize_max"
  parts[[k]] <- d
}
counts <- vapply(parts, nrow, integer(1))
names(counts) <- genera

# --- in-memory table checks (order level) ---
cat("check 1: per-genus row counts vs the verified build counts\n")
bad <- genera[counts != expected]
if (length(bad)) stop("row-count mismatch in: ", paste(bad, collapse = ", "))
cat("  PASS - all 36 genera match; total ", sum(counts), " rows\n", sep = "")

item <- do.call(rbind, parts)
rownames(item) <- NULL

cat("check 2: population-form qualifier prefix on every row\n")
nfail <- sum(!startsWith(item$qualifier, "population form:"))
if (nfail) stop(nfail, " rows lack the population-form prefix")
cat("  PASS - all ", nrow(item), " rows carry the prefix\n", sep = "")

cat("check 3: cross-genus duplicate (species, variable, value, unit) tuples\n")
key <- paste(item$species_as_printed, item$variable, item$value_low, item$value_high, item$unit, sep = " | ")
genus_of_row <- rep(genera, counts)
sp <- split(genus_of_row, key)
bad <- names(sp)[vapply(sp, function(x) length(unique(x)) > 1, logical(1))]
if (length(bad)) stop("tuples duplicated across genera: ", paste(bad, collapse = "; "))
cat("  PASS - no tuple is duplicated across genera\n")

out <- file.path(item_dir, "Nowak_1999_Chiroptera.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
