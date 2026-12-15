# Nowak_1999_Muntiacus_snapshot.R
#
# Snapshot for item Nowak_1999_Muntiacus: the genus MUNTIACUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1094-1096 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Muntiacus_pp1094-1096.md and this
# script embeds it verbatim. Line-break hyphenations were joined by
# the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks. The account is a SINGLE
# genus-level account with NO per-species sections (as in Sus): the
# blocks follow the account's own paragraph structure -- "heading"
# (the genus heading and the six-species list), "taxonomy" (the
# Megamuntiacus / synonymy discussion), "morphology" (the measurement
# and antler paragraph), "ecology" (the habitat, density, home-range
# and barking paragraphs), "reproduction" (the p. 1096 breeding
# paragraph) and "status" (the hunting and conservation paragraph of
# p. 1096). Photo captions stand as their own lines at their printed
# positions: the p. 1095 plate caption (a Tufted deer, Elaphodus
# cephalophus, plate -- a different genus whose plate page falls
# inside this account's page span) stands between the two fragments
# of the taxonomy paragraph, which is split across pp. 1094-1095
# mid-sentence ("a synonym of M." / "muntjak, but ..."), and the
# p. 1096 muntjac caption stands between the two fragments of the
# habitat paragraph, split across pp. 1095-1096 mid-sentence
# ("Barking deer are" / "dainty little creatures; ...").
#
# Printed oddities kept exactly as printed:
# - The antler length "rarely exceed 125-52 mm" is a DESCENDING
#   range, evidently a misprint; it stands verbatim and the reader
#   carries it with no numeric bounds.
# - The reevesi gestation "approximately 209-20 days" is likewise a
#   descending range as printed; kept verbatim, no numeric bounds.
# - Home ranges are printed in hectares, with a full stop after the
#   abbreviation ("about 20 ha. for adult males"); the reader
#   carries them under HomeRange_male_ha / HomeRange_female_ha, the
#   as-printed unit (the Sus / Bubalus precedent), with no
#   conversion.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed list gives NO author/year per species: only the
#   genus heading ("MUNTIACUS Rafinesque, 1815") carries author/year.
# - The heading line prints a colon after CERVIDAE
#   ("ARTIODACTYLA; CERVIDAE: Genus MUNTIACUS"), where the Sus
#   heading prints a semicolon; kept as printed.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, morphology, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Muntiacus account, pp. 1094-1096" on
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
    "sha256:7e4641d2b48c7d4f|private:Nowak__1999/Artiodactyla/Nowak_1999_Muntiacus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:746251e7c400f0f7|private:Nowak__1999/Artiodactyla/Nowak_1999_Muntiacus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  morphology = paste(c(
    "sha256:d8f9ba8c4e6fa93f|private:Nowak__1999/Artiodactyla/Nowak_1999_Muntiacus_snapshot.csv#section=morphology"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:6167f1e6fd557179|private:Nowak__1999/Artiodactyla/Nowak_1999_Muntiacus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:1344ebacbeb8c88d|private:Nowak__1999/Artiodactyla/Nowak_1999_Muntiacus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:7b966d433de38cfc|private:Nowak__1999/Artiodactyla/Nowak_1999_Muntiacus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Muntiacus account, pp. 1094-1096",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Muntiacus_snapshot.csv")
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
