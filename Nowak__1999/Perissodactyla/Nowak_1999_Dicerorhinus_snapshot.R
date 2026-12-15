# Nowak_1999_Dicerorhinus_snapshot.R
#
# Snapshot for item Nowak_1999_Dicerorhinus: the genus DICERORHINUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 1030-1032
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
# begins at the foot of the right column of p. 1030 and ends in the left
# column of p. 1032, before the Genus RHINOCEROS heading. p. 1031 has a
# photograph across the top; its caption is transcribed here for
# completeness and no statements are extracted from it. One sentence
# spans pp. 1030-1031: "The pelage is fairly long and dense in calves,
# is still copious and" (end of p. 1030) continues "is reddish brown in
# young adults, and becomes sparse, bristly, and almost black in older
# animals." (p. 1031); another spans pp. 1031-1032: "the interbirth
# interval seems" (end of p. 1031) continues "to be at least 3-4 years
# (Van Strien 1986)." (p. 1032); each page keeps its own fragment
# verbatim. The genus authority is kept as printed ("Gloger, 1841").
# The shoulder height is printed "112-45 cm", an evident misprint; it
# is kept exactly as printed here (no correction in the snapshot).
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
  "1030" = paste(c(
    "sha256:e6cc0d6d4ea0c9e6|private:Nowak__1999/Perissodactyla/Nowak_1999_Dicerorhinus_snapshot.csv#source_page=1030"
  ), collapse = "\n"),
  "1031" = paste(c(
    "sha256:e2c09ff523c676c2|private:Nowak__1999/Perissodactyla/Nowak_1999_Dicerorhinus_snapshot.csv#source_page=1031"
  ), collapse = "\n"),
  "1032" = paste(c(
    "sha256:d669841951b61b60|private:Nowak__1999/Perissodactyla/Nowak_1999_Dicerorhinus_snapshot.csv#source_page=1032"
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

out <- file.path(item_dir, "Nowak_1999_Dicerorhinus_snapshot.csv")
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
