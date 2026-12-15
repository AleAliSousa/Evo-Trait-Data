# Nowak_1999_Pseudochirulus_snapshot.R
#
# Snapshot for item Nowak_1999_Pseudochirulus: the genus PSEUDOCHIRULUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 132-133
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The account is the first genus account of the
# family Pseudocheiridae: it follows the Burramyidae account (Burramys,
# p. 131) and the Pseudocheiridae family introduction (pp. 131-132),
# and Pseudocheirus begins mid-p. 133 after it. A photograph stands on
# each page (p. 132: Pseudochirulus forbesi; p. 133: Pseudochirulus
# mayeri); the captions are transcribed here at the end of their page
# blocks for completeness and no statements are extracted from them.
#
# PAGE BREAK: the transcription does not mark where p. 132 ends and
# p. 133 begins. The break is placed here at the paragraph boundary
# before the final (natural history) paragraph, so the heading,
# species list, taxonomic discussion and morphology stand on p. 132
# and the natural history paragraph on p. 133; the human visual check
# should confirm the break against the printed pages. The genus
# authority is kept as printed ("Matschie, 1915").
#
# The printed species list gives NO author or year for any species --
# only the name and distribution, as transcribed.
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
  "132" = paste(c(
    "sha256:7389fa91307cd849|private:Nowak__1999/Diprotodontia/Nowak_1999_Pseudochirulus_snapshot.csv#source_page=132"
  ), collapse = "\n"),
  "133" = paste(c(
    "sha256:8f92af79fbbbe38a|private:Nowak__1999/Diprotodontia/Nowak_1999_Pseudochirulus_snapshot.csv#source_page=133"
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

out <- file.path(item_dir, "Nowak_1999_Pseudochirulus_snapshot.csv")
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
