# Nowak_1999_Carnivora.R
#
# Reader for item Nowak_1999_Carnivora (Nowak 1999,
# CARNIVORA, vol. 1, printed pp. 636-836, and vol. 2, printed
# pp. 844-895; 115 genera, 2,552 rows expected).
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 115 genus builds in the order their accounts stand in
# the book (vol. 1, printed pp. 636-836, and vol. 2, printed pp. 844-895;
# the order straddles the volume break between Acinonyx and
# Arctocephalus). Five genera share a first page with the next genus;
# the ties were resolved from the builds' own layout records (Lycalopex
# before Pseudalopex, p. 648; Genetta before Viverricula, p. 751;
# Prionodon before Nandinia, p. 756; Galidictis before Mungotictis,
# p. 769; Paracynictis before Suricata, p. 783, a judgement call -- no
# disk record discriminates the two accounts, both spanning pp. 783-784).
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all 115 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- 11 rows in 7
# genera (the 6 filed rows in 5 pinniped genera: Zalophus 1,
# Phocarctos 1, Lobodon 1, Mirounga 1, Phoca 2; plus 5 rows in the
# 2026-12-17 builds folded in by the 2026-12-17 REVISION:
# Callorhinus 4, Pteronura 1); the six 2026-12-18 builds folded in
# by the second REVISION carry no GroupSize rows, so the remap
# does not fire for them; the per-genus audit builds keep their
# as-built form. Felis
# enters at its v2 completion build (348 rows; felis-v2/), per the
# FILING_PLAN.md SS0 adjustment to the Dec 12, 2026 tally (332).
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

# REVISION (2026-12-17): the 19 remaining genus builds of the
# order (Callorhinus, Cynogale, Lontra, Lutrogale, Parahyaena,
# Pteronura, Tremarctos, Bassaricyon, Meles, Mydaus, Melogale,
# Mephitis, Conepatus, Diplogale, Salanoia, Crossarchus,
# Liberiictis, Helogale, Dologale -- all built 2026-12-17) are
# folded in at their printed places by this re-assembly. The
# item now covers 109 genera and 2,514 rows. The original
# filing of this item (90 genera, 2,318 rows) is PR #12.
#
# REVISION (2026-12-18): the six genus accounts the
# completeness audit of 2026-12-17 found missing from the
# order's coverage of the book (Bdeogale, Rhynchogale, Poiana,
# Macrogalidia, Lyncodon, Nasuella -- captured from the page
# images on 2026-12-18 and built the same day; 38 rows) are
# folded in at their printed places by this re-assembly. The
# item now covers 115 genera and 2,552 rows.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Carnivora")

