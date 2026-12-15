# Nowak_1999_Bos_snapshot.R
#
# Snapshot for item Nowak_1999_Bos: the genus BOS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1153-1161 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Bos_pp1153-1161.md and this script
# embeds it verbatim. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: ONE block per species section, in printed
# order -- the genus heading and species list first, then the five
# species sections (taurus, javanicus, gaurus, sauveli, grunniens;
# the account itself states "Additional information is provided
# separately for each species"). Photo captions are included as their
# own lines at their printed positions. Five paragraphs are split by
# photo pages and their fragments stand either side of the caption
# line, in printed order: the aurochs description (split by the
# p. 1156 plate), the javanicus conservation paragraph (p. 1158
# photograph), the gaurus herd paragraph (p. 1159 photograph), the
# sauveli habitat paragraph (p. 1160 photograph) and the grunniens
# domestication paragraph (p. 1161 photograph). The species list is
# split across pp. 1153-1154 mid-sentence ("... in most of Asia
# except the far north" / "and the southeastern region, ...") and is
# rejoined here with a space. The p. 1155 photograph caption stands
# at the head of the taurus block, its printed position at the top
# of the species' first page.
#
# Printed oddities kept exactly as printed:
# - The domestic-cattle gestation reads "277-90 days" (p. 1157) and
#   the gaur gestation "270-80 days" (p. 1159) -- descending ranges,
#   apparent misprints; NOT corrected here or in the reader.
# - The species list gives NO author/year per species: only the
#   genus heading ("BOS Linnaeus, 1758") and the four subgenus
#   headings carry author/year.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators (e.g. 1,750-1,850 with an en dash), as printed.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taurus, javanicus, gaurus, sauveli, grunniens
#   locator       "Nowak 1999, Bos account, pp. 1153-1161" on every row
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
    "sha256:f9ed34771e61d879|private:Nowak__1999/Artiodactyla/Nowak_1999_Bos_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taurus = paste(c(
    "sha256:770f3210afc912be|private:Nowak__1999/Artiodactyla/Nowak_1999_Bos_snapshot.csv#section=taurus"
  ), collapse = "\n"),
  javanicus = paste(c(
    "sha256:c8b4e1d64d785215|private:Nowak__1999/Artiodactyla/Nowak_1999_Bos_snapshot.csv#section=javanicus"
  ), collapse = "\n"),
  gaurus = paste(c(
    "sha256:4d4932b9300d8ed3|private:Nowak__1999/Artiodactyla/Nowak_1999_Bos_snapshot.csv#section=gaurus"
  ), collapse = "\n"),
  sauveli = paste(c(
    "sha256:d8885707a35369a4|private:Nowak__1999/Artiodactyla/Nowak_1999_Bos_snapshot.csv#section=sauveli"
  ), collapse = "\n"),
  grunniens = paste(c(
    "sha256:97063503e2534468|private:Nowak__1999/Artiodactyla/Nowak_1999_Bos_snapshot.csv#section=grunniens"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Bos account, pp. 1153-1161",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Bos_snapshot.csv")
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
