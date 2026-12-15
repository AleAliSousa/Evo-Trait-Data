# Nowak_1999_Theropithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Theropithecus: the genus
# THEROPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 593-594 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Theropithecus_pp593-594.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWELVE section blocks following the
# account's own structure and printed positions -- "heading" (p. 593:
# the order/family/genus line with the author line and the common
# name), "taxonomy" (p. 593: the single-living-species paragraph),
# "description" (p. 593: the measurements and morphology paragraph),
# "skeleton" (p. 593: the Jablonski skeletal-characters paragraph),
# "ecology" (p. 593: the gorge habitat, activity and diet paragraph,
# ending mid-sentence at the page turn with "Small groups may
# average as"), "plate_593" (the p. 593 photo caption, printed at
# the foot of p. 593 between the ecology fragments), "plate_594"
# (the p. 594 photo caption, printed at the top of p. 594 before
# the text resumes), "ecology_594" (p. 594: the continuation,
# "little as 600 meters a day, ...", with the Dunbar densities),
# "social" (p. 594: the bands, home range and social-units
# paragraph), "males" (p. 594: the role-of-the-males paragraph),
# "reproduction" (p. 594: the birth peaks, Dunbar and Dunbar
# interbirth interval, Hayssen estrous / estrus / lactation figures,
# Mallinson gestations, adulthood ages and the Jones longevity
# paragraph) and "status" (p. 594: the Dunbar population estimate
# and closing status paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("500\u2013725 mm", "1.5\u20132.0 sq km"), and the dashes stand
#   as transcribed.
# - The ecology paragraph breaks across the pp. 593-594 page turn
#   mid-sentence ("Small groups may average as" / "little as 600
#   meters a day, ..."); the two photo captions stand between and
#   around the fragments at their printed positions (foot of
#   p. 593; top of p. 594). The fragments stand in their own blocks
#   at their printed positions.
# - The gestation stands as three printed values, "147, 171, and
#   192 days"; see the reader for how they are carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, skeleton, ecology,
#                 plate_593, plate_594, ecology_594, social, males,
#                 reproduction, status
#   locator       "Nowak 1999, Theropithecus account, pp. 593-594" on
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
    "sha256:ccd94e9c633b4600|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:10e04122ea6e51fa|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:9ae95907c9bbbbaa|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  skeleton = paste(c(
    "sha256:023cedb480e8d0e4|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=skeleton"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:ce7dd0ef4d6a6664|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_593 = paste(c(
    "sha256:f35291815892073d|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=plate_593"
  ), collapse = "\n"),
  plate_594 = paste(c(
    "sha256:7253ce60e12022be|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=plate_594"
  ), collapse = "\n"),
  ecology_594 = paste(c(
    "sha256:bd105c34a574cefb|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=ecology_594"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:084bf62adc652228|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=social"
  ), collapse = "\n"),
  males = paste(c(
    "sha256:5e6798fa3d1eea00|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=males"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:0e91c6ce9c1db1ff|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:ddf5695d14dfebeb|private:Nowak__1999/Primates/Nowak_1999_Theropithecus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Theropithecus account, pp. 593-594",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Theropithecus_snapshot.csv")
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
