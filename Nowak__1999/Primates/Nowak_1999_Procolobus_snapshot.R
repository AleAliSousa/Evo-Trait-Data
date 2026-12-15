# Nowak_1999_Procolobus_snapshot.R
#
# Snapshot for item Nowak_1999_Procolobus: the genus PROCOLOBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 607-608 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Procolobus_pp607-608.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own structure and printed positions -- "heading" (p. 607: the
# order/family/genus line and the common name), "taxonomy" (p. 607:
# the opening paragraph -- the single species and its distribution,
# the taxonomic discussion, the account's framing sentence ("Except
# as noted, the information for the remainder of this account was
# taken from Napier and Napier (1967, 1985)"), the measurements
# sentence, and the colour description's first fragment, ending
# mid-sentence at the page turn with "The upper parts are"),
# "description" (p. 608: the colour and morphology paragraph's
# continuation), "ecology" (p. 608: the rainforest paragraph --
# habitat, diet, the density, the group size, the home range, the
# inferred gestation and the mouth-carrying of infants) and "status"
# (p. 608: the closing paragraph). The account begins in the
# right-hand column of p. 607, immediately after the end of the
# Piliocolobus account, and ends on p. 608 in the left-hand column;
# the HYLOBATES account follows it on the same page. There is no
# separate species list and no photo caption inside the account.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("430\u201390 mm",
#   "570\u2013640 mm", "2.9\u20134.4 kg", "5\u201320 individuals",
#   "10\u201315"), and the dashes stand as transcribed; the
#   head-body range stands in its compressed printed form
#   "430\u201390" (see the reader for its expansion to 430-490).
# - The home-range sentence is printed "One group used a home range
#   of about 28 ha. but did not appear to engage in active
#   territorial defense": the full stop after "ha.", where a comma
#   might be expected, stands as printed.
# - The word "alto" in "a characteristic complex call, alto in
#   pitch" stands as printed (it is not "also").
# - One break crosses the pp. 607-608 turn: the opening paragraph
#   breaks mid-sentence ("... and weight is 2.9-4.4 kg. The upper
#   parts are" / "olive gray or olive brown ..."), with no caption
#   between the fragments. The fragments stand in their own blocks
#   at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology, status
#   locator       "Nowak 1999, Procolobus account, pp. 607-608" on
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
    "sha256:9522c29e0d62732c|private:Nowak__1999/Primates/Nowak_1999_Procolobus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:da0c10b645d293e2|private:Nowak__1999/Primates/Nowak_1999_Procolobus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:31e22e81da57248f|private:Nowak__1999/Primates/Nowak_1999_Procolobus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:a779aa496abb5788|private:Nowak__1999/Primates/Nowak_1999_Procolobus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:a41f681d3b6fe6ba|private:Nowak__1999/Primates/Nowak_1999_Procolobus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Procolobus account, pp. 607-608",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Procolobus_snapshot.csv")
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
