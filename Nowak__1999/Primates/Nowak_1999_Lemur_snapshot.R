# Nowak_1999_Lemur_snapshot.R
#
# Snapshot for item Nowak_1999_Lemur: the genus LEMUR account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 513-514 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Lemur_pp513-514.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWELVE section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 513: the order/family/genus line with the author line, and the
# common name), "taxonomy" (p. 513: the single-species paragraph),
# "description" (p. 513: the measurements paragraph), "anatomy"
# (p. 513: the glands and karyotype paragraph), "ecology" (p. 513:
# the activity paragraph, ending mid-sentence at the page turn --
# "... may be moderately"), "plate_514" (the p. 514 photo caption,
# printed between the fragments of the split sentence), "ecology_514"
# (p. 514: the split sentence's completion and the diet sentence),
# "density_home_range" (p. 514: the densities and home ranges
# paragraph), "social" (p. 514: the group sizes and troop
# organisation paragraph), "territory" (p. 514: the territories and
# vocalizations paragraph), "reproduction" (p. 514: the long
# reproduction paragraph) and "status" (p. 514: the closing
# paragraph). The captions stand at their printed positions, so no
# token is gained or lost (the Arctocebus / Indri split-sentence
# precedents). A small "LEMUR" label inside the p. 514 photograph is
# part of the photograph itself, not a printed caption, and is not a
# block.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("385\u2013455 mm", "560\u2013624 mm", "2.3\u20133.5 kg",
#   "900\u20131,000 meters", "6.0\u20138.8 ha.", "6\u201335 ha.",
#   "12\u201324", "3\u20135 years", "50\u201380 grams",
#   "10,000\u2013100,000 individuals"), and the dashes stand as
#   transcribed.
# - "ha." is printed with a full stop after "ha" in "6.0\u20138.8
#   ha.", "6 ha. and 8.1 ha." and "6\u201335 ha.", and the full
#   stops stand.
# - The status paragraph's habitat phrase stands with its closed em
#   dashes ("preferred habitats\u2014gallery forests along rivers
#   and Euphorbia bush\u2014are disappearing"), and the social
#   paragraph's "central male" stands with the straight quotation
#   marks of the transcription.
# - The account runs from p. 513 to p. 514; the following genus is
#   VARECIA, whose account begins on p. 515. No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, anatomy, ecology,
#                 plate_514, ecology_514, density_home_range,
#                 social, territory, reproduction, status
#   locator       "Nowak 1999, Lemur account, pp. 513-514" on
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
    "sha256:eecb6375df589004|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:8c8c6c78925dd483|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:44420a5c6d5c9cbe|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=description"
  ), collapse = "\n"),
  anatomy = paste(c(
    "sha256:4cc7dd0030e35e50|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=anatomy"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:a82da2e0e12ca4b7|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_514 = paste(c(
    "sha256:079f3471e5b26773|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=plate_514"
  ), collapse = "\n"),
  ecology_514 = paste(c(
    "sha256:e9e07c95afcc4ef6|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=ecology_514"
  ), collapse = "\n"),
  density_home_range = paste(c(
    "sha256:25e854d2e0647f2e|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=density_home_range"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:9791b9b3396abfc9|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=social"
  ), collapse = "\n"),
  territory = paste(c(
    "sha256:5924720ca7e140e5|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=territory"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:5c7d5ba1ab0b3bf9|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:fc774f2bdda85665|private:Nowak__1999/Primates/Nowak_1999_Lemur_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Lemur account, pp. 513-514",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Lemur_snapshot.csv")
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
