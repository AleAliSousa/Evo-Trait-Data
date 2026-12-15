# Nowak_1999_Tupaia_snapshot.R
#
# Snapshot for item Nowak_1999_Tupaia: the genus TUPAIA account in Nowak,
# R. M. (1999) Walker's Mammals of the World, 6th edition, Johns Hopkins
# University Press, printed pp. 244-246 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only (enlarged one-page view, column by column), because
# this scan's BookReader text layer is corrupted: it drops small words and
# duplicates paragraphs from other accounts into these pages, and several
# figures in it (head-body 120-260 mm, T. minor 40-70 g, per-species home
# ranges in hectares) do not appear on the printed pages at all. An earlier
# text-layer harvest draft of this account is superseded by this
# transcription in full. Line-break hyphenations were joined by the
# transcriber. Running heads and the photo caption on p. 245 are not part
# of the block. The account begins near the bottom of p. 244 and ends in
# the middle of p. 246, before the ANATHANA heading.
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
  "244" = paste(c(
    "sha256:e9561045f9f586d0|private:Nowak__1999/Scandentia/Nowak_1999_Tupaia_snapshot.csv#source_page=244"
  ), collapse = "\n"),
  "245" = paste(c(
    "sha256:7364e4f66e69ca58|private:Nowak__1999/Scandentia/Nowak_1999_Tupaia_snapshot.csv#source_page=245"
  ), collapse = "\n"),
  "246" = paste(c(
    "sha256:65dbe1e4292db0e9|private:Nowak__1999/Scandentia/Nowak_1999_Tupaia_snapshot.csv#source_page=246"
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

out <- file.path(item_dir, "Nowak_1999_Tupaia_snapshot.csv")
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
