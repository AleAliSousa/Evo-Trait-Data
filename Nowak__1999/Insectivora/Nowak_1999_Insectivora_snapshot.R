# Nowak_1999_Insectivora_snapshot.R
#
# Snapshot for item Nowak_1999_Insectivora: the INSECTIVORA order text of
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press (vol. 1, printed pp. 169-243), assembled from
# the 68 per-genus frozen snapshots in printed order, each genus's
# sections kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: by first printed page; same-page sequences resolved from
# the filed transcription headers (heading column / "X follows"):
# Podogymnura before Erinaceus (p. 174), Cryptochloris before Chrysochloris
# (p. 181), Potamogale before Micropotamogale (p. 187), Soriculus before
# Nectogale (p. 214), Sylvisorex before Ruwenzorisorex (p. 225), Solisorex
# before Diplomesodon (p. 227), Uropsilus before Desmana (p. 230),
# Scaptochirus before Euroscaptor (p. 235), Scapanulus before Parascalops
# (p. 239).
# Three builds (Sorex, Blarina, Neomys) freeze their snapshots in a
# four-column layout (section, note, text, locator); their per-section
# notes are NOT carried into this merged snapshot (the standard layout
# has no note column) and remain in the audit layer; the merge is
# recorded in the item README. All other builds use the standard
# (section, locator, section_text) layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Insectivora")

genera  <- c("Hylomys", "Neotetracus", "Neohylomys", "Echinosorex", "Podogymnura", "Erinaceus", "Atelerix", "Paraechinus", "Hemiechinus", "Mesechinus", "Chrysospalax", "Cryptochloris", "Chrysochloris", "Eremitalpa", "Calcochloris", "Chlorotalpa", "Amblysomus", "Potamogale", "Micropotamogale", "Geogale", "Oryzorictes", "Microgale", "Limnogale", "Tenrec", "Setifer", "Hemicentetes", "Echinops", "Solenodon", "Nesophontes", "Sorex", "Blarinella", "Cryptotis", "Blarina", "Notiosorex", "Megasorex", "Neomys", "Nesiotites", "Soriculus", "Nectogale", "Chimarrogale", "Anourosorex", "Myosorex", "Crocidura", "Paracrocidura", "Suncus", "Sylvisorex", "Ruwenzorisorex", "Feroculus", "Solisorex", "Diplomesodon", "Scutisorex", "Uropsilus", "Desmana", "Galemys", "Scaptonyx", "Talpa", "Scaptochirus", "Euroscaptor", "Mogera", "Nesoscaptor", "Parascaptor", "Urotrichus", "Neurotrichus", "Scapanulus", "Parascalops", "Scalopus", "Scapanus", "Condylura")
folders <- c("hylomys", "neotetracus", "neohylomys", "echinosorex-v2", "podogymnura", "erinaceus-v2", "atelerix", "paraechinus", "hemiechinus-v2", "mesechinus", "chrysospalax", "cryptochloris", "chrysochloris", "eremitalpa", "calcochloris", "chlorotalpa", "amblysomus", "potamogale-v2", "micropotamogale", "geogale-v2", "oryzorictes", "microgale-v2", "limnogale", "tenrec-v2", "setifer-v2", "hemicentetes-v2", "echinops-v2", "solenodon-v2", "nesophontes", "sorex", "blarinella", "cryptotis-v2", "blarina-v2", "notiosorex-v2", "megasorex", "neomys-v2", "nesiotites", "soriculus", "nectogale", "chimarrogale", "anourosorex", "myosorex", "crocidura", "paracrocidura", "suncus-v2", "sylvisorex", "ruwenzorisorex", "feroculus", "solisorex", "diplomesodon-v2", "scutisorex", "uropsilus", "desmana", "galemys", "scaptonyx", "talpa-v2", "scaptochirus", "euroscaptor", "mogera", "nesoscaptor", "parascaptor", "urotrichus", "neurotrichus", "scapanulus", "parascalops", "scalopus-v2", "scapanus", "condylura")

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
  if ("text" %in% names(d)) d <- data.frame(section = d$section, locator = d$locator,
                                           section_text = d$text, stringsAsFactors = FALSE)
  parts[[k]] <- d[, c("section", "locator", "section_text")]
}
snap <- do.call(rbind, parts)
rownames(snap) <- NULL
out <- file.path(item_dir, "Nowak_1999_Insectivora_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Insectivora_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Insectivora_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Insectivora_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
