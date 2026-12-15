# Nowak_1999_Daubentonia_snapshot.R
#
# Snapshot for item Nowak_1999_Daubentonia: the genus DAUBENTONIA
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 532-534
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Daubentonia_pp532-534.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: THIRTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 532:
# the order/family/genus line with the author line, and the common
# name), "taxonomy" (p. 532: the two-species lead-in, the two species
# with their distributions, and the Groves robusta paragraph),
# "description" (p. 532: the measurements and pelage paragraph),
# "plate_532" (the p. 532 photo caption), "plate_533" (the p. 533
# photo caption), "anatomy" (p. 533: the head, digits and mammae
# paragraph), "dentition" (p. 533: the teeth paragraph), "ecology"
# (p. 533: the nesting and movement paragraph, carrying the 5-ha.
# home range of two animals), "feeding" (p. 533: the Nosy Mangabe
# paragraph's first fragment, through "... powerful incisors and
# inserts its" at the foot of the page), "plate_534" (the p. 534
# photo caption, printed between the fragments and identical in
# wording to the p. 532 caption), "feeding_534" (p. 534: the
# paragraph's continuation, from "third finger to crush and extract
# the larvae ..." through the Winn coconut sentence),
# "reproduction" (p. 534: the social, home-range and breeding
# paragraph, carrying the Petter and Petter and Sterling home ranges
# and the estrus, litter, gestation, birth-weight, weaning and
# longevity matter) and "status" (p. 534: the closing paragraph, from
# "D. robusta apparently disappeared ..." to the end of the account).
# The feeding paragraph is one printed paragraph split across the
# pp. 533-534 page turn with the plate_534 caption between its
# fragments; the fragments stand at their printed positions, so no
# token is gained or lost (the Cheirogaleus / Arctocebus
# split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("360\u2013440 mm",
#   "500\u2013600 mm", "2\u20133 kg", "10\u201315 meters",
#   "800\u20134,400 meters", "900\u20131,000 meters",
#   "1,000\u201310,000 individuals"), and the dashes stand as
#   transcribed.
# - One printed sentence is anomalous as printed and stands exactly:
#   "extracting juice and pulp with (Hladik 1979; J.-J. Petter 1977;
#   Petter and Petter 1967)" -- the clause ends at "with", before the
#   citation, with no object printed after it.
# - The account recognises two species, D. madagascariensis and
#   D. robusta; robusta is known only by subfossil remains and its
#   only size statement is "about 30 percent larger" -- no absolute
#   figure is printed for it.
# - The account begins in the right-hand column of p. 532 and ends in
#   the right-hand column of p. 534; the following genus is TARSIUS.
#   No word or number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_532,
#                 plate_533, anatomy, dentition, ecology, feeding,
#                 plate_534, feeding_534, reproduction, status
#   locator       "Nowak 1999, Daubentonia account, pp. 532-534" on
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
    "sha256:513420c3fe87fa37|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:5b7f16d29b26eaf4|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:db9458b3c23d0bce|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_532 = paste(c(
    "sha256:e122224bcaf2b12f|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=plate_532"
  ), collapse = "\n"),
  plate_533 = paste(c(
    "sha256:dbb2e8411ccf99b1|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=plate_533"
  ), collapse = "\n"),
  anatomy = paste(c(
    "sha256:50e25ff952b99aeb|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=anatomy"
  ), collapse = "\n"),
  dentition = paste(c(
    "sha256:6fb4ecb4f7073701|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=dentition"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:bda2e7edc19bbba1|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  feeding = paste(c(
    "sha256:33c511163fd6453c|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=feeding"
  ), collapse = "\n"),
  plate_534 = paste(c(
    "sha256:e122224bcaf2b12f|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=plate_534"
  ), collapse = "\n"),
  feeding_534 = paste(c(
    "sha256:e57eeb3370c8adc4|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=feeding_534"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:ad41da9d07a02ba7|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:a8ffdcf9a5e7abfc|private:Nowak__1999/Primates/Nowak_1999_Daubentonia_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Daubentonia account, pp. 532-534",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Daubentonia_snapshot.csv")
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
