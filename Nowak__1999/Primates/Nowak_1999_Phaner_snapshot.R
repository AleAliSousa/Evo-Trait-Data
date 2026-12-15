# Nowak_1999_Phaner_snapshot.R
#
# Snapshot for item Nowak_1999_Phaner: the genus PHANER account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 510-511 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Phaner_pp510-511.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 510: the
# order/family/genus line and the common name), "taxonomy" (p. 510:
# the single-species paragraph), "description" (p. 510: the
# measurements and colour paragraph), "ecology" (p. 510: the forest
# paragraph -- habitat, resting, activity, leaping, foraging heights
# and diet), "reproduction" (p. 510: the final data paragraph -- the
# densities, the territories and vocalizations, the territory size,
# the birth timing, the single young and the longevity),
# "status_510" (p. 510: the closing paragraph's first fragment,
# ending mid-sentence at the page turn with "Of the"), "plate_511"
# (the p. 511 photo caption, printed between the fragments) and
# "status_511" (p. 511: the closing paragraph's continuation). The
# account begins in the lower part of p. 510, after the end of the
# ALLOCEBUS account, and ends on p. 511 immediately before the
# Lemuridae family heading; the HAPALEMUR account follows on p. 512.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("227\u201385 mm",
#   "285\u2013370 mm", "300\u2013500 grams", "40\u2013870/sq km",
#   "4\u20135 meters", "8\u201310 meters",
#   "1,000\u201310,000 individuals"), and the dashes stand as
#   transcribed; the head-body range stands in its compressed printed
#   form "227\u201385" (see the reader for its expansion to 227-285).
# - The territory sentence is printed "territory size averages 4 ha.
#   and that breeding occurs during the austral spring": the full
#   stop after "ha.", where a comma might be expected, stands as
#   printed.
# - The heading calls the animal the "Fork-marked Dwarf Lemur",
#   while the p. 511 photo caption calls it the "Fork-marked mouse
#   lemur"; both stand as printed.
# - One break crosses the pp. 510-511 turn: the closing paragraph
#   breaks mid-sentence ("... individuals. Of the" / "four, the
#   IUCN classifies ..."), with the p. 511 photo caption between
#   the fragments. The fragments stand in their own blocks at their
#   printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 reproduction, status_510, plate_511, status_511
#   locator       "Nowak 1999, Phaner account, pp. 510-511" on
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
    "sha256:cb8b5c6e4159411c|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:9745fd51916adbfc|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:4e6563653a8a716a|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:a41fa2e7968a175d|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:f9fc944391154cce|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status_510 = paste(c(
    "sha256:09f6dab27860783e|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=status_510"
  ), collapse = "\n"),
  plate_511 = paste(c(
    "sha256:d51a64aeaac2db44|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=plate_511"
  ), collapse = "\n"),
  status_511 = paste(c(
    "sha256:91220482fee46362|private:Nowak__1999/Primates/Nowak_1999_Phaner_snapshot.csv#section=status_511"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Phaner account, pp. 510-511",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Phaner_snapshot.csv")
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
