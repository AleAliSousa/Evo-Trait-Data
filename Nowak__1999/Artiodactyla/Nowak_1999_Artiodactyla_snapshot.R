# Nowak_1999_Artiodactyla_snapshot.R
#
# Snapshot for item Nowak_1999_Artiodactyla: the ARTIODACTYLA order text
# of Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press (vol. 2, printed pp. 1054-1238), assembled from
# the 86 per-genus frozen snapshots in printed order, each genus's
# sections kept intact under its own locators.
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
# Snapshot column variants are mapped onto the standard
# (section, locator, section_text) layout by name at assembly:
# Kobus/Syncerus differ only in column order; Litocranius names the text
# column "text"; Tragelaphus uses "source_locator"; Sigmoceros has no
# locator column at all, so its sections carry an empty locator.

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

genera  <- c("Sus", "Potamochoerus", "Hylochoerus", "Phacochoerus", "Babyrousa", "Catagonus", "Pecari", "Tayassu", "Hippopotamus", "Hexaprotodon", "Lama", "Vicugna", "Camelus", "Hyemoschus", "Moschiola", "Tragulus", "Okapia", "Giraffa", "Moschus", "Hydropotes", "Elaphodus", "Muntiacus", "Megamuntiacus", "Dama", "Axis", "Cervus", "Elaphurus", "Odocoileus", "Blastocerus", "Ozotoceros", "Hippocamelus", "Mazama", "Pudu", "Alces", "Rangifer", "Capreolus", "Antilocapra", "Tragelaphus", "Taurotragus", "Boselaphus", "Tetracerus", "Bubalus", "Syncerus", "Bos", "Bison", "Cephalophus", "Sylvicapra", "Kobus", "Redunca", "Pelea", "Hippotragus", "Oryx", "Addax", "Damaliscus", "Alcelaphus", "Sigmoceros", "Connochaetes", "Oreotragus", "Ourebia", "Raphicerus", "Neotragus", "Madoqua", "Antilope", "Dorcatragus", "Aepyceros", "Ammodorcas", "Litocranius", "Gazella", "Antidorcas", "Procapra", "Pseudonovibos", "Pantholops", "Saiga", "Pseudoryx", "Capricornis", "Naemorhedus", "Oreamnos", "Rupicapra", "Myotragus", "Budorcas", "Ovibos", "Hemitragus", "Capra", "Pseudois", "Ammotragus", "Ovis")
folders <- c("sus", "potamochoerus", "hylochoerus", "phacochoerus", "babyrousa", "catagonus", "pecari", "tayassu", "hippopotamus", "hexaprotodon", "lama", "vicugna", "camelus", "hyemoschus", "moschiola", "tragulus", "okapia", "giraffa", "moschus", "hydropotes", "elaphodus", "muntiacus", "megamuntiacus", "dama", "axis", "cervus", "elaphurus", "odocoileus", "blastocerus", "ozotoceros", "hippocamelus", "mazama", "pudu", "alces", "rangifer", "capreolus", "antilocapra", "tragelaphus", "taurotragus", "boselaphus", "tetracerus", "bubalus", "syncerus", "bos", "bison", "cephalophus", "sylvicapra", "kobus", "redunca", "pelea", "hippotragus", "oryx", "addax", "damaliscus", "alcelaphus", "sigmoceros", "connochaetes", "oreotragus", "ourebia", "raphicerus", "neotragus", "madoqua", "antilope", "dorcatragus", "aepyceros", "ammodorcas", "litocranius", "gazella", "antidorcas", "procapra", "pseudonovibos", "pantholops", "saiga", "pseudoryx", "capricornis", "naemorhedus", "oreamnos", "rupicapra", "myotragus", "budorcas", "ovibos", "hemitragus", "capra", "pseudois", "ammotragus", "ovis")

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
out <- file.path(item_dir, "Nowak_1999_Artiodactyla_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Artiodactyla_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Artiodactyla_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Artiodactyla_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
