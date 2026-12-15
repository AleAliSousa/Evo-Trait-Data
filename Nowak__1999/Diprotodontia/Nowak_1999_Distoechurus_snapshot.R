# Nowak_1999_Distoechurus_snapshot.R
#
# Snapshot for item Nowak_1999_Distoechurus: the genus DISTOECHURUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 144-145
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures (in this very
# account it dropped "Woolley" from a citation). Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The account begins near the bottom of p. 144,
# after the Tarsipes account (which begins on p. 143), and ends in the
# left-hand column of p. 145, before the Genus ACROBATES heading. A
# photograph stands at the top of p. 145; its caption is transcribed
# here at its printed position, at the head of the p. 145 block, and
# no statements are extracted from it.
#
# The account prints NO species list and NO species author/year: it
# states only "The single species, D. pennatus, ...".
#
# Printed anomaly kept exactly as printed: the p. 144 measurements
# read "103-32 mm" (head and body) and "126-55 mm" (tail) in the page
# image -- in both cases no leading "1" is visible in the upper bound,
# leaving a blank space after the en dash. As printed the ranges are
# impossible (upper bound below lower bound); they presumably should
# read 103-132 mm and 126-155 mm. The human visual check should
# confirm whether the printed book itself drops the digits or the
# scan does.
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
  "144" = paste(c(
    "sha256:d9be80ed8f182157|private:Nowak__1999/Diprotodontia/Nowak_1999_Distoechurus_snapshot.csv#source_page=144"
  ), collapse = "\n"),
  "145" = paste(c(
    "sha256:c3ba9b953c9148b0|private:Nowak__1999/Diprotodontia/Nowak_1999_Distoechurus_snapshot.csv#source_page=145"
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

out <- file.path(item_dir, "Nowak_1999_Distoechurus_snapshot.csv")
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
