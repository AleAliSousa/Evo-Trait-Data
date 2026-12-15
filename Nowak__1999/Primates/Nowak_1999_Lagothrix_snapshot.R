# Nowak_1999_Lagothrix_snapshot.R
#
# Snapshot for item Nowak_1999_Lagothrix: the genus LAGOTHRIX account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 538-540 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Lagothrix_pp538-540.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 538: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 538: the two-species paragraph, with the printed note
# that the first species' name is sometimes spelled L. lagothricha),
# "description" (p. 538: the measurements paragraph, ending mid-word at
# the page turn, "In some individu-"), "plate_539" (p. 539: the woolly
# monkey photo caption, printed between the two fragments of the
# measurements paragraph), "description_539" (p. 539: the continuation
# of the pelage paragraph, "als the color of the head ...", and the
# anatomy paragraph), "ecology" (p. 539: the habitat, diet, density,
# home range and group size paragraph), "reproduction" (p. 539: the
# breeding paragraph -- the estrous cycle, the estrus, the gestation,
# the litter, the birth weight, the lactation and the maturity ages --
# and the Jones longevity record) and "status" (pp. 539-540: the
# flavicauda classification sentence on p. 539 and the closing status
# paragraph at the top of p. 540).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("508\u2013686 mm",
#   "12\u201346/sq km"), and the dashes stand as transcribed.
# - The measurements paragraph is split by the page turn in mid-word
#   ("In some individu-" / "als the color of the head ..."), with the
#   p. 539 photo caption between the fragments; both fragments and the
#   caption stand at their printed positions.
# - The account notes that the first species' name "sometimes is
#   spelled L. lagothricha"; the spelling stands as printed in the
#   taxonomy block and is recorded in the species key, not harmonised.
# - The Brachyteles plate and caption at the top of p. 538 belong to
#   the preceding account and are NOT part of this snapshot.
# - The account begins on p. 538 and concludes in the left-hand column
#   at the top of p. 540; the following genus is ATELES. No word or
#   number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_539,
#                 description_539, ecology, reproduction, status
#   locator       "Nowak 1999, Lagothrix account, pp. 538-540" on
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
    "sha256:313d3aad5e3e1ca6|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:4d710ff49502bbe8|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:d849a382b0209b95|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_539 = paste(c(
    "sha256:1934bfab5f689ba7|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=plate_539"
  ), collapse = "\n"),
  description_539 = paste(c(
    "sha256:be1ca828d1bfe9c3|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=description_539"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:4e9e5df46b061d19|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:31ab8817340299f6|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:cfc93f094b96ec06|private:Nowak__1999/Primates/Nowak_1999_Lagothrix_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Lagothrix account, pp. 538-540",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Lagothrix_snapshot.csv")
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
