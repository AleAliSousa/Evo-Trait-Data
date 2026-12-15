# Nowak_1999_Indri_snapshot.R
#
# Snapshot for item Nowak_1999_Indri: the genus INDRI account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 524-525 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Indri_pp524-525.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 524: the order/family/genus line with the author line, and the
# common name), "taxonomy" (p. 524: the single-species paragraph),
# "description" (p. 524: the measurements and pelage paragraph),
# "ecology" (p. 524: the habitat paragraph, ending mid-sentence at
# the page turn -- "... a melodious song can be heard"),
# "plate_525" (the p. 525 photo caption, "Indris (Indri indri),
# photos by Russell A. Mittermeier.", printed beneath the two
# photographs at the top of p. 525, BEFORE the continuation of the
# ecology paragraph), "ecology_525" (p. 525: the paragraph's
# continuation, from "by humans up to 2 km away." through the group
# paragraph, "... the female moves to a safe location."),
# "reproduction" (p. 525: from "A single young is born to the female
# at two- to three-year intervals." through the Doyle gestation and
# weaning sentence) and "status" (p. 525: the closing sentences,
# from "The indri is classified as endangered by the IUCN ..." to
# the end of the account). The ecology paragraph is one printed
# paragraph split across the pp. 524-525 page turn with the
# plate_525 caption standing between its fragments on the printed
# page; the fragments stand at their printed positions, so no token
# is gained or lost (the Arctocebus / Brachyteles split-paragraph
# precedents). The p. 525 matter after the continuation is split at
# sentence boundaries into ecology_525 / reproduction / status (the
# Brachyteles precedent). NOTE on the caption: in the filed
# transcription the caption is written after the account text; in
# this snapshot it stands at its PRINTED position, at the top of
# p. 525 before the continuation text.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("610\u2013900 mm",
#   "50\u201364 mm", "6\u201310 kg", "9\u201316/sq km",
#   "17.7 ha. and 18.0 ha.", "300\u2013700 meters",
#   "40\u2013240 seconds", "1,000\u201310,000 individuals"), and
#   the dashes stand as transcribed.
# - The vocalization sentence spanning the page turn stands EXACTLY
#   as printed: "The most characteristic vocalization of the indri
#   is a melodious song can be heard by humans up to 2 km away" --
#   no relative pronoun is printed before "can be heard", and none
#   is supplied.
# - "ha." is printed with a full stop after "ha" in "17.7 ha. and
#   18.0 ha.", and the full stops stand.
# - The account begins on p. 524, below the Family Indriidae
#   introduction on the same page, and ends on p. 525; the
#   following genus is AVAHI. No word or number in the account
#   needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 plate_525, ecology_525, reproduction, status
#   locator       "Nowak 1999, Indri account, pp. 524-525" on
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
    "sha256:23ca539d79625a6a|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:84d9cead099a1902|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:083152ec4aa6b924|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:b33848ae31f5a2ab|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_525 = paste(c(
    "sha256:0bb0df124b4138e2|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=plate_525"
  ), collapse = "\n"),
  ecology_525 = paste(c(
    "sha256:c8886db3084f782a|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=ecology_525"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:8b59b1d0aaaf3f84|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:531af1f93b225bf0|private:Nowak__1999/Primates/Nowak_1999_Indri_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Indri account, pp. 524-525",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Indri_snapshot.csv")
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
