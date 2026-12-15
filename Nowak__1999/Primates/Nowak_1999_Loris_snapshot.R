# Nowak_1999_Loris_snapshot.R
#
# Snapshot for item Nowak_1999_Loris: the genus LORIS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 496-497 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Loris_pp496-497.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "plate_496" (the photo caption
# at the top of p. 496, printed above the account heading),
# "heading" (p. 496: the order/family/genus line and author line, the
# common name, and the taxonomy paragraph), "description" (p. 496: the
# measurements and colour paragraph), "ecology" (p. 496: the habitat
# paragraph, with the Hladik individual range), "reproduction"
# (p. 496: the social-habits paragraph -- the estrus, the mating and
# birth seasons, the narrative litter statement, and the Izard and
# Rasmussen captive-colony parameter list, which breaks off
# mid-word at the page turn with "in fe-"), "reproduction_497"
# (p. 497: the continuation -- the male maturity age and the Jones
# longevity sentence) and "status" (p. 497: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("175\u2013264 mm",
#   "85\u2013348 grams", "29\u201340 days", "6\u20137 months"), and the
#   dashes stand as transcribed; the gestation stands in its
#   compressed printed form "166\u201369 days" (see the reader for its
#   expansion to 166-169).
# - The tail prints no measurement: "there is no external tail"
#   stands in the description block, and the tail is carried as zero
#   by the reader (see the reader).
# - One break crosses the pp. 496-497 turn: the colony parameter
#   sentence breaks mid-word ("10 months in fe-" / "males and about
#   18 months in males."). The fragments stand in their own blocks at
#   their printed positions.
# - The second slender-loris caption on p. 494 belongs to the
#   Pseudopotto/Arctocebus sequence and is NOT part of this account;
#   only the p. 496 caption stands here.
#
# The frozen snapshot is a CSV with one row per section:
#   section       plate_496, heading, description, ecology,
#                 reproduction, reproduction_497, status
#   locator       "Nowak 1999, Loris account, pp. 496-497" on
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
  plate_496 = paste(c(
    "sha256:35dacb6e20c47900|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=plate_496"
  ), collapse = "\n"),
  heading = paste(c(
    "sha256:c2fb161ac48c5c12|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:ea1f73ea78eceb00|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:b83fa4f326ff5f7b|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:7bcb5ed30afbaaa7|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  reproduction_497 = paste(c(
    "sha256:430b947cf9cdd7ae|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=reproduction_497"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:aebb886c10c2446c|private:Nowak__1999/Primates/Nowak_1999_Loris_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Loris account, pp. 496-497",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Loris_snapshot.csv")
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
