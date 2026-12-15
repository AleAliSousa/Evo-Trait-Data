# Nowak_1999_Nasalis_snapshot.R
#
# Snapshot for item Nowak_1999_Nasalis: the genus NASALIS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 595-596 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Nasalis_pp595-596.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FOURTEEN section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 595: the order/family/genus line with the author line, and the
# common name), "taxonomy" (p. 595: the single-species paragraph),
# "description" (p. 595: the measurements paragraph), "ecology"
# (p. 595: the habitat, activity and diet paragraph),
# "density_home_range" (p. 595: the Kern densities and home ranges,
# the Kawabe and Mano troops and the Macdonald group sizes),
# "social" (p. 595: the calls and the Bennett and Sebastian harems
# paragraph, ending mid-sentence at the page turn -- "... a single
# adult male"), "plate_595" (the p. 595 photo caption, printed
# between the fragments of the split sentence), "plate_596" (the
# p. 596 photo caption, printed at the head of p. 596 before the
# split sentence's completion), "social_596" (p. 596: the split
# sentence's completion and the female-transfer sentences),
# "yeager" (p. 596: the Yeager averages paragraph),
# "social_organization" (p. 596: the bands and one-male groups
# paragraph), "reproduction" (p. 596: the breeding-season,
# gestation and weaning sentences), "captivity" (p. 596: the
# captive-keeping paragraph with the Jones longevity record) and
# "status" (p. 596: the closing paragraph). The captions stand at
# their printed positions, so no token is gained or lost (the
# Arctocebus / Indri / Lemur split-sentence precedents).
#
# Printed forms kept exactly as printed:
# - Ranges in this account stand in the transcription with HYPHENS,
#   as printed ("660-762 mm", "533-609 mm", "16.0-22.5 kg",
#   "7-11 kg", "559-762 mm", "12-27", "11-32", "2-63", "6-16",
#   "2-7", "3-23", "1-9"), and the hyphens stand as transcribed --
#   unlike the en dashes of some neighbouring accounts.
# - The quotation marks are the straight marks of the transcription
#   ("honk", "kee-honk", "bands", "all-male", "one-male").
# - The account runs from p. 595 to p. 596; the following genus is
#   SIMIAS, whose account begins on p. 596. No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 density_home_range, social, plate_595, plate_596,
#                 social_596, yeager, social_organization,
#                 reproduction, captivity, status
#   locator       "Nowak 1999, Nasalis account, pp. 595-596" on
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
    "sha256:1e228ae77d44a8b8|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:e4b37aaad12c53b6|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:38935fc8f25a3034|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:1ee258e7a9b33604|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  density_home_range = paste(c(
    "sha256:f1328b407907771c|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=density_home_range"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:1e8d2f32dc0d6104|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=social"
  ), collapse = "\n"),
  plate_595 = paste(c(
    "sha256:edf96b08f58d503a|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=plate_595"
  ), collapse = "\n"),
  plate_596 = paste(c(
    "sha256:1c80ff756bde8035|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=plate_596"
  ), collapse = "\n"),
  social_596 = paste(c(
    "sha256:fee576723a92d8e9|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=social_596"
  ), collapse = "\n"),
  yeager = paste(c(
    "sha256:504a00ad400ea8ab|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=yeager"
  ), collapse = "\n"),
  social_organization = paste(c(
    "sha256:51339d787f75a5c3|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=social_organization"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:f6d0d2361875d2b4|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  captivity = paste(c(
    "sha256:a99c8012f4b1b7b0|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=captivity"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:488a98cd071be369|private:Nowak__1999/Primates/Nowak_1999_Nasalis_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Nasalis account, pp. 595-596",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Nasalis_snapshot.csv")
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
