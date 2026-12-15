# Nowak_1999_Carnivora.R
#
# Reader for item Nowak_1999_Carnivora (Nowak 1999,
# CARNIVORA, vol. 1, printed pp. 636-836, and vol. 2, printed
# pp. 844-895; 90 genera, 2,318 rows expected).
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 90 genus builds in the order their accounts stand in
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
# all 90 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- 6 rows in 5
# pinniped genera (Zalophus 1, Phocarctos 1, Lobodon 1, Mirounga 1,
# Phoca 2); the per-genus audit builds keep their as-built form. Felis
# enters at its v2 completion build (348 rows; felis-v2/), per the
# FILING_PLAN.md SS0 adjustment to the Dec 12, 2026 tally (332).
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Carnivora")

genera   <- c("Vulpes", "Fennecus", "Alopex", "Urocyon", "Lycalopex", "Pseudalopex", "Dusicyon", "Cerdocyon", "Nyctereutes", "Atelocynus", "Speothos", "Canis", "Chrysocyon", "Otocyon", "Cuon", "Lycaon", "Ursus", "Ailuropoda", "Ailurus", "Bassariscus", "Procyon", "Nasua", "Potos", "Mustela", "Vormela", "Martes", "Eira", "Galictis", "Ictonyx", "Poecilogale", "Gulo", "Mellivora", "Arctonyx", "Taxidea", "Spilogale", "Lutra", "Aonyx", "Enhydra", "Viverra", "Civettictis", "Genetta", "Viverricula", "Prionodon", "Nandinia", "Arctogalidia", "Paradoxurus", "Paguma", "Arctictis", "Hemigalus", "Chrotogale", "Fossa", "Eupleres", "Galidia", "Galidictis", "Mungotictis", "Herpestes", "Galerella", "Mungos", "Ichneumia", "Atilax", "Cynictis", "Paracynictis", "Suricata", "Cryptoprocta", "Proteles", "Hyaena", "Crocuta", "Felis", "Otocolobus", "Profelis", "Neofelis", "Panthera", "Acinonyx", "Arctocephalus", "Zalophus", "Phocarctos", "Neophoca", "Otaria", "Eumetopias", "Odobenus", "Monachus", "Lobodon", "Hydrurga", "Leptonychotes", "Ommatophoca", "Mirounga", "Erignathus", "Cystophora", "Halichoerus", "Phoca")
folders  <- c("vulpes", "fennecus", "alopex", "urocyon", "lycalopex", "pseudalopex", "dusicyon", "cerdocyon", "nyctereutes", "atelocynus", "speothos", "canis", "chrysocyon", "otocyon", "cuon", "lycaon", "ursus", "ailuropoda", "ailurus", "bassariscus", "procyon", "nasua", "potos", "mustela", "vormela", "martes", "eira", "galictis", "ictonyx", "poecilogale", "gulo", "mellivora", "arctonyx", "taxidea", "spilogale", "lutra", "aonyx", "enhydra", "viverra", "civettictis", "genetta", "viverricula", "prionodon", "nandinia", "arctogalidia", "paradoxurus", "paguma", "arctictis", "hemigalus", "chrotogale", "fossa", "eupleres", "galidia", "galidictis", "mungotictis", "herpestes", "galerella", "mungos", "ichneumia", "atilax", "cynictis", "paracynictis", "suricata", "cryptoprocta", "proteles", "hyaena", "crocuta", "felis-v2", "otocolobus", "profelis", "neofelis", "panthera", "acinonyx", "arctocephalus", "zalophus", "phocarctos", "neophoca", "otaria", "eumetopias", "odobenus", "monachus", "lobodon", "hydrurga", "leptonychotes", "ommatophoca", "mirounga", "erignathus", "cystophora", "halichoerus", "phoca")
expected <- c(79L, 10L, 14L, 15L, 4L, 12L, 2L, 13L, 23L, 5L, 14L, 150L, 12L, 16L, 18L, 13L, 98L, 16L, 16L, 11L, 21L, 17L, 17L, 184L, 11L, 98L, 15L, 10L, 13L, 13L, 20L, 9L, 8L, 18L, 15L, 17L, 18L, 17L, 10L, 4L, 16L, 8L, 7L, 11L, 9L, 14L, 9L, 14L, 8L, 7L, 7L, 9L, 8L, 3L, 10L, 19L, 9L, 13L, 11L, 11L, 18L, 8L, 18L, 10L, 14L, 22L, 20L, 348L, 12L, 4L, 12L, 118L, 23L, 86L, 17L, 10L, 18L, 11L, 11L, 17L, 24L, 16L, 14L, 13L, 13L, 33L, 12L, 13L, 18L, 86L)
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
cat("  PASS - all 90 genera match; total ", sum(counts), " rows\n", sep = "")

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
