# Nowak_1999_Cetacea.R
#
# Reader for item Nowak_1999_Cetacea (Nowak 1999,
# CETACEA, vol. 2, printed pp. 900-979; 41 genera, 593 rows expected).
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
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Cetacea")

genera   <- c("Platanista", "Lipotes", "Pontoporia", "Inia", "Delphinapterus", "Monodon", "Phocoena", "Neophocaena", "Australophocaena", "Phocoenoides", "Steno", "Sousa", "Sotalia", "Lagenorhynchus", "Grampus", "Tursiops", "Stenella", "Delphinus", "Lagenodelphis", "Lissodelphis", "Orcaella", "Cephalorhynchus", "Peponocephala", "Feresa", "Pseudorca", "Orcinus", "Globicephala", "Berardius", "Ziphius", "Tasmacetus", "Hyperoodon", "Indopacetus", "Mesoplodon", "Kogia", "Physeter", "Eschrichtius", "Caperea", "Eubalaena", "Balaena", "Balaenoptera", "Megaptera")
folders  <- c("platanista", "lipotes", "pontoporia", "inia", "delphinapterus", "monodon", "phocoena", "neophocaena", "australophocaena", "phocoenoides", "steno", "sousa", "sotalia", "lagenorhynchus", "grampus", "tursiops", "stenella", "delphinus", "lagenodelphis", "lissodelphis-v2", "orcaella", "cephalorhynchus", "peponocephala", "feresa", "pseudorca", "orcinus", "globicephala", "berardius", "ziphius", "tasmacetus", "hyperoodon", "indopacetus", "mesoplodon", "kogia", "physeter", "eschrichtius", "caperea", "eubalaena", "balaena", "balaenoptera", "megaptera")
expected <- c(9L, 12L, 11L, 5L, 17L, 16L, 17L, 18L, 6L, 12L, 5L, 7L, 10L, 21L, 5L, 16L, 35L, 16L, 2L, 12L, 8L, 21L, 9L, 4L, 15L, 19L, 27L, 11L, 10L, 1L, 13L, 1L, 15L, 13L, 17L, 16L, 10L, 19L, 14L, 84L, 14L)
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
cat("  PASS - all 41 genera match; total ", sum(counts), " rows\n", sep = "")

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

out <- file.path(item_dir, "Nowak_1999_Cetacea.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
