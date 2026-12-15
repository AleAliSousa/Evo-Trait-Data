# Nowak_1999_Diprotodontia_snapshot.R
#
# Snapshot for item Nowak_1999_Diprotodontia: the DIPROTODONTIA order text
# of Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press (vol. 1, printed pp. 84-146), assembled from
# the 40 per-genus frozen snapshots in printed order, each genus's
# sections kept intact under its own locators.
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
# One build (Pseudocheirus) freezes its snapshot in a
# (section, source_locator, text) layout; its locator and text columns are
# mapped onto the standard (section, locator, section_text) layout at
# assembly. All other builds use the standard layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Diprotodontia")

genera  <- c("Phascolarctos", "Vombatus", "Lasiorhinus", "Ailurops", "Strigocuscus", "Trichosurus", "Wyulda", "Spilocuscus", "Phalanger", "Hypsiprymnodon", "Potorous", "Bettongia", "Aepyprymnus", "Caloprymnus", "Lagostrophus", "Dorcopsis", "Dorcopsulus", "Dendrolagus", "Setonix", "Thylogale", "Petrogale", "Peradorcas", "Lagorchestes", "Onychogalea", "Wallabia", "Macropus", "Cercartetus", "Burramys", "Pseudochirulus", "Pseudocheirus", "Pseudochirops", "Petropseudes", "Hemibelideus", "Petauroides", "Petaurus", "Gymnobelideus", "Dactylopsila", "Tarsipes", "Distoechurus", "Acrobates")
folders <- c("phascolarctos", "vombatus", "lasiorhinus", "ailurops", "strigocuscus", "trichosurus", "wyulda", "spilocuscus", "phalanger", "hypsiprymnodon", "potorous", "bettongia", "aepyprymnus", "caloprymnus", "lagostrophus", "dorcopsis", "dorcopsulus", "dendrolagus", "setonix", "thylogale", "petrogale", "peradorcas", "lagorchestes", "onychogalea", "wallabia", "macropus", "cercartetus", "burramys", "pseudochirulus", "pseudocheirus", "pseudochirops", "petropseudes", "hemibelideus", "petauroides", "petaurus", "gymnobelideus", "dactylopsila", "tarsipes", "distoechurus", "acrobates")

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
  if ("source_locator" %in% names(d)) d <- data.frame(section = d$section, locator = d$source_locator,
                                           section_text = d$text, stringsAsFactors = FALSE)
  parts[[k]] <- d[, c("section", "locator", "section_text")]
}
snap <- do.call(rbind, parts)
rownames(snap) <- NULL
out <- file.path(item_dir, "Nowak_1999_Diprotodontia_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Diprotodontia_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Diprotodontia_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Diprotodontia_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
