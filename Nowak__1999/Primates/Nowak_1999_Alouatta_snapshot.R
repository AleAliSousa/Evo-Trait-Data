# Nowak_1999_Alouatta_snapshot.R
#
# Snapshot for item Nowak_1999_Alouatta: the genus ALOUATTA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 542-545 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Alouatta_pp542-545.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber, except where a word is split across a page turn
# (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (p. 542: the order/family line,
# the genus heading, the common name, the nine-species list, and the
# systematics sentence that ends with the fragment "Howlers are among
# the largest of New World monkeys:"), "description" (p. 543: the
# measurements and form paragraph that completes that sentence),
# "ecology" (pp. 543-544: the habitat and diet paragraph that breaks
# off mid-word at the foot of p. 543, the p. 544 photo caption at its
# printed position, the density and home-range paragraph that
# completes it, the social-structure paragraph, and the calls
# paragraph), "reproduction" (p. 545: the breeding paragraph) and
# "status" (p. 545: the USDI / IUCN paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("559\u2013915 mm",
#   "3.88\u20137.44 ha", "12\u201330/sq km"), and the en dashes stand as
#   printed; comma thousands separators ("1,040/sq km",
#   "207\u20131,261 meters") likewise.
# - The palliata gestation is printed in DESCENDING order,
#   "180\u201394 days" (Eisenberg 1977); it stands as printed and is
#   never reordered or corrected (see the reader).
# - One sentence breaks across the pp. 543-544 page turn mid-word:
#   the habitat paragraph ends p. 543 with "...had a den-" and
#   resumes on p. 544 with "sity of 130/sq km...", with the photo
#   caption between them. The fragments stand at their printed
#   positions within the ecology block, the caption between them.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status
#   locator       "Nowak 1999, Alouatta account, pp. 542-545" on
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
    "sha256:f98f66b25ca5ab15|private:Nowak__1999/Primates/Nowak_1999_Alouatta_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:d545398c9044565b|private:Nowak__1999/Primates/Nowak_1999_Alouatta_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:1c12a62878042c67|private:Nowak__1999/Primates/Nowak_1999_Alouatta_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:c4ec632a6bfe9a82|private:Nowak__1999/Primates/Nowak_1999_Alouatta_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:9aab2569340a68ad|private:Nowak__1999/Primates/Nowak_1999_Alouatta_snapshot.csv#section=status"
  ), collapse = "\n")
)


frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Alouatta account, pp. 542-545",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Alouatta_snapshot.csv")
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
