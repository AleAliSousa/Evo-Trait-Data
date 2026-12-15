# Nowak_1999_Eulemur_snapshot.R
#
# Snapshot for item Nowak_1999_Eulemur: the genus EULEMUR account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 517-521 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Eulemur_pp517-521.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (p. 517: the order/family line,
# the genus heading, the common name, the five-species list with the
# Black lemurs photo caption at its printed position inside the list,
# and the systematics paragraph, which breaks off at the foot of
# p. 517 on the words "Tattersall (1993)"), "description" (p. 518:
# the Crowned lemur photo caption, the continuation of the
# systematics paragraph, the measurements paragraph with the mammae
# sentence, the distinguishing-characters paragraph and the
# habitat/behaviour paragraph), "ecology" (pp. 519-520: the
# Red-bellied lemur photo caption, the Sussman study and population
# density paragraph, the territorial/home-range paragraph, which
# breaks off at the foot of p. 519 on the words "a rich repertoire
# of", the Black lemurs photo caption, the Mongoose lemur photo
# caption, the calls paragraph with the opening of the
# social-organization text, the Brown lemur photo caption, and the
# social-organization continuation), "reproduction" (p. 520: the
# reproduction paragraph, with the Doyle gestation list, the Hayssen
# birth-weight and estrous figures, the Doyle weaning and maturity
# figures, the coronatus sentences and the longevity sentence) and
# "status" (p. 521: the Red-bellied lemur photo caption and the
# IUCN/USDI paragraph with the subspecies population estimates).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("380-500 mm", "50-500/sq km", "4-17"), and the hyphens stand as
#   printed; comma thousands separators ("900-1,000/sq km",
#   "1,000-10,000") likewise.
# - The fulvus daily-foraging figure stands as printed, "about
#   125-50 meters" -- a probable misprint for 125-150, kept as
#   printed and never corrected (see the reader and README).
# - The account sometimes uses the old Lemur combinations for
#   Eulemur species ("L. coronatus", "L. rubriventer", "L. macaco
#   flavifrons", "L. mongoz"); they stand in the snapshot as printed.
#   The density sentence also names Lemur catta, which is not a
#   species of this account.
# - The photo captions stand at their printed positions, in the
#   plain form in which they stand in the filed transcription.
# - Two passages break across page turns mid-sentence and stand as
#   fragments in their own blocks: the systematics paragraph
#   (p. 517 "... Tattersall (1993)" -> p. 518 "and Tattersall and
#   Schwartz (1991) ...") and the repertoire sentence (p. 519
#   "... a rich repertoire of" -> p. 520 "calls for contact, ..."),
#   and the social-organization paragraph likewise breaks at the
#   p. 519/520 turn ("These groups appeared" -> "cohesive and
#   peaceful, ..."), with the Brown lemur caption between the
#   fragments at its printed position.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status
#   locator       "Nowak 1999, Eulemur account, pp. 517-521" on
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
    "sha256:99eaa80d2e7fc31a|private:Nowak__1999/Primates/Nowak_1999_Eulemur_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:3a71965b8114a89a|private:Nowak__1999/Primates/Nowak_1999_Eulemur_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:7c96b03a92832635|private:Nowak__1999/Primates/Nowak_1999_Eulemur_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:0ada5c21fed92f18|private:Nowak__1999/Primates/Nowak_1999_Eulemur_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:6e0861f76d9033d1|private:Nowak__1999/Primates/Nowak_1999_Eulemur_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Eulemur account, pp. 517-521",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Eulemur_snapshot.csv")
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
