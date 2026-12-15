# Nowak_1999_Galago_snapshot.R
#
# Snapshot for item Nowak_1999_Galago: the genus GALAGO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 500-502 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Galago_pp500-502.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 500: the order/family line,
# the genus heading, the author line, the common name, the 3-species
# list, and the systematics paragraph), "description" (p. 500: the
# measurements and form paragraph, and the habitat and behaviour
# paragraph), "plate_501" (the p. 501 plate caption), "ecology"
# (p. 501: the population-density, group and home-range paragraph, and
# the vocalizations paragraph), "reproduction" (pp. 501-502: the
# reproduction paragraph, which the p. 501-foot photo caption
# interrupts mid-sentence at the page turn -- the caption stands at
# its printed position between the two fragments) and "status"
# (p. 502: the closing conservation paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("88\u2013210 mm",
#   "1.5\u201322.9 ha.", "95\u2013200/sq km"), and the en dashes stand as
#   printed.
# - The gestation period is printed in DESCENDING order,
#   "120\u201342 days"; it stands as printed and is never reordered or
#   corrected (see the reader).
# - The reproduction paragraph breaks across the pp. 501-502 page turn
#   mid-sentence ("...and they are" / "able to catch insects at
#   4 weeks."), with the moholi plate caption printed between the
#   fragments at the foot of p. 501; the fragments and the caption
#   stand as separate lines within the reproduction block, at their
#   printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, plate_501, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Galago account, pp. 500-502" on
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
    "sha256:95fdfbe5b2320a15|private:Nowak__1999/Primates/Nowak_1999_Galago_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:c787246eb10edfc4|private:Nowak__1999/Primates/Nowak_1999_Galago_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_501 = paste(c(
    "sha256:8e9ffe0604c55682|private:Nowak__1999/Primates/Nowak_1999_Galago_snapshot.csv#section=plate_501"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:c826241cdf544c40|private:Nowak__1999/Primates/Nowak_1999_Galago_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:39be6ac3f32ffa3b|private:Nowak__1999/Primates/Nowak_1999_Galago_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:dd26a16755e16de8|private:Nowak__1999/Primates/Nowak_1999_Galago_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Galago account, pp. 500-502",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Galago_snapshot.csv")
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
