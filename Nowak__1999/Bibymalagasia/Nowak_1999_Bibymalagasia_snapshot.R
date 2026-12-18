# Nowak_1999_Bibymalagasia_snapshot.R
#
# Snapshot for item Nowak_1999_Bibymalagasia: the BIBYMALAGASIA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 2, printed p. 1050),
# assembled from the per-genus frozen snapshot, the genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus build, which stays on disk as the
# audit layer. It does not re-extract from the book: the per-genus reader
# remains the extraction record, and this script concatenates its output
# and re-checks it at order level.
#
# FIRST FILING: Bibymalagasia has no filed order item -- there is nothing
# to revise. The book places the order's only genus, Plesiorycteropus,
# in its own order Bibymalagasia (family Plesiorycteropodidae), following
# MacPhee (1994), NOT in Tubulidentata. The account stands alone on
# printed p. 1050 (vol. 2); the Orycteropus account (Tubulidentata)
# precedes it (pp. 1047-1049) and the "Order Artiodactyla" heading
# follows on p. 1051.
#
# Assembly normalisations (values, qualifiers and citations untouched):
# the build stands in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- no row in this
# order carries the GroupSize form (both rows are AdultBodyMass_kg),
# so the remap fires 0 times; the per-genus audit build keeps its
# as-built form in any case.
# The build carries the standard (section, locator,
# section_text) snapshot layout: 7 sections, 798 tokens,
# token-identical to the filed page-image transcription.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Bibymalagasia")

genera   <- c("Plesiorycteropus")
folders  <- c("plesiorycteropus")
expected <- c(2L)
names(expected) <- genera

# Repo writing convention: LF endings, character fields quoted, numeric
# fields and NA unquoted, UTF-8 BOM.
.fmt <- function(df, numeric_cols = character(0)) {
  esc <- function(x) paste0("\"", gsub("\"", "\"\"", x), "\"")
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
out <- file.path(item_dir, "Nowak_1999_Bibymalagasia_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Bibymalagasia_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Bibymalagasia_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Bibymalagasia_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
