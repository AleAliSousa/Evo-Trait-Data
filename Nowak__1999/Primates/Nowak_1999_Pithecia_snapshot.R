# Nowak_1999_Pithecia_snapshot.R
#
# Snapshot for item Nowak_1999_Pithecia: the genus PITHECIA account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 545-546 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pithecia_pp545-546.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure and printed positions -- "heading" (p. 545: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 545: the five-species lead-in and list),
# "taxonomy_note" (p. 545: the Hershkovitz paragraph on the old names
# hirsuta and monachus), "description" (p. 545: the measurements
# paragraph), "colour" (p. 545: the colour paragraph), "ecology"
# (p. 545: the habitat line and the long natural-history paragraph,
# ending mid-word at the page turn, "... small family groups com-"),
# "plate_546" (the p. 546 photo caption, printed between the
# fragments), "ecology_546" (p. 546: the paragraph's continuation,
# from "prising an adult pair ..." through the Jones longevity
# sentence) and "status" (p. 546: the closing conservation
# paragraph). The natural-history paragraph is one printed paragraph
# split across the pp. 545-546 page turn mid-word ("com-" /
# "prising") with the plate_546 caption between its fragments; the
# fragments stand at their printed positions, so no token is gained
# or lost (the Arctocebus / Cheirogaleus split-paragraph precedents).
# The Chiropotes caption at the foot of p. 546 belongs to the
# following account and is not part of this snapshot.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("300\u2013705 mm",
#   "255\u2013545 mm", "700\u20131,700 grams", "7.5\u201330.0/sq km",
#   "8\u201313.5 ha", "163\u201376 days"), and the dashes stand as
#   transcribed.
# - The gestation stands in the snapshot EXACTLY as printed:
#   "163\u201376 days", the compressed form; it is not expanded here --
#   the expansion to 163-176 lives only in the reader's extraction
#   layer (see the reader header and the README).
# - Accents stand as printed: "P\u00e9rez-Hern\u00e1ndez" and "Pur\u00fas"
#   carry theirs; "Hernandez-Camacho" is printed without one.
# - The account begins in the right-hand column of p. 545, below the
#   end of the ALOUATTA account, and ends on p. 546; the following
#   genus is CHIROPOTES. No word or number in the account needed to
#   be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, taxonomy_note, description,
#                 colour, ecology, plate_546, ecology_546, status
#   locator       "Nowak 1999, Pithecia account, pp. 545-546" on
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
    "sha256:e7870a9aae34cb20|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:c9007ce087ab0ca1|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  taxonomy_note = paste(c(
    "sha256:eda7f0e2f87a90dc|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=taxonomy_note"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:72044b75d2daa882|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=description"
  ), collapse = "\n"),
  colour = paste(c(
    "sha256:332298993d66ff7f|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=colour"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:f349d1126a809436|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_546 = paste(c(
    "sha256:6b16e9b7bab01465|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=plate_546"
  ), collapse = "\n"),
  ecology_546 = paste(c(
    "sha256:b1cc5fd48775c3aa|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=ecology_546"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:a804e1c49dfe6f71|private:Nowak__1999/Primates/Nowak_1999_Pithecia_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pithecia account, pp. 545-546",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pithecia_snapshot.csv")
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
