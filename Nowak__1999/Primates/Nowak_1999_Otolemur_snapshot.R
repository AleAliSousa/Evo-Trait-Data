# Nowak_1999_Otolemur_snapshot.R
#
# Snapshot for item Nowak_1999_Otolemur: the genus OTOLEMUR account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 502-503 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Otolemur_pp502-503.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber, except where a page turn or a plate
# caption splits a word or sentence (see below). Running heads are
# not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the
# account's own paragraph structure -- "heading" (p. 502: the
# order/family line, the genus heading, the common name, the
# two-species list, and the systematics paragraph), "description"
# (p. 502: the genus measurements paragraph and the paragraph
# distinguishing Otolemur from Galago), "ecology" (p. 502: the
# habitat and ranging paragraph, which breaks off mid-word at
# "and one ma-" where the plate caption interrupts), "plate_502"
# (the p. 502 photo caption), "ecology_continued" (p. 502: the
# ranging paragraph's completion -- the maternal group's home
# range and the garnettii ranging figures -- the social-structure
# paragraph, and the vocalization paragraph, which breaks off at
# the foot of p. 502 mid-sentence with "correspond to the"),
# "plate_503" (the p. 503 photo caption, which heads the page),
# "reproduction" (p. 503: the vocalization paragraph's completion,
# the source-list sentence for the natural-history information, and
# the reproduction paragraph) and "status" (p. 503: the closing
# threat / CITES paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("230\u2013465 mm", "72\u2013125/sq km"), and the en dashes
#   stand as printed.
# - Two breaks split the text and their fragments stand in their
#   own blocks at their printed positions: the ranging paragraph
#   across the p. 502 plate caption, split mid-word ("one ma-" /
#   "ternal group"), and the vocalization paragraph across the
#   pp. 502-503 page turn (the p. 503 plate caption between its
#   fragments).
# - The garnettii home-range sentence keeps its printed full stops
#   after the units ("averaged 17 ha. for males and 12 ha. for
#   females.").
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, plate_502,
#                 ecology_continued, plate_503, reproduction, status
#   locator       "Nowak 1999, Otolemur account, pp. 502-503" on
#                 every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "sha256:656a324e8572841e|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:78d8539389bc9a85|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:f558117d6249a07d|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_502 = paste(c(
    "sha256:e30a25fb661bd538|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=plate_502"
  ), collapse = "\n"),
  ecology_continued = paste(c(
    "sha256:a691acc23927ba21|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=ecology_continued"
  ), collapse = "\n"),
  plate_503 = paste(c(
    "sha256:3b2cf0c95f665df0|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=plate_503"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:83024952658da7a3|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:d577d1881d609ecd|private:Nowak__1999/Primates/Nowak_1999_Otolemur_snapshot.csv#section=status"
  ), collapse = "\n")
)
frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Otolemur account, pp. 502-503",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Otolemur_snapshot.csv")
render <- function(path) {
  con <- file(path, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  utils::write.csv(frozen_source, con, row.names = FALSE,
                   fileEncoding = "UTF-8")
  close(con)
}
if (file.exists(out)) {
  tmp <- tempfile(fileext = ".csv")
  render(tmp)
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- readBin(tmp, "raw", n = file.info(tmp)$size)
  unlink(tmp)
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  render(out)
  message("Wrote snapshot: ", out, " (", nrow(frozen_source), " sections)")
}