genera   <- c("Vulpes", "Fennecus", "Alopex", "Urocyon", "Lycalopex", "Pseudalopex", "Dusicyon", "Cerdocyon", "Nyctereutes", "Atelocynus", "Speothos", "Canis", "Chrysocyon", "Otocyon", "Cuon", "Lycaon", "Tremarctos", "Ursus", "Ailuropoda", "Ailurus", "Bassariscus", "Procyon", "Nasua", "Nasuella", "Potos", "Bassaricyon", "Mustela", "Vormela", "Martes", "Eira", "Galictis", "Lyncodon", "Ictonyx", "Poecilogale", "Gulo", "Mellivora", "Meles", "Arctonyx", "Mydaus", "Taxidea", "Melogale", "Spilogale", "Mephitis", "Conepatus", "Lutra", "Lutrogale", "Lontra", "Pteronura", "Aonyx", "Enhydra", "Viverra", "Civettictis", "Genetta", "Poiana", "Viverricula", "Prionodon", "Nandinia", "Arctogalidia", "Paradoxurus", "Paguma", "Macrogalidia", "Arctictis", "Hemigalus", "Diplogale", "Chrotogale", "Cynogale", "Fossa", "Eupleres", "Galidia", "Galidictis", "Mungotictis", "Salanoia", "Herpestes", "Galerella", "Mungos", "Crossarchus", "Liberiictis", "Helogale", "Dologale", "Bdeogale", "Rhynchogale", "Ichneumia", "Atilax", "Cynictis", "Paracynictis", "Suricata", "Cryptoprocta", "Proteles", "Parahyaena", "Hyaena", "Crocuta", "Felis", "Otocolobus", "Profelis", "Neofelis", "Panthera", "Acinonyx", "Callorhinus", "Arctocephalus", "Zalophus", "Phocarctos", "Neophoca", "Otaria", "Eumetopias", "Odobenus", "Monachus", "Lobodon", "Hydrurga", "Leptonychotes", "Ommatophoca", "Mirounga", "Erignathus", "Cystophora", "Halichoerus", "Phoca")
folders  <- c("vulpes", "fennecus", "alopex", "urocyon", "lycalopex", "pseudalopex", "dusicyon", "cerdocyon", "nyctereutes", "atelocynus", "speothos", "canis", "chrysocyon", "otocyon", "cuon", "lycaon", "tremarctos", "ursus", "ailuropoda", "ailurus", "bassariscus", "procyon", "nasua", "nasuella", "potos", "bassaricyon", "mustela", "vormela", "martes", "eira", "galictis", "lyncodon", "ictonyx", "poecilogale", "gulo", "mellivora", "meles", "arctonyx", "mydaus", "taxidea", "melogale", "spilogale", "mephitis", "conepatus", "lutra", "lutrogale", "lontra", "pteronura", "aonyx", "enhydra", "viverra", "civettictis", "genetta", "poiana", "viverricula", "prionodon", "nandinia", "arctogalidia", "paradoxurus", "paguma", "macrogalidia", "arctictis", "hemigalus", "diplogale", "chrotogale", "cynogale", "fossa", "eupleres", "galidia", "galidictis", "mungotictis", "salanoia", "herpestes", "galerella", "mungos", "crossarchus", "liberiictis", "helogale", "dologale", "bdeogale", "rhynchogale", "ichneumia", "atilax", "cynictis", "paracynictis", "suricata", "cryptoprocta", "proteles", "parahyaena", "hyaena", "crocuta", "felis-v2", "otocolobus", "profelis", "neofelis", "panthera", "acinonyx", "callorhinus", "arctocephalus", "zalophus", "phocarctos", "neophoca", "otaria", "eumetopias", "odobenus", "monachus", "lobodon", "hydrurga", "leptonychotes", "ommatophoca", "mirounga", "erignathus", "cystophora", "halichoerus", "phoca")
expected <- c(79L, 10L, 14L, 15L, 4L, 12L, 2L, 13L, 23L, 5L, 14L, 150L, 12L, 16L, 18L, 13L, 10L, 98L, 16L, 16L, 11L, 21L, 17L, 5L, 17L, 11L, 184L, 11L, 98L, 15L, 10L, 2L, 13L, 13L, 20L, 9L, 16L, 8L, 6L, 18L, 5L, 15L, 17L, 12L, 17L, 6L, 15L, 12L, 18L, 17L, 10L, 4L, 16L, 6L, 8L, 7L, 11L, 9L, 14L, 9L, 9L, 14L, 8L, 2L, 7L, 6L, 7L, 9L, 8L, 3L, 10L, 3L, 19L, 9L, 13L, 9L, 7L, 18L, 4L, 8L, 8L, 11L, 11L, 18L, 8L, 18L, 10L, 14L, 15L, 22L, 20L, 348L, 12L, 4L, 12L, 118L, 23L, 22L, 86L, 17L, 10L, 18L, 11L, 11L, 17L, 24L, 16L, 14L, 13L, 13L, 33L, 12L, 13L, 18L, 86L)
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
cat("  PASS - all 115 genera match; total ", sum(counts), " rows\n", sep = "")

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

out <- file.path(item_dir, "Nowak_1999_Carnivora.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
