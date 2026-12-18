# Nowak_1999_Artiodactyla.R
#
# Reader for item Nowak_1999_Artiodactyla (Nowak 1999, ARTIODACTYLA,
# vol. 2, printed pp. 1054-1238; 86 genera, 1719 rows expected).
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: by first printed page; same-page sequences as they stand
# in the book: Moschiola before Tragulus (p. 1082), Elaphodus before
# Muntiacus (p. 1094), Antilope before Dorcatragus (p. 1193), Budorcas
# before Ovibos (p. 1215).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# Kobus and Syncerus carry an extra leading source_id column and Lama
# extra item_name/locator columns; the reader projects every genus onto
# the standard 11 item columns by name. DECIDED standardisation
# (FILING_PLAN.md SS6.3): GroupSize -> SocialGroupSize during
# concatenation (9 rows: Giraffa 1, Axis 1, Cervus 1, Rangifer 1,
# Bubalus 1, Oryx 1, Antidorcas 1, Saiga 1, Capra 1), logged in the item
# README; the per-genus audit builds keep the as-built forms.
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

# REVISION (2026-12-17): the one remaining genus build of the
# order (Odocoileus, 32 rows, built 2026-12-17) is folded in at
# its printed place between Elaphurus and Blastocerus by this
# re-assembly. The item now covers 86 genera and 1,719 rows.
# The original filing of this item (85 genera, 1,687 rows) is
# PR #3.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Artiodactyla")

genera   <- c("Sus", "Potamochoerus", "Hylochoerus", "Phacochoerus", "Babyrousa", "Catagonus", "Pecari", "Tayassu", "Hippopotamus", "Hexaprotodon", "Lama", "Vicugna", "Camelus", "Hyemoschus", "Moschiola", "Tragulus", "Okapia", "Giraffa", "Moschus", "Hydropotes", "Elaphodus", "Muntiacus", "Megamuntiacus", "Dama", "Axis", "Cervus", "Elaphurus", "Odocoileus", "Blastocerus", "Ozotoceros", "Hippocamelus", "Mazama", "Pudu", "Alces", "Rangifer", "Capreolus", "Antilocapra", "Tragelaphus", "Taurotragus", "Boselaphus", "Tetracerus", "Bubalus", "Syncerus", "Bos", "Bison", "Cephalophus", "Sylvicapra", "Kobus", "Redunca", "Pelea", "Hippotragus", "Oryx", "Addax", "Damaliscus", "Alcelaphus", "Sigmoceros", "Connochaetes", "Oreotragus", "Ourebia", "Raphicerus", "Neotragus", "Madoqua", "Antilope", "Dorcatragus", "Aepyceros", "Ammodorcas", "Litocranius", "Gazella", "Antidorcas", "Procapra", "Pseudonovibos", "Pantholops", "Saiga", "Pseudoryx", "Capricornis", "Naemorhedus", "Oreamnos", "Rupicapra", "Myotragus", "Budorcas", "Ovibos", "Hemitragus", "Capra", "Pseudois", "Ammotragus", "Ovis")
folders  <- c("sus", "potamochoerus", "hylochoerus", "phacochoerus", "babyrousa", "catagonus", "pecari", "tayassu", "hippopotamus", "hexaprotodon", "lama", "vicugna", "camelus", "hyemoschus", "moschiola", "tragulus", "okapia", "giraffa", "moschus", "hydropotes", "elaphodus", "muntiacus", "megamuntiacus", "dama", "axis", "cervus", "elaphurus", "odocoileus", "blastocerus", "ozotoceros", "hippocamelus", "mazama", "pudu", "alces", "rangifer", "capreolus", "antilocapra", "tragelaphus", "taurotragus", "boselaphus", "tetracerus", "bubalus", "syncerus", "bos", "bison", "cephalophus", "sylvicapra", "kobus", "redunca", "pelea", "hippotragus", "oryx", "addax", "damaliscus", "alcelaphus", "sigmoceros", "connochaetes", "oreotragus", "ourebia", "raphicerus", "neotragus", "madoqua", "antilope", "dorcatragus", "aepyceros", "ammodorcas", "litocranius", "gazella", "antidorcas", "procapra", "pseudonovibos", "pantholops", "saiga", "pseudoryx", "capricornis", "naemorhedus", "oreamnos", "rupicapra", "myotragus", "budorcas", "ovibos", "hemitragus", "capra", "pseudois", "ammotragus", "ovis")
expected <- c(37L, 15L, 12L, 19L, 14L, 10L, 15L, 12L, 19L, 14L, 23L, 17L, 18L, 15L, 8L, 11L, 16L, 19L, 18L, 13L, 8L, 19L, 5L, 17L, 24L, 123L, 11L, 32L, 8L, 12L, 9L, 16L, 11L, 16L, 23L, 21L, 19L, 102L, 25L, 18L, 10L, 31L, 20L, 51L, 20L, 20L, 10L, 32L, 17L, 12L, 31L, 34L, 14L, 20L, 18L, 13L, 16L, 16L, 12L, 13L, 21L, 19L, 21L, 5L, 20L, 6L, 12L, 22L, 16L, 14L, 2L, 12L, 17L, 6L, 13L, 12L, 21L, 13L, 2L, 14L, 21L, 19L, 94L, 15L, 12L, 36L)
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
cat("  PASS - all 86 genera match; total ", sum(counts), " rows\n", sep = "")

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
cat("  PASS - no tuple is duplicated across genera (within-genus repeated
  tuples are distinct statements differing in other columns; see README)\n")

out <- file.path(item_dir, "Nowak_1999_Artiodactyla.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
