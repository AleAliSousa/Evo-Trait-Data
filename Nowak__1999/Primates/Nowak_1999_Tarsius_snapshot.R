# Nowak_1999_Tarsius_snapshot.R
#
# Snapshot for item Nowak_1999_Tarsius: the genus TARSIUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 534-537 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Tarsius_pp534-537.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 534: the
# order/family/genus line and author line, the common name, and the
# five-species intro sentence), "plate_535" (the p. 535 photo caption,
# which heads the page before the species list), "species_list"
# (p. 535: the five species lines, the pelengensis / sangirensis note
# and the measurements and description paragraph), "ecology" (p. 535:
# the habitat paragraph, the prey paragraph, the MacKinnon census
# paragraph and the bancanus home-range paragraph, which ends
# mid-word at the page turn with "tar-"), "plate_536" (the p. 536
# photo caption), "ecology_536" (p. 536: the continuation "siers are
# usually found in pairs ..." and the spectrum paragraph, which ends
# mid-sentence at the page turn with "pointed out") and
# "reproduction" (p. 537: the closing paragraph -- the Van Horn and
# Eaton statements, the bancanus gestation and estrous findings, the
# young paragraph, the syrichta longevity record, the status sentences
# and the fossil discussion).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("85\u2013160 mm",
#   "18\u201327 days"), and the dashes stand as transcribed; the
#   estrus stands in its hyphenated printed form "1- to 3-day".
# - Two breaks cross the pp. 535-536 turn: the bancanus home-range
#   paragraph breaks mid-word ("tar-" / "siers") with the p. 536
#   caption between the fragments, and the spectrum paragraph breaks
#   mid-sentence at the pp. 536-537 turn ("pointed out" / "that
#   earlier investigation ..."). The fragments stand in their own
#   blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_535, species_list, ecology, plate_536,
#                 ecology_536, reproduction
#   locator       "Nowak 1999, Tarsius account, pp. 534-537" on every row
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
    "sha256:3d0f12094ab194af|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=heading"
  ), collapse = "\n"),
  plate_535 = paste(c(
    "sha256:f0440fe6c1ffe8b7|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=plate_535"
  ), collapse = "\n"),
  species_list = paste(c(
    "sha256:7f3dfb3ef265de3b|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=species_list"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:5da623f3bbf8d16e|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_536 = paste(c(
    "sha256:699709164126f73a|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=plate_536"
  ), collapse = "\n"),
  ecology_536 = paste(c(
    "sha256:b7c287e587a7f7fe|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=ecology_536"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:2f7e0f7c11c20998|private:Nowak__1999/Primates/Nowak_1999_Tarsius_snapshot.csv#section=reproduction"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Tarsius account, pp. 534-537",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Tarsius_snapshot.csv")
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
