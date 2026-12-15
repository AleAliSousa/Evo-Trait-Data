# Nowak_1999_Pongo_snapshot.R
#
# Snapshot for item Nowak_1999_Pongo: the genus PONGO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 615-618 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pongo_pp615-618.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIXTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 615:
# the order/family/genus line with the author line, and the common
# name), "taxonomy" (p. 615: the single-species paragraph),
# "description" (p. 615: the measurements, weights and morphology
# paragraph), "ecology" (p. 615: the field-studies, habitat and
# nesting paragraph), "tool_use" (p. 615: the tool-use paragraph),
# "locomotion" (p. 615: the movement paragraph), "feeding" (p. 615:
# the diet paragraph), "plate_616" (p. 616: the full-page plate's
# caption), "social_borneo" (p. 617: the Borneo social-organization
# paragraph, which OPENS MID-SENTENCE -- see below), "social_sumatra"
# (p. 617: the Sumatra social paragraph), "vocalizations" (p. 617:
# the vocalization paragraph), "reproduction" (p. 617: the
# reproductive-information and longevity paragraph), "status"
# (p. 617: the range-decline paragraph's first fragment, ending
# mid-word at the page turn with "envi-"), "plate_617" (the p. 617
# foot caption), "plate_618" (the p. 618 photo caption) and
# "status_618" (p. 618: the status paragraph's continuation,
# "ronmental disruption by people. ...", and the three closing
# paragraphs). The fragments stand in their own blocks at their
# printed positions, so no token is gained or lost (the Brachyteles
# split-paragraph precedent).
#
# Printed forms kept exactly as printed:
# - The Borneo social paragraph begins mid-sentence on p. 617
#   ("that the number of orangutans seen together averaged about
#   1.8. ..."): the beginning of that sentence does not stand on
#   p. 615 in the copy as viewed (the plate page intervenes), and
#   the fragment stands here exactly as printed, its opening
#   lowercase "that" untouched.
# - The head-body length is printed in METRES ("about 1.25-1.50
#   meters"); the reader converts to millimetres and documents the
#   conversion.
# - The gestation is printed "averages 245 (227-75) days": an
#   average with a compressed parenthetical range.
# - Ranges stand in the transcription with en dashes
#   ("1.25\u20131.50 meters", "30\u201350 kg", "2\u20136 sq km",
#   "227\u201375"), and the dashes stand as transcribed.
# - The nest caption at the top of p. 615 belongs to the preceding
#   Hominidae discussion and is NOT part of this account; it stands
#   in no block. No word or number in the account needed to be
#   marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology, tool_use,
#                 locomotion, feeding, plate_616, social_borneo,
#                 social_sumatra, vocalizations, reproduction,
#                 status, plate_617, plate_618, status_618
#   locator       "Nowak 1999, Pongo account, pp. 615-618" on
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
    "sha256:bb5f54d08602cdc8|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:7323a9e0df1ebe0b|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:0b7650e6128210c6|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:bb0ede5ab21c97db|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  tool_use = paste(c(
    "sha256:dae0eaf55d9019a5|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=tool_use"
  ), collapse = "\n"),
  locomotion = paste(c(
    "sha256:643f3e3933c70946|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=locomotion"
  ), collapse = "\n"),
  feeding = paste(c(
    "sha256:fa4e128fd25544e4|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=feeding"
  ), collapse = "\n"),
  plate_616 = paste(c(
    "sha256:e0c6dc97174be0d3|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=plate_616"
  ), collapse = "\n"),
  social_borneo = paste(c(
    "sha256:7abdbf1bb29eccd5|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=social_borneo"
  ), collapse = "\n"),
  social_sumatra = paste(c(
    "sha256:329ebea818451425|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=social_sumatra"
  ), collapse = "\n"),
  vocalizations = paste(c(
    "sha256:766955c8d9422b2b|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=vocalizations"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:5e1767408f591a9c|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:0afcf590c5debc2a|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=status"
  ), collapse = "\n"),
  plate_617 = paste(c(
    "sha256:ecb80e75aa5a7529|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=plate_617"
  ), collapse = "\n"),
  plate_618 = paste(c(
    "sha256:94da801a4aab917d|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=plate_618"
  ), collapse = "\n"),
  status_618 = paste(c(
    "sha256:b4476890f1c2697e|private:Nowak__1999/Primates/Nowak_1999_Pongo_snapshot.csv#section=status_618"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pongo account, pp. 615-618",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pongo_snapshot.csv")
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
