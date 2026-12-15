# Nowak_1999_Ateles_snapshot.R
#
# Snapshot for item Nowak_1999_Ateles: the genus ATELES account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 540-541 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Ateles_pp540-541.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 540: the
# order/family/genus line and author line, the common name, and the
# photo caption), "taxonomy" (p. 540: the six-species list paragraph,
# the printed species list, and the paragraph on the single-species
# arrangement and the Cuban form), "description" (p. 540: the
# measurements paragraph and the pelage paragraph), "ecology"
# (p. 541: the diet paragraph, the agility paragraph, and the
# population density and home range paragraph), "social" (p. 541: the
# social structure and group size paragraph), "reproduction" (p. 541:
# the breeding paragraph -- the estrous cycle, the estrus, the
# gestation, the litter, the birth weight, the interbirth interval,
# the lactation, the maturity ages and the two longevity records) and
# "status" (p. 541: the closing hunting and conservation paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("382\u2013635 mm",
#   "1\u201335/sq km"), and the dashes stand as transcribed.
# - The species list prints "A. fusciceps", but the Cuban-form
#   sentence and the IUCN sentences print "A. fuscipes". Both
#   spellings stand as printed, in their own sentences; the split is
#   recorded in the reader, the README and the species key, and is
#   not harmonised here.
# - The account begins at the foot of p. 540, after the end of the
#   Lagothrix account, and ends on p. 541; the following genus is
#   BRACHYTELES. No word or number in the account needed to be
#   marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology, social,
#                 reproduction, status
#   locator       "Nowak 1999, Ateles account, pp. 540-541" on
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
    "sha256:33bd1b56e2b59631|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:28a2a9326e684aba|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:e96915260d29509c|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:1be72e5c15a51117|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:02b900440ac3f819|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=social"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:f412dd38be49f6f9|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:0ecbbcc1448e514b|private:Nowak__1999/Primates/Nowak_1999_Ateles_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Ateles account, pp. 540-541",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Ateles_snapshot.csv")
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
