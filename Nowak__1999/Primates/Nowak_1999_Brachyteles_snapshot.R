# Nowak_1999_Brachyteles_snapshot.R
#
# Snapshot for item Nowak_1999_Brachyteles: the genus BRACHYTELES
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 541-543
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Brachyteles_pp541-543.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 541: the genus
# line and author, and the common name), "taxonomy" (p. 541: the
# single-species paragraph), "description_541" (p. 541: the
# measurements sentence's first fragment), "plate_542" (the p. 542
# photo caption, printed between the fragments), "description_542"
# (p. 542: the measurements sentence's continuation and the size
# paragraph), "pelage" (p. 542: the pelage paragraph), "morphology"
# (p. 542: the head, limbs and thumb paragraph), "ecology" (p. 542:
# the habitat, movements, diet and study-groups paragraph),
# "reproduction" (p. 543: the communication, social and reproduction
# matter of the closing paragraph, through the earliest age of
# reproduction) and "status" (p. 543: the closing paragraph's
# distribution and conservation matter). The closing paragraph is one
# printed paragraph; it stands in two blocks split at the sentence
# boundary before "Although Brachyteles once presumably occupied ...",
# so no token is gained or lost.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("460\u2013630 mm",
#   "7\u20138.5 months"), and the dashes stand as transcribed; the birth
#   season's "May\u2014September" carries the printed em dash.
# - The southern subspecies is printed "B. b. hypoxanthus" in the
#   taxonomy paragraph (p. 541) -- a printing error for "B. a.
#   hypoxanthus", the form used elsewhere in the account (p. 542).
#   Both stand as printed; the error is recorded in the reader, the
#   README and the species key, and is not corrected here.
# - One break crosses the pp. 541-542 turn: the measurements sentence
#   breaks mid-sentence ("... indicated that weight is 12\u201315" /
#   "kg, which would make ...") with the p. 542 photo caption between
#   the fragments. The fragments stand in their own blocks at their
#   printed positions (the Arctocebus / Avahi page-turn precedent).
# - The account begins near the foot of p. 541, after the end of the
#   Ateles account, and ends about halfway down p. 543; the following
#   genus is ALOUATTA. No word or number in the account needed to be
#   marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description_541, plate_542,
#                 description_542, pelage, morphology, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Brachyteles account, pp. 541-543" on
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
    "sha256:1a413ebf986aaf6d|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:b0bee0a84cf4863b|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description_541 = paste(c(
    "sha256:d43fba8edebacedf|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=description_541"
  ), collapse = "\n"),
  plate_542 = paste(c(
    "sha256:96abcb1b5c5a60c9|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=plate_542"
  ), collapse = "\n"),
  description_542 = paste(c(
    "sha256:2ad78f793aa25cfc|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=description_542"
  ), collapse = "\n"),
  pelage = paste(c(
    "sha256:104c4786ae031e21|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=pelage"
  ), collapse = "\n"),
  morphology = paste(c(
    "sha256:07b74bb5fa015348|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=morphology"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:a519f3c3fe94385c|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:c9e600b0a3ac342d|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:b29c114d562e3ec1|private:Nowak__1999/Primates/Nowak_1999_Brachyteles_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Brachyteles account, pp. 541-543",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Brachyteles_snapshot.csv")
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
