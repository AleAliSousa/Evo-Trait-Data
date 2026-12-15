# Nowak_1999_Callicebus_snapshot.R
#
# Snapshot for item Nowak_1999_Callicebus: the genus CALLICEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 549-551 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Callicebus_pp549-551.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 549: the
# order/family/genus line and author line, and the common name),
# "taxonomy_549" (p. 549: the thirteen-species head line and the list
# through C. personatus), "taxonomy_550" (p. 550: the list's last entry,
# C. torquatus, and the Hershkovitz (1963c) three-species paragraph),
# "description" (p. 550: the measurements, weights and diagnostic
# paragraph), "plate_550" (the p. 550 photo caption), "ecology" (p. 550:
# the arboreal-habits paragraph and the first fragment of the
# daily-rhythm paragraph), "ecology_551" (p. 551: that paragraph's
# continuation -- the diet and the captive C. personatus), "ranges"
# (p. 551: the densities, daily movement and home-range paragraph),
# "reproduction" (p. 551: the groups paragraph, with the litter size,
# the birth weight, the Hayssen set and the Jones longevity) and
# "status" (p. 551: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("230\u2013460 mm",
#   "260\u2013560 mm", "510\u2013730 grams", "2\u201331/sq km",
#   "315\u2013570 meters", "5\u20136 months", "12\u201316 weeks"), and
#   the dashes stand as transcribed.
# - "Solimoes" stands without the tilde, as printed (the page image
#   shows no diacritic on the "o"), while "Tapaj\u00f3s", "Pur\u00fas",
#   "Esp\u00edrito" and "S\u00e3o" keep their printed accents.
# - Two breaks cross page turns, and the fragments stand in their own
#   blocks at their printed positions (the Avahi page-turn precedent):
#   the species list breaks between C. personatus (foot of p. 549) and
#   C. torquatus (head of p. 550), and the daily-rhythm paragraph
#   breaks mid-word across the pp. 550-551 turn, hyphenated in print
#   ("... in the early morn-" / "ing, a major resting period ...").
#   The hyphen stands as printed; the joined word is "morning".
# - The account starts at the foot of p. 549 and ends in the left-hand
#   column of p. 551; the following genus is AOTUS. No word or number
#   in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy_549, taxonomy_550, description,
#                 plate_550, ecology, ecology_551, ranges, reproduction,
#                 status
#   locator       "Nowak 1999, Callicebus account, pp. 549-551" on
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
    "sha256:2e61a3888660ff31|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy_549 = paste(c(
    "sha256:3be1088599d9f44d|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=taxonomy_549"
  ), collapse = "\n"),
  taxonomy_550 = paste(c(
    "sha256:4ef5a7b60b348e4e|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=taxonomy_550"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:fe70ebba27d591df|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_550 = paste(c(
    "sha256:8ca4437047e14e0f|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=plate_550"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:03722296c03e7963|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  ecology_551 = paste(c(
    "sha256:96089249ac47a7f2|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=ecology_551"
  ), collapse = "\n"),
  ranges = paste(c(
    "sha256:e4bd99f9377a3a28|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=ranges"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:882a746a8caa7296|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:c814c5abf3ee5685|private:Nowak__1999/Primates/Nowak_1999_Callicebus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Callicebus account, pp. 549-551",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Callicebus_snapshot.csv")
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
