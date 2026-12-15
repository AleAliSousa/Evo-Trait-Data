# Nowak_1999_Sus_snapshot.R
#
# Snapshot for item Nowak_1999_Sus: the genus SUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1054-1058 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Sus_pp1054-1058.md and this script
# embeds it verbatim. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks. The account is a SINGLE
# genus-level account with NO per-species sections (unlike Bos): the
# blocks follow the account's own paragraph structure -- "heading"
# (the genus heading and the eight-species list), "taxonomy" (the
# Porcula / species-limits discussion), "morphology" (the measurement
# and mammae paragraph), "ecology" (the p. 1055 habitat / movement /
# home-range / density / social paragraph), "reproduction" (the
# p. 1057 breeding paragraph) and "status" (the hunting,
# domestication, feral-population and conservation text of
# pp. 1057-1058). Photo captions stand as their own lines at their
# printed positions: the p. 1055 caption closes the ecology block's
# opening, and the p. 1056 plate caption closes that block. Two
# paragraphs are split by page breaks and their fragments stand
# either side of the break in printed order: the morphology
# paragraph (split across pp. 1054-1055 mid-word, "pos-" / "terior")
# and the pygmy-hog status paragraph (split across pp. 1057-1058
# mid-sentence, inside the status block).
#
# Printed oddities kept exactly as printed:
# - The measurement paragraph gives S. salvanius separately and then
#   pools "the other seven species"; both sets stand verbatim.
# - Home ranges are printed in hectares, with a full stop after the
#   abbreviation in some sentences ("500-1,000 ha. for adult
#   females"); the reader carries them under HomeRange_ha, the
#   as-printed unit (the Bubalus precedent), with no conversion.
# - The birth weight is printed in grams ("about 500-1,500 grams");
#   the reader converts it to NeonateBodyMass_kg (0.5-1.5 kg) with
#   the gram wording preserved in value_as_printed.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed list gives NO author/year per species: only the
#   genus heading ("SUS Linnaeus, 1758") carries author/year.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, morphology, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Sus account, pp. 1054-1058" on every row
#   section_text  the section's account text, verbatim, "\n" between lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "sha256:e1950250bc8143f8|private:Nowak__1999/Artiodactyla/Nowak_1999_Sus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:9905515471d59e54|private:Nowak__1999/Artiodactyla/Nowak_1999_Sus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  morphology = paste(c(
    "sha256:78feb5615f9fa3ac|private:Nowak__1999/Artiodactyla/Nowak_1999_Sus_snapshot.csv#section=morphology"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:9c59607da77ef36a|private:Nowak__1999/Artiodactyla/Nowak_1999_Sus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:627bde4f94b52785|private:Nowak__1999/Artiodactyla/Nowak_1999_Sus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:4e37084680b379d9|private:Nowak__1999/Artiodactyla/Nowak_1999_Sus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Sus account, pp. 1054-1058",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Sus_snapshot.csv")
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
