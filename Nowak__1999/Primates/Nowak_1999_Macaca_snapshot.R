# Nowak_1999_Macaca_snapshot.R
#
# Snapshot for item Nowak_1999_Macaca: the genus MACACA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 580-588 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Macaca_pp580-588.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber, except where a word is split across a page turn
# with plate pages intervening (see below). Running heads are not part
# of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own paragraph structure -- "heading" (the order/family line, the
# genus heading, the common name, the 20-species list in five species
# groups, the systematics paragraph, and the smallest-species paragraph
# that breaks off mid-sentence at the foot of p. 580), "plate_581" (the
# p. 581 plate caption), "description" (p. 582: the tail-length
# paragraph, the Barbary ape caption, the pelage paragraph, the
# distribution paragraph, and the urban paragraph that breaks off
# mid-word at the foot of p. 582), "ecology" (p. 583: the continuation
# of the urban paragraph, the tonkeana caption, the troop and
# home-range paragraph, the population-density paragraph, and the
# reproduction paragraph that breaks off mid-sentence at the foot of
# p. 583), "plates_584_585" (the two plate captions of pp. 584-585),
# "reproduction" (p. 586: the Koford caption, the continuation of the
# reproduction paragraph, the sexual-maturity paragraph, the life-span
# paragraph, and the displaced "performing monkey" sentence that
# follows it) and "status" (pp. 587-588: medical research, food and
# pests, the Gibraltar population, the two threatened-status
# paragraphs, and the closing introductions paragraph, split across
# the pp. 587-588 page turn mid-sentence).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("367-528 mm", "0.2-22.0 sq km", "28-34 days"), and the hyphens
#   stand as printed; comma thousands separators ("4,000 meters",
#   "25,000-35,000") likewise.
# - Two sentences break across page turns: the smallest-species
#   paragraph ends p. 580 with "Males generally about" and resumes on
#   p. 582 with "50 percent heavier than females."; and the urban
#   paragraph ends p. 582 mid-word ("and M. fascic-") and resumes on
#   p. 583 ("ularis--are rare or absent..."), the em dash standing as
#   transcribed. The fragments stand in their own blocks at their
#   printed positions, with the plate blocks between them.
# - The reproduction paragraph likewise breaks at the foot of p. 583
#   ("receptivity being signaled") and resumes on p. 586 ("by swelling
#   and reddening..."), across the two plate pages; and the medical
#   research paragraph breaks mid-word across the pp. 587-588 page
#   turn ("de-" / "velopment"), the fragments standing as separate
#   lines within the status block, as transcribed.
# - The displaced sentence on p. 586 ("The performing monkey of
#   southern India, group size is about 7-76, and home range size is
#   about 0.2-5.2 sq km (Fooden 1988).") stands at its printed
#   position, immediately after the life-span paragraph; it names no
#   species. See the reader and README for how it is carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_581, description, ecology,
#                 plates_584_585, reproduction, status
#   locator       "Nowak 1999, Macaca account, pp. 580-588" on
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
    "sha256:0662f48f5e8279fb|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=heading"
  ), collapse = "\n"),
  plate_581 = paste(c(
    "sha256:3b6fa1c364e5da92|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=plate_581"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:f19e7f21f8dd476a|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:e4263fc771396c52|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plates_584_585 = paste(c(
    "sha256:14786bea8a48faa5|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=plates_584_585"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:168b0e87c7f9005f|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:d215e98bbf340980|private:Nowak__1999/Primates/Nowak_1999_Macaca_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Macaca account, pp. 580-588",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Macaca_snapshot.csv")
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
