# Nowak_1999_Semnopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Semnopithecus: the genus
# SEMNOPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 600-602 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Semnopithecus_pp600-602.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWELVE section blocks following the
# account's own structure and printed positions -- "heading" (p. 600:
# the order/family/genus line and the common name), "taxonomy"
# (p. 600: the single-species paragraph), "description" (p. 600: the
# Brandon-Jones measurements paragraph), "habitat" (p. 600: the
# environments paragraph, ending mid-sentence at the page turn with
# "leaves"), "habitat_601" (p. 601: the diet continuation, "make up
# most of its diet, ..."), "density_home_range" (p. 601: the
# densities and home ranges paragraph), "social" (p. 601: the social
# structure paragraph), "dominance" (p. 601: the leading-male
# paragraph), "reproduction" (p. 601: the birth-season and
# reproduction paragraph, ending mid-sentence at the page turn with
# "in the Himalayas"), "plate_601" (the p. 601 photo caption,
# printed between the reproduction fragments), "reproduction_602"
# (p. 602: the continuation, opening with the litter sentence's
# citation "(Roonwal and Mohnot 1977)" and carrying the birth
# weight, weaning, adulthood and longevity) and "status" (p. 602:
# the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("410\u2013780 mm",
#   "690\u20131,080 mm", "0.05\u201313.00 sq km"), and the dashes stand
#   as transcribed.
# - Two breaks cross page turns: the habitat paragraph breaks
#   mid-sentence at the pp. 600-601 turn ("... it is almost entirely
#   a vegetarian; leaves" / "make up most of its diet, ..."), and
#   the litter sentence breaks at the pp. 601-602 turn ("... twins
#   are said to occur frequently in the Himalayas" / "(Roonwal and
#   Mohnot 1977). ..."), with the p. 601 photo caption between the
#   reproduction fragments. The fragments stand in their own blocks
#   at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, habitat, habitat_601,
#                 density_home_range, social, dominance, reproduction,
#                 plate_601, reproduction_602, status
#   locator       "Nowak 1999, Semnopithecus account, pp. 600-602" on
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
    "sha256:a98b83a9a531dd35|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:bd8e2bd821c2157a|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:fdec9e1a1f1ff24e|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  habitat = paste(c(
    "sha256:bfb5b77f699adbe2|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=habitat"
  ), collapse = "\n"),
  habitat_601 = paste(c(
    "sha256:39e99c9b7e9696ef|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=habitat_601"
  ), collapse = "\n"),
  density_home_range = paste(c(
    "sha256:94d60df0c8fcc12e|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=density_home_range"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:b8e14c1a1f0d0899|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=social"
  ), collapse = "\n"),
  dominance = paste(c(
    "sha256:75fb0fc170b80581|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=dominance"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:2d0384227e2f7603|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  plate_601 = paste(c(
    "sha256:ca4d764159bab861|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=plate_601"
  ), collapse = "\n"),
  reproduction_602 = paste(c(
    "sha256:9615fd953f010e85|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=reproduction_602"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:832721d9b9cab72e|private:Nowak__1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Semnopithecus account, pp. 600-602",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Semnopithecus_snapshot.csv")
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
