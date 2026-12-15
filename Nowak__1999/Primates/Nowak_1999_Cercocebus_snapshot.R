# Nowak_1999_Cercocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Cercocebus: the genus CERCOCEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 577-579 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cercocebus_pp577-579.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 577: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 577: the three-species paragraph and the
# Dandelot/Groves/atys paragraph), "description" (p. 577: the
# measurements and colour paragraph), "morphology" (p. 577: the
# comparison-with-guenons paragraph), "ecology_577" (p. 577: the
# torquatus habitat paragraph of Lee, Thornback, and Bennett 1988 and
# Jones and Sabater Pi 1968, ending mid-sentence at the page turn,
# "... to prefer the"), "ecology_578" (p. 578: the same paragraph's
# continuation, the Quris 1975 agilis matter through the presumed
# birth season), "galeritus" (p. 578: the Homewood 1975 Tana River
# paragraph), "plate_578" (the p. 578 photo caption, which covers
# Lophocebus plates as well as Cercocebus ones), "reproduction"
# (p. 579: the litter, gestation and Yerkes sentences) and "status"
# (p. 579: the conservation matter, from "All species of mangabeys
# are losing forest habitat ..." to the end of the account). The
# p. 579 reproduction and status matter is one printed paragraph; it
# stands in two blocks split at a sentence boundary, so no token is
# gained or lost (the Brachyteles / Cacajao closing-paragraph
# precedent). The ecology paragraph split across the pp. 577-578 page
# turn stands in two blocks split at the turn itself, mid-sentence,
# exactly as printed.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("382\u2013888 mm",
#   "434\u2013764 mm", "3\u201320 kg", "14\u201323", "8\u20139 to 17\u201318",
#   "13\u201336", "40\u201350", "December\u2013February"), and the dashes
#   stand as transcribed.
# - The genus measurements (head-body about 382-888 mm, weight about
#   3-20 kg) look unusually large for mangabeys but are what is
#   printed, checked in an enlarged crop; they stand as printed.
# - The Tana River density phrase "fewer than 1/2 ha.," stands as
#   printed (with the space after 1/2 and no second "/ha.").
# - The account begins mid-page on p. 577, after the end of the
#   ALLENOPITHECUS account (the Allen's monkey photograph at the top
#   of p. 577 belongs to that account and is not part of this one),
#   and ends mid-page on p. 579; the following genus is LOPHOCEBUS.
#   No word or number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, morphology,
#                 ecology_577, ecology_578, galeritus, plate_578,
#                 reproduction, status
#   locator       "Nowak 1999, Cercocebus account, pp. 577-579" on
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
    "sha256:849736a9c223ca24|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:ba36d12cdb38e575|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:c2a8350b359d3a84|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  morphology = paste(c(
    "sha256:5166e1100c4a6147|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=morphology"
  ), collapse = "\n"),
  ecology_577 = paste(c(
    "sha256:6e2d806c921390fc|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=ecology_577"
  ), collapse = "\n"),
  ecology_578 = paste(c(
    "sha256:3efad13da305b562|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=ecology_578"
  ), collapse = "\n"),
  galeritus = paste(c(
    "sha256:0a0547318b9ca8ef|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=galeritus"
  ), collapse = "\n"),
  plate_578 = paste(c(
    "sha256:ad2f782f0c98dd2a|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=plate_578"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:6d32d47f49d535c0|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:fca98a26566eb179|private:Nowak__1999/Primates/Nowak_1999_Cercocebus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cercocebus account, pp. 577-579",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cercocebus_snapshot.csv")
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
