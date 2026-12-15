# Nowak_1999_Insectivora.R
#
# Reader for item Nowak_1999_Insectivora (Nowak 1999, INSECTIVORA,
# vol. 1, printed pp. 169-243; 68 genera, 534 rows expected).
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
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Insectivora")

genera   <- c("Hylomys", "Neotetracus", "Neohylomys", "Echinosorex", "Podogymnura", "Erinaceus", "Atelerix", "Paraechinus", "Hemiechinus", "Mesechinus", "Chrysospalax", "Cryptochloris", "Chrysochloris", "Eremitalpa", "Calcochloris", "Chlorotalpa", "Amblysomus", "Potamogale", "Micropotamogale", "Geogale", "Oryzorictes", "Microgale", "Limnogale", "Tenrec", "Setifer", "Hemicentetes", "Echinops", "Solenodon", "Nesophontes", "Sorex", "Blarinella", "Cryptotis", "Blarina", "Notiosorex", "Megasorex", "Neomys", "Nesiotites", "Soriculus", "Nectogale", "Chimarrogale", "Anourosorex", "Myosorex", "Crocidura", "Paracrocidura", "Suncus", "Sylvisorex", "Ruwenzorisorex", "Feroculus", "Solisorex", "Diplomesodon", "Scutisorex", "Uropsilus", "Desmana", "Galemys", "Scaptonyx", "Talpa", "Scaptochirus", "Euroscaptor", "Mogera", "Nesoscaptor", "Parascaptor", "Urotrichus", "Neurotrichus", "Scapanulus", "Parascalops", "Scalopus", "Scapanus", "Condylura")
folders  <- c("hylomys", "neotetracus", "neohylomys", "echinosorex-v2", "podogymnura", "erinaceus-v2", "atelerix", "paraechinus", "hemiechinus-v2", "mesechinus", "chrysospalax", "cryptochloris", "chrysochloris", "eremitalpa", "calcochloris", "chlorotalpa", "amblysomus", "potamogale-v2", "micropotamogale", "geogale-v2", "oryzorictes", "microgale-v2", "limnogale", "tenrec-v2", "setifer-v2", "hemicentetes-v2", "echinops-v2", "solenodon-v2", "nesophontes", "sorex", "blarinella", "cryptotis-v2", "blarina-v2", "notiosorex-v2", "megasorex", "neomys-v2", "nesiotites", "soriculus", "nectogale", "chimarrogale", "anourosorex", "myosorex", "crocidura", "paracrocidura", "suncus-v2", "sylvisorex", "ruwenzorisorex", "feroculus", "solisorex", "diplomesodon-v2", "scutisorex", "uropsilus", "desmana", "galemys", "scaptonyx", "talpa-v2", "scaptochirus", "euroscaptor", "mogera", "nesoscaptor", "parascaptor", "urotrichus", "neurotrichus", "scapanulus", "parascalops", "scalopus-v2", "scapanus", "condylura")
expected <- c(8L, 3L, 4L, 12L, 7L, 15L, 11L, 11L, 14L, 2L, 4L, 1L, 4L, 4L, 2L, 5L, 8L, 7L, 4L, 10L, 6L, 20L, 5L, 12L, 13L, 11L, 9L, 11L, 0L, 32L, 3L, 13L, 15L, 7L, 3L, 14L, 0L, 11L, 3L, 3L, 3L, 11L, 30L, 4L, 28L, 4L, 3L, 3L, 2L, 7L, 4L, 3L, 9L, 5L, 1L, 12L, 2L, 6L, 6L, 3L, 2L, 7L, 6L, 2L, 11L, 12L, 11L, 10L)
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

parts <- vector("list", length(genera))
for (k in seq_along(genera)) {
  p <- file.path(genus_dir(folders[k]), paste0("Nowak_1999_", genera[k], ".csv"))
  parts[[k]] <- .read_txt_csv(p)
}
counts <- vapply(parts, nrow, integer(1))
names(counts) <- genera

# --- in-memory table checks (order level) ---
cat("check 1: per-genus row counts vs the Dec 12, 2026 disk recount\n")
bad <- genera[counts != expected]
if (length(bad)) stop("row-count mismatch in: ", paste(bad, collapse = ", "))
cat("  PASS - all 68 genera match; total ", sum(counts), " rows\n", sep = "")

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

out <- file.path(item_dir, "Nowak_1999_Insectivora.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
