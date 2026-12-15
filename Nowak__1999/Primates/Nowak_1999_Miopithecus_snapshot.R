# Nowak_1999_Miopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Miopithecus: the genus MIOPITHECUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 575-576
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Miopithecus_pp575-576.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 575: the
# order/family line, the genus line and author line, the common name,
# and the taxonomy paragraph naming the single species), "description"
# (p. 575: the measurements and colour paragraph), "ecology" (p. 575:
# the Gautier-Hion Gabon paragraph, breaking off mid-sentence at the
# page turn with the word "parasitic"), "plate_576" (the p. 576 photo
# caption, standing between the fragments), "ecology_576" (p. 576: the
# continuation -- the parasitic and nonparasitic troops, their average
# sizes and densities), "captives" (p. 576: the Dixson, Scruton, and
# Herbert paragraph), "reproduction" (p. 576: the call, birth-season,
# Rowell captive-study and Jones longevity paragraph) and "status"
# (p. 576: the closing CITES paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("320\u2013450 mm",
#   "360\u2013525 mm", "1,500\u20132,950 meters", "158\u201366 days",
#   "November\u2013April"), and the dashes stand as transcribed; the
#   gestation stands in its compressed printed form "158\u201366 days"
#   (see the reader for its expansion to 158-166). The dash in
#   "November\u2013April" may be an em dash in print; it is transcribed
#   with the en dash, as filed.
# - The Gautier-Hion paragraph crosses the pp. 575-576 turn
#   mid-sentence ('Gautier-Hion distinguished between "parasitic"' /
#   'troops, which lived near human settlements ...'), with the
#   p. 576 photo caption standing between the fragments; all three
#   stand in their own blocks at their printed positions.
# - The account contains no separate species list: the single named
#   species is given in prose in the heading block's taxonomy
#   paragraph, which also records that the northern populations are
#   thought to represent a second, unnamed species.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, plate_576,
#                 ecology_576, captives, reproduction, status
#   locator       "Nowak 1999, Miopithecus account, pp. 575-576"
#                 on every row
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
    "sha256:4acc0ac216d6cdbe|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:5bbadc2fcc0edde4|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:a2371062011214c1|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_576 = paste(c(
    "sha256:ec3692d41b4b804e|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=plate_576"
  ), collapse = "\n"),
  ecology_576 = paste(c(
    "sha256:cb6ffd2ebafd912b|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=ecology_576"
  ), collapse = "\n"),
  captives = paste(c(
    "sha256:eb589e3bea79c79c|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=captives"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:bfbc85a357e779c5|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:3ce2149895f835c7|private:Nowak__1999/Primates/Nowak_1999_Miopithecus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Miopithecus account, pp. 575-576",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Miopithecus_snapshot.csv")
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
