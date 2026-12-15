# Nowak_1999_Lophocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Lophocebus: the genus LOPHOCEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 579-580 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Lophocebus_pp579-580.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own structure and printed positions -- "heading" (p. 579: the genus
# line and author line, and the common name), "taxonomy" (p. 579: the
# taxonomic-discussion paragraph), "description" (p. 579: the
# measurements and pelage paragraph, closing with the Groves
# comparison with Cercocebus), "ecology_579" (p. 579: the long
# Dandelot paragraph -- the Jones and Sabater Pi Equatorial Guinea
# study, the Chalmers Uganda study, the Olupot Kibale studies and the
# start of the Waser Uganda investigation -- ending mid-sentence at
# the page turn, "One group"), "ecology_580" (p. 580: the same
# paragraph's continuation, the Waser home range and group size and
# the Waser and Floody group) and "aterrimus" (p. 580: the closing
# paragraph -- the Horn Zaire study of L. aterrimus, the Gevaerts
# birth season, the Kingdon gestation, the Jones longevity record and
# the status matter). The Dandelot/Waser paragraph split across the
# pp. 579-580 page turn stands in two blocks split at the turn itself,
# mid-sentence, exactly as printed.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("400\u2013720 mm",
#   "550\u20131,000 mm", "4\u201311 kg", "9\u201311", "14\u201323",
#   "7\u201325", "5\u20137 years", "6\u20137/sq km", "13\u201314/sq km",
#   "15\u201316", "14\u201319"), and the dashes stand as transcribed.
# - The quoted words stand with the quotation marks of the filed
#   transcription ("supple", "stiff", "hu, hu.", "whoopgobble,").
# - The aterrimus home ranges stand in their sentence form
#   ("48 ha. and 70 ha.,"), with the printed full stops after "ha.".
# - The account begins in the right-hand column of p. 579, after the
#   end of the CERCOCEBUS account, and ends in the left-hand column
#   of p. 580; the following genus is MACACA. No separate species
#   list and no photo caption fall inside the account (the mangabey
#   plate is on p. 578, before the heading). No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology_579,
#                 ecology_580, aterrimus
#   locator       "Nowak 1999, Lophocebus account, pp. 579-580" on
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
    "sha256:ce7fae7437631658|private:Nowak__1999/Primates/Nowak_1999_Lophocebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:92c1511157b26f96|private:Nowak__1999/Primates/Nowak_1999_Lophocebus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:c8b4f093f4c82e21|private:Nowak__1999/Primates/Nowak_1999_Lophocebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology_579 = paste(c(
    "sha256:eca8b9b4987857c1|private:Nowak__1999/Primates/Nowak_1999_Lophocebus_snapshot.csv#section=ecology_579"
  ), collapse = "\n"),
  ecology_580 = paste(c(
    "sha256:72303a01ae5897db|private:Nowak__1999/Primates/Nowak_1999_Lophocebus_snapshot.csv#section=ecology_580"
  ), collapse = "\n"),
  aterrimus = paste(c(
    "sha256:2eb0cc4cc7e1b55d|private:Nowak__1999/Primates/Nowak_1999_Lophocebus_snapshot.csv#section=aterrimus"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Lophocebus account, pp. 579-580",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Lophocebus_snapshot.csv")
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
