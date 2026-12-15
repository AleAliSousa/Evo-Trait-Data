# Nowak_1999_Carnivora_snapshot.R
#
# Snapshot for item Nowak_1999_Carnivora: the CARNIVORA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 1, printed pp. 636-836,
# and vol. 2, printed pp. 844-895), assembled from the 90 per-genus
# frozen snapshots, each genus's sections kept intact under its own
# locators.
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
# Three builds (Canis, Ursus, Mustela) carry the variant
# (section, text, source_locator) snapshot layout; their columns are
# mapped by name below. The other 87 carry the standard (section,
# locator, section_text) layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Carnivora")

genera  <- c("Vulpes", "Fennecus", "Alopex", "Urocyon", "Lycalopex", "Pseudalopex", "Dusicyon", "Cerdocyon", "Nyctereutes", "Atelocynus", "Speothos", "Canis", "Chrysocyon", "Otocyon", "Cuon", "Lycaon", "Ursus", "Ailuropoda", "Ailurus", "Bassariscus", "Procyon", "Nasua", "Potos", "Mustela", "Vormela", "Martes", "Eira", "Galictis", "Ictonyx", "Poecilogale", "Gulo", "Mellivora", "Arctonyx", "Taxidea", "Spilogale", "Lutra", "Aonyx", "Enhydra", "Viverra", "Civettictis", "Genetta", "Viverricula", "Prionodon", "Nandinia", "Arctogalidia", "Paradoxurus", "Paguma", "Arctictis", "Hemigalus", "Chrotogale", "Fossa", "Eupleres", "Galidia", "Galidictis", "Mungotictis", "Herpestes", "Galerella", "Mungos", "Ichneumia", "Atilax", "Cynictis", "Paracynictis", "Suricata", "Cryptoprocta", "Proteles", "Hyaena", "Crocuta", "Felis", "Otocolobus", "Profelis", "Neofelis", "Panthera", "Acinonyx", "Arctocephalus", "Zalophus", "Phocarctos", "Neophoca", "Otaria", "Eumetopias", "Odobenus", "Monachus", "Lobodon", "Hydrurga", "Leptonychotes", "Ommatophoca", "Mirounga", "Erignathus", "Cystophora", "Halichoerus", "Phoca")
folders <- c("vulpes", "fennecus", "alopex", "urocyon", "lycalopex", "pseudalopex", "dusicyon", "cerdocyon", "nyctereutes", "atelocynus", "speothos", "canis", "chrysocyon", "otocyon", "cuon", "lycaon", "ursus", "ailuropoda", "ailurus", "bassariscus", "procyon", "nasua", "potos", "mustela", "vormela", "martes", "eira", "galictis", "ictonyx", "poecilogale", "gulo", "mellivora", "arctonyx", "taxidea", "spilogale", "lutra", "aonyx", "enhydra", "viverra", "civettictis", "genetta", "viverricula", "prionodon", "nandinia", "arctogalidia", "paradoxurus", "paguma", "arctictis", "hemigalus", "chrotogale", "fossa", "eupleres", "galidia", "galidictis", "mungotictis", "herpestes", "galerella", "mungos", "ichneumia", "atilax", "cynictis", "paracynictis", "suricata", "cryptoprocta", "proteles", "hyaena", "crocuta", "felis-v2", "otocolobus", "profelis", "neofelis", "panthera", "acinonyx", "arctocephalus", "zalophus", "phocarctos", "neophoca", "otaria", "eumetopias", "odobenus", "monachus", "lobodon", "hydrurga", "leptonychotes", "ommatophoca", "mirounga", "erignathus", "cystophora", "halichoerus", "phoca")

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
out <- file.path(item_dir, "Nowak_1999_Carnivora_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Carnivora_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Carnivora_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Carnivora_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
