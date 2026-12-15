# Nowak_1999_Perodicticus_snapshot.R
#
# Snapshot for item Nowak_1999_Perodicticus: the genus PERODICTICUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World,
# 6th edition, Johns Hopkins University Press, printed pp. 498-500
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Perodicticus_pp498-500.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 498: the
# order/family/genus line with the author, the common name, and the
# opening paragraph -- the single species, the measurements and the
# description, ending mid-sentence at the page turn with "in tactile
# stimulation rather"), "plate_499" (p. 499: the photo caption at the
# top of the page), "nuchal" (p. 499: the continuation and close of the
# description -- the scapular-shield discussion), "ecology" (p. 499:
# the paragraph opening with the account's framing sentence, "The
# remainder of this account, except as noted, is taken from
# Charles-Dominique (1977)", and the habitat and diet matter),
# "plate_499_hand" (p. 499: the hand-and-foot photo caption, which
# interrupts the remainder paragraph in the printed column layout and
# stands here as delivered, after that paragraph), "gabon" (p. 499:
# the Gabon studies paragraph -- the densities, the sex-specific home
# ranges, the territoriality and the vocalisations), "reproduction"
# (p. 499: the estrous cycle, estrus and gestation sentence, and the
# Gabon births sentence, which breaks off mid-word at the page turn
# with "from Au-") and "reproduction_500" (p. 500: the continuation --
# the weaning, the birth weight, the litter, the growth and maturity
# milestones, the dispersal ages and the longevity, closing with the
# CITES line).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("305\u201390 mm",
#   "37\u2013100 mm", "850\u20131,600 grams", "8\u201310/sq km",
#   "6\u20139 ha.", "180\u2013205 days", "30\u201352 grams"), and the
#   dashes stand as transcribed; the head-body length stands in its
#   compressed printed form "305\u201390 mm" (see the reader for its
#   expansion to 305-390).
# - One break crosses the pp. 499-500 turn: the Gabon births sentence
#   breaks mid-word ("In Gabon all births occurred from Au-" /
#   "gust to January ..."). The fragments stand in their own blocks
#   at their printed positions.
# - The account that follows on p. 500 is EUOTICUS; no part of it
#   stands here.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_499, nuchal, ecology, plate_499_hand,
#                 gabon, reproduction, reproduction_500
#   locator       "Nowak 1999, Perodicticus account, pp. 498-500" on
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
    "sha256:9289805aa0d958d5|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  plate_499 = paste(c(
    "sha256:24ffb526a98adc5e|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=plate_499"
  ), collapse = "\n"),
  nuchal = paste(c(
    "sha256:ff9c42cdcd100e53|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=nuchal"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:5b898ec470260e8e|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_499_hand = paste(c(
    "sha256:f09cee69b1534df6|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=plate_499_hand"
  ), collapse = "\n"),
  gabon = paste(c(
    "sha256:3b98de4a08587811|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=gabon"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:55f3fc13073cb1d9|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  reproduction_500 = paste(c(
    "sha256:db8c252c7e9787a9|private:Nowak__1999/Primates/Nowak_1999_Perodicticus_snapshot.csv#section=reproduction_500"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Perodicticus account, pp. 498-500",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Perodicticus_snapshot.csv")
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
