# Nowak_1999_Colobus_snapshot.R
#
# Snapshot for item Nowak_1999_Colobus: the genus COLOBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 604-606 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Colobus_pp604-606.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber, except the word split across the pp. 604-605
# page turn (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own paragraph structure and printed positions -- "heading" (the
# order/family line, the genus heading, the common name, the
# five-species list and the systematics paragraph, all p. 604),
# "description_604" (p. 604: the measurements and pelage paragraph,
# ending mid-word at the foot of p. 604 with "a con-"), "plate_604"
# (the p. 604 photo caption), "plate_605" (the p. 605 photo caption),
# "description" (p. 605: the continuation "spicuous white mantle ..."
# and the anatomy paragraph), "ecology" (p. 605: the habitat, diet and
# density paragraph; the Oates 1994 social-groups and home-range
# paragraph; the guereza groups paragraph closing with the McKey and
# Waterman satanas sentences), "reproduction" (p. 605: the
# reproduction paragraph, ending mid-sentence with "C. Hill (1975)
# reported that a specimen of C. polykomos died after"),
# "reproduction_606" (p. 606: the completion "spending 23 years and
# 6 months ...") and "status" (p. 606: the closing status paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("450\u2013720 mm",
#   "520\u20131,000 mm", "100\u2013500/sq km"), and the en dashes stand
#   as printed; comma thousands separators ("1,000 mm", "3,300
#   meters") likewise.
# - The pelage paragraph breaks across the pp. 604-605 page turn
#   mid-word ("a con-" / "spicuous"), with the two photo captions at
#   their printed positions around the fragments; the fragments stand
#   in their own blocks.
# - The C. Hill (1975) longevity sentence breaks across the
#   pp. 605-606 page turn mid-sentence ("died after" / "spending
#   23 years and 6 months ..."); both fragments stand in their own
#   blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description_604, plate_604, plate_605,
#                 description, ecology, reproduction,
#                 reproduction_606, status
#   locator       "Nowak 1999, Colobus account, pp. 604-606" on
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
    "sha256:48fe5d26c732f755|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description_604 = paste(c(
    "sha256:1a0b928ff577c922|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=description_604"
  ), collapse = "\n"),
  plate_604 = paste(c(
    "sha256:3f01fba867f84bb2|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=plate_604"
  ), collapse = "\n"),
  plate_605 = paste(c(
    "sha256:0542fec59c2a15dd|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=plate_605"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:e90b710e09a3627c|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:409e10c6d10264e1|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:13d8e3f9df91d6df|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  reproduction_606 = paste(c(
    "sha256:70cff6f4befecf91|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=reproduction_606"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:b15b45625d12c0df|private:Nowak__1999/Primates/Nowak_1999_Colobus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Colobus account, pp. 604-606",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Colobus_snapshot.csv")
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
