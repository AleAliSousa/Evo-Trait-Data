# Nowak_1999_Callosciurus_snapshot.R
#
# Snapshot for item Nowak_1999_Callosciurus: the genus CALLOSCIURUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 1284-1285
# (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer splits the "rn" glyph pair and is not trusted for
# names or figures. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the block. The account
# begins mid-page p. 1284 and ends mid-page p. 1285, before the Genus
# RUBRISCIURUS heading. p. 1285 carries a photo plate at the top; its
# caption is transcribed here for completeness and no statements are
# extracted from it. One word is split across the page turn: "Squir-"
# (end of p. 1284) / "rel" (p. 1285) is rejoined at the page where the
# word begins, per the Bubalus precedent, so p. 1284 ends with
# "Squirrel" and p. 1285 begins "catching provides a source of income
# to some natives." The genus authority is kept as printed
# ("Gray, 1867"). The heading spelling "finlaysonii" wins over the
# photo caption's "finlaysoni" (single final i); the caption is kept
# verbatim here.
#
# The frozen snapshot is a CSV with one row per printed page:
#   source_page  printed book page
#   page_text    the page's account text, verbatim, "\n" between paragraphs
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

printed <- list(
  "1284" = paste(c(
    "sha256:259fa322b6fa8e06|private:Nowak__1999/Rodentia/Nowak_1999_Callosciurus_snapshot.csv#source_page=1284"
  ), collapse = "\n"),
  "1285" = paste(c(
    "sha256:c40f0838bd3eb610|private:Nowak__1999/Rodentia/Nowak_1999_Callosciurus_snapshot.csv#source_page=1285"
  ), collapse = "\n")
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

snap <- data.frame(
  source_page = as.integer(names(printed)),
  page_text = unname(unlist(printed)),
  stringsAsFactors = FALSE
)

csv_escape <- function(x) {
  needs <- grepl('["\r\n,]', x)
  x <- gsub('"', '""', x, fixed = TRUE)
  ifelse(needs, paste0('"', x, '"'), x)
}
lines_out <- c(
  "source_page,page_text",
  paste(snap$source_page, csv_escape(snap$page_text), sep = ",")
)
content <- paste0(paste(lines_out, collapse = "\n"), "\n")

out <- file.path(item_dir, "Nowak_1999_Callosciurus_snapshot.csv")
if (file.exists(out)) {
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- c(as.raw(c(0xEF, 0xBB, 0xBF)), charToRaw(enc2utf8(content)))
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  con <- file(out, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(content)), con)
  close(con)
  message("Wrote snapshot: ", out, " (", nrow(snap), " pages)")
}
