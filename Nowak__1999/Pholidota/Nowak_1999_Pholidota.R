# Nowak_1999_Pholidota.R
#
# Reader for item Nowak_1999_Pholidota (Nowak 1999,
# PHOLIDOTA, vol. 2, printed pp. 1239-1242; 1 genus, 11 rows
# expected).
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the order's single genus -- Manis (p. 1239, account
# pp. 1239-1242). The Manis account is the whole of Order PHOLIDOTA in
# the book (single family Manidae, single Recent genus Manis).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# the Manis build stands in a 14-column layout (item, verbatim_citation,
# doi, scope, species_as_printed, ..., unit_as_printed, ...) -- the only
# build in the tree with that header. The reader's by-name projection
# below maps it onto the standard 11-column order-item layout: unit <-
# unit_as_printed, and the three leading provenance columns (item,
# verbatim_citation, doi -- per-item constants, identical on every row)
# are dropped by the column subset; they are item-level metadata, not
# row data, and the item's definitions file documents exactly the 11
# standard columns. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- no row in this
# order carries either GroupSize form, so the remap lines below fire
# zero times here; the per-genus audit build keeps its as-built form
# regardless.
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Pholidota")

genera   <- c("Manis")
folders  <- c("manis")
expected <- c(11L)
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
cat("  PASS - all 1 genera match; total ", sum(counts), " rows\n", sep = "")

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

out <- file.path(item_dir, "Nowak_1999_Pholidota.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
