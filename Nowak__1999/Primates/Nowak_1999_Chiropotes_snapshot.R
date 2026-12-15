# Nowak_1999_Chiropotes_snapshot.R
#
# Snapshot for item Nowak_1999_Chiropotes: the genus CHIROPOTES
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 546-547
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Chiropotes_pp546-547.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 546: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 546: the two-species lead-in and list),
# "description" (p. 546: the measurements and colour paragraph's first
# fragment, through "... the hands and feet are"), "plate_546" (the
# p. 546 photo caption, printed between the fragments),
# "description_547" (p. 547: the paragraph's continuation, from
# "blackish or reddish ..." to the end of the paragraph), "ecology"
# (p. 547: the long natural-history and reproduction paragraph, from
# "In Venezuela, Handley (1976) ..." through the Welker and
# Schafer-Witt longevity sentence) and "status" (p. 547: the closing
# conservation paragraph). The colour description is one printed
# paragraph split across the pp. 546-547 page turn with the plate_546
# caption between its fragments; the fragments stand at their printed
# positions, so no token is gained or lost (the Arctocebus /
# Cheirogaleus split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("327\u2013511 mm",
#   "300\u2013507 mm", "2,000\u20134,000 kg", "4\u201382/sq km"), and
#   the dashes stand as transcribed.
# - The weight stands in the snapshot EXACTLY as printed: "weight is
#   2,000\u20134,000 kg". That is a plain unit error in the book itself
#   (the figures are gram values); the snapshot is not corrected --
#   the unit judgement lives only in the reader's extraction layer
#   (see the reader header and the README).
# - The account begins on p. 546, after the end of the Pithecia
#   account, and ends on p. 547; the following genus is CACAJAO. No
#   word or number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_546,
#                 description_547, ecology, status
#   locator       "Nowak 1999, Chiropotes account, pp. 546-547" on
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
    "sha256:cce2538557158e65|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:b06811ccfcc91f70|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:2ec45b8e0f1239c8|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_546 = paste(c(
    "sha256:31d3a9154f755c13|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=plate_546"
  ), collapse = "\n"),
  description_547 = paste(c(
    "sha256:e8e0a69bc055d0b9|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=description_547"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:3d73e4d0574c6a4c|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:e2bc1ebad44f36ea|private:Nowak__1999/Primates/Nowak_1999_Chiropotes_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Chiropotes account, pp. 546-547",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Chiropotes_snapshot.csv")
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
