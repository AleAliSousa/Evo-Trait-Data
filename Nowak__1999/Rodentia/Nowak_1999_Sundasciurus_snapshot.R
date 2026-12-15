# Nowak_1999_Sundasciurus_snapshot.R
#
# Snapshot for item Nowak_1999_Sundasciurus: the genus SUNDASCIURUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 1286-1287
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
# begins mid-page p. 1286, after the Rubrisciurus account, and ends in
# the upper part of p. 1287, before the Genus TAMIOPS heading. p. 1286
# carries a photo plate headed "SUNDASCIURUS"; its caption is
# transcribed here at the end of the p. 1286 block for completeness and
# no statements are extracted from it.
#
# PAGE BREAK: the transcription does not mark where p. 1286 ends and
# p. 1287 begins. The break is placed here at the paragraph boundary
# before the final paragraph (habitat, group sizes, litter sizes,
# conservation), which is consistent with the account ending in the
# upper part of p. 1287; the human visual check should confirm the
# break against the printed pages. The genus authority is kept as
# printed ("Moore, 1958"), as are the two subgenus headings.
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
  "1286" = paste(c(
    "sha256:0f3e0ce04f2157fe|private:Nowak__1999/Rodentia/Nowak_1999_Sundasciurus_snapshot.csv#source_page=1286"
  ), collapse = "\n"),
  "1287" = paste(c(
    "sha256:d4f4c6a01d087e26|private:Nowak__1999/Rodentia/Nowak_1999_Sundasciurus_snapshot.csv#source_page=1287"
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

out <- file.path(item_dir, "Nowak_1999_Sundasciurus_snapshot.csv")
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
