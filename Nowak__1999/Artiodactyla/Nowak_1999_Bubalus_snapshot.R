# Nowak_1999_Bubalus_snapshot.R
#
# Snapshot for item Nowak_1999_Bubalus: the genus BUBALUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1147-1151 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer splits the "rn" glyph pair and is not trusted for
# names or figures. Line-break hyphenations were joined by the
# transcriber, including two words split across page breaks
# ("conspicuously" across pp. 1148-1149, "fragmentation" across
# pp. 1150-1151), which are rejoined at the page where the word begins.
# Running heads and photo captions are not part of the block. The
# account begins at the foot of p. 1147 (below Tetracerus) and ends at
# the foot of p. 1151, before the SYNCERUS heading. The genus authority
# is kept as printed ("Hamilton-Smith, 1827").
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
  "1147" = paste(c(
    "sha256:1352b73e14a196ac|private:Nowak__1999/Artiodactyla/Nowak_1999_Bubalus_snapshot.csv#source_page=1147"
  ), collapse = "\n"),
  "1148" = paste(c(
    "sha256:0d5099ae70c161d3|private:Nowak__1999/Artiodactyla/Nowak_1999_Bubalus_snapshot.csv#source_page=1148"
  ), collapse = "\n"),
  "1149" = paste(c(
    "sha256:421ce46a01acacaf|private:Nowak__1999/Artiodactyla/Nowak_1999_Bubalus_snapshot.csv#source_page=1149"
  ), collapse = "\n"),
  "1150" = paste(c(
    "sha256:cdca5c3558c1c631|private:Nowak__1999/Artiodactyla/Nowak_1999_Bubalus_snapshot.csv#source_page=1150"
  ), collapse = "\n"),
  "1151" = paste(c(
    "sha256:381ea9abdd550599|private:Nowak__1999/Artiodactyla/Nowak_1999_Bubalus_snapshot.csv#source_page=1151"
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

out <- file.path(item_dir, "Nowak_1999_Bubalus_snapshot.csv")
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
