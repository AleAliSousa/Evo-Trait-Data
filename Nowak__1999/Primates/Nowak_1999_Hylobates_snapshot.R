# Nowak_1999_Hylobates_snapshot.R
#
# Snapshot for item Nowak_1999_Hylobates: the genus HYLOBATES account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 608-613 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hylobates_pp608-613.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure -- "heading" (the order/family line, the genus heading,
# the common name, and the 11-species list in the four printed
# subgenera, all p. 608), "systematics" (p. 608: the three-genera
# paragraph, the allopatry paragraph, and the interbreeding
# paragraph), "description" (p. 608: the syndactylus and pooled
# other-species measurements with the diagnostic-features paragraph,
# the Prouty et al. subgenus characterisation, the Pongidae comparison,
# and the brachiation paragraph), "plate_609", "plate_610" and
# "plate_611" (the three plate captions at their printed positions),
# "ecology" (p. 611: the habitat paragraph, the social-structure
# paragraph, the group-density paragraph, the syndactylus groups
# paragraph, the day-range and diet paragraph, and the calls
# paragraph), "plate_612" (the siamang plate caption) and "status"
# (pp. 612-613: the census and conservation paragraph, split across
# the pp. 612-613 page turn mid-sentence, the two fragments standing
# as separate lines at their printed positions).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("750\u2013900 mm", "440\u2013635 mm", "0.7 to 6.5 groups per sq km"), and the
#   en dashes stand as printed; comma thousands separators
#   ("228,000", "3,950,000") likewise.
# - Five spots in the p. 608 diagnostic-features paragraph were
#   unreadable in the page image and stand as "[illegible]" (colour
#   words only; no number is affected): one in the agilis features,
#   one in the lar features, and three in the leucogenys sentence.
#   They stand as transcribed and are not guessed at.
# - This account has NO reproduction paragraph: it prints no
#   gestation, litter-size, weaning, maturity or longevity figure
#   anywhere. Nothing of the kind stands in the blocks, and the
#   reader extracts none.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, systematics, description, plate_609,
#                 plate_610, plate_611, ecology, plate_612, status
#   locator       "Nowak 1999, Hylobates account, pp. 608-613" on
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
    "sha256:100ab71809330752|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=heading"
  ), collapse = "\n"),
  systematics = paste(c(
    "sha256:5633ff8470fe3564|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=systematics"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:5c70f9bcd5ca0516|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_609 = paste(c(
    "sha256:c223f71447057f67|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=plate_609"
  ), collapse = "\n"),
  plate_610 = paste(c(
    "sha256:b0ae9076dd9a5b7c|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=plate_610"
  ), collapse = "\n"),
  plate_611 = paste(c(
    "sha256:5e3ae80956c7d4f3|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=plate_611"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:8d83a06d50b104fb|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_612 = paste(c(
    "sha256:82facb9b8a5ebe85|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=plate_612"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:4153ac6149058501|private:Nowak__1999/Primates/Nowak_1999_Hylobates_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hylobates account, pp. 608-613",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hylobates_snapshot.csv")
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
