# Nowak_1999_Galagoides_snapshot.R
#
# Snapshot for item Nowak_1999_Galagoides: the genus GALAGOIDES account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 503-505 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Galagoides_pp503-505.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 503: the order/family line,
# the genus heading, the common name, the two-subgenus / four-species
# list, and the systematics paragraph, which breaks off mid-sentence
# at the foot of p. 503 with "included G. alleni in"), "plate_504"
# (the p. 504 photo caption), "description" (p. 504: the systematics
# continuation, the measurements paragraph, the resemblance
# paragraph, and the ecology paragraph, which breaks off at the foot
# of p. 504 mid-sentence with "the peak"), "plate_505" (the p. 505
# photo caption), "reproduction" (p. 505: the ecology paragraph's
# continuation -- the zanzibaricus birth seasons, gestation, litter,
# first breeding and the San Antonio Zoo longevity record -- and the
# additional-information paragraph with the alleni and demidoff
# reproduction figures, the joint weaning and maturity sentence, and
# the wild alleni longevity) and "status" (p. 505: the closing IUCN /
# CITES sentences of that paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("155\u2013240 mm", "50\u2013117/sq km"), and the en dashes stand
#   as printed; the species list's em dashes likewise.
# - Three figures stand in the compressed style this account also
#   uses unambiguously for the demidoff gestation ("111\u201314
#   days"): the thomasi head-body length "123\u201366 mm", the
#   zanzibaricus head-body length "120\u201390 mm" and the
#   zanzibaricus density "170\u201380/sq km". All stand as printed
#   in the snapshot; see the reader for how they are carried.
# - The printed misprint "rufus" (for rufous) in the demidoff
#   description stands as printed.
# - Two sentences break across page turns: the systematics paragraph
#   across pp. 503-504 (the plate caption between its fragments) and
#   the ecology paragraph across pp. 504-505 (the second plate
#   caption between its fragments); the fragments stand in their own
#   blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_504, description, plate_505,
#                 reproduction, status
#   locator       "Nowak 1999, Galagoides account, pp. 503-505" on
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
    "sha256:07364e7bb085ec75|private:Nowak__1999/Primates/Nowak_1999_Galagoides_snapshot.csv#section=heading"
  ), collapse = "\n"),
  plate_504 = paste(c(
    "sha256:b572407f80065568|private:Nowak__1999/Primates/Nowak_1999_Galagoides_snapshot.csv#section=plate_504"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:1e202e8e55a805fb|private:Nowak__1999/Primates/Nowak_1999_Galagoides_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_505 = paste(c(
    "sha256:12851974230e8ad7|private:Nowak__1999/Primates/Nowak_1999_Galagoides_snapshot.csv#section=plate_505"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:7f979cec248fd1c7|private:Nowak__1999/Primates/Nowak_1999_Galagoides_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:481bfcbd7ddff236|private:Nowak__1999/Primates/Nowak_1999_Galagoides_snapshot.csv#section=status"
  ), collapse = "\n")
)
frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Galagoides account, pp. 503-505",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Galagoides_snapshot.csv")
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
