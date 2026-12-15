# Nowak_1999_Saguinus_snapshot.R
#
# Snapshot for item Nowak_1999_Saguinus: the genus SAGUINUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 560-563 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Saguinus_pp560-563.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 560: the order/family line,
# the genus heading, the common name, and the first two entries of the
# 12-species list), "description" (p. 561: the remaining ten species
# entries, the systematics paragraph, the measurements paragraph with
# Hershkovitz's sections and groups, the cranial-groupings paragraph,
# the habitat paragraph, and the ranging, density and home-range
# paragraph that breaks off mid-sentence at the foot of p. 561),
# "plate_562" (the p. 562 multi-species plate caption), "social"
# (p. 563: the one-word continuation "common." of the group-size
# sentence, the nigricollis assemblies sentence, the reported
# group-sizes paragraph, and the mystax social-structure paragraph
# with the scent-gland sentences), "reproduction" (p. 563: the
# reproductive-suppression paragraph, the Eisenberg / Gengozian
# reproduction paragraph closing with the genus birth weight, and the
# young-care paragraph closing with the three Jones longevity
# records) and "status" (p. 563: the closing USDI / IUCN paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("175-310 mm", "10-13/sq km", "140-50 days"), and the en dashes
#   stand as printed; comma thousands separators ("1,000-2,000
#   meters") likewise.
# - One sentence breaks across the plate page: the oedipus group-size
#   sentence ends p. 561 with "with about 3-9 being most" and resumes
#   on p. 563 with "common."; the fragments stand in their own blocks
#   at their printed positions, with the plate block between them.
# - The fuscicollis gestation is printed in the compressed form
#   "140-50 days" (Gengozian, Batson, and Smith 1977); it stands as
#   printed in the snapshot (see the reader for how it is carried).
# - The geoffroyi home ranges are printed as two separate group
#   values ("26 ha. and 32 ha.", Dawson 1977) and the oedipus home
#   ranges as three ("7.8, 7.8, and 10 ha.", Neyman 1977); both stand
#   as printed (see the reader).
# - CORRECTION (2026-12-08): the status block's CITES sentence was
#   first transcribed ending at "appendix 1 of the CITES."; visual
#   re-verification against the p. 563 page image confirmed the
#   printed sentence continues ", and all other species are on
#   appendix 2." The snapshot text now carries the full sentence,
#   matching the corrected filed transcription.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, plate_562, social,
#                 reproduction, status
#   locator       "Nowak 1999, Saguinus account, pp. 560-563" on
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
    "sha256:64c10862927e569e|private:Nowak__1999/Primates/Nowak_1999_Saguinus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:65a8cacd9acade4c|private:Nowak__1999/Primates/Nowak_1999_Saguinus_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_562 = paste(c(
    "sha256:e512e1dad5d46d8f|private:Nowak__1999/Primates/Nowak_1999_Saguinus_snapshot.csv#section=plate_562"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:b14003dd99994e35|private:Nowak__1999/Primates/Nowak_1999_Saguinus_snapshot.csv#section=social"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:48796a7b682d3e35|private:Nowak__1999/Primates/Nowak_1999_Saguinus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:82e1561d9fd7f44f|private:Nowak__1999/Primates/Nowak_1999_Saguinus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Saguinus account, pp. 560-563",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Saguinus_snapshot.csv")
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
