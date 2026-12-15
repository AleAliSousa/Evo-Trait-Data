# Nowak_1999_Avahi_snapshot.R
#
# Snapshot for item Nowak_1999_Avahi: the genus AVAHI account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 525-526 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Avahi_pp525-526.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 525: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 525: the single-species paragraph), "description_525"
# (p. 525: the first fragment of the measurements sentence),
# "plate_526" (the p. 526 photo caption, printed between the
# fragments), "description_526" (p. 526: the measurements sentence's
# continuation and the fur and head paragraph), "ecology" (p. 526: the
# rainforest paragraph -- habitat, behaviour and diet), "reproduction"
# (p. 526: the final data paragraph -- the densities and home ranges,
# the social structure and group size, the gestation and the litter)
# and "status" (p. 526: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("300\u2013450 mm",
#   "600\u20131,200 grams"), and the dashes stand as transcribed.
# - The gestation and the litter stand in spelled-out words ("four to
#   five months"; "a single young per birth"); the reader carries the
#   numerals, the words standing in value_as_printed.
# - One break crosses the pp. 525-526 turn: the measurements sentence
#   breaks mid-sentence ("... tail length is" / "about 325\u2013400 mm,
#   and weight is ...") with the p. 526 photo caption between the
#   fragments. The fragments stand in their own blocks at their
#   printed positions (the Arctocebus page-turn precedent).
# - In the caption, "R. D Martin" stands as printed as far as it can
#   be read (no full stop after "D" is legible in the page image).
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description_525, plate_526,
#                 description_526, ecology, reproduction, status
#   locator       "Nowak 1999, Avahi account, pp. 525-526" on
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
    "sha256:da3e21463b97e9a4|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:6c5983723ffb86ac|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description_525 = paste(c(
    "sha256:a74ec13017f60ed7|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=description_525"
  ), collapse = "\n"),
  plate_526 = paste(c(
    "sha256:82fce084985ef3a6|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=plate_526"
  ), collapse = "\n"),
  description_526 = paste(c(
    "sha256:1c1980b71a57276d|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=description_526"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:58bcc9373340c9cd|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:dac496d5430c90cd|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:3983e14bcb6a6885|private:Nowak__1999/Primates/Nowak_1999_Avahi_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Avahi account, pp. 525-526",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Avahi_snapshot.csv")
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
