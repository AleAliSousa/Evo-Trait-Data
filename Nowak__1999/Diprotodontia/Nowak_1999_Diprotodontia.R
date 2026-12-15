# Nowak_1999_Diprotodontia.R
#
# Reader for item Nowak_1999_Diprotodontia (Nowak 1999, DIPROTODONTIA,
# vol. 1, printed pp. 84-146; 40 genera, 624 rows expected).
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: by first printed page; same-page sequences as they stand
# in the book: Aepyprymnus before Caloprymnus (p. 102), Hemibelideus
# before Petauroides (p. 136).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# Phascolarctos names its scope/page columns taxonomic_scope / nowak_page;
# they are mapped onto scope / source_page. DECIDED standardisation
# (FILING_PLAN.md SS6.3): GroupSize -> SocialGroupSize and
# GroupSize_max -> SocialGroupSize_max during concatenation (11 rows:
# Bettongia 1, Lagorchestes 2, Macropus 4, Cercartetus 1, Pseudocheirus 1,
# Petropseudes 1, Dactylopsila 1), logged in the item README; the
# per-genus audit builds keep the as-built forms.
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Diprotodontia")

genera   <- c("Phascolarctos", "Vombatus", "Lasiorhinus", "Ailurops", "Strigocuscus", "Trichosurus", "Wyulda", "Spilocuscus", "Phalanger", "Hypsiprymnodon", "Potorous", "Bettongia", "Aepyprymnus", "Caloprymnus", "Lagostrophus", "Dorcopsis", "Dorcopsulus", "Dendrolagus", "Setonix", "Thylogale", "Petrogale", "Peradorcas", "Lagorchestes", "Onychogalea", "Wallabia", "Macropus", "Cercartetus", "Burramys", "Pseudochirulus", "Pseudocheirus", "Pseudochirops", "Petropseudes", "Hemibelideus", "Petauroides", "Petaurus", "Gymnobelideus", "Dactylopsila", "Tarsipes", "Distoechurus", "Acrobates")
folders  <- c("phascolarctos", "vombatus", "lasiorhinus", "ailurops", "strigocuscus", "trichosurus", "wyulda", "spilocuscus", "phalanger", "hypsiprymnodon", "potorous", "bettongia", "aepyprymnus", "caloprymnus", "lagostrophus", "dorcopsis", "dorcopsulus", "dendrolagus", "setonix", "thylogale", "petrogale", "peradorcas", "lagorchestes", "onychogalea", "wallabia", "macropus", "cercartetus", "burramys", "pseudochirulus", "pseudocheirus", "pseudochirops", "petropseudes", "hemibelideus", "petauroides", "petaurus", "gymnobelideus", "dactylopsila", "tarsipes", "distoechurus", "acrobates")
expected <- c(18L, 12L, 15L, 8L, 7L, 42L, 9L, 6L, 8L, 8L, 18L, 19L, 15L, 4L, 8L, 9L, 4L, 9L, 17L, 19L, 17L, 10L, 14L, 6L, 16L, 124L, 24L, 13L, 8L, 21L, 5L, 7L, 3L, 13L, 32L, 13L, 11L, 13L, 5L, 14L)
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
  d <- d[, item_hdr]
  d$variable[d$variable == "GroupSize"] <- "SocialGroupSize"
  d$variable[d$variable == "GroupSize_max"] <- "SocialGroupSize_max"
  parts[[k]] <- d
}
counts <- vapply(parts, nrow, integer(1))
names(counts) <- genera

# --- in-memory table checks (order level) ---
cat("check 1: per-genus row counts vs the Dec 12, 2026 disk recount\n")
bad <- genera[counts != expected]
if (length(bad)) stop("row-count mismatch in: ", paste(bad, collapse = ", "))
cat("  PASS - all 40 genera match; total ", sum(counts), " rows\n", sep = "")

item <- do.call(rbind, parts)
rownames(item) <- NULL

cat("check 2: population-form qualifier prefix on every row\n")
nfail <- sum(!startsWith(item$qualifier, "population form:"))
if (nfail) stop(nfail, " rows lack the population-form prefix")
cat("  PASS - all ", nrow(item), " rows carry the prefix\n", sep = "")

cat("check 3: cross-genus duplicate (species, variable, value, unit) tuples\n")
key <- paste(item$species_as_printed, item$variable, item$value_low, item$value_high, item$unit, sep = " | ")
if (anyDuplicated(key)) stop("duplicated tuples: ", paste(unique(key[duplicated(key)]), collapse = "; "))
cat("  PASS - no duplicated tuples across the order\n")

out <- file.path(item_dir, "Nowak_1999_Diprotodontia.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
