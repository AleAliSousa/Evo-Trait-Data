# Nowak_1999_Arctocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Arctocebus: the genus ARCTOCEBUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 495-496
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Arctocebus_pp495-496.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 495: the
# order/family/genus line and author line, the common name, and the
# taxonomy paragraph), "description" (p. 495: the measurements and
# colour paragraph), "ecology" (p. 495: the habitat and population
# density paragraph), "reproduction" (p. 495: the solitary-habits
# paragraph -- the estrous cycle, the gestation, the birth weight, the
# litter, the weaning, the maturity age and the Jones longevity
# record), "status" (p. 495: the closing paragraph's first fragment,
# which ends mid-sentence at the page turn with "It is"), "plate_495"
# (the p. 495 photo caption, printed between the fragments) and
# "status_496" (p. 496: the continuation of the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("229\u2013305 mm",
#   "266\u2013465 grams"), and the dashes stand as transcribed; the
#   gestation stands in its compressed printed form "131\u201336 days"
#   (see the reader for its expansion to 131-136).
# - The tail prints no measurement: "the tail is only a slight
#   protuberance" stands in the description block, and no tail figure
#   is carried anywhere (see the reader).
# - One break crosses the pp. 495-496 turn: the closing paragraph
#   breaks mid-sentence ("It is" / "on appendix 2 of the CITES ...")
#   with the p. 495 caption between the fragments. The fragments stand
#   in their own blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status,
#                 plate_495, status_496
#   locator       "Nowak 1999, Arctocebus account, pp. 495-496" on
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
    "sha256:d527ecf6941f3444|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:2b543df66310e27d|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:0ddd14e5ecd8f63e|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:0841cbd167310c4c|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:fc7a329fd4eedb46|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=status"
  ), collapse = "\n"),
  plate_495 = paste(c(
    "sha256:90f6d7437f2692df|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=plate_495"
  ), collapse = "\n"),
  status_496 = paste(c(
    "sha256:a4b20cba50f5ff4f|private:Nowak__1999/Primates/Nowak_1999_Arctocebus_snapshot.csv#section=status_496"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Arctocebus account, pp. 495-496",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Arctocebus_snapshot.csv")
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
