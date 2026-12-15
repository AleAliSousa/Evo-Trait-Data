# Nowak_1999_Cynocephalus_snapshot.R
#
# Snapshot for item Nowak_1999_Cynocephalus: the genus CYNOCEPHALUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 250-252
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer splits the "rn" glyph pair and is not trusted for
# names or figures. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the block. The account is
# a single genus account with no species sub-accounts; the two species
# are listed at the start and discussed in the running text. It begins
# on p. 250 and ends at the foot of p. 252, before the genus Eidolon
# (Chiroptera, p. 260). p. 251 is a photo plate with no body text; its
# caption is transcribed here for completeness and no statements are
# extracted from it. One sentence spans the plate: "Each glide may"
# (end of p. 250) continues "cover 100 meters or more." (p. 252); each
# page keeps its own fragment verbatim. The genus authority is kept as
# printed ("Boddaert, 1768").
#
# Two spellings are kept exactly as printed: "transfered" (one "r",
# p. 250) and "less that" for "than" (p. 252). The young length
# "223-54 mm" (p. 252) is kept exactly as printed; it is an evident
# misprint and the reader stores it with NA numeric bounds.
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
  "250" = paste(c(
    "sha256:2a2e0159d498d42c|private:Nowak__1999/Dermoptera/Nowak_1999_Cynocephalus_snapshot.csv#source_page=250"
  ), collapse = "\n"),
  "251" = paste(c(
    "sha256:d8fc8ccfd901a96b|private:Nowak__1999/Dermoptera/Nowak_1999_Cynocephalus_snapshot.csv#source_page=251"
  ), collapse = "\n"),
  "252" = paste(c(
    "sha256:48bffe46874d8366|private:Nowak__1999/Dermoptera/Nowak_1999_Cynocephalus_snapshot.csv#source_page=252"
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

out <- file.path(item_dir, "Nowak_1999_Cynocephalus_snapshot.csv")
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
