# Nowak_1999_Varecia_snapshot.R
#
# Snapshot for item Nowak_1999_Varecia: the genus VARECIA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 515-517 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Varecia_pp515-517.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "plate_515" (the p. 515 photo
# caption, which stands BEFORE the genus heading on the printed page),
# "heading" (p. 515: the order/family/genus line and the common name),
# "taxonomy" (p. 515: the single-species paragraph, carrying the
# subspecies and their distributions, the systematics, the
# measurements sentence, the pelage description and the
# distinguishing-characters sentences), "ecology" (p. 515: the
# habitat and activity paragraph, ending mid-sentence at the page
# turn on the words "commonly heard (Petter"), "plate_516_variegata"
# (the black-and-white ruffed lemur photo caption, printed between
# the fragments of the split sentence), "ecology_516" (p. 516: the
# split sentence's completion and the diet sentence, the daily-
# movement paragraph and the population-density paragraph), "social"
# (p. 516: the social-variation and pair paragraph, the Masoala
# groups paragraph, the Nosy Mangabe study paragraph, the
# vocalizations paragraph and the scent-marking paragraph),
# "reproduction" (p. 516: the reproduction paragraph, opening with
# its seven-source topic list and carrying the gestation, estrous,
# estrus, litter, birth-weight, weaning, maturity and first-breeding
# figures and the Jones longevity sentence, and ending mid-word at
# the page turn on "declining be-"), "plate_516_ruber" (the red
# ruffed lemur photo caption, printed between the fragments of the
# split word) and "status" (p. 517: the closing paragraph, opening
# with the split word's completion, "cause of human destruction",
# and carrying the subspecies population estimates and the IUCN
# classifications).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("510-60 mm", "560-650 mm", "3.2-4.5 kg", "20-30/sq km",
#   "8-16", "2-5", "90-102 days", "80-100 grams", "1,000-10,000"),
#   and the hyphens stand as printed; the head-body figure "510-60"
#   is a compressed range, expanded in the reader (see the reader
#   and README).
# - The Masoala season parenthesis stands with its printed em dash
#   ("(May\u2014August)").
# - "ha." is printed with a full stop after "ha" in "197 ha." and
#   "25 ha.,", and the full stops stand.
# - The photo captions stand at their printed positions, in the
#   plain form in which they stand in the filed transcription: the
#   p. 515 caption before the heading, and the two p. 516 captions
#   between the fragments of the two split passages, so no token is
#   gained or lost (the Arctocebus / Indri / Lemur split-passage
#   precedents).
# - The account runs from p. 515 to p. 517; the following genus is
#   PACHYLEMUR, whose account begins on p. 517. No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       plate_515, heading, taxonomy, ecology,
#                 plate_516_variegata, ecology_516, social,
#                 reproduction, plate_516_ruber, status
#   locator       "Nowak 1999, Varecia account, pp. 515-517" on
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
  plate_515 = paste(c(
    "sha256:e082b00ee60897f0|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=plate_515"
  ), collapse = "\n"),
  heading = paste(c(
    "sha256:287ee6b0bbeca9cd|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:4d9dd1cae0029b12|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:29317888386a66bb|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_516_variegata = paste(c(
    "sha256:e2372aeea17ab14b|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=plate_516_variegata"
  ), collapse = "\n"),
  ecology_516 = paste(c(
    "sha256:d6fab954b61b04a0|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=ecology_516"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:42417ea48b42dfcc|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=social"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:3d15308358a43520|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  plate_516_ruber = paste(c(
    "sha256:b33c2b2c2c051d4c|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=plate_516_ruber"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:e7f3244ba463ca72|private:Nowak__1999/Primates/Nowak_1999_Varecia_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Varecia account, pp. 515-517",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Varecia_snapshot.csv")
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
