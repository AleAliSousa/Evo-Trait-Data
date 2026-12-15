# Nowak_1999_Ptilocercus_snapshot.R
#
# Snapshot for item Nowak_1999_Ptilocercus: the genus PTILOCERCUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 248-249
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The account begins in the right-hand column of
# p. 248, after the Urogale account, and ends on p. 249 ("The genus is
# on appendix 2 of the CITES."); it is the last Scandentia genus in
# the volume (Order DERMOPTERA begins on p. 250). A photograph of the
# genus stands at the top of p. 249; its caption is transcribed here
# at the head of the p. 249 block, its printed position, and no
# statements are extracted from it.
#
# PAGE BREAK: the transcription does not mark where p. 248 ends and
# p. 249 begins within the account. The break is placed here at the
# paragraph boundary before the final paragraph (habitat, group size,
# longevity), which is consistent with the account ending on p. 249;
# the human visual check should confirm the break against the printed
# pages.
#
# The account prints NO species list and NO species author/year: it
# states only "The single species, P. lowii, ...".
#
# Printed anomaly kept exactly as printed: the tail length reads
# "130-90 mm" -- a descending range as printed, re-checked at maximum
# magnification; presumably a misprint for 130-190 mm (the tail is
# described in the account as the quill-like plume, longer than the
# head and body). The figure is NOT corrected here.
#
# Ranges in this account are hyphenated in the transcription
# (100-140, 130-90, 25-60, 12-20) and are kept so.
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
  "248" = paste(c(
    "sha256:159f6b9ddd80dc8a|private:Nowak__1999/Scandentia/Nowak_1999_Ptilocercus_snapshot.csv#source_page=248"
  ), collapse = "\n"),
  "249" = paste(c(
    "sha256:c968e2091c43228d|private:Nowak__1999/Scandentia/Nowak_1999_Ptilocercus_snapshot.csv#source_page=249"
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

out <- file.path(item_dir, "Nowak_1999_Ptilocercus_snapshot.csv")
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
